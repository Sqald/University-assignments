// File
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.PrintStream;
//network
import java.net.InetAddress;
import java.net.Socket;
import java.net.UnknownHostException;
import java.util.HashMap;
import java.util.Scanner;

import javafx.scene.control.TextArea;
import javafx.scene.control.TextField;
import javafx.scene.paint.Color;
import tg.*;
import javax.swing.*;
import java.awt.event.KeyAdapter;
import java.awt.event.KeyEvent;
// 必要なパッケージのインポート(複数行あり省略)

public class GameClient {
    double w = 600, h = 600; // 受信用テキストエリアの幅、高さ用変数の指定
    TextArea text; // 受信用テキストエリアの変数定義
    TextField field; // 送信用テキストバーの変数定義
    Socket chatS = null;
    BufferedReader in = null;
    static PrintStream out = null;
    // サーバとの入出力用socket情報、テキスト入出力用変数の定義

    static String sName;   //サーバIP
    static int portN;      //ポート番号
    static String uName;   //ユーザ名
    // socket通信に用いる情報用変数の定義

    String userName;
    public void start() { // javaFX Applicationにおけるlaunchで実行されるstartのオーバーライド
        initNet(sName, portN, uName); // ソケット通信のイニシャライズを行う処理を呼び出す
        // 別スレッド上でサーバと接続，応答を待って，表示
        new Thread(() -> {startChat();}).start();
        new Thread(() -> {MessageSend(out);}).start();
        new Thread(() -> {keyGet();}).start();
    }

    public void startChat() {
        sendMessage("connect " + uName); // サーバに接続した旨を送信する
        String fromServer; //サーバからの通信を受信するための変数を定義
        TurtleFrame f = new TurtleFrame();
        Turtle t = null;
        Double x, y, angle, Tsize= null;
        HashMap<String, Turtle> turtles = new HashMap<String, Turtle>();
        f.addMesh();
        try{
            while ((fromServer = in.readLine()) != null) { // クライアントからの出力値が存在する場合、ループを行う(fromServerに内容を代入する
                String[] splited = fromServer.split(" ");
                System.out.println(fromServer);
                if (splited[0].equals("generate")) {
                    x = Double.parseDouble(splited[3]);
                    y = 400.0 - Double.parseDouble(splited[4]);
                    angle = 90.0 - Double.parseDouble(splited[5]);
                    Tsize = Double.parseDouble(splited[6]) / 10000.0;
                    t = new Turtle(x, y, angle);
                    t.up();
                    turtles.put(splited[1], t);
                    f.add(t);
                    t.setTScale(Tsize);
                    if (splited[1].equals(chatS.getLocalSocketAddress().toString().substring(1))) {
                        t.setTColor(Color.RED);
                        Turtle.speedAll(2);
                    }
                } else if (splited[0].equals("moveto")) {
                    x = Double.parseDouble(splited[2]);
                    y = 400.0 - Double.parseDouble(splited[3]);
                    angle = 90.0 - Double.parseDouble(splited[4]);
                    Tsize = Double.parseDouble(splited[5]) / 10000.0 ;
                    t = turtles.get(splited[1]);
                    t.moveTo(x, y, angle);
                    t.setTScale(Tsize);
                } else if (splited[0].equals("remove")) {
                    t = turtles.get(splited[1]);
                    turtles.remove(splited[1]);
                    f.remove(t);
                } else if (splited[0].equals("attack")) {
                    x = Double.parseDouble(splited[2]);
                    y = 400.0 - Double.parseDouble(splited[3]);
                    t = new Turtle(x, y, 0);
                    f.add(t);
                    t.setTScale(0);
                    x = Double.parseDouble(splited[4]);
                    y = 400.0 - Double.parseDouble(splited[5]);
                    t.moveTo(x,y);
                    f.remove(t);
                }
                
            }
            end(); // 通信の終了処理を呼び出す
        }catch (IOException e){
            System.out.println("チャット中に問題が起こりました。");
            System.exit(1); // IO関連(通信など)に問題が発生した場合、エラー表示をし、プログラムを終了する  
        }
    }
    public void MessageSend(PrintStream out) {
        Scanner sc = new Scanner(System.in);
        String input;
        while((input = sc.nextLine()) != null) {
            GameClient.sendMessage(input);
        }
        sc.close();
    }
    public void keyGet() {
        JFrame frame = new JFrame();
        frame.setSize(30, 30);
        frame.setLocation(0, 0);
        frame.setAlwaysOnTop(true); 
        frame.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        StringBuilder buffer = new StringBuilder();

        frame.addKeyListener(new KeyAdapter() {
            public void keyPressed(KeyEvent e) {
                switch (e.getKeyCode()) {
                    case KeyEvent.VK_UP:
                        sendMessage("walk 10");
                        break;
                    case KeyEvent.VK_DOWN:
                        sendMessage("walk -10");
                        break;
                    case KeyEvent.VK_LEFT:
                        sendMessage("rotate 10");
                        break;
                    case KeyEvent.VK_RIGHT:
                        sendMessage("rotate -10");
                        break;
                    default:
                        char c = e.getKeyChar();
                        // 文字として有効なものだけ処理
                        if (!Character.isISOControl(c)) {
                            if (c == ';') {
                                // 末尾の;まできたらsendMessageに送る
                                String msg = buffer.toString();
                                GameClient.sendMessage(msg);
                                buffer.setLength(0); // バッファクリア
                            } else if (c == '@') {
                                GameClient.sendMessage("attack 50");
                            } else {
                                buffer.append(c);
                                String msg = buffer.toString();
                                System.out.println(msg);
                            }
                        }
                }
            }
        });

        frame.setVisible(true);
        frame.requestFocusInWindow();
    }

