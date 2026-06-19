import processing.sound.*;

//変数初期定義
String scene;
String Game_Room;
String End_Text_1 = "";
String End_Text_2 = "";
String End_Text_3 = "";
String End_Text_4 = "";
String End_Text_5 = "";
String End_Text_6 = "";
boolean Start;
boolean Map;
boolean Task;
boolean item;
boolean paper;
boolean sign;

boolean item_1;
boolean item_2;
boolean item_3;
boolean item_4;
boolean item_5;
boolean item_6;
boolean item_7;
boolean item_8;

boolean paper_1;
boolean paper_2;
boolean paper_3;
boolean paper_4;
boolean sign_1;
boolean sign_2;
boolean sign_3;
boolean sign_2_1;
boolean sign_2_2;
boolean sign_2_3;
boolean sign_2_4;
boolean sign_2_5;
boolean sign_2_6;
boolean sign_2_7;
boolean sign_2_8;
boolean sign_2_9;
boolean key_5;
boolean key_6;
boolean key_7;
boolean key_8;
boolean Use_5;
boolean Use_6;
boolean Use_7;
boolean Use_8;

PImage right_vec;
PImage left_vec;

PImage Paper;
PImage Yellow_key;
PImage Green_key;
PImage Cyan_key;
PImage Pink_key;

SoundFile key_se;

//上を基準に右回り0,1,2,3
int PL_dire;
int PL_dire_count;

//デバッグツールの有効化
boolean debug = false;
//デバッグ用変数
int c = 0;

//フラグリセット
int Timer_Start;
int Timer_End;
int Clear_Time;
float Task_Time_1;
float Task_Time_2;
boolean Task1_Flag;
boolean Task2_Flag;
boolean Num_Flag;
boolean Last_Door;

String NUMPAD;
int NUM_1;
int NUM_2;
int NUM_3;
int NUM_4;
int NUM_5;
int NUM_Count;
boolean NUM_Conf;

int Bin_SUM;
boolean Reject;
boolean binary_Task;
boolean Drop_key;
boolean binary_1;
boolean binary_2;
boolean binary_4;
boolean binary_8;
boolean binary_16;
boolean binary_32;
boolean binary_64;
boolean binary_128;
boolean binary_256;
boolean binary_512;
boolean binary_1024;
boolean binary_2048;
boolean binary_4096;
boolean binary_8192;
float key_y;

boolean Throw_key;
boolean Time_Task;
boolean hour;
boolean minute;

//End用変数群
int Counter;
boolean Finish;
boolean Flash;
boolean End;

void setup() {
  background(255, 255, 255);
  size(700, 700);

  textFont(createFont("SansSerif", 50, true));
  frameRate(30);

  right_vec = loadImage("right_vec.png");
  left_vec = loadImage("left_vec.png");

  Paper = loadImage("Paper.png");
  Yellow_key = loadImage("Yellow_key.png");
  Green_key = loadImage("Green_key.png");
  Cyan_key = loadImage("Cyan_key.png");
  Pink_key = loadImage("Pink_key.png");

  key_se = new SoundFile(this, "key_se.mp3");

  scene = "Title";
  Map = false;
}

void draw() {
  scene();
  //デバッグツール
  if (debug) {
    debug();
  }
}

void mousePressed() {
  if (scene == "Play" ) {
    //item関連
    item();
    //マップ移動
    if (Game_Room == "First" && !Map && !Task && !paper && !sign) {
      if (mouseX > 540 && mouseX < 540 + right_vec.width/3 && mouseY > 600 && mouseY < 600 + right_vec.height/5) {
        PL_dire_count ++;
        PL_dire = PL_dire_count % 4;
      } else if (mouseX > 50 && mouseX < 50 + left_vec.width/3 && mouseY > 600 && mouseY < 600 + left_vec.height/5) {
        PL_dire_count --;
        PL_dire = PL_dire_count % 4;
      }
      if (mouseX > 330 && mouseX < 370&& mouseY > 600 && mouseY < 640 ) {
        if (PL_dire == 0) {
          Game_Room = "Second";
          NUMPAD = "";
          NUM_1 = 0;
          NUM_2 = 0;
          NUM_3 = 0;
          NUM_4 = 0;
          NUM_5 = 0;
          NUM_Count = 0;
        } else if (PL_dire == 1) {
          Game_Room = "Third";
          key_y = -50;
        } else if (PL_dire == 2) {
          Game_Room = "Forth";
          key_y = -50;
        } else if (PL_dire == 3) {
          Game_Room = "Fifth";
        }
      }
      if (PL_dire < 0) {
        PL_dire = 4 - PL_dire * -1;
      }
    } else if (Game_Room == "Second" && !Map && !Task && !paper && !sign && !Last_Door) {
      if (mouseX > 330 && mouseX < 370&& mouseY > 600 && mouseY < 640 ) {
        Game_Room = "First";
      }
    } else if (Game_Room == "Second" && !Map && !Task && !paper && !sign && Last_Door) {
      if (mouseX > 330 && mouseX < 370&& mouseY > 600 && mouseY < 640 ) {
        scene = "End";
        Timer_End = millis();
        Clear_Time = Timer_End - Timer_Start;
      }
    } else if (Game_Room == "Third" && !Map && !Task && !paper && !sign) {
      if (mouseX > 330 && mouseX < 370&& mouseY > 600 && mouseY < 640 ) {
        Game_Room = "First";
      }
    } else if (Game_Room == "Forth" && !Map && !Task && !paper && !sign) {
      if (mouseX > 330 && mouseX < 370&& mouseY > 600 && mouseY < 640 ) {
        Game_Room = "First";
      }
    } else if (Game_Room == "Fifth" && !Map && !Task && !paper && !sign) {
      if (mouseX > 330 && mouseX < 370&& mouseY > 600 && mouseY < 640 ) {
        Game_Room = "First";
      }
    }

    //NUMPAD関連
    if (Game_Room == "Second") {
      NUMPAD();
    }

    //Binary_Task関連
    if (Game_Room == "Third" && Use_5 && mouseX > 110 && mouseX < 470 && mouseY > 220 && mouseY < 480) {
      Task = true;
      binary_Task = true;
    }
    if (Game_Room == "Third" && Task && binary_Task && mouseX > 80 && mouseX < 140 && mouseY > 370 && mouseY < 430) {
      Reject = false;
      binary_8192 = !binary_8192;
    }
    if (Game_Room == "Third" && Task && binary_Task && mouseX > 160 && mouseX < 220 && mouseY > 370 && mouseY < 430) {
      Reject = false;
      binary_4096 = !binary_4096;
    }
    if (Game_Room == "Third" && Task && binary_Task && mouseX > 240 && mouseX < 300 && mouseY > 370 && mouseY < 430) {
      Reject = false;
      binary_2048 = !binary_2048;
    }
    if (Game_Room == "Third" && Task && binary_Task && mouseX > 320 && mouseX < 380 && mouseY > 370 && mouseY < 430) {
      Reject = false;
      binary_1024 = !binary_1024;
    }
    if (Game_Room == "Third" && Task && binary_Task && mouseX > 400 && mouseX < 460 && mouseY > 370 && mouseY < 430) {
      Reject = false;
      binary_512 = !binary_512;
    }
    if (Game_Room == "Third" && Task && binary_Task && mouseX > 480 && mouseX < 540 && mouseY > 370 && mouseY < 430) {
      Reject = false;
      binary_256 = !binary_256;
    }
    if (Game_Room == "Third" && Task && binary_Task && mouseX > 560 && mouseX < 620 && mouseY > 370 && mouseY < 430) {
      Reject = false;
      binary_128 = !binary_128;
    }
    if (Game_Room == "Third" && Task && binary_Task && mouseX > 80 && mouseX < 140 && mouseY > 450 && mouseY < 510) {
      Reject = false;
      binary_64 = !binary_64;
    }
    if (Game_Room == "Third" && Task && binary_Task && mouseX > 160 && mouseX < 220 && mouseY > 450 && mouseY < 510) {
      Reject = false;
      binary_32 = !binary_32;
    }
    if (Game_Room == "Third" && Task && binary_Task && mouseX > 240 && mouseX < 300 && mouseY > 450 && mouseY < 510) {
      Reject = false;
      binary_16 = !binary_16;
    }
    if (Game_Room == "Third" && Task && binary_Task && mouseX > 320 && mouseX < 380 && mouseY > 450 && mouseY < 510) {
      Reject = false;
      binary_8 = !binary_8;
    }
    if (Game_Room == "Third" && Task && binary_Task && mouseX > 400 && mouseX < 460 && mouseY > 450 && mouseY < 510) {
      Reject = false;
      binary_4 = !binary_4;
    }
    if (Game_Room == "Third" && Task && binary_Task && mouseX > 480 && mouseX < 540 && mouseY > 450 && mouseY < 510) {
      Reject = false;
      binary_2 = !binary_2;
    }
    if (Game_Room == "Third" && Task && binary_Task && mouseX > 560 && mouseX < 620 && mouseY > 450 && mouseY < 510) {
      Reject = false;
      binary_1 = !binary_1;
    }
    if (Game_Room == "Third" && Task && binary_Task && mouseX > 80 && mouseX < 140 && mouseY > 530 && mouseY < 590) {
      binary_1 = false;
      binary_2 = false;
      binary_4 = false;
      binary_8 = false;
      binary_16 = false;
      binary_32 = false;
      binary_64 = false;
      binary_128 = false;
      binary_256 = false;
      binary_512 = false;
      binary_1024 = false;
      binary_2048 = false;
      binary_4096 = false;
      binary_8192 = false;
    }
    if (Game_Room == "Third" && Task && binary_Task && mouseX > 160 && mouseX < 220 && mouseY > 530 && mouseY < 590) {
      if (Bin_SUM == 15196) {
        Task1_Flag = true;
        Task = false;
        binary_Task = false;
      } else {
        Bin_SUM = 0;
        Reject = true;
      }
    }

    if (Game_Room == "Forth" && mouseX > 110 && mouseX < 470 && mouseY > 220 && mouseY < 480) {
      Task = true;
      Time_Task = true;
    }
    if (Game_Room == "Forth" && Task && Time_Task && Use_7 && Use_6 && mouseX > 140 && mouseX < 200 && mouseY > 540 && mouseY < 600) {
      Task_Time_2 = 0;
      Task_Time_1 = millis();
    } else if (Game_Room == "Forth" && Task && Time_Task && Use_7 && Use_6 && mouseX > 500 && mouseX < 560 && mouseY > 540 && mouseY < 600) {
      Task_Time_2 = millis();
    }


    //sign関連
    if (Game_Room == "Third" && !sign && !paper && !Map && !Task && mouseX > 500 && mouseX < 600 && mouseY > 275 && mouseY < 415 ) {
      sign_1 = true;
      sign = true;
    } else if (Game_Room == "Fifth" && !sign && !paper && !Map && !Task && mouseX > 500 && mouseX < 600 && mouseY > 275 && mouseY < 415 ) {
      sign_2 = true;
      sign = true;
    } else if (Game_Room == "Forth" && !sign && !paper && !Map && !Task && mouseX > 500 && mouseX < 600 && mouseY > 275 && mouseY < 415 ) {
      sign_3 = true;
      sign = true;
    } else if (Game_Room == "Fifth" && !sign && !paper && !Map && !Task && mouseX > 120 && mouseX < 210 && mouseY > 190 && mouseY < 290 ) {
      sign_2_1 = true;
      sign = true;
    } else if (Game_Room == "Fifth" && !sign && !paper && !Map && !Task && mouseX > 220 && mouseX < 310 && mouseY > 190 && mouseY < 290 ) {
      sign_2_2 = true;
      sign = true;
    } else if (Game_Room == "Fifth" && !sign && !paper && !Map && !Task && mouseX > 320 && mouseX < 410 && mouseY > 190 && mouseY < 290 ) {
      sign_2_3 = true;
      sign = true;
    } else if (Game_Room == "Fifth" && !sign && !paper && !Map && !Task && mouseX > 120 && mouseX < 210 && mouseY > 300 && mouseY < 400 ) {
      sign_2_4 = true;
      sign = true;
    } else if (Game_Room == "Fifth" && !sign && !paper && !Map && !Task && mouseX > 220 && mouseX < 310 && mouseY > 300 && mouseY < 400 ) {
      sign_2_5 = true;
      sign = true;
    } else if (Game_Room == "Fifth" && !sign && !paper && !Map && !Task && mouseX > 320 && mouseX < 410 && mouseY > 300 && mouseY < 400 ) {
      sign_2_6 = true;
      sign = true;
    } else if (Game_Room == "Fifth" && !sign && !paper && !Map && !Task && mouseX > 120 && mouseX < 210 && mouseY > 410 && mouseY < 510 ) {
      sign_2_7 = true;
      sign = true;
    } else if (Game_Room == "Fifth" && !sign && !paper && !Map && !Task && mouseX > 220 && mouseX < 310 && mouseY > 410 && mouseY < 510 ) {
      sign_2_8 = true;
      sign = true;
    } else if (Game_Room == "Fifth" && !sign && !paper && !Map && !Task && mouseX > 320 && mouseX < 410 && mouseY > 410 && mouseY < 510 ) {
      sign_2_9 = true;
      sign = true;
    }

    //key関連
    if (Game_Room == "Third" && key_5 && !Use_5 && mouseX > 150 && mouseX < 330 && mouseY > 170 && mouseY < 370 ) {
      Use_5 = true;
      key_se.play();
    } else if (Game_Room == "Second" && key_8 && !Use_8 && mouseX > 520 && mouseX < 580 && mouseY > 320 && mouseY < 380 ) {
      Use_8 = true;
      key_se.play();
    } else if (Game_Room == "Forth" && key_6 && !Use_6 && mouseX > 155 && mouseX < 195 && mouseY > 520 && mouseY < 560 ) {
      Use_6 = true;
      key_se.play();
    } else if (Game_Room == "Forth" && key_7 && !Use_7 && mouseX > 380 && mouseX < 420 && mouseY > 520 && mouseY < 560 ) {
      Use_7 = true;
      key_se.play();
    }
  }
}


