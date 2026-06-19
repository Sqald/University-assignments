import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.PrintWriter;
import java.net.ServerSocket;
import java.net.Socket;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.*;

// 必要なパッケージのインポート

public class ChatServer {
    static PrintWriter fileout = null;
    
    public static TurtleInfo generateTurtle(String id_in, String name_in, int num) {
        Random rand = new Random();
        double x_in = rand.nextDouble(50.0, 350.0);
        double y_in = rand.nextDouble(50.0, 350.0);
        double angle_in = 90.0;
        double energy_in = 10000.0;
        return new TurtleInfo(id_in, name_in, x_in, y_in, angle_in, energy_in);
    }
    
    public static void main(String[] args) throws IOException {
        if(args.length != 1) { // ここでは、引数として指定した値(ポート番号のみ)以外のデータが含まれていた場合に例示処理を行う部分
            System.out.println("起動方法: java ChatServer ポート番号");
            System.out.println("例: java ChatServer 50002");
            System.exit(1);
        }
        int port = Integer.valueOf(args[0]).intValue(); //引数として指定された内容(ポート番号)をstr型からint型とする処理
        ServerSocket serverS = null; // ServerSocket型の変数をnull(空)で作成している
        boolean end = true; // 処理を終了するための変数であるend変数をboolean型で作成している
        try {
            serverS = new ServerSocket(port);// 指定したポートが利用可能であれば、新しいサーバソケットを作成する
        } catch (IOException e) {
            System.out.println("ポートにアクセスできません。");
            System.exit(-1); // 上記の処理でポート設定に問題があった際にその旨を出力し、プログラムを終了している
        }
        try{
            fileout = new PrintWriter("ChatServerLog-" + LocalDateTime.now().toString()+".txt", "UTF-8");
        } catch(IOException error) {System.out.println("IOエラーが発生しました。");}
        while(end){
            new ChatMThread(serverS.accept()).start();// ChatMThreadインスタンス(Thread)を接続開始したソケットを引数として渡して開始している
        }
        serverS.close();   // ループ終了後、Socketの待ち受けを終了する
    }
    static synchronized void writeLog(String s) {
        try {
            System.out.println(s);
            fileout.println(s);
            fileout.flush();
        } catch (Exception e) {
        }
    }
}

class ChatMThread extends Thread {
    Socket socket;
    PrintWriter out;
    BufferedReader in;
    static ArrayList<ChatMThread> member;
    static HashMap<String, TurtleInfo> Turtles = new HashMap<String, TurtleInfo>();
    // ソケット通信用のsocket変数、文字出力用のPrintWriter、文字読み込み用のBufferdReader、クライアントの情報を格納するArrayListを定義している
    ChatMThread(Socket s) {
        super("ChatMThread");
        socket = s;
        // 呼び出し時に渡されたsocketを変数に代入
        if (member == null) {
            member = new ArrayList<ChatMThread>();
            // 最初の接続(ArrayListにデータが入っていない場合)に新たなArrayListを作成する
        }
        member.add(this); //作成されてたこのインスタンスをArrayListに代入している
    }

