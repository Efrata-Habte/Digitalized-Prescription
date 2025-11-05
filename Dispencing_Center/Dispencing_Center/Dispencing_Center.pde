Container container1, container2, container3, container4, container5, container6, container7; // Container of UI Elements (TextFields, DropDownMenus & Buttons) for different pages
int page=1;

void setup() {
  size (600, 750);
  // Initialize the pages' UI elements
  initQRdecode ();
  initPage1Elements ();
  initPage2Elements ();
  initPage3Elements ();
  initPage4Elements ();
  initPage5Elements ();
  initPage6Elements ();
  initPage7Elements ();
}
void draw() {
  background (255);
  if (page==1) {
    container1.draw ();
    page1UI();
  } else if (page==2) {
    container2.draw ();
    page2UI();
  } else if (page==3) {
    container3.draw ();
    page3UI();
  } else if (page==4) {
    container4.draw ();
    page4UI();
  } else if (page==5) {
    container5.draw ();
    page5UI();
  } else if (page==6) {
    page6UI();
    container6.draw ();
  } else if (page==7) {
    container7.draw ();
    page7UI();
  }
}
void mousePressed () {
  if (page==1) {
    container1.mousePressed();
    page1Logic();
  } else if (page==2) {
    container2.mousePressed();
    page2Logic();
  } else if (page==3) {
    container3.mousePressed();
    page3Logic();
  } else if (page==4) {
    container3.mousePressed();
    page4Logic();
  } else if (page==5) {
    container5.mousePressed();
    page5Logic();
  } else if (page==6) {
    container6.mousePressed();
    page6Logic();
  } else if (page==7) {
    container7.mousePressed();
    page7Logic();
  }
}
void keyPressed () {
  //conditionally or it will listen to keyPressed event of page7 while being at page 1
  if (page==1) {
    container1.keyPressed();
    page1Logic();
  } else if (page==2) {
    container2.keyPressed();
    page2Logic();
  } else if (page==3) {
    container3.keyPressed();
    page3Logic();
  } else if (page==4) {
    container4.keyPressed();
    page4Logic();
  } 
  //else if (page==6) {
  //  container6.keyPressed();
  //  page6Logic();
  //} else if (page==7) {
  //  container7.keyPressed();
  //  page7Logic();
  //} else if (page==10) {
  //  container10.keyPressed();
  //  page10Logic();
  //}
}


void keyPressed (KeyEvent e) {
  keyPressed ();
  if (page==1) {
    container1.keyPressed(e);
    page1Logic();
  } else if (page==2) {
    container2.keyPressed(e);
    page2Logic();
  } else if (page==3) {
    container3.keyPressed(e);
    page3Logic();
  } else if (page==4) {
    container4.keyPressed(e);
    page4Logic();
  } else if (page==5) {
    container5.keyPressed(e);
    page5Logic();
  }
  //else if (page==7) {
  //  container7.keyPressed(e);
  //  page7Logic();
  //} else if (page==10) {
  //  container10.keyPressed(e);
  //  page10Logic();
  //}
}