void keyPressed() {
  if (debug) {
    if (key == 'd') {
      PL_dire = c%4;
      c ++;
    } else if (key == 'a') {
      if (scene == "Title") {
        scene = "Play";
      } else if (scene == "Play") {
        scene = "End";
        Timer_End = millis();
        Clear_Time = Timer_End - Timer_Start;
      } else if (scene == "End") {
        scene = "Title";
      }
    }
  }
  if (scene == "Title" && key == ' ' ) {
    Start = true;
    Timer_Start = millis();
    background(255, 255, 255);
  }
  if (scene == "Play") {
    if (!Task && !paper && !sign  && key == 'm' ) {
      Map = !Map;
    } else if (key == ' ') {
      Task_Time_1 = 0;
      Task_Time_2 = 0;
      Task = false;
      Map = false;
      item = false;
      paper = false;
      sign = false;

      paper_1 = false;
      paper_2 = false;
      paper_3 = false;
      paper_4 = false;
      sign_1 = false;
      sign_2 = false;
      sign_3 = false;
      sign_2_1 = false;
      sign_2_2 = false;
      sign_2_3 = false;
      sign_2_4 = false;
      sign_2_5 = false;
      sign_2_6 = false;
      sign_2_7 = false;
      sign_2_8 = false;
      sign_2_9 = false;
      key_5 = false;
      key_6 = false;
      key_7 = false;
      key_8 = false;

      binary_Task = false;
      Reject = false;

      Time_Task = false;
    }
  } else if (scene == "End" && key == ' ' && Finish) {
    Counter = 0;
    scene = "Title";
  }
}

//デバッグツール
void debug() {
  fill(0, 0, 0);
  stroke(1);
  line(350, 0, 350, 700);
  line(0, 350, 700, 350);
  line(0, 0, 700, 700);
  line(0, 700, 700, 0);
  textSize(20);
  text(scene+","+Game_Room+","+PL_dire+","+PL_dire_count+",("+mouseX+","+mouseY+"),"+Timer_Start+","+Timer_End+","+Clear_Time+","+millis()+","+NUMPAD+","+Counter, 20, 650);
  text(Task+","+Map+","+Task1_Flag+","+Task2_Flag+","+Num_Flag+","+Drop_key, 20, 680);
}

void scene() {
  //タイトル表示
  if (scene == "Title") {
    if (!Start) {
      //BGリセット
      background(255, 255, 255);
      //タイトル表示
      fill(0);
      textSize(60);
      text("十字の部屋からの脱出", 50, 100);
      textSize(40);
      text("Press the Space to start", 120, 560);
      textSize(40);
      text("M:マップ", 260, 240);
      text("クリック:調べる、取る", 160, 290);
      text("Space:戻る", 240, 340);

      textSize(25);
      text("アイテムバーのアイテムはアイテムをクリックしてから", 40, 420);
      text("使いたい場所をクリックすると使えます", 120, 450);

      //Flagリセット
      Game_Room = "First";
      PL_dire = 0;
      Counter = 0;
      key_y = 0;
      Task_Time_1 = 0;
      Task_Time_2 = 0;
      Timer_Start = 0;
      Timer_End = 0;
      Clear_Time = 0;
      Task = false;
      Task1_Flag = false;
      Task2_Flag = false;
      Num_Flag = false;
      Last_Door = false;
      End = false;
      Finish = false;
      Flash = false;
      Map = false;
      item = false;
      paper = false;
      sign = false;

      item_1 = false;
      item_2 = false;
      item_3 = false;
      item_4 = false;
      item_5 = false;
      item_6 = false;
      item_7 = false;
      item_8 = false;

      paper_1 = false;
      paper_2 = false;
      paper_3 = false;
      paper_4 = false;
      sign_1 = false;
      sign_2 = false;
      sign_3 = false;
      sign_2_1 = false;
      sign_2_2 = false;
      sign_2_3 = false;
      sign_2_4 = false;
      sign_2_5 = false;
      sign_2_6 = false;
      sign_2_7 = false;
      sign_2_8 = false;
      sign_2_9 = false;
      key_5 = false;
      key_6 = false;
      key_7 = false;
      key_8 = false;
      Use_5 =false;
      Use_6 =false;
      Use_7 =false;
      Use_8 =false;

      NUMPAD = "";
      Bin_SUM = 0;
      binary_Task = false;
      Drop_key = false;
      binary_1 = false;
      binary_2 = false;
      binary_4 = false;
      binary_8 = false;
      binary_16 = false;
      binary_32 = false;
      binary_64 = false;
      binary_128 = false;
      binary_256 = false;
      binary_512 = false;
      binary_1024 = false;
      binary_2048 = false;
      binary_4096 = false;
      binary_8192 = false;

      Time_Task = false;
      Throw_key = false;

      End_Text_1 = "";
      End_Text_2 = "";
      End_Text_3 = "";
      End_Text_4 = "";
      End_Text_5 = "";
      End_Text_6 = "";
    }
    Start();
  } else if (scene == "Play") {
    Play();
  } else if (scene == "End") {
    End();
  }
}

