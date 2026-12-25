class Utils{
  //Welcome Screen state & button bounds
  boolean showWelcomeScreen = true;
  float startBtnX, startBtnY, startBtnW = 180, startBtnH = 48;

  //Commands Button state & bounds
  boolean showCmdOverlay = false;
  float btnX, btnY, btnW = 100, btnH = 30;
  
  //Volume Button state & bounds
  boolean musicMuted = false;
  float volBtnX = 15, volBtnY = 15, volBtnW = 40, volBtnH = 30;

// ----------------------------------------------------------------------------------------------------------------------

  //DECOR -> draws the static decor on the scene
  void decor(){
    pushStyle();
    float leftTreeX = width/3;
    float rightTreeX = 2*width/3;
    float floorY = height*2/3+100;

    //Roof
    float topBarH = 44;
    fill(120,72,34);
    stroke(0);
    strokeWeight(2);
    rect(-2, 0, width+4, topBarH);

    //Roof Texture
    stroke(85,48,20,150);
    strokeWeight(1);
    for(int y=8; y<topBarH; y+=8){
      line(0, y, width, y);
    }
    for(int x=30; x<width; x+=90){
      line(x, 4, x + 45, 4);
      line(x+20, topBarH-6, x+65, topBarH-6);
    }

    //Windows
    float winW = 104;
    float winH = 120;
    float winY = topBarH+55;
    float leftWinX = leftTreeX-225;
    float rightWinX = rightTreeX+121;

    //Pillars
    float pillarW = 36;
    float pillarY = topBarH;
    float pillarH = floorY - pillarY;

    float centerPillarX = (leftTreeX + rightTreeX) / 2.0 - pillarW / 2.0;
    float leftPillarX = leftWinX - 55;
    float rightPillarX = rightWinX + winW + 19;

    drawPillar(leftPillarX, pillarY, pillarW, pillarH);
    drawPillar(centerPillarX, pillarY, pillarW, pillarH);
    drawPillar(rightPillarX, pillarY, pillarW, pillarH);
    drawWindow(leftWinX, winY, winW, winH);
    drawWindow(rightWinX, winY, winW, winH);

    //Floor
    strokeWeight(2);
    stroke(0);
    fill(floor_col);
    rect(-10, height*2/3+100, width+20, 100);
    strokeWeight(1);
    for (int i=1; i<=12; i++){
      line(80*i, height*2/3+100, 80*i, height);
    }

    popStyle();
  }

  void drawWindow(float x, float y, float w, float h){
    pushStyle();

    stroke(0);
    strokeWeight(2);
    fill(110,65,30);
    rect(x-6, y-6, w+12, h+12);

    fill(185,232,250);
    stroke(60);
    strokeWeight(1.5);
    rect(x, y, w, h);

    stroke(90,52,22);
    strokeWeight(3);
    line(x+w/2, y, x+w/2, y+h);
    line(x, y+h/2, x+w, y+h/2);

    stroke(0);
    strokeWeight(2);
    fill(130,78,36);
    rect(x-10, y+h+4, w+20, 10);

    popStyle();
  }
  
  void drawPillar(float px, float py, float pw, float ph){
    pushStyle();
    fill(145,86,38);
    stroke(0);
    strokeWeight(2);
    rect(px, py, pw, ph);

    //Pillar Texture
    stroke(95,52,20,140);
    strokeWeight(1);
    line(px+pw*0.3, py+4, px+pw*0.3, py+ph-4);
    line(px+pw*0.7, py+4, px+pw*0.7, py+ph-4);
    popStyle();
  }

// ----------------------------------------------------------------------------------------------------------------------

  //GENERATE COLOR -> returns a random int to use to select colors for objects
  int GenCol(){
    return int(random(20, 250));
  }

// ----------------------------------------------------------------------------------------------------------------------

  //DRAW WELCOME SCREEN -> puts the welcome overlay when game begins
  void drawWelcomeScreen(){
    pushStyle();
    fill(18,46,32,242);
    noStroke();
    rect(0, 0, width, height);

    fill(255);
    textAlign(CENTER, CENTER);
    textSize(34);
    text("Merry Christmas!", width/2, height/2-85);

    fill(215,245,225);
    textSize(18);
    text("Decorate the Christmas Tree with different colourful decorations.", width/2, height/2-25);

    //Start Button
    startBtnW = 180;
    startBtnH = 48;
    startBtnX = (width-startBtnW)/2;
    startBtnY = height/2+40;

    boolean hover = (mouseX>=startBtnX) && (mouseX<=startBtnX+startBtnW) && (mouseY>=startBtnY) && (mouseY<=startBtnY+startBtnH);

    fill(hover ? color(55,195,95) : color(35,165,75));
    stroke(255);
    strokeWeight(2);
    rect(startBtnX, startBtnY, startBtnW, startBtnH, 10);

    fill(255);
    textAlign(CENTER, CENTER);
    textSize(20);
    text("Start", startBtnX+startBtnW/2, startBtnY+startBtnH/2);
    popStyle();
  }

// ----------------------------------------------------------------------------------------------------------------------

//DRAW COMMAND BUTTON -> displays the command button for the player
  void drawCommandButton(){
    pushStyle();
    btnX = width-btnW-15;
    btnY = 15;

    boolean hover = (mouseX>=btnX) && (mouseX<=btnX+btnW) && (mouseY>=btnY) && (mouseY<=btnY+btnH);

    fill(hover ? color(210) : color(240));
    stroke(0);
    strokeWeight(1.5);
    rect(btnX, btnY, btnW, btnH, 6);

    fill(0);
    textAlign(CENTER, CENTER);
    textSize(13);
    text("Commands", btnX+btnW/2, btnY+btnH/2);
    popStyle();
  }

// ----------------------------------------------------------------------------------------------------------------------

  //DRAW COMMAND OVERLAY -> Shows the player the list of commands
  void drawCommandOverlay(){
    pushStyle();
    float panelW = 280;
    float panelH = 260;
    float panelX = width-panelW-15;
    float panelY = btnY+btnH+10;

    fill(255, 255, 255, 235);
    stroke(0);
    strokeWeight(1.5);
    rect(panelX, panelY, panelW, panelH, 8);

    fill(0);
    textAlign(LEFT, TOP);
    textSize(14);
    text("Available Commands:", panelX+14, panelY+12);

    textSize(13);
    String info =
      "1  -  Add a Present\n" +
      "2  -  Add a Ball\n" +
      "3  -  Add a Star\n" +
      "4  -  Add a Light\n" +
      "5  -  Add a Ribbon\n" +
      "\n" +
      "Z  -  Remove last Present\n" +
      "X  -  Remove last Ball\n" +
      "C  -  Remove last Star\n" +
      "V  -  Remove last Light\n" +
      "B  -  Remove last Ribbon\n" +
      "\n" +
      "R  -  Restart\n" +
      "Spacebar - Drop the Decorations";
    text(info, panelX+14, panelY+42);
    popStyle();
  }

// ----------------------------------------------------------------------------------------------------------------------

  //DRAW DEV PANEL -> to show the dev panel
  void drawDevPanel(String cmdInput, String lastFeedback){
    pushStyle();
    float winW = 480;
    float winH = 220;
    float winX = (width-winW)/2;
    float winY = (height-winH)/2;

    fill(30,32,36,240);
    stroke(255);
    strokeWeight(1.5);
    rect(winX, winY, winW, winH, 8);

    fill(255);
    textAlign(LEFT, TOP);
    textSize(15);
    text("Dev Panel", winX+16, winY+14);

    float closeX = winX+winW-36;
    float closeY = winY+12;
    fill(180,50,50);
    rect(closeX, closeY, 24, 24, 4);
    fill(255);
    textAlign(CENTER, CENTER);
    textSize(13);
    text("X", closeX+12, closeY+12);

    textAlign(LEFT, TOP);
    textSize(12);
    fill(200);
    text("Commands: 1 (Present), 2 (Ball), 3 (Star), 4 (Light), 5 (Ribbon), C (Remove Present),\n"+
         "          X (Remove Ball), E (Remove Star), F (Remove Light), G (Remove Ribbon), R (Reset)", winX+16, winY+46);

    //Parsing
    float boxX = winX+16;
    float boxY = winY+85;
    float boxW = winW-32;
    float boxH = 34;

    fill(15);
    stroke(120);
    rect(boxX, boxY, boxW, boxH, 4);

    fill(120,255,160);
    textAlign(LEFT, CENTER);
    textSize(14);
    String cursor = (frameCount/30%2 == 0) ? "_" : "";
    text("> "+cmdInput+cursor, boxX+10, boxY+boxH/2);

    // Feedback
    fill(230);
    textAlign(LEFT, TOP);
    textSize(12);
    text(lastFeedback, winX+16, winY+135, winW-32, 65);
    popStyle();
  }

// ----------------------------------------------------------------------------------------------------------------------

void drawVolumeButton(){
    pushStyle();
    volBtnX = 15;
    volBtnY = 15;

    boolean hover = (mouseX>=volBtnX) && (mouseX<=volBtnX+volBtnW) && (mouseY>=volBtnY) && (mouseY<=volBtnY+volBtnH);

    fill(hover ? color(210) : color(240));
    stroke(0);
    strokeWeight(1.5);
    rect(volBtnX, volBtnY, volBtnW, volBtnH, 6);

    float cx = volBtnX+13;
    float cy = volBtnY+volBtnH*0.5;

    fill(0);
    stroke(0);
    strokeWeight(1.2);

    rect(cx-5, cy-3, 4, 6);
    triangle(cx-1, cy-3, cx+5, cy-8, cx+5, cy+8);
    line(cx-1, cy-3, cx-1, cy+3);

    noFill();
    strokeCap(ROUND);
    if (!musicMuted){
      strokeWeight(1.6);
      arc(cx+6, cy, 8, 10, -PI/4, PI/4);
      arc(cx + 7, cy, 14, 16, -PI / 4, PI / 4);
    } else {
      stroke(190, 35, 35);
      strokeWeight(2);
      line(cx+9, cy-4, cx+15, cy+4);
      line(cx+15, cy-4, cx+9, cy+4);
    }

    popStyle();
  }
}
// ----------------------------------------------------------------------------------------------------------------------
