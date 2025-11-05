Button continueBtn;
Fonts fonts;

void initPage5Elements() {
  fonts = new Fonts();
  continueBtn = new Button();
  continueBtn.setProperties("Continue", (width/2)-150, (height/2)+tfs, 300, 78);
  continueBtn.setFill( blue, 255, 255);
  continueBtn.setSize(28);
  container5 = new Container();
  container5.append(continueBtn);
}

void page5UI() {
  image(cornerTop, width-cornerBottom.width, 0);
  image(cornerBottom, 0, height-cornerBottom.height);
  image(logo, width-logo.width, height-logo.height);

  fill (#4A8CA4);
  textFont (fonts.roboto.bold);
  textSize (97);
  text ("Successful Registration", width/2, 290);
}

void page5Logic() {
  if (continueBtn.clicked) {
    page=6;
  }
}