void Play() {
  //BGリセット
  background(255, 255, 255);
  //BGの描画
  if (Game_Room == "First") {
    textSize(40);
    if (PL_dire == 0) {
      //壁
      stroke(1);
      fill(210, 180, 140);
      rect(80, 120, 540, 460);
      quad(0, 0, 80, 120, 80, 580, 0, 700);
      quad(700, 0, 620, 120, 620, 580, 700, 700);
      //天井
      fill(245, 222, 179);
      quad(0, 0, 700, 0, 620, 120, 80, 120);
      quad(0, 700, 700, 700, 620, 580, 80, 580);
      //入り口
      fill(169, 169, 169);
      rect(220, 220, 260, 360);
      fill(128, 128, 128);
      rect(250, 250, 200, 300);
      fill(0, 0, 0);
      line(220, 220, 250, 250);
      line(220, 580, 250, 550);
      line(480, 580, 450, 550);
      line(480, 220, 450, 250);
      fill(255, 255, 255);
      //入り口前看板
      rect(325, 140, 50, 50);
      fill(0, 0, 0);
      text("α", 335, 180);
      //矢印
      fill(255, 0, 0);
      triangle(350, 600, 330, 640, 370, 640);
    } else if (PL_dire == 1) {
      //壁
      stroke(1);
      fill(210, 180, 140);
      rect(80, 120, 540, 460);
      quad(0, 0, 80, 120, 80, 580, 0, 700);
      quad(700, 0, 620, 120, 620, 580, 700, 700);
      //天井
      fill(245, 222, 179);
      quad(0, 0, 700, 0, 620, 120, 80, 120);
      quad(0, 700, 700, 700, 620, 580, 80, 580);
      //入り口
      fill(169, 169, 169);
      rect(220, 220, 260, 360);
      fill(128, 128, 128);
      rect(250, 250, 200, 300);
      fill(0, 0, 0);
      line(220, 220, 250, 250);
      line(220, 580, 250, 550);
      line(480, 580, 450, 550);
      line(480, 220, 450, 250);
      fill(255, 255, 255);
      //入り口前看板
      rect(325, 140, 50, 50);
      fill(0, 0, 0);
      text("β", 335, 180);
      //矢印
      fill(255, 0, 0);
      triangle(350, 600, 330, 640, 370, 640);
    } else if (PL_dire == 2) {
      //壁
      stroke(1);
      fill(210, 180, 140);
      rect(80, 120, 540, 460);
      quad(0, 0, 80, 120, 80, 580, 0, 700);
      quad(700, 0, 620, 120, 620, 580, 700, 700);
      //天井
      fill(245, 222, 179);
      quad(0, 0, 700, 0, 620, 120, 80, 120);
      quad(0, 700, 700, 700, 620, 580, 80, 580);
      //入り口
      fill(169, 169, 169);
      rect(220, 220, 260, 360);
      fill(128, 128, 128);
      rect(250, 250, 200, 300);
      fill(0, 0, 0);
      line(220, 220, 250, 250);
      line(220, 580, 250, 550);
      line(480, 580, 450, 550);
      line(480, 220, 450, 250);
      fill(255, 255, 255);
      //入り口前看板
      rect(325, 140, 50, 50);
      fill(0, 0, 0);
      text("γ", 335, 180);
      //矢印
      fill(255, 0, 0);
      triangle(350, 600, 330, 640, 370, 640);
    } else if (PL_dire == 3) {
      //壁
      stroke(1);
      fill(210, 180, 140);
      rect(80, 120, 540, 460);
      quad(0, 0, 80, 120, 80, 580, 0, 700);
      quad(700, 0, 620, 120, 620, 580, 700, 700);
      //天井
      fill(245, 222, 179);
      quad(0, 0, 700, 0, 620, 120, 80, 120);
      quad(0, 700, 700, 700, 620, 580, 80, 580);
      //入り口
      fill(169, 169, 169);
      rect(220, 220, 260, 360);
      fill(128, 128, 128);
      rect(250, 250, 200, 300);
      fill(0, 0, 0);
      line(220, 220, 250, 250);
      line(220, 580, 250, 550);
      line(480, 580, 450, 550);
      line(480, 220, 450, 250);
      fill(255, 255, 255);
      //入り口前看板
      rect(325, 140, 50, 50);
      fill(0, 0, 0);
      text("δ", 335, 180);
      //矢印
      fill(255, 0, 0);
      triangle(350, 600, 330, 640, 370, 640);
    }
    image(right_vec, 540, 600, right_vec.width/3, right_vec.height/5);
    image(left_vec, 60, 600, right_vec.width/3, right_vec.height/5);
  } else if (Game_Room == "Second") {
    //壁
    stroke(1);
    fill(210, 180, 140);
    rect(80, 120, 540, 460);
    quad(0, 0, 80, 120, 80, 580, 0, 700);
    quad(700, 0, 620, 120, 620, 580, 700, 700);
    //天井
    fill(245, 222, 179);
    quad(0, 0, 700, 0, 620, 120, 80, 120);
    quad(0, 700, 700, 700, 620, 580, 80, 580);
    //ドア
    fill(169, 169, 169);
    rect(220, 220, 260, 360);
    if (Last_Door) {
      fill(255, 255, 255);
      rect(270, 270, 160, 260);
      fill(255, 0, 0);
      triangle(350, 600, 330, 640, 370, 640);
      fill(0, 0, 0);
      line(220, 220, 270, 270);
      line(220, 580, 270, 530);
      line(480, 580, 430, 530);
      line(480, 220, 430, 270);
      fill(255, 0, 168);
      circle(550, 350, 60);
      fill(64, 64, 64);
      rect(530, 340, 40, 20);
    } else {
      fill(128, 128, 128);
      rect(250, 250, 200, 300);
      fill(255, 0, 0);
      triangle(350, 640, 330, 600, 370, 600);
      //鍵穴
      if (!Use_8) {
        fill(255, 0, 168);
        circle(550, 350, 60);
        fill(64, 64, 64);
        rect(540, 330, 20, 40);
      } else if (Use_8) {
        fill(255, 0, 168);
        circle(550, 350, 60);
        fill(64, 64, 64);
        rect(530, 340, 40, 20);
      }

      //金属扉のテンキー
      fill(192, 192, 192);
      rect(280, 260, 160, 260);
      fill(245, 245, 245);
      rect(290, 270, 40, 40);
      rect(340, 270, 40, 40);
      rect(390, 270, 40, 40);
      rect(290, 320, 40, 40);
      rect(340, 320, 40, 40);
      rect(390, 320, 40, 40);
      rect(290, 370, 40, 40);
      rect(340, 370, 40, 40);
      rect(390, 370, 40, 40);
      rect(340, 420, 40, 40);
      fill(255, 99, 71);
      rect(290, 420, 40, 40);
      fill(34, 139, 34);
      rect(390, 420, 40, 40);
      fill(255, 255, 255);
      rect(290, 470, 140, 40);
      fill(176, 196, 222);
      circle(265, 400, 25);
      fill(0, 0, 0);
      line(220, 220, 250, 250);
      line(220, 580, 250, 550);
      line(480, 580, 450, 550);
      line(480, 220, 450, 250);
      fill(0, 0, 0);
      textSize(40);
      text("1", 300, 305);
      text("2", 350, 305);
      text("3", 400, 305);
      text("4", 300, 355);
      text("5", 350, 355);
      text("6", 400, 355);
      text("7", 300, 405);
      text("8", 350, 405);
      text("9", 400, 405);
      text("D", 300, 455);
      text("0", 350, 455);
      text("C", 400, 455);
      textSize(30);
      if (NUMPAD == "" && Use_8) {
        text(""+NUM_5+NUM_4+NUM_3+NUM_2+NUM_1, 300, 505);
      } else {
        text(NUMPAD, 300, 505);
      }
    }
  } else if (Game_Room == "Third") {
    //壁
    stroke(1);
    fill(210, 180, 140);
    rect(80, 120, 540, 460);
    quad(0, 0, 80, 120, 80, 580, 0, 700);
    quad(700, 0, 620, 120, 620, 580, 700, 700);
    //鍵扉
    fill(169, 169, 169);
    rect(90, 200, 400, 300);
    if (!Use_5) {
      fill(128, 128, 128);
      rect(110, 220, 360, 260);
      fill(177, 166, 0);
      circle(160, 350, 60);
      fill(64, 64, 64);
      rect(150, 330, 20, 40);
    } else if (Use_5) {
      fill(211, 211, 211);
      rect(110, 220, 360, 260);
      fill(255, 255, 255);
      rect(200, 250, 200, 50);
      fill(192, 192, 192);
      rect(120, 350, 50, 50);
      rect(180, 350, 50, 50);
      rect(240, 350, 50, 50);
      rect(300, 350, 50, 50);
      rect(360, 350, 50, 50);
      rect(420, 350, 40, 50);
      fill(0, 0, 0);
      textSize(40);
      if (Task1_Flag) {
        text("Correct", 210, 290);
      } else {
        text(Bin_SUM, 210, 290);
      }
    }
    line(90, 200, 110, 220);
    line(90, 500, 110, 480);
    line(490, 500, 470, 480);
    line(490, 200, 470, 220);


    //天井
    fill(245, 222, 179);
    quad(0, 0, 700, 0, 620, 120, 80, 120);
    quad(0, 700, 700, 700, 620, 580, 80, 580);
    //矢印
    fill(255, 0, 0);
    triangle(350, 640, 330, 600, 370, 600);

    image(Paper, 500, 275, 100, 150);
  } else if (Game_Room == "Forth") {
    //壁
    stroke(1);
    fill(210, 180, 140);
    rect(80, 120, 540, 460);
    quad(0, 0, 80, 120, 80, 580, 0, 700);
    quad(700, 0, 620, 120, 620, 580, 700, 700);
    //天井
    fill(245, 222, 179);
    quad(0, 0, 700, 0, 620, 120, 80, 120);
    quad(0, 700, 700, 700, 620, 580, 80, 580);

    image(Paper, 500, 275, 100, 150);

    fill(169, 169, 169);
    rect(90, 200, 400, 300);
    fill(211, 211, 211);
    rect(155, 430, 40, 40);
    rect(380, 430, 40, 40);
    fill(30, 144, 255);
    rect(120, 230, 340, 160);
    fill(33, 0, 0);
    rect(140, 250, 300, 120);

    if (!Use_6) {
      fill(120, 255, 0);
      circle(175, 540, 40);
      fill(64, 64, 64);
      rect(170, 525, 10, 30);
    } else if (Use_6) {
      fill(120, 255, 0);
      circle(175, 540, 40);
      fill(64, 64, 64);
      rect(160, 535, 30, 10);
    }
    if (!Use_7) {
      fill(0, 255, 199);
      circle(400, 540, 40);
      fill(64, 64, 64);
      rect(395, 525, 10, 30);
    } else if (Use_7) {
      fill(0, 255, 199);
      circle(400, 540, 40);
      fill(64, 64, 64);
      rect(385, 535, 30, 10);
    }

    if (Use_6 && Use_7) {
      //8 7seg
      fill(255, 255, 255);
      rect(155, 255, 40, 10);
      rect(145, 265, 10, 40);
      rect(155, 305, 40, 10);
      rect(145, 315, 10, 40);
      rect(155, 355, 40, 10);
      rect(195, 265, 10, 40);
      rect(195, 315, 10, 40);

      rect(225, 255, 40, 10);
      rect(215, 265, 10, 40);
      rect(225, 305, 40, 10);
      rect(215, 315, 10, 40);
      rect(225, 355, 40, 10);
      rect(265, 265, 10, 40);
      rect(265, 315, 10, 40);

      rect(285, 265, 10, 40);
      rect(285, 315, 10, 40);

      rect(315, 255, 40, 10);
      rect(305, 265, 10, 40);
      rect(315, 305, 40, 10);
      rect(305, 315, 10, 40);
      rect(315, 355, 40, 10);
      rect(355, 265, 10, 40);
      rect(355, 315, 10, 40);

      rect(385, 255, 40, 10);
      rect(375, 265, 10, 40);
      rect(385, 305, 40, 10);
      rect(375, 315, 10, 40);
      rect(385, 355, 40, 10);
      rect(425, 265, 10, 40);
      rect(425, 315, 10, 40);
    }



    //矢印
    fill(255, 0, 0);
    triangle(350, 640, 330, 600, 370, 600);
  } else if (Game_Room == "Fifth") {
    //壁
    stroke(1);
    fill(210, 180, 140);
    rect(80, 120, 540, 460);
    quad(0, 0, 80, 120, 80, 580, 0, 700);
    quad(700, 0, 620, 120, 620, 580, 700, 700);
    //天井
    fill(245, 222, 179);
    quad(0, 0, 700, 0, 620, 120, 80, 120);
    quad(0, 700, 700, 700, 620, 580, 80, 580);

    image(Paper, 500, 275, 100, 150);

    image(Paper, 120, 190, 90, 100);
    image(Paper, 220, 190, 90, 100);
    image(Paper, 320, 190, 90, 100);
    image(Paper, 120, 300, 90, 100);
    image(Paper, 220, 300, 90, 100);
    image(Paper, 320, 300, 90, 100);
    image(Paper, 120, 410, 90, 100);
    image(Paper, 220, 410, 90, 100);
    image(Paper, 320, 410, 90, 100);

    //矢印
    fill(255, 0, 0);
    triangle(350, 640, 330, 600, 370, 600);
  }



  //BGの上に乗る物
  Map();
  paper();
  sign();
  Binary_Task();
  Time_Task();
  fill(0, 0, 0);
  textSize(30);
  if (!sign && !paper && !Task) {
    text("M:マップ", 30, 50);
  }
  if (!Map && sign || paper || Task) {
    text("Space:戻る", 30, 50);
  }
  if (!Map && !Task && !paper && !sign) {
    text("クリック:調べる、取る", 30, 90);
    text("Space:戻る", 30, 130);
    stroke(1);
    fill(230, 230, 230);
    rect(150, 645, 400, 50);
    line(200, 645, 200, 695);
    line(250, 645, 250, 695);
    line(300, 645, 300, 695);
    line(350, 645, 350, 695);
    line(400, 645, 400, 695);
    line(450, 645, 450, 695);
    line(500, 645, 500, 695);
    if (key_5 && !Use_5) {
      fill(255, 222, 173);
      rect(350, 645, 50, 50);
      fill(230, 230, 230);
    } else if (key_6 && !Use_6) {
      fill(255, 222, 173);
      rect(400, 645, 50, 50);
      fill(230, 230, 230);
    } else if (key_7 && !Use_7) {
      fill(255, 222, 173);
      rect(450, 645, 50, 50);
      fill(230, 230, 230);
    } else if (key_8 && !Use_8) {
      fill(255, 222, 173);
      rect(500, 645, 50, 50);
      fill(230, 230, 230);
    }

    item_bar();
  }
}

