TextField prescriberName, qualification, signature;

void initPage3Elements () {

  prescriberName = new TextField ("Prescriber Name", (width/2)-250, (height/4), 500, 78);
  qualification = new TextField("Qualification", (width/2)-250, (height/4) + tfs, 500, 78 );
  signature = new TextField ("Signature", (width/2)-250, (height/4) + tfs*2, 500, 78);
  container3 = new Container();
  container3.append (prescriberName);
  container3.append(qualification);
  container3.append(signature);
  container3.append(backBtn);
  container3.append(nextBtn);
} 


void page3UI () {
  image(cornerTop, width-cornerBottom.width, 0);
  image(cornerBottom, 0, height-cornerBottom.height);
  image(logo, width-logo.width, height-logo.height);
}
void page3Logic() {
  if (nextBtn.clicked) {
    if (prescriberName.value.equals("")) healthCenter.showErrorText("This field is required");
    if (qualification.value.equals("")) phoneNumber.showErrorText("This field is required");
    if (signature.value.equals("")) address.showErrorText("This field is required");
    else {
      page=4;
    }
  } else if (backBtn.clicked) {
    page=2;
  }
}
