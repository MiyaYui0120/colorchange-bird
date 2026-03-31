PImage img;

void setup(){
  size(300,300);
  img = loadImage("bird.png");
  surface.setSize(img.width, img.height);
}

void draw(){
  image(img, 0, 0);
  
  if(keyPressed){
    saveFrame("img.png");
  }
}

void mousePressed(){
  reverse();
}

void reverse(){
  for (int y = 0; y < img.height; y++) {
    for (int x = img.width / 2; x < img.width; x++) { //読み込んだ画像の右半分を変化させる
      //float c = brightness(img.get(x,y));
      float r = red(img.get(x,y));
      float g = green(img.get(x,y));
      float b = blue(img.get(x,y));
      //c = 255 - c;
      r = 255 - r;//redの成分だけ
      //g = 255 - g;
      //b = 255 - b;
      //img.set(x,y,color(c));
      img.set(x,y,color(r,g,b));
    }
    
  }
  for (int y = 0; y < img.height; y++) {
    for (int x = 0; x < img.width / 2; x++) {//画像の左半分を変化させる
      float c = brightness(img.get(x,y));
      //float r = red(img.get(x,y));
      //float g = green(img.get(x,y));
      //float b = blue(img.get(x,y));
      c = 255 - c;//白黒反転
      //r = 255 - r;
      //g = 255 - g;
      //b = 255 - b;
      img.set(x,y,color(c));
      //img.set(x,y,color(r,g,b));
    }
    
  }
}