void item() {
  if (scene == "Play") {
    if (Game_Room == "First" && PL_dire == 0 && !item_1 && mouseX > 500 && mouseX < 500 + Paper.width/6 && mouseY > 550 && mouseY < 550 + Paper.height/8 ) {
      item_1 = true;
    } else if (Game_Room == "Second" && !item_2 && mouseX > 500 && mouseX < 500 + Paper.width/6 && mouseY > 550 && mouseY < 550 + Paper.height/8 ) {
      item_2 = true;
    } else if (Game_Room == "Fifth" && !item_3 && mouseX > 200 && mouseX < 200 + Paper.width/6 && mouseY > 550 && mouseY < 550 + Paper.height/8 ) {
      item_3 = true;
    } else if (Game_Room == "Third" && !item_4 && mouseX > 200 && mouseX < 200 + Paper.width/6 && mouseY > 550 && mouseY < 550 + Paper.height/8 ) {
      item_4 = true;
    } else if (Game_Room == "First" && PL_dire == 0 && item_1 && !item_5 && mouseX > 500 && mouseX < 500 + Paper.width/6 && mouseY > 550 && mouseY < 550 + Paper.height/8 ) {
      item_5 = true;
    } else if (Game_Room == "Fifth" && !item_6 && mouseX > 500 && mouseX < 500 + Paper.width/6 && mouseY > 550 && mouseY < 550 + Paper.height/8 ) {
      item_6 = true;
    } else if (Game_Room == "Third" && !item_7 && Drop_key && mouseX > 500 && mouseX < 500 + Paper.width/6 && mouseY > 550 && mouseY < 550 + Paper.height/8 ) {
      item_7 = true;
    } else if (Game_Room == "Forth" && !item_8 && Throw_key && mouseX > 500 && mouseX < 500 + Paper.width/6 && mouseY > 550 && mouseY < 550 + Paper.height/8 ) {
      item_8 = true;
    }
    if (item_1 && mouseX > 150 && mouseX < 200 && mouseY > 645 && mouseY < 695) {
      key_5 = false;
      key_6 = false;
      key_7 = false;
      key_8 = false;
      paper = true;
      paper_1 = true;
    } else if (item_2 && mouseX > 200 && mouseX < 250 && mouseY > 645 && mouseY < 695) {
      key_5 = false;
      key_6 = false;
      key_7 = false;
      key_8 = false;
      paper = true;
      paper_2 = true;
    } else if (item_3 && mouseX > 250 && mouseX < 300 && mouseY > 645 && mouseY < 695) {
      key_5 = false;
      key_6 = false;
      key_7 = false;
      key_8 = false;
      paper = true;
      paper_3 = true;
    } else if (item_4 && mouseX > 300 && mouseX < 350 && mouseY > 645 && mouseY < 695) {
      key_5 = false;
      key_6 = false;
      key_7 = false;
      key_8 = false;
      paper = true;
      paper_4 = true;
    } else if (item_1 && item_5 && mouseX > 350 && mouseX < 400 && mouseY > 645 && mouseY < 695) {
      key_5 = true;
      key_6 = false;
      key_7 = false;
      key_8 = false;
    } else if (item_6 && mouseX > 400 && mouseX < 450 && mouseY > 645 && mouseY < 695) {
      key_5 = false;
      key_6 = true;
      key_7 = false;
      key_8 = false;
    } else if (item_7 && mouseX > 450 && mouseX < 500 && mouseY > 645 && mouseY < 695) {
      key_5 = false;
      key_6 = false;
      key_7 = true;
      key_8 = false;
    } else if (item_8 && mouseX > 500 && mouseX < 550 && mouseY > 645 && mouseY < 695) {
      key_5 = false;
      key_6 = false;
      key_7 = false;
      key_8 = true;
    }
  }
}

