class Cmds{
  Utils ui;

  //Dev Panel state
  boolean showDevPanel = false;
  String cmdInput = "";
  String lastFeedback = "Dev Panel. Type a command and execute (type help for command list):";
  Cmds(Utils ui_){this.ui = ui_;}

// ----------------------------------------------------------------------------------------------------------------------

  //ADD PRESENT -> generates a new Present
  void addPresent(){
    presents.add(new Presents(
      color(ui.GenCol(),ui.GenCol(),ui.GenCol()),
      color(ui.GenCol(),ui.GenCol(),ui.GenCol()),
      random(80, width-80),
      random(height*2/3+60, height-60)
    ));
  }

  //REMOVE LAST PRESENT -> removes the last present from the ArrayList
  void removeLastPresent(){
    if(presents.size()>0){presents.remove(presents.size()-1);}
  }

// ----------------------------------------------------------------------------------------------------------------------

  //ADD BALL -> generates a new Ball
  void addBall(){
    balls.add(new Balls(
      color(ui.GenCol(),ui.GenCol(),ui.GenCol()),
      color(ui.GenCol(),ui.GenCol(),ui.GenCol()),
      random(80, width-80),
      random(130, height*2/3+20),
      random(15, 40)
    ));
  }

  //REMOVE LAST BALL -> removes the last ball from the ArrayList
  void removeLastBall(){
    if(balls.size()>0){balls.remove(balls.size()-1);}
  }

// ----------------------------------------------------------------------------------------------------------------------

//ADD STAR -> generates a new Star at the tree top height
  void addStar(){
    float treeTopY = height*2.0/3.0-260;
    stars.add(new Star(
      random(80, width-80),
      treeTopY,
      random(15, 40)
    ));
  }

  //REMOVE LAST STAR -> removes the last star from the ArrayList
  void removeLastStar(){
    if(stars.size()>0){stars.remove(stars.size()-1);}
  }
  
// ----------------------------------------------------------------------------------------------------------------------

//ADD LIGHT -> generates a new Light inside the roof area
  void addLight(){
    lights.add(new Lights(
      random(80, width-80),
      random(8, 36)
    ));
  }

  //REMOVE LAST LIGHT -> removes the last light from the ArrayList
  void removeLastLight(){
    if(lights.size()>0){lights.remove(lights.size()-1);}
  }
  
// ----------------------------------------------------------------------------------------------------------------------

  //ADD STOCKING -> generates a new Stocking inside the roof area
  void addStocking(){
    stockings.add(new Stocking(
      random(80, width-80),
      random(8, 36)
    ));
  }

  //REMOVE LAST STOCKING -> removes the last stocking from the ArrayList
  void removeLastStocking(){
    if(stockings.size()>0){stockings.remove(stockings.size()-1);}
  }
    
// ----------------------------------------------------------------------------------------------------------------------

  //EXECUTE COMMAND -> to execute commands from dev panel
  void executeCommand(String rawCmd){
    String cmd = trim(rawCmd).toLowerCase();
  
    //Present
    if(cmd.equals("1")){
      addPresent();
      lastFeedback = "Added a Present.";

    //Ball
    }else if(cmd.equals("2")){
      addBall();
      lastFeedback = "Added a Ball.";
    
    //Star
    }else if(cmd.equals("3")){
      addStar();
      lastFeedback = "Added a Star.";
    
    //Light
    }else if(cmd.equals("4")){
      addLight();
      lastFeedback = "Added a Light.";
    
    //Stocking
    }else if(cmd.equals("5")){
      addStocking();
      lastFeedback = "Added a Ribbon.";
    
    //Present
    }else if(cmd.equals("z") || cmd.equals("Z")){
      if(presents.size()>0){
        removeLastPresent();
        lastFeedback = "Removed last Present.";
      }else{
        lastFeedback = "No Present to remove.";
      }
    
    //Ball
    }else if(cmd.equals("x") || cmd.equals("X")){
      if(balls.size()>0){
        removeLastBall();
        lastFeedback = "Removed last Ball.";
      }else{
        lastFeedback = "No Ball to remove.";
      }
     
    //Star
    }else if(cmd.equals("c") || cmd.equals("C")){
      if(stars.size()>0){
        removeLastStar();
        lastFeedback = "Removed last Star.";
      }else{
        lastFeedback = "No Star to remove.";
      }
    
    //Light
    }else if(cmd.equals("v") || cmd.equals("V")){
      if(lights.size()>0){
        removeLastLight();
        lastFeedback = "Removed last Light.";
      }else{
        lastFeedback = "No Light to remove.";
      }
    
    //Stocking
    }else if(cmd.equals("b") || cmd.equals("B")){
      if(stockings.size()>0){
        removeLastStocking();
        lastFeedback = "Removed last Ribbon.";
      }else{
        lastFeedback = "No Ribbon to remove.";
      }  
     
    //Reset
    }else if(cmd.equals("r") || cmd.equals("R")){
      setup();
      lastFeedback = "Game Restarted.";

    //Help
    }else if(cmd.equals("help")){
      lastFeedback = "Commands: 1(Present), 2(Ball), 3(Star), 4(Light), 5(Ribbon),\n" +
                      "Z(Remove Present), X(Remove Ball), C(Remove Star), V(Remove Light), B(Remove Ribbon), R(Reset)";
    
    //Invalid Command
    }else{
      lastFeedback = "Unknown Command: '" + rawCmd + "' (type 'help' for command list).";
    }
  }

// ----------------------------------------------------------------------------------------------------------------------

