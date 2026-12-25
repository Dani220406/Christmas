class Balls{

  int colball, colwrap;
  float cx, cy, r;
  float velX = random(1, 8);

  Balls(int colball_, int colwrap_, float cx_, float cy_, float r_){
    this.colball = colball_;
    this.colwrap = colwrap_;
    this.cx = cx_;
    this.cy = cy_;
    this.r = r_;
  }

  void move(){cx += velX;}

  void slide(){
    if (cx-r*0.5<0 || cx+r*0.5>width){velX = -velX;}
  }

  void keyPressed(){
    if (key == ' '){velX = 0;}
  }

  void display(){
    pushStyle();
    float rad =r*0.5;

    noFill();
    stroke(90);
    strokeWeight(1.8);
    circle(cx, cy-rad-r*0.14, r*0.18);

    fill(190,195,205);
    stroke(0);
    strokeWeight(1.5);
    rectMode(CENTER);
    rect(cx, cy-rad-r*0.03, r*0.28, r*0.12, 2);

    strokeWeight(2);
    stroke(0);
    fill(colball);
    circle(cx, cy, r);

    strokeCap(ROUND);
    stroke(colwrap);
    strokeWeight(max(1.5, r*0.06));
    line(cx, cy-rad*0.7, cx, cy+rad*0.7);
    line(cx-rad*0.7, cy, cx+rad*0.7, cy);

    noFill();
    circle(cx, cy, r*0.62);

    noStroke();
    fill(255,255,255,110);
    ellipse(cx-rad*0.35, cy-rad*0.35, r*0.24, r*0.14);

    popStyle();
  }

  void run(){
    move();
    slide();
    keyPressed();
    display();
  }
}