void item_bar() {
  //紙の表示関連
  if (item_1) {
    image(Paper, 155, 650, Paper.width/7, Paper.height/12);
  } else if (Game_Room == "First" && PL_dire == 0 && !item_1) {
    image(Paper, 500, 550, Paper.width/6, Paper.height/8);
  }
  if (item_2) {
    image(Paper, 205, 650, Paper.width/7, Paper.height/12);
  } else if (Game_Room == "Second" && !item_2) {
    image(Paper, 500, 550, Paper.width/6, Paper.height/8);
  }
  if (item_3) {
    image(Paper, 255, 650, Paper.width/7, Paper.height/12);
  } else if (Game_Room == "Fifth" && !item_3) {
    image(Paper, 200, 550, Paper.width/6, Paper.height/8);
  }
  if (item_4) {
    image(Paper, 305, 650, Paper.width/7, Paper.height/12);
  } else if (Game_Room == "Third" && !item_4) {
    image(Paper, 200, 550, Paper.width/6, Paper.height/8);
  }

  //鍵の表示関連
  if (item_5 && !Use_5) {
    image(Yellow_key, 355, 650, Paper.width/7, Paper.height/12);
  } else if (Game_Room == "First" && PL_dire == 0 && item_1 && !item_5 && !Use_5) {
    image(Yellow_key, 500, 550, Paper.width/6, Paper.height/8);
  }
  if (item_6 && !Use_6) {
    image(Green_key, 405, 650, Paper.width/7, Paper.height/12);
  } else if (Game_Room == "Fifth" && !item_6 && !Use_6) {
    image(Green_key, 500, 550, Paper.width/6, Paper.height/8);
  }
  if (item_7 && !Use_7 && Drop_key) {
    image(Cyan_key, 455, 650, Paper.width/7, Paper.height/12);
  } else if (Game_Room == "Third" && !item_7 && !Use_7 && Drop_key) {
    image(Cyan_key, 500, 550, Paper.width/6, Paper.height/8);
  }
  if (item_8 && !Use_8 && Throw_key) {
    image(Pink_key, 505, 650, Paper.width/7, Paper.height/12);
  } else if (Game_Room == "Forth" && !item_8 && !Use_8 && Throw_key) {
    image(Pink_key, 500, 550, Paper.width/6, Paper.height/8);
  }
}

void paper() {
  if (paper && paper_1 && item_1) {
    fill(211, 211, 211);
    rect(30, 30, 640, 640);
    fill(255, 255, 255);
    rect(150, 50, 400, 600);
    fill(0, 0, 0);
    textSize(30);
    text("おはよう。良い目覚めかな？", 160, 80);
    text("寝ぼけた顔をしているな。", 160, 120);
    text("簡単な謎解きをしてほしい。", 160, 160);
    text("なに、解けたらその密室から", 160, 200);
    text("出してくれるのかって？", 160, 240);
    text("それは君次第だ。", 160, 280);
    text("ヒントは隠しておいた。", 160, 320);
    text("最近君に見過ごせない行動が", 160, 360);
    text("目立つようになったんでね。", 160, 400);
    text("「足りない頭を駆使して」", 160, 440);
    text("解決して出て来たまえ。", 160, 480);
    text("わたしは光で待っているよ。", 160, 520);
    text("John", 450, 640);
  } else if (paper && paper_2 && item_2) {
    fill(211, 211, 211);
    rect(30, 30, 640, 640);
    fill(255, 255, 255);
    rect(150, 50, 400, 600);
    fill(0, 0, 0);
    textSize(30);
    text("3-3", 160, 320);
  } else if (paper && paper_3 && item_3) {
    fill(211, 211, 211);
    rect(30, 30, 640, 640);
    fill(255, 255, 255);
    rect(150, 50, 400, 600);
    fill(0, 0, 0);
    textSize(30);
    text("答えは手元にあるであろう。", 160, 320);
  } else if (paper && paper_4 && item_4) {
    fill(211, 211, 211);
    rect(30, 30, 640, 640);
    fill(255, 255, 255);
    rect(150, 50, 400, 600);
    fill(0, 0, 0);
    textSize(30);
    text("あぁ、n^2は美しい。", 160, 320);
  }
}

void sign() {
  if (scene == "Play" && Game_Room == "Third") {
    if (sign && sign_1) {
      fill(211, 211, 211);
      rect(30, 30, 640, 640);
      fill(255, 255, 255);
      rect(150, 50, 400, 600);
      fill(0, 0, 0);
      textSize(30);
      text("多少頭が使えれば解けるよな", 160, 120);
      text("鍵を選択してから", 160, 420);
      text("クリックしたら開くぞ", 160, 460);
      text("鍵を忘れなずにな。", 160, 520);
    }
  }
  if (scene == "Play" && Game_Room == "Fifth" )
    if (sign && sign_2) {
      fill(211, 211, 211);
      rect(30, 30, 640, 640);
      fill(255, 255, 255);
      rect(150, 50, 400, 600);
      fill(0, 0, 0);
      textSize(30);
      text("9843", 250, 120);
      text("δならば、1-2", 160, 200);
      text("βは3-2", 160, 320);
      text("ヒントはいらないよな。", 160, 440);
      text("鍵を忘れなずにな。", 160, 520);
    } else if (sign && sign_2_1) {
      fill(211, 211, 211);
      rect(30, 30, 640, 640);
      fill(255, 255, 255);
      rect(150, 50, 400, 600);
      fill(0, 0, 0);
      textSize(30);
      text("くいりりら", 160, 320);
    } else if (sign && sign_2_2) {
      fill(211, 211, 211);
      rect(30, 30, 640, 640);
      fill(255, 255, 255);
      rect(150, 50, 400, 600);
      fill(0, 0, 0);
      textSize(30);
      text("わわけふう", 160, 320);
    } else if (sign && sign_2_3) {
      fill(211, 211, 211);
      rect(30, 30, 640, 640);
      fill(255, 255, 255);
      rect(150, 50, 400, 600);
      fill(0, 0, 0);
      textSize(30);
      text("もらすみにみき", 160, 320);
    } else if (sign && sign_2_4) {
      fill(211, 211, 211);
      rect(30, 30, 640, 640);
      fill(255, 255, 255);
      rect(150, 50, 400, 600);
      fill(0, 0, 0);
      textSize(30);
      text("よゆうあ", 160, 320);
    } else if (sign && sign_2_5) {
      fill(211, 211, 211);
      rect(30, 30, 640, 640);
      fill(255, 255, 255);
      rect(150, 50, 400, 600);
      fill(0, 0, 0);
      textSize(30);
      text("くらすとい", 160, 320);
    } else if (sign && sign_2_6) {
      fill(211, 211, 211);
      rect(30, 30, 640, 640);
      fill(255, 255, 255);
      rect(150, 50, 400, 600);
      fill(0, 0, 0);
      textSize(30);
      text("ぬえぬよお", 160, 320);
    } else if (sign && sign_2_7) {
      fill(211, 211, 211);
      rect(30, 30, 640, 640);
      fill(255, 255, 255);
      rect(150, 50, 400, 600);
      fill(0, 0, 0);
      textSize(30);
      text("みいきちのな", 160, 320);
    } else if (sign && sign_2_8) {
      fill(211, 211, 211);
      rect(30, 30, 640, 640);
      fill(255, 255, 255);
      rect(150, 50, 400, 600);
      fill(0, 0, 0);
      textSize(30);
      text("まちせちみ　", 160, 320);
    } else if (sign && sign_2_9) {
      fill(211, 211, 211);
      rect(30, 30, 640, 640);
      fill(255, 255, 255);
      rect(150, 50, 400, 600);
      fill(0, 0, 0);
      textSize(30);
      text("ぬゆよやぬ", 160, 320);
    }

  if (scene == "Play" && Game_Room == "Forth" )
    if (sign && sign_3) {
      fill(211, 211, 211);
      rect(30, 30, 640, 640);
      fill(255, 255, 255);
      rect(150, 50, 400, 600);
      fill(0, 0, 0);
      textSize(30);
      text("2-1", 160, 200);
      text("左のボタンで時を始め", 160, 320);
      text("右のボタンで時を止めよ", 160, 360);
      text("二つの鍵であかりは灯る", 160, 400);
      text("鍵を忘れなずにな。", 160, 520);
    }
}


