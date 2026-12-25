class Presents{

  int boxcol, wrapcol;
  float x, y;
  float l = random(30, 70);
  float velX = random(1, 8);

  Presents(int boxcol_, int wrapcol_, float posX, float posY){
    this.boxcol = boxcol_;
    this.wrapcol = wrapcol_;
    this.x = posX;
    this.y = posY;
  }

  void move(){x += velX;}

  void slide() {
    if (x<0 || x+l>width){velX = -velX;}
  }

  void keyPressed(){
    if (key == ' '){velX = 0;}
  }

  void display(){
    pushStyle();
    float lidH = l*0.22;
    float ribbonW = max(3, l*0.12);

    stroke(0);
    strokeWeight(2.5);
    fill(boxcol);
    rect(x, y, l, l, 3);

    noStroke();
    fill(wrapcol);
    rect(x+l*0.5-ribbonW*0.5, y, ribbonW, l);
    rect(x, y+l*0.5-ribbonW*0.5, l, ribbonW);

    noFill();
    stroke(0);
    strokeWeight(2.5);
    rect(x, y, l, l, 3);

    fill(boxcol);
    rect(x-l*0.05, y-lidH*0.5, l*1.1, lidH, 2);

    noStroke();
    fill(wrapcol);
    rect(x+l*0.5-ribbonW*0.5, y-lidH*0.5+1, ribbonW, lidH-2);

    stroke(0);
    strokeWeight(1.8);
    fill(wrapcol);
    float bowY = y-lidH*0.5;
    ellipse(x+l*0.5-l*0.16, bowY-l*0.08, l*0.26, l*0.16);
    ellipse(x+l*0.5+l*0.16, bowY-l*0.08, l*0.26, l*0.16);
    circle(x+l*0.5, bowY-l*0.06, ribbonW*1.2);

    popStyle();
  }

  void run(){
    move();
    slide();
    keyPressed();
    display();
  }
}
