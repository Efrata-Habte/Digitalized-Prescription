TextField healthCenter, phoneNumber, address;
Button backBtn, nextBtn;
PImage cornerTop, cornerBottom;

void initPage2Elements () {

  cornerTop=loadImage ("corner top.png");
  cornerBottom =loadImage ("corner bottom.png");
  healthCenter = new TextField ("Health Center", (width/2)-250, (height/4), 500, 78);
  healthCenter.acceptPrintableChars();
  phoneNumber = new TextField("Phone Number", (width/2)-250, (height/4) + tfs, 500, 78 );
  phoneNumber.acceptNumbersOnly(10);
  address = new TextField ("Address", (width/2)-250, (height/4) + tfs*2, 500, 78);
  address.acceptPrintableChars();
  backBtn = new Button ();
  backBtn.setProperties("Back", (width/2)-250, (height/4) + tfs*3, 200, 68);
  backBtn.setFill( blue, 255, 255);
  backBtn.setSize(28);
  nextBtn = new Button ();
  nextBtn.setProperties("Next", (width/2)+50, (height/4) + tfs*3, 200, 68);
  nextBtn.setFill( blue, 255, 255);
  nextBtn.setSize(28);
  container2 = new Container();
  container2.append (healthCenter);
  container2.append(phoneNumber);
  container2.append(address);
  container2.append(backBtn);
  container2.append(nextBtn);
} 


void page2UI () {
  image(cornerTop, width-cornerBottom.width, 0);
  image(cornerBottom, 0, height-cornerBottom.height);
  image(logo, width-logo.width, height-logo.height);
}
void page2Logic() {
  if (nextBtn.clicked) {
    if (healthCenter.value.equals("")) healthCenter.showErrorText("This field is required");
    if (phoneNumber.value.equals("")) phoneNumber.showErrorText("This field is required");
    if (address.value.equals("")) address.showErrorText("This field is required");
    else {
      page=3;
    }
  } else if (backBtn.clicked) {
    page=1;
  }
}