void Map() {
  fill(255, 255, 255);
  int tri_x = 0;
  int tri_y = 0;
  int tri_x_L = 0;
  int tri_y_L = 0;
  if (Game_Room == "First") {
    tri_x = 610;
    tri_y = 90;
    tri_x_L = 280;
    tri_y_L = 280;
  } else if (Game_Room == "Second") {
    tri_x = 610;
    tri_y = 40;
    tri_x_L = 280;
    tri_y_L = 70;
  } else if (Game_Room == "Third") {
    tri_x = 660;
    tri_y = 90;
    tri_x_L = 490;
    tri_y_L = 280;
  } else if (Game_Room == "Forth") {
    tri_x = 610;
    tri_y = 140;
    tri_x_L = 280;
    tri_y_L = 490;
  } else if (Game_Room == "Fifth") {
    tri_x = 560;
    tri_y = 90;
    tri_x_L = 70;
    tri_y_L = 280;
  }
  if (!Map && !Task) {
    rect(550, 80, 40, 40);
    rect(600, 80, 40, 40);
    rect(650, 80, 40, 40);
    rect(600, 30, 40, 40);
    rect(600, 130, 40, 40);
    rect(590, 85, 10, 30);
    rect(640, 85, 10, 30);
    rect(605, 70, 30, 10);
    rect(605, 120, 30, 10);
    if (PL_dire == 0) {
      fill(255, 0, 0);
      triangle(tri_x+10, tri_y, tri_x, tri_y + 20, tri_x+20, tri_y + 20);
    } else if (PL_dire == 1) {
      fill(255, 0, 0);
      triangle(tri_x+20, tri_y+10, tri_x, tri_y, tri_x, tri_y+20);
    } else if (PL_dire == 3) {
      fill(255, 0, 0);
      triangle(tri_x, tri_y+10, tri_x+20, tri_y, tri_x+20, tri_y+20);
    } else if (PL_dire == 2) {
      fill(255, 0, 0);
      triangle(tri_x+10, tri_y+20, tri_x, tri_y, tri_x+20, tri_y);
    }
  } else if (Map && !Task) {
    fill(211, 211, 211);
    rect(30, 30, 640, 640);
    fill(255, 255, 255);
    rect(50, 260, 180, 180);
    rect(260, 260, 180, 180);
    rect(470, 260, 180, 180);
    rect(260, 50, 180, 180);
    rect(260, 470, 180, 180);
    rect(230, 280, 30, 140);
    rect(440, 280, 30, 140);
    rect(280, 230, 140, 30);
    rect(280, 440, 140, 30);
    //マップの三角を表示
    if (PL_dire == 0) {
      fill(255, 0, 0);
      triangle(tri_x_L+70, tri_y_L, tri_x_L, tri_y_L + 140, tri_x_L + 140, tri_y_L + 140);
    } else if (PL_dire == 1) {
      fill(255, 0, 0);
      triangle(tri_x_L + 140, tri_y_L + 70, tri_x_L, tri_y_L, tri_x_L, tri_y_L + 140);
    } else if (PL_dire == 2) {
      fill(255, 0, 0);
      triangle(tri_x_L + 70, tri_y_L + 140, tri_x_L, tri_y_L, tri_x_L + 140, tri_y_L);
    } else if (PL_dire == 3) {
      fill(255, 0, 0);
      triangle(tri_x_L, tri_y_L+70, tri_x_L + 140, tri_y_L, tri_x_L + 140, tri_y_L + 140);
    }
  }
}

void NUMPAD() {
  if (!Map && !Task && !paper && !sign && Use_8) {
    if (NUM_Conf || NUMPAD == "LOCKED" ) {
      NUM_Conf = false;
      NUMPAD = "";
      NUM_1 = 0;
      NUM_2 = 0;
      NUM_3 = 0;
      NUM_4 = 0;
      NUM_5 = 0;
      NUM_Count = 0;
    }
    if (!Num_Flag&&mouseX > 250 && mouseX < 280 && mouseY > 385 && mouseY < 415) {
      NUMPAD = "LOCKED";
    } else if (Num_Flag&&mouseX > 250 && mouseX < 280 && mouseY > 385 && mouseY < 415) {
      Last_Door = true;
    }
    if (!Last_Door) {
      if (mouseX > 290 && mouseX < 330 && mouseY > 270 && mouseY < 310) {
        NUM_5 = NUM_4;
        NUM_4 = NUM_3;
        NUM_3 = NUM_2;
        NUM_2 = NUM_1;
        NUM_1 = 1;
        NUM_Count ++;
      } else if (mouseX > 340 && mouseX < 380 && mouseY > 270 && mouseY < 310) {
        NUM_5 = NUM_4;
        NUM_4 = NUM_3;
        NUM_3 = NUM_2;
        NUM_2 = NUM_1;
        NUM_1 = 2;
        NUM_Count ++;
      } else if (mouseX > 390 && mouseX < 430 && mouseY > 270 && mouseY < 310) {
        NUM_5 = NUM_4;
        NUM_4 = NUM_3;
        NUM_3 = NUM_2;
        NUM_2 = NUM_1;
        NUM_1 = 3;
        NUM_Count ++;
      } else if (mouseX > 290 && mouseX < 330 && mouseY > 320 && mouseY < 360) {
        NUM_5 = NUM_4;
        NUM_4 = NUM_3;
        NUM_3 = NUM_2;
        NUM_2 = NUM_1;
        NUM_1 = 4;
        NUM_Count ++;
      } else if (mouseX > 340 && mouseX < 380 && mouseY > 320 && mouseY < 360) {
        NUM_5 = NUM_4;
        NUM_4 = NUM_3;
        NUM_3 = NUM_2;
        NUM_2 = NUM_1;
        NUM_1 = 5;
        NUM_Count ++;
      } else if (mouseX > 390 && mouseX < 430 && mouseY > 320 && mouseY < 360) {
        NUM_5 = NUM_4;
        NUM_4 = NUM_3;
        NUM_3 = NUM_2;
        NUM_2 = NUM_1;
        NUM_1 = 6;
        NUM_Count ++;
      } else if (mouseX > 290 && mouseX < 330 && mouseY > 370 && mouseY < 410) {
        NUM_5 = NUM_4;
        NUM_4 = NUM_3;
        NUM_3 = NUM_2;
        NUM_2 = NUM_1;
        NUM_1 = 7;
        NUM_Count ++;
      } else if (mouseX > 340 && mouseX < 380 && mouseY > 370 && mouseY < 410) {
        NUM_5 = NUM_4;
        NUM_4 = NUM_3;
        NUM_3 = NUM_2;
        NUM_2 = NUM_1;
        NUM_1 = 8;
        NUM_Count ++;
      } else if (mouseX > 390 && mouseX < 430 && mouseY > 370 && mouseY < 410) {
        NUM_5 = NUM_4;
        NUM_4 = NUM_3;
        NUM_3 = NUM_2;
        NUM_2 = NUM_1;
        NUM_1 = 9;
        NUM_Count ++;
      } else if (mouseX > 290 && mouseX < 330 && mouseY > 420 && mouseY < 460) {
        NUMPAD = "";
        NUM_1 = 0;
        NUM_2 = 0;
        NUM_3 = 0;
        NUM_4 = 0;
        NUM_5 = 0;
        NUM_Count = 0;
      } else if (mouseX > 340 && mouseX < 380 && mouseY > 420 && mouseY < 460) {
        NUM_5 = NUM_4;
        NUM_4 = NUM_3;
        NUM_3 = NUM_2;
        NUM_2 = NUM_1;
        NUM_1 = 0;
        NUM_Count ++;
      } else if (mouseX > 390 && mouseX < 480 && mouseY > 420 && mouseY < 460) {
        NUM_Conf = true;
        if (NUM_1 == 1 && NUM_2 == 7 && NUM_3 == 9 && NUM_4 == 8 && NUM_5 == 1) {
          NUMPAD = "OK!!";
          Num_Flag = true;
        } else {
          NUM_1 = 0;
          NUM_2 = 0;
          NUM_3 = 0;
          NUM_4 = 0;
          NUM_5 = 0;
          NUMPAD = "NG!!";
        }
      }
      if (NUM_Count > 5) {
        NUMPAD = "";
        NUM_1 = 0;
        NUM_2 = 0;
        NUM_3 = 0;
        NUM_4 = 0;
        NUM_5 = 0;
        NUM_Count = 0;
      }
    }
  }
}

