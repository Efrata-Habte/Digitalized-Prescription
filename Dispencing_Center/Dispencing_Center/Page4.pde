void initPage4Elements () {
  container4 = new Container();
  container4.append(backBtn);
  container4.append(nextBtn);
} 

void page4UI () {
  textFont (fonts.roboto.bold);
  textSize (50);
  fill (#679BAE);
  textAlign(CENTER, CENTER);
  text ("Successful Registration", width/2, 300);
  image(cornerTop, width-220, 0, 220, 220);
  image(cornerBottom, 0, height-220, 220, 220);
}
void page4Logic() {
  if (nextBtn.clicked) {
    page=5;
  }
  if (backBtn.clicked) {
    page=1;
  }
}
