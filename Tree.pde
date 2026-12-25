class Tree{
  int trunk, leafs;

  Tree(int trunk_, int leafs_){
    this.trunk = trunk_;
    this.leafs = leafs_;
  }

  void drawSingleTree(float cx){
    strokeWeight(3);
    stroke(0);
    fill(trunk);
    rect(cx-20, height*2/3+140, 40, -120);

    fill(leafs);
    triangle(cx-140, height*2/3+20, cx+140, height*2/3+20, cx, height*2/3-120);
    triangle(cx-120,height*2/3-80, cx+120, height*2/3-80, cx, height*2/3-200);
    triangle(cx-100, height*2/3-170, cx+100, height*2/3-170, cx, height*2/3-260);

    fill(0);
    strokeWeight(1);
    stroke(150);
    rect(cx-40, height*2/3+120, 80, 30);
    rect(cx-50, height*2/3+140, 100, 20);
  }

  void display(){
    float tree1X = width/3.0-50;
    float tree2X = 2.0*width/3.0+50;

    drawSingleTree(tree1X);
    drawSingleTree(tree2X);
  }

  void run(){
    display();
  }
  
}