void Binary_Task() {
  if (Game_Room == "Third" && Task && binary_Task) {
    Counter = 0;
    Bin_SUM = 0;
    fill(211, 211, 211);
    rect(30, 30, 640, 640);
    fill(192, 192, 192);
    rect(80, 370, 60, 60);
    rect(160, 370, 60, 60);
    rect(240, 370, 60, 60);
    rect(320, 370, 60, 60);
    rect(400, 370, 60, 60);
    rect(480, 370, 60, 60);
    rect(560, 370, 60, 60);
    rect(80, 450, 60, 60);
    rect(160, 450, 60, 60);
    rect(240, 450, 60, 60);
    rect(320, 450, 60, 60);
    rect(400, 450, 60, 60);
    rect(480, 450, 60, 60);
    rect(560, 450, 60, 60);
    fill(255, 99, 71);
    rect(80, 530, 60, 60);
    fill(34, 139, 34);
    rect(160, 530, 60, 60);
    fill(255, 255, 255);
    rect(100, 100, 500, 100);
    if (binary_8192) {
      fill(152, 251, 152);
      rect(80, 370, 60, 60);
      Bin_SUM += 8192;
    }
    if (binary_4096) {
      fill(152, 251, 152);
      rect(160, 370, 60, 60);
      Bin_SUM += 4096;
    }
    if (binary_2048) {
      fill(152, 251, 152);
      rect(240, 370, 60, 60);
      Bin_SUM += 2048;
    }
    if (binary_1024) {
      fill(152, 251, 152);
      rect(320, 370, 60, 60);
      Bin_SUM += 1024;
    }
    if (binary_512) {
      fill(152, 251, 152);
      rect(400, 370, 60, 60);
      Bin_SUM += 512;
    }
    if (binary_256) {
      fill(152, 251, 152);
      rect(480, 370, 60, 60);
      Bin_SUM += 256;
    }
    if (binary_128) {
      fill(152, 251, 152);
      rect(560, 370, 60, 60);
      Bin_SUM += 128;
    }
    if (binary_64) {
      fill(152, 251, 152);
      rect(80, 450, 60, 60);
      Bin_SUM += 64;
    }
    if (binary_32) {
      fill(152, 251, 152);
      rect(160, 450, 60, 60);
      Bin_SUM += 32;
    }
    if (binary_16) {
      fill(152, 251, 152);
      rect(240, 450, 60, 60);
      Bin_SUM += 16;
    }
    if (binary_8) {
      fill(152, 251, 152);
      rect(320, 450, 60, 60);
      Bin_SUM += 8;
    }
    if (binary_4) {
      fill(152, 251, 152);
      rect(400, 450, 60, 60);
      Bin_SUM += 4;
    }
    if (binary_2) {
      fill(152, 251, 152);
      rect(480, 450, 60, 60);
      Bin_SUM += 2;
    }
    if (binary_1) {
      fill(152, 251, 152);
      rect(560, 450, 60, 60);
      Bin_SUM += 1;
    }
    fill(0, 0, 0);
    textSize(50);
    if (Bin_SUM != 0 && !Reject) {
      text(Bin_SUM, 110, 170);
    } else if (Reject) {
      text("NG!", 110, 170);
      binary_1 = false;
      binary_2 = false;
      binary_4 = false;
      binary_8 = false;
      binary_16 = false;
      binary_32 = false;
      binary_64 = false;
      binary_128 = false;
      binary_256 = false;
      binary_512 = false;
      binary_1024 = false;
      binary_2048 = false;
      binary_4096 = false;
      binary_8192 = false;
    }
    textSize(40);
    text("1", 575, 500);
    text("2", 495, 500);
    text("4", 415, 500);
    text("8", 335, 500);
    text("16", 245, 500);
    text("32", 165, 500);
    text("64", 85, 500);
    text("C ", 165, 580);
    text("D", 85, 580);
    textSize(30);
    text("128", 565, 410);
    text("256", 485, 410);
    text("512", 405, 410);
    textSize(25);
    text("1024", 320, 410);
    text("2048", 240, 410);
    text("4096", 160, 410);
    text("8192", 80, 410);
  }
  if (Task1_Flag && !Drop_key && !item_7) {
    if (key_y <= 530) {
      Counter ++;
      key_y += Counter;
      image(Cyan_key, 500, key_y, Paper.width/6, Paper.height/8);
    } else {
      Drop_key = true;
    }
  }
}

void Time_Task() {
  if (Game_Room == "Forth" && Task && Time_Task ) {
    int min_10;
    int min_1;
    int sec_10;
    int sec_1;
    int mic_10;
    int mic_1;
    if (Task_Time_2 == 0 && Task_Time_1 != 0) {
      int temp_time = millis();
      min_10 = int((temp_time - Task_Time_1)/600000)%6;
      min_1 = int((temp_time - Task_Time_1)/60000)%10;
      sec_10 = int((temp_time - Task_Time_1)/10000)%6;
      sec_1 = int((temp_time - Task_Time_1)/1000)%10;
      mic_10 = int((temp_time - Task_Time_1)/100)%10;
      mic_1 = int((temp_time - Task_Time_1)/10)%10;
    } else {
      int temp_time = int(Task_Time_2);
      min_10 = int((temp_time - Task_Time_1)/600000)%6;
      min_1 = int((temp_time - Task_Time_1)/60000)%10;
      sec_10 = int((temp_time - Task_Time_1)/10000)%6;
      sec_1 = int((temp_time - Task_Time_1)/1000)%10;
      mic_10 = int((temp_time - Task_Time_1)/100)%10;
      mic_1 = int((temp_time - Task_Time_1)/10)%10;
    }
    Counter = 0;
    fill(169, 169, 169);
    rect(30, 30, 640, 640);
    fill(211, 211, 211);
    rect(140, 540, 60, 60);
    rect(500, 540, 60, 60);
    fill(30, 144, 255);
    rect(80, 100, 540, 320);
    fill(33, 0, 0);
    rect(120, 120, 460, 280);
    if (Use_7 && Use_6) {
      seg_7(130, 130, min_10, 1);
      seg_7(210, 130, min_1, 1);
      fill(255, 255, 255);
      rect(290, 150, 10, 40);
      rect(290, 200, 10, 40);
      seg_7(310, 130, sec_10, 1);
      seg_7(390, 130, sec_1, 1);
      fill(255, 255, 255);
      rect(470, 250, 10, 10);
      seg_7(490, 190, mic_10, 0.5);
      seg_7(530, 190, mic_1, 0.5);
      if (Task_Time_2 - Task_Time_1 > 24000 && Task_Time_2 - Task_Time_1 < 25000 && !Throw_key) {
        Task2_Flag = true;
        Task = false;
        Time_Task = false;
      }
    }
  }

  if (Task2_Flag && !Throw_key && !item_8) {
    if (key_y <= 460) {
      Counter ++;
      key_y += Counter;
      image(Pink_key, key_y, 550, Paper.width/6, Paper.height/8);
    } else {
      Throw_key = true;
    }
  }
}

