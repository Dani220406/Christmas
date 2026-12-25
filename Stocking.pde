class Stocking{
  int colBow, colRibbon;
  float x, y, roofY;
  float size;
  float angle;
  float speed;
  float vx;
  float vy;

  int state = 0;
  float activePillarX = 0;
  float pillarBottomY;
  float pillarCooldown = 0;

  Stocking(float x_, float y_){
    int[] bowPalette ={
      color(210,25,35),
      color(230,175,20),
      color(20,145,70),
      color(185,30,95)
    };
    this.colBow = bowPalette[int(random(bowPalette.length))];
    this.colRibbon = color(255,215,60);

    this.x = x_;
    this.y = y_;
    this.roofY = y_;
    this.size = random(14, 20);
    this.angle = random(-PI/6, PI/6);
    this.speed = random(2.0, 4.0);
    this.vx = (random(1) < 0.5 ? -1 : 1)*speed;
    this.vy = 0;
    this.pillarBottomY = height*2/3+90;
  }

  float[] getPillarCenters(){
    float leftTreeX = width/3;
    float rightTreeX = 2*width/3;
    float winW = 104;
    float topBarH = 44;
    float leftWinX = leftTreeX-225;
    float rightWinX = rightTreeX+121;
    float pillarW = 36;

    float leftPillarCenter = (leftWinX-55)+pillarW/2;
    float centerPillarCenter = (leftTreeX+rightTreeX)/2;
    float rightPillarCenter = (rightWinX+winW+19)+pillarW/2;

    return new float[] {leftPillarCenter, centerPillarCenter, rightPillarCenter};
  }

  void move(){
    if (pillarCooldown>0){
      pillarCooldown -= 1;
    }

    if (state == 0){
      x += vx;

      if (x-size<0){
        x = size;
        vx = abs(vx);
      } else if (x+size>width){
        x = width-size;
        vx = -abs(vx);
      }

      if (pillarCooldown<=0){
        float[] centers = getPillarCenters();
        for (int i=0; i<centers.length; i++){
          if (abs(x-centers[i])<=speed*1.1){
            activePillarX = centers[i];
            x = activePillarX;
            state = 1;
            vy = speed;
            break;
          }
        }
      }
    } else if (state == 1){
      x = activePillarX;
      y += vy;
      if (y>=pillarBottomY){
        y = pillarBottomY;
        state = 2;
        vy = -speed;
      }
    } else if(state == 2){
      x = activePillarX;
      y += vy;
      if(y <= roofY){
        y = roofY;
        state = 0;
        vy = 0;
        pillarCooldown = 25;
      }
    }
  }

  void keyPressed(){
    if (key == ' '){vx = 0; vy = 0;}
  }

  void display(){
    pushStyle();
    pushMatrix();
    translate(x, y);
    rotate(angle);

    stroke(40, 15, 10);
    strokeWeight(1.5);

    fill(colRibbon);
    triangle(-size * 0.15, size * 0.1, -size * 0.75, size * 0.95, -size * 0.35, size * 0.95);
    triangle(size * 0.15, size * 0.1, size * 0.75, size * 0.95, size * 0.35, size * 0.95);

    fill(colBow);
    ellipse(-size * 0.55, 0, size * 0.95, size * 0.65);
    ellipse(size * 0.55, 0, size * 0.95, size * 0.65);

    fill(colRibbon);
    rectMode(CENTER);
    rect(0, 0, size * 0.38, size * 0.45, 2);

    popMatrix();
    popStyle();
  }

  void run() {
    move();
    keyPressed();
    display();
  }
}
