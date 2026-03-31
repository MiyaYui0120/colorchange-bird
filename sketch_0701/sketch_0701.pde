import processing.video.*;
Movie video;
PImage previous;
PVector center = new PVector(0,0); //重心
PImage obake; //おばけを読み込む

void setup(){
  size(640,360); //動画ファイルと同じ画素数にする
  video = new Movie(this,"walk.mp4");
  video.loop();
  previous = createImage(640,360,RGB);
  obake = loadImage("obake.bmp"); // おばけを読み込む
}

void draw(){
  previous.copy(video,0,0,video.width, video.height,0,0,previous.width,height);
  
  if(video.available()){
    video.read();
  }
  
  loadPixels();
  subtraction();
  updatePixels();
  fill(255,0,0);
  strokeWeight(2.0);
  stroke(0);
  ellipse(center.x-50, center.y+50, 25 ,25); //重心の位置をずらして人間の後ろをついていくような位置にする
}

void subtraction(){
  
  PVector sum = new PVector(0,0);
  int count = 0;
  for (int y = 0; y < video.height; y++){
    for (int x = 0; x < video.width; x++){
      
      int loc = y * video.width + x;
      color currentColor = video.pixels[loc];
      float current = brightness(currentColor);
      
      color prevColor = previous.pixels[loc];
      float previous = brightness(prevColor);
      
      float d = abs(current - previous);
      //pixels[loc] = color(d); //色を元の色にする
      
      if (d > 100){
        sum.x += x;
        sum.y += y;
        count++;
      }
    }
  }
  if (count > 0){
    center = sum.div(count);
  }
}
