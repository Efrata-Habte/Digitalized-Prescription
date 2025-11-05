TextField pharmacy, pharmacist, qualification;
Button backBtn, nextBtn;
PImage cornerTop, cornerBottom;

void initPage2Elements () {

  cornerTop=loadImage ("corner top.png");
  cornerBottom =loadImage ("corner bottom.png");
  pharmacy = new TextField ("Pharmacy Center", (width/2)-200, (height/4), 400, 60);
  pharmacy.acceptPrintableChars();
  pharmacist = new TextField("Pharmacist Name", (width/2)-200, (height/4) + tfs, 400, 60 );
  qualification = new TextField ("qualification", (width/2)-200, (height/4) + tfs*2, 400, 60);
  qualification.acceptPrintableChars();
  backBtn = new Button ();
  backBtn.setProperties("Back", (width/2)-200, (height/4) + tfs*3, 150, 60);
  backBtn.setFill( blue, 255, 255);
  backBtn.setSize(28);
  nextBtn = new Button ();
  nextBtn.setProperties("Next", (width/2)+50, (height/4) + tfs*3, 150, 60);
  nextBtn.setFill( blue, 255, 255);
  nextBtn.setSize(28);
  container2 = new Container();
  container2.append (pharmacy);
  container2.append(pharmacist);
  container2.append(qualification);
  container2.append(backBtn);
  container2.append(nextBtn);
} 


void page2UI () {
  image(cornerTop, width-220, 0,220,220);
  image(cornerBottom, 0, height-220, 220,220);
}
void page2Logic() {
  if (nextBtn.clicked) {
    if (pharmacy.value.equals("")) pharmacy.showErrorText("This field is required");
    if (pharmacist.value.equals("")) pharmacist.showErrorText("This field is required");
    if (qualification.value.equals("")) qualification.showErrorText("This field is required");
    else {
      page=3;
    }
  } else if (backBtn.clicked) {
    page=1;
  }
}
