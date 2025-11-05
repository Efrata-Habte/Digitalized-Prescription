Container container1, container2, container3, container4, container5,
          container8,container6,container7; // Container of UI Elements (TextFields, DropDownMenus & Buttons) for different pages
int page=6;
void setup () {
  size (1366, 768);

  // Initialize the pages' UI elements
  initPage1Elements (); 
  initPage2Elements ();
  initPage3Elements ();
  initPage4Elements ();
  initPage5Elements ();
  initPage6Elements ();
  initPage7Elements ();
    initPage8Elements ();

}

void draw () {
  background (255);
  if (page==1) {
    container1.draw ();
    page1UI();
  } else if (page==2) {
    container2.draw();
    page2UI();
  } else if (page==3) {
    container3.draw();
    page3UI();
  } else if (page==4) {
    container4.draw();
    page4UI();
  } else if (page==5) {
    container5.draw();
    page5UI();
  } else if (page==6) {
    page6UI();
    container6.draw();
  } else if (page==7) {
    page7UI();
    container7.draw();
  } else if (page==8) {
    page8UI();
    container8.draw();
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
    container4.mousePressed();
    page4Logic();
  } else if (page==5) {
    container5.mousePressed();
    page5Logic();
  } else if (page==6) {
    container6.mousePressed();
    page6Logic();
  }else if (page==7) {
    container7.mousePressed();
    page7Logic();
  }else if (page==8) {
    container8.mousePressed();
    page8Logic();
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
  } else if (page==6) {
    container6.keyPressed();
    page6Logic();
  } else if (page==7) {
    container7.keyPressed();
    page7Logic();
  }
}

void keyPressed (KeyEvent e) {
  keyPressed ();
  if (page==1) {
    container1.keyPressed(e);
  } else if (page==2) {
    container2.keyPressed(e);
  } else if (page==3) {
    container3.keyPressed(e);
  } else if (page==4) {
    container4.keyPressed(e);
  } else if (page==6) {
    container6.keyPressed(e);
  }
}
