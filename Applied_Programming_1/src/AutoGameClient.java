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

import javafx.scene.paint.Color;

import java.util.*;

public class AutoGameClient {
    Socket chatS = null;
    BufferedReader in = null;
    static PrintStream out = null;
    // サーバとの入出力用socket情報、テキスト入出力用変数の定義

    static String sName;   //サーバIP
    static int portN;      //ポート番号
    static String uName;   //ユーザ名
    // socket通信に用いる情報用変数の定義
    
    static boolean stop = false;

    HashMap<String, TurtleInfo> turtles = new HashMap<String, TurtleInfo>();
    TurtleInfo me = null;
    String userName;
    public void start() { // javaFX Applicationにおけるlaunchで実行されるstartのオーバーライド
        initNet(sName, portN, uName); // ソケット通信のイニシャライズを行う処理を呼び出す
        // 別スレッド上でサーバと接続，応答を待って，表示
        new Thread(() -> {startChat();}).start();
    }

    public void startChat() {
        sendMessage("connect " + uName); // サーバに接続した旨を送信する
        String fromServer; //サーバからの通信を受信するための変数を定義
        try{
            if (!stop) {new Thread(() -> {AutoMover();}).start();};
            while ((fromServer = in.readLine()) != null) { // クライアントからの出力値が存在する場合、ループを行う(fromServerに内容を代入する)
                String[] splited = fromServer.split(" ");
                Double x, y, angle, e= null;
                TurtleInfo t = null;
                System.out.println(fromServer);
                if (splited[0].equals("generate")) {
                    x = Double.parseDouble(splited[3]);
                    y = 400.0 - Double.parseDouble(splited[4]);
                    angle = 90.0 - Double.parseDouble(splited[5]);
                    e = Double.parseDouble(splited[6]);
                    t = new TurtleInfo(splited[1], splited[2],x, y, angle, e);
                    turtles.put(splited[1], t);
                } else if (splited[0].equals("moveto")) {
                    t = turtles.get(splited[1]);
                    t.x = Double.parseDouble(splited[2]);
                    t.y = 400.0 - Double.parseDouble(splited[3]);
                    t.angle = 90.0 - Double.parseDouble(splited[4]);
                    t.energy = Double.parseDouble(splited[5]);
                } else if (splited[0].equals("remove")) {
                    t = turtles.get(splited[1]);
                    turtles.remove(splited[1]);
                }
            }
            end(); // 通信の終了処理を呼び出す
        }catch (IOException e){
            System.out.println("チャット中に問題が起こりました。");
            System.exit(1); // IO関連(通信など)に問題が発生した場合、エラー表示をし、プログラムを終了する  
        }
    }
    public void AutoMover() {
        try {
            boolean change = true;
            TurtleInfo Attack_user = null;
            boolean rw = true;
            loop:
            while(true) {
                Thread.sleep(1000);
                HashMap<String, TurtleInfo> Temp2 = new HashMap<String, TurtleInfo>(turtles);
                for (TurtleInfo t : Temp2.values()) {
                    if (t.name.equals(uName)) {
                        me = t;
                        break loop;
                        
                    }
                }
            }
            while(me.energy > 10.0) {
                Thread.sleep(1000);
                HashMap<String, TurtleInfo> Temp = new HashMap<String, TurtleInfo>(turtles);
                
                Random rand = new Random();
                if (change) {
                    ArrayList<String> keys = new ArrayList<>(Temp.keySet());
                    Attack_user = Temp.get(keys.get(rand.nextInt(Temp.size())));
                    if (Attack_user != me) {
                        change = false;
                    }
                }
                if(Attack_user != null && Attack_user != me) {
                    double myAngle = Math.toRadians(me.angle);  
                    double dx = Attack_user.x - me.x;
                    double dy = Attack_user.y - me.y;
                    double distance = Math.sqrt(dx * dx + dy * dy);
                    double Attack_Angle = Math.atan2(dy, dx);

                    double delta = Attack_Angle - myAngle;

                    delta = Math.atan2(Math.sin(delta), Math.cos(delta));
                    if (distance <= 50 && Math.abs(Math.toDegrees(delta) + 90) <= 3) {
                        sendMessage("attack " + 50);
                        change = true;
                        rw = true;
                    } else {
                        if (rw) {
                            if (Math.abs((-1 * (Math.toDegrees(delta) + 90))) > 180) {
                                sendMessage("rotate " + ((Math.toDegrees(delta) + 90)%180));
                            } else {
                                sendMessage("rotate " + (-1 * (Math.toDegrees(delta) + 90)));
                            }
                            if (Math.abs(Math.toDegrees(delta) + 90) <= 1) {
                                rw = false;
                            }
                        } else {
                            rw = true;
                            sendMessage("walk " + distance);
                        }
                    }
                }
            }
        } catch (Exception e) {
            System.out.println(e);
        }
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
        if (args.length == 4) {
            
            stop = true;
        }
        // 上で定義したそれぞれの変数に対してサーバに対する接続情報を変数に代入
        System.out.println("serverName = " + sName);
        System.out.println("portNumber = " + portN);
        System.out.println("userName = " + uName);
        // 接続デバッグ用にサーバ名、ポート番号、ユーザネームの定義の出力
        //launch(args); // javaFXのApplicationクラスにある、launchを実行する。
                      // javaFXのlaunchでは、GUIのイニシャライズを行い、startを呼び出す処理を行なっている。
                      // 今回のプログラムではstartをオーバーライドしているため、当該処理が実行される。
        
        new AutoGameClient().start();
    }
}