    public void run() {// Threadで行われる処理内容の定義
        try{
            out = new PrintWriter(socket.getOutputStream(), true); //socket通信に用いる出力方法についての定義
            in = new BufferedReader(
                    new InputStreamReader(socket.getInputStream())); //socket通信から来た入力(RX通信)についての定義
            String fromClient; // clientからの通信の保存用変数の定義
            Turtles.forEach((key, Turtle) -> {
                out.println("generate " + key + " " + Turtle.name + " " + Turtle.x + " " + Turtle.y + " " + Turtle.angle + " " + Turtle.energy);
            });
            boolean started = false;
            while ((fromClient = in.readLine()) != null) { // クライアントからの入力値が存在する場合、ループを行う(fromClientに内容を代入する)
                String[] splited = fromClient.split(" ");
                String sendData = null;
                TurtleInfo Turtle = null;
                String id = socket.getRemoteSocketAddress().toString().substring(1);
                if (!(started && !Turtles.containsKey(id))) {
                    if(splited[0].equals("connect")) {
                        String Name = splited[1];
                        Turtle = ChatServer.generateTurtle(id, Name, Turtles.size());
                        addHash(id, Turtle);
                        sendData = "generate " + id + " " + Turtle.name + " " + Turtle.x + " " + Turtle.y + " " + Turtle.angle + " " + Turtle.energy;
                        started = true;
                    } else if (splited[0].equals("rotate")) {
                        Double rotate = null;
                        Turtle = Turtles.get(id);
                        try {
                            rotate = Double.parseDouble(splited[1]);
                            if (rotate >= 20.0 || rotate <= -20.0) {
                                if (rotate <= 0) {
                                    rotate = -20.0;
                                } else {
                                    rotate = 20.0;
                                }
                            }
                            Turtle.energy = Turtle.energy - Math.abs(rotate * 3);
                            Turtle.angle = (Turtle.angle + rotate)%360.0;
                            sendData = "moveto " + id + " " + Turtle.x + " " + Turtle.y + " " + Turtle.angle + " " + Turtle.energy;
                        } catch(Exception e) {
                            System.out.println("不正な入力を検知しました");
                        }
                        
                    } else if (splited[0].equals("walk")) {
                        Double dist = null;
                        Turtle = Turtles.get(id);
                        try {
                            dist = Double.parseDouble(splited[1]);
                            if (dist >= 50 || dist <= -50) {
                                if (dist <= 0) {
                                    dist = -50.0;
                                } else {
                                    dist = 50.0;
                                }
                            }
                            Turtle.energy = Turtle.energy - Math.abs(dist * 5);
                            Turtle.x = Turtle.x + (dist * Math.cos(Math.toRadians(Turtle.angle)));
                            Turtle.y = Turtle.y + (dist * Math.sin(Math.toRadians(Turtle.angle)));
                            sendData = "moveto " + id + " " + Turtle.x + " " + Turtle.y + " " + Turtle.angle + " " + Turtle.energy;
                        } catch(Exception e) {
                            System.out.println("不正な入力を検知しました");
                        }
                        
                    } else if (splited[0].equals("attack")) {
                        Double n = null;
                        Double x1, y1, x2, y2 = null;
                        HashMap<String, TurtleInfo> Maps = null;
                        Turtle = Turtles.get(id);
                        try {
                            n = Double.parseDouble(splited[1]);
                            if (n >= 0 && n <= 600) {
                                Maps = readAllHash();
                                x1 = Turtle.x;
                                y1 = Turtle.y;
                                x2 = Turtle.x + (n * Math.cos(Math.toRadians(Turtle.angle)));
                                y2 = Turtle.y + (n * Math.sin(Math.toRadians(Turtle.angle)));
                                boolean isX = true;
                                double A1 = 0.0;
                                double C1 = 0.0;
                                if (Math.abs(x1 - x2) >= 0.1) {
                                    isX = false;
                                    A1 = (y1 - y2) / (x1 -x2);
                                    C1 = (A1 * x1 * -1) + y1;
                                }
                                boolean X = isX;
                                final double A = A1;
                                final double C = C1;
                                double x2f = x2;
                                double y2f = y2;
                                ArrayList<Double> diff = new ArrayList<>();
                                diff.add(Double.MAX_VALUE); 
                                ArrayList<TurtleInfo> diff_t = new ArrayList<>();
                                diff_t.add(null);
                                Maps.forEach((key, t) -> {
                                    if(!key.equals(id)) {
                                        
                                        if (!X) {
                                            
                                            if (Math.abs((A * t.x) - t.y + C) / Math.sqrt(A*A + 1) <= 10) {
                                                
                                                if (t.x >= Math.min(x1, x2f) && t.x <= Math.max(x1, x2f) && t.y >= Math.min(y1, y2f) && t.y <= Math.max(y1, y2f)) {
                                                    
                                                    double temp = Math.sqrt(Math.pow(t.x - x1, 2) + Math.pow(t.y - y1,2));
                                                    if (diff.get(0) > temp) {
                                                        diff.set(0, temp);
                                                        diff_t.set(0, t);
                                                    }
                                                }
                                            }
                                        } else {
                                            if (Math.abs(x1 - t.x) < 10) {
                                                if (Math.min(y1, y2f) - 10 <= t.y && t.y <= Math.max(y1, y2f) + 10) {
                                                    double temp = Math.sqrt(Math.pow(t.x - x1, 2) + Math.pow(t.y - y1,2));
                                                    if (diff.get(0) > temp) {
                                                        diff.set(0, temp);
                                                        diff_t.set(0, t);
                                                    }
                                                }
                                                
                                            }
                                        }
                                    }
                                });
                                if (diff_t.get(0) != null) {
                                    TurtleInfo t_d = diff_t.get(0);
                                    double dist = Math.sqrt(Math.pow(Turtle.x - t_d.x, 2) + Math.pow(Turtle.y - t_d.y, 2));
                                    if (dist <= 50) {
                                        t_d.energy = t_d.energy - (2000.0 + ((-0.4 * Turtle.energy) + 4000));
                                    } else {
                                        t_d.energy = t_d.energy - ((40.0 * dist) + ((-0.4 * Turtle.energy) + 4000));
                                    }
                                    sendData = "moveto " + t_d.id + " " + t_d.x + " " + t_d.y + " " + t_d.angle + " " + t_d.energy;
                                } else {
                                    Turtle.energy = Turtle.energy - Math.pow((n/2), 2);
                                    sendData = "moveto " + Turtle.id + " " + Turtle.x + " " + Turtle.y + " " + Turtle.angle + " " + Turtle.energy;
                                }
                                ChatServer.writeLog(LocalDateTime.now().toString()+ " " +socket.getRemoteSocketAddress().toString().substring(1) + ": " +sendData);
                                for(ChatMThread client : member){
                                    client.out.println(sendData);
                                }
                                sendData = "attack " + id + " " + x1 + " " + y1 + " " + x2 + " " + y2;
                            }
                        } catch(Exception e) {
                            System.out.println("不正な入力を検知しました");
                        }
                        
                    } else if (splited[0].equals("exit")) {
                        break;
                    }
                    if(sendData != null) {
                        ChatServer.writeLog(LocalDateTime.now().toString()+ " " + socket.getRemoteSocketAddress().toString().substring(1) + ": " +sendData);
                        for(ChatMThread client : member){
                            // fromClientの内容についてclient(ArrayListにいるクライアント)に送信する
                            client.out.println(sendData);
                        }
                        HashMap<String, TurtleInfo> TurtleI = readAllHash();
                        TurtleI.forEach((key, t) -> {
                           if(t.energy < 10.0) {
                               String sendD = "remove " + t.id;
                               ChatServer.writeLog(LocalDateTime.now().toString()+ " " + t.id + ": " +sendD);
                               Turtles.remove(t.id);
                               for(ChatMThread client : member){
                                   client.out.println(sendD);
                               }
                           }
                        });
                    }
                } else {
                    if (splited[0].equals("exit")) {
                        break;
                    }
                }
            }
        }catch(IOException e){ System.out.println("run:" + e); } // IOに関して問題が発生した場合のエラー処理
        end(); // セッション終了するための関数の呼び出し
    }
    
    public synchronized void addHash(String id_in, TurtleInfo t) {
        Turtles.put(id_in, t);
    }
    
    public synchronized HashMap<String, TurtleInfo> readAllHash() {
        return new HashMap<String, TurtleInfo>(Turtles);
    }

    public void end() {
        String id = socket.getRemoteSocketAddress().toString().substring(1);
        try {
            in.close(); 
            out.close();
          //runで定義したそれぞれの入出力のセッションを終了する
            socket.close();
            // 入出力セッション終了後socket通信を終了する
        } catch (IOException e) { System.out.println("end:" + e); }
        member.remove(this); //上記のクローズ処理が終了したのち、ArrayListからクライアント情報を削除する
        if(Turtles.containsKey(id)) {
            String sendData = "remove " + id;
            ChatServer.writeLog(LocalDateTime.now().toString()+ " " + id + ": " +sendData);
            Turtles.remove(id);
            for(ChatMThread client : member){
                client.out.println(sendData);
            }
        }
    }
} 


