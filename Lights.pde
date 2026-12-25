class Lights {
  int colLight;
  float x, y, roofY;
  float w, h;
  float angle;
  float speed;
  float vx;
  float vy;

  // 0 = roof, 1 = down on pillar, 2 = up on pillar
  int state = 0;
  float activePillarX = 0;
  float pillarBottomY;
  float pillarCooldown = 0;

  Lights(float x_, float y_){
    pushStyle();
    colorMode(HSB, 360, 100, 100);
    float hue = random(0, 360);
    
    this.colLight = color(hue, random(85, 100), 100);
    colorMode(RGB, 255);
    popStyle();

    this.x = x_;
    this.y = y_;
    this.roofY = y_;
    this.w = random(14, 20);
    this.h = random(8, 12);
    this.angle = random(-PI/4, PI/4);
    this.speed = random(2.2, 4.5);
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
    if(pillarCooldown>0){pillarCooldown -= 1;}

    if(state == 0){x += vx;

      if(x-w*0.5<0){
        x = w*0.5;
        vx = abs(vx);
      }else if(x+w*0.5>width){
        x = width-w*0.5;
        vx = -abs(vx);
      }

      if(pillarCooldown<=0){
        float[] centers = getPillarCenters();
        for(int i=0; i<centers.length; i++){
          if(abs(x-centers[i])<=speed*1.1){
            activePillarX = centers[i];
            x = activePillarX;
            state = 1;
            vy = speed;
            break;
          }
        }
      }
    } else if(state == 1){
      x = activePillarX;
      y += vy;
      if(y>=pillarBottomY){
        y = pillarBottomY;
        state = 2;
        vy = -speed;
      }
    }else if(state == 2){
      x = activePillarX;
      y += vy;
      if(y<=roofY){
        y = roofY;
        state = 0;
        vy = 0;
        pillarCooldown = 25; // allowa to not get stuck on same pillar
      }
    }
  }

  void keyPressed(){
    if(key == ' '){vx = 0; vy = 0;}
  }

  void randomizeColor(){
    pushStyle();
    colorMode(HSB, 360, 100, 100);
    float hue = random(0, 360);
    this.colLight = color(hue, random(85, 100), 100);
    colorMode(RGB, 255);
    popStyle();
  }
  
  void display(){
    pushStyle();
    pushMatrix();
    translate(x, y);
    rotate(angle);

    noStroke();
    fill(red(colLight), green(colLight), blue(colLight), 75);
    ellipse(0, 0, w*1.65, h*1.65);

    stroke(255, 250, 210);
    strokeWeight(1.2);
    fill(colLight);
    ellipse(0, 0, w, h);

    popMatrix();
    popStyle();
  }

  void run(){
    move();
    keyPressed();
    display();
  }
}