    public static void sendMessage(String msg) { // サーバに対してテキストを送信する処理を定義している
        String s = msg; // 自身のユーザネームと入力したメッセージをまとめ、一つの変数に定義している
        System.out.println("sendMessage  " + s); // コンソールにsendMessage 上で定義したメッセージ　として出力している
        out.println(s); // サーバに対して定義したテキストを送信している(定義されたPrintStreamでの送信)
    }

    //network setup
    public void initNet(String serverName, int port, String uName) { // 通信の定義(イニシャライズ)を行うためのメソッドを定義している
        userName = uName; //渡されたユーザネームの定義
        // create Socket
        try {
            chatS = new Socket(InetAddress.getByName(serverName), port); // サーバ名(IPアドレス)とポートを指定し、新規socket通信を開始する

            in = new BufferedReader(
                    new InputStreamReader(chatS.getInputStream())); // サーバからの通信を取得できるように定義(InputStreamReader)
            out = new PrintStream(chatS.getOutputStream()); // サーバへの通信についての定義(PrintStream)
        } catch (UnknownHostException e) {
            System.out.println("ホストに接続できません。");
            System.exit(1); // サーバに接続できなかった場合にエラー出力をし、プログラムを終了する
        } catch (IOException e) {
            System.out.println("IOコネクションを得られません。");
            System.exit(1); // 入出力通信のためのコネクションに失敗した場合にエラー出力をし、プログラムを終了する
        }
    }

    public void end() { // 終了処理用のメソッドの定義
        try {
            out.close();
            in.close();
            // サーバ通信用の入出力セッションの終了
            chatS.close();
            System.exit(0);
            // サーバとのsocket通信の終了
        } catch (IOException e) { System.out.println("end:" + e); } // エラーが発生した場合の処理
    }

    public static void main(String... args) { 
        if (args.length != 3 && args.length != 4) { //ローカル用の3要素、あるいは外部通信用の4要素を引数として持たない場合の説明用処理
            System.out.println(
                    "Usage: java ChatClient サーバのIPアドレス ポート番号 ユーザ名");
            System.out.println("例: java ChatClient 210.0.0.1 50002 ariga");
            System.exit(0);  // 説明出力後、プログラム終了
        }
        // Getting argument.
        sName = args[0];
        portN = Integer.valueOf(args[1]).intValue();
        uName = args[2];
        // 上で定義したそれぞれの変数に対してサーバに対する接続情報を変数に代入
        System.out.println("serverName = " + sName);
        System.out.println("portNumber = " + portN);
        System.out.println("userName = " + uName);
        // 接続デバッグ用にサーバ名、ポート番号、ユーザネームの定義の出力
        //launch(args); // javaFXのApplicationクラスにある、launchを実行する。
                      // javaFXのlaunchでは、GUIのイニシャライズを行い、startを呼び出す処理を行なっている。
                      // 今回のプログラムではstartをオーバーライドしているため、当該処理が実行される。
        
        new GameClient().start();
    }
}
