class Star{
  int colStar;
  float x, y, r;
  float velX = random(1, 8);

  Star(float x_, float y_, float r_){
    this.colStar = color(255, 215, 0);
    this.x = x_;
    this.y = y_;
    this.r = r_;
  }

  void move(){x += velX;}

  void bounce(){
    if (x-r<0 || x+r>width){velX = -velX;}
  }

  void keyPressed(){
    if(key == ' '){velX = 0;}
  }

  void drawStarShape(float sx, float sy, float radius1, float radius2, int npoints){
    float angle = TWO_PI/npoints;
    float halfAngle = angle/2;
    float startAngle = -HALF_PI;

    beginShape();
    for(float a = startAngle; a<startAngle+TWO_PI; a+=angle){
      float vx = sx+cos(a)*radius2;
      float vy = sy+sin(a)*radius2;
      vertex(vx, vy);

      vx = sx+cos(a+halfAngle)*radius1;
      vy = sy+sin(a+halfAngle)*radius1;
      vertex(vx, vy);
    }
    endShape(CLOSE);
  }

  void display(){
    pushStyle();
    strokeWeight(2);
    stroke(140,95,0);
    fill(colStar);
    drawStarShape(x, y, r*0.5, r, 5);
    popStyle();
  }

  void run(){
    move();
    bounce();
    keyPressed();
    display();
  }
}
