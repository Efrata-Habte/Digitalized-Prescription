Button backBtn3, editProfole;

void initPage8Elements() {
  backBtn3 = new Button ();
  backBtn3.setProperties("Back", (width/1.5), (height/2) + tfs, 200, tfh);
  backBtn3.setFill( blue, 255, 255);
  backBtn3.setSize(28);

  //editProfile=new  Button ();
  //editProfile.setProperties("Edit Profile", width/2, height/2, 200, tfh);
  //editProfile.setFill( #F9F8F8, blue, #F9F8F8);
  //editProfile.setSize(25);
  //editProfile.mode=2;

  container8 = new Container();
  container8.append(backBtn3);
  //container8.append(editProfile);
}

void page8UI() {
  image(cornerTop, width-cornerBottom.width, 0);
  image(cornerBottom, 0, height-cornerBottom.height);
  image(logo, width-logo.width, height-logo.height);

  fill (#4A8CA4);
  textFont (fonts.roboto.bold);
  textSize (97);
  text ("Settings", width/5, 100);
}

void page8Logic() {
  if (backBtn3.clicked) {
    page=prevPage;
  }
}
