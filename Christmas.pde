// ----------------------------------------------------------------------------------------------------------------------
import processing.sound.*;
SoundFile bgMusic;
boolean musicMuted = false;

//Class objects initialization
Tree t;
ArrayList<Presents> presents;
ArrayList<Balls> balls;
ArrayList<Star> stars;
ArrayList<Lights> lights;
ArrayList<Stocking> stockings;
Utils utils;
Cmds cmds;

// ----------------------------------------------------------------------------------------------------------------------

//Static Attributes
int floor_col = color(137,66,0);
int background_col = color(227,255,236);

// ----------------------------------------------------------------------------------------------------------------------

//Variables Setup
void setup(){
  bgMusic = new SoundFile(this, "music.mp3");
  bgMusic.amp(1);
  bgMusic.loop();
  
  size(1024, 512);
  background(background_col);

  utils = new Utils();
  cmds = new Cmds(utils);
  utils.decor();

  t = new Tree(color(196,95,0), color(0,196,80));
  presents = new ArrayList<Presents>();
  balls = new ArrayList<Balls>();
  stars = new ArrayList<Star>();
  lights = new ArrayList<Lights>();
  stockings = new ArrayList<Stocking>();
}

// ----------------------------------------------------------------------------------------------------------------------

//Draw of the scene
void draw(){
  background(background_col);
  stroke(0);
  strokeCap(SQUARE);
  fill(255);
  utils.decor();
  t.run();

  for(Presents present:presents){present.run();}
  for(Balls ball:balls){ball.run();}
  for(Star star:stars){star.run();}
  for(Lights light:lights){light.run();}
  for(Stocking stocking:stockings){stocking.run();}

  //UI & Overlays
  utils.drawVolumeButton();
  utils.drawCommandButton();
  if(utils.showCmdOverlay){utils.drawCommandOverlay();}
  if(cmds.showDevPanel){utils.drawDevPanel(cmds.cmdInput, cmds.lastFeedback);}
  if(utils.showWelcomeScreen){utils.drawWelcomeScreen();}
}

// ----------------------------------------------------------------------------------------------------------------------

//Delegates mousePressed & keyPressed to cmds
void mousePressed(){if(cmds != null){cmds.handleMousePressed();}}
void keyPressed(){if(cmds != null){cmds.handleKeyPressed();}}

// ----------------------------------------------------------------------------------------------------------------------