  //MOUSEPRESSED -> handles mouse clicks
  void handleMousePressed(){
    if(ui.showWelcomeScreen){
      if((mouseX>=ui.startBtnX) && (mouseX<=ui.startBtnX+ui.startBtnW) && (mouseY>=ui.startBtnY) && (mouseY<=ui.startBtnY+ui.startBtnH)){
        ui.showWelcomeScreen = false;
      }
      return;
    }
    
    if((mouseX>=ui.volBtnX) && (mouseX<=ui.volBtnX+ui.volBtnW) && (mouseY>=ui.volBtnY) && (mouseY<=ui.volBtnY+ui.volBtnH)){
      ui.musicMuted = !ui.musicMuted;
      if(bgMusic != null){
        bgMusic.amp(ui.musicMuted ? 0 : 1);
      }
      return;
    }

    if((mouseX>=ui.btnX) && (mouseX<=ui.btnX+ui.btnW) && (mouseY>=ui.btnY) && (mouseY<=ui.btnY+ui.btnH)){
      ui.showCmdOverlay = !ui.showCmdOverlay;
      return;
    }

    if(showDevPanel){
      float winW = 480;
      float winH = 220;
      float winX = (width-winW)/2;
      float winY = (height-winH)/2;
      float closeX = winX+winW-36;
      float closeY = winY+12;

      if((mouseX>=closeX) && (mouseX<=closeX+24) && (mouseY>=closeY) && (mouseY<=closeY+24)){
        showDevPanel = false;
      }
    }
  }

// ----------------------------------------------------------------------------------------------------------------------

  //KEYPRESSED -> handles keyboard input
  void handleKeyPressed(){
    if(key == CODED && keyCode == 123){ //F12
      showDevPanel = !showDevPanel;
      if(!showDevPanel){cmdInput = "";}
      return;
    }

    if(showDevPanel){
      if(key == ENTER || key == RETURN){
        executeCommand(cmdInput);
        cmdInput = "";
      }else if(key == BACKSPACE){
        if(cmdInput.length()>0){
          cmdInput = cmdInput.substring(0, cmdInput.length()-1);
        }
      }else if(key != CODED && key >= ' '){cmdInput += key;}
      return;
    }
    
    if(key == CODED && (keyCode == LEFT || keyCode == RIGHT)){
      for(Lights l : lights){l.randomizeColor();}
      return;
    }

    if(key == 'r' || key == 'R'){setup();}
    if(key == '1'){addPresent();}
    if(key == '2'){addBall();}
    if(key == '3'){addStar();}
    if(key == '4'){addLight();}
    if(key == '5'){addStocking();}
    if(key == 'z' || key == 'Z'){removeLastPresent();}
    if(key == 'x' || key == 'X'){removeLastBall();}
    if(key == 'c' || key == 'C'){removeLastStar();}
    if(key == 'v' || key == 'V'){removeLastLight();}
    if(key == 'b' || key == 'B'){removeLastStocking();}
  }
}

// ----------------------------------------------------------------------------------------------------------------------