void seg_7(int x, int y, int num, float size) {
  fill(255, 255, 255);
  if (num == 0) {
    rect(x+10*size, y, 50*size, 10*size);
    rect(x, y+10*size, 10*size, 50*size);
    rect(x, y+70*size, 10*size, 50*size);
    rect(x+10*size, y+120*size, 50*size, 10*size);
    rect(x+60*size, y+10*size, 10*size, 50*size);
    rect(x+60*size, y+70*size, 10*size, 50*size);
  } else if (num == 1) {
    rect(x+60*size, y+10*size, 10*size, 50*size);
    rect(x+60*size, y+70*size, 10*size, 50*size);
  } else if (num == 2) {
    rect(x+10*size, y, 50*size, 10*size);
    rect(x+10*size, y+60*size, 50*size, 10*size);
    rect(x, y+70*size, 10*size, 50*size);
    rect(x+10*size, y+120*size, 50*size, 10*size);
    rect(x+60*size, y+10*size, 10*size, 50*size);
  } else if (num == 3) {
    rect(x+10*size, y, 50*size, 10*size);
    rect(x+10*size, y+60*size, 50*size, 10*size);
    rect(x+10*size, y+120*size, 50*size, 10*size);
    rect(x+60*size, y+10*size, 10*size, 50*size);
    rect(x+60*size, y+70*size, 10*size, 50*size);
  } else if (num == 4) {
    rect(x, y+10*size, 10*size, 50*size);
    rect(x+10*size, y+60*size, 50*size, 10*size);
    rect(x+60*size, y+10*size, 10*size, 50*size);
    rect(x+60*size, y+70*size, 10*size, 50*size);
  } else if (num == 5) {
    rect(x+10*size, y, 50*size, 10*size);
    rect(x, y+10*size, 10*size, 50*size);
    rect(x+10*size, y+60*size, 50*size, 10*size);
    rect(x+10*size, y+120*size, 50*size, 10*size);
    rect(x+60*size, y+70*size, 10*size, 50*size);
  } else if (num == 6) {
    rect(x+10*size, y, 50*size, 10*size);
    rect(x, y+10*size, 10*size, 50*size);
    rect(x+10*size, y+60*size, 50*size, 10*size);
    rect(x, y+70*size, 10*size, 50*size);
    rect(x+10*size, y+120*size, 50*size, 10*size);
    rect(x+60*size, y+70*size, 10*size, 50*size);
  } else if (num == 7) {
    rect(x+10*size, y, 50*size, 10*size);
    rect(x+60*size, y+10*size, 10*size, 50*size);
    rect(x+60*size, y+70*size, 10*size, 50*size);
  } else if (num == 8) {
    rect(x+10*size, y, 50*size, 10*size);
    rect(x, y+10*size, 10*size, 50*size);
    rect(x+10*size, y+60*size, 50*size, 10*size);
    rect(x, y+70*size, 10*size, 50*size);
    rect(x+10*size, y+120*size, 50*size, 10*size);
    rect(x+60*size, y+10*size, 10*size, 50*size);
    rect(x+60*size, y+70*size, 10*size, 50*size);
  } else if (num == 9) {
    rect(x+10*size, y, 50*size, 10*size);
    rect(x, y+10*size, 10*size, 50*size);
    rect(x+10*size, y+60*size, 50*size, 10*size);
    rect(x+10*size, y+120*size, 50*size, 10*size);
    rect(x+60*size, y+10*size, 10*size, 50*size);
    rect(x+60*size, y+70*size, 10*size, 50*size);
  }
}

void Start() {
  if (Start && Counter <= 120) {
    Counter ++;
    noStroke();
    fill(0, 0, 0, 5);
    rect(0, 0, 700, 700);
  } else if (Start && Counter >= 120 && Counter <= 240) {
    Counter ++;
    noStroke();
    fill(255, 255, 255, 5);
    rect(0, 0, 700, 700);
  } else if (scene == "Title" && Start) {
    Start = false;
    Counter = 0;
    stroke(1);
    scene = "Play";
  }
}

void End() {
  if (Counter >= 120 || End) {
    if (Counter >= 120 && !End) {
      Counter = 0;
    }
    End = true;
    background(255, 255, 255);
    stroke(1);
    fill(0, 0, 0);
    textSize(40);
    text(End_Text_1, 50, 140);
    text(End_Text_2, 50, 180);
    text(End_Text_3, 50, 240);
    text(End_Text_4, 50, 280);
    text(End_Text_5, 50, 320);
    text(End_Text_6, 190, 400);
    if (!Finish) {
      if (Counter == 0) {
        End_Text_1 += "あ";
      } else if (Counter == 3) {
        End_Text_1 += "ぁ";
      } else if (Counter == 6) {
        End_Text_1 += "目";
      } else if (Counter == 9) {
        End_Text_1 += "の";
      } else if (Counter == 12) {
        End_Text_1 += "前";
      } else if (Counter == 15) {
        End_Text_1 += "が";
      } else if (Counter == 18) {
        End_Text_1 += "あ";
      } else if (Counter == 21) {
        End_Text_1 += "か";
      } else if (Counter == 24) {
        End_Text_1 += "る";
      } else if (Counter == 27) {
        End_Text_1 += "い";
      } else if (Counter == 30) {
        End_Text_1 += "、";
      } else if (Counter == 33) {
        End_Text_1 += "、";
      } else if (Counter == 36) {
        End_Text_2 += "そ";
      } else if (Counter == 39) {
        End_Text_2 += "と";
      } else if (Counter == 42) {
        End_Text_2 += "に";
      } else if (Counter == 45) {
        End_Text_2 += "出";
      } else if (Counter == 48) {
        End_Text_2 += "ら";
      } else if (Counter == 51) {
        End_Text_2 += "れ";
      } else if (Counter == 54) {
        End_Text_2 += "た";
      } else if (Counter == 57) {
        End_Text_2 += "の";
      } else if (Counter == 60) {
        End_Text_2 += "か";
      } else if (Counter == 63) {
        End_Text_2 += "？";
      } else if (Counter == 66) {
        End_Text_3 += "John:「";
      } else if (Counter == 69) {
        End_Text_3 += "お";
      } else if (Counter == 72) {
        End_Text_3 += "め";
      } else if (Counter == 75) {
        End_Text_3 += "で";
      } else if (Counter == 78) {
        End_Text_3 += "と";
      } else if (Counter == 81) {
        End_Text_3 += "う";
      } else if (Counter == 84) {
        End_Text_3 += "。";
      } else if (Counter == 87) {
        End_Text_3 += "よ";
      } else if (Counter == 90) {
        End_Text_3 += "く";
      } else if (Counter == 93) {
        End_Text_3 += "戻";
      } else if (Counter == 96) {
        End_Text_3 += "っ";
      } else if (Counter == 99) {
        End_Text_3 += "た";
      } else if (Counter == 102) {
        End_Text_3 += "。";
      } else if (Counter == 105) {
        End_Text_4 += "出";
      } else if (Counter == 108) {
        End_Text_4 += "て";
      } else if (Counter == 111) {
        End_Text_4 += "く";
      } else if (Counter == 114) {
        End_Text_4 += "る";
      } else if (Counter == 117) {
        End_Text_4 += "ま";
      } else if (Counter == 120) {
        End_Text_4 += "で";
      } else if (Counter == 123) {
        int day = int(Clear_Time/86400000);
        int hour = int(Clear_Time/3600000)%24;
        int min = int(Clear_Time/60000)%60;
        int sec = int(Clear_Time/1000)%60;
        if (day != 0) {
          End_Text_4 += day + "日" + hour + "時間" + min + "分" + sec + "秒";
        } else if (hour != 0) {
          End_Text_4 += hour + "時間" + min + "分" + sec + "秒";
        } else if (min != 0) {
          End_Text_4 += min + "分" + sec + "秒";
        } else {
          End_Text_4 += sec + "秒";
        }
      } else if (Counter == 126) {
        End_Text_4 += "だ。";
      } else if (Counter == 129) {
        End_Text_5 += "こ";
      } else if (Counter == 132) {
        End_Text_5 += "れ";
      } else if (Counter == 135) {
        End_Text_5 += "か";
      } else if (Counter == 138) {
        End_Text_5 += "ら";
      } else if (Counter == 141) {
        End_Text_5 += "も";
      } else if (Counter == 144) {
        End_Text_5 += "が";
      } else if (Counter == 147) {
        End_Text_5 += "ん";
      } else if (Counter == 150) {
        End_Text_5 += "ば";
      } else if (Counter == 153) {
        End_Text_5 += "り";
      } else if (Counter == 156) {
        End_Text_5 += "た";
      } else if (Counter == 159) {
        End_Text_5 += "ま";
      } else if (Counter == 162) {
        End_Text_5 += "え";
      } else if (Counter == 165) {
        End_Text_5 += "。";
      } else if (Counter == 168) {
        End_Text_5 += "」";
      } else if (Counter == 171) {
        End_Text_6 += "C";
      } else if (Counter == 174) {
        End_Text_6 += "o";
      } else if (Counter == 177) {
        End_Text_6 += "n";
      } else if (Counter == 180) {
        End_Text_6 += "g";
      } else if (Counter == 183) {
        End_Text_6 += "r";
      } else if (Counter == 186) {
        End_Text_6 += "a";
      } else if (Counter == 189) {
        End_Text_6 += "t";
      } else if (Counter == 192) {
        End_Text_6 += "u";
      } else if (Counter == 195) {
        End_Text_6 += "l";
      } else if (Counter == 198) {
        End_Text_6 += "a";
      } else if (Counter == 201) {
        End_Text_6 += "t";
      } else if (Counter == 204) {
        End_Text_6 += "i";
      } else if (Counter == 207) {
        End_Text_6 += "o";
      } else if (Counter == 210) {
        End_Text_6 += "s";
      } else if (Counter == 213) {
        End_Text_6 += "!";
      } else if (Counter == 216) {
        Finish = true;
        Flash = true;
        Counter = 0;
      }
    }
    Counter ++;
    if (Finish) {
      if ((Counter*4)% 256 == 0) {
        Flash = !Flash;
      }
      if (Flash) {
        fill(0, 0, 0, (Counter*4)%256);
      } else {
        fill(0, 0, 0, 256-(Counter*4)%256);
      }
      text("Press the Space to Title", 120, 500);
    }
  } else {
    Start = false;
    fill(255, 255, 255, 10);
    noStroke();
    rect(0, 0, 700, 700);
    Counter ++;
  }
}
