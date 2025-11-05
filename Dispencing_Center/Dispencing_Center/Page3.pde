TextField passwordInit, passwordFinal, signature;
Button saveBtn;

void initPage3Elements () {

  passwordInit = new TextField ("password", (width/2)-200, (height/4), 400, 60);
  passwordFinal = new TextField("Confirm password", (width/2)-200, (height/4) + tfs, 400, 60 );
  signature = new TextField ("Signature", (width/2)-200, (height/4) + tfs*2, 400, 60);
  saveBtn = new Button ();
  saveBtn.setProperties("Save", (width/2)+50, (height/4) + tfs*3, 150, 60);
  saveBtn.setFill( blue, 255, 255);
  saveBtn.setSize(28);

  container3 = new Container();
  container3.append (passwordInit);
  container3.append(passwordFinal);
  container3.append(signature);
  container3.append(backBtn);
  container3.append(saveBtn);
} 

void page3UI () {
  image(cornerTop, width-220, 0, 220, 220);
  image(cornerBottom, 0, height-220, 220, 220);
}
void page3Logic() {
  if(signature.active){
    selectInput("Select the signature file", "fileSelected");  
}
  if (page==3 && saveBtn.clicked) {
    if (passwordInit.value.equals("")) passwordInit.showErrorText("This field is required");
    if (passwordFinal.value.equals(""))passwordFinal.showErrorText("This field is required");
    if (passwordInit.value.equals(passwordFinal.value)) {
      TableRow row= pharmacistDetail.addRow();
      row.setString("Pharmacy", pharmacy.value.trim());
      row.setString("Pharmacist", pharmacist.value.trim());
      row.setString("Qualification", qualification.value.trim());
      row.setString("Password", passwordInit.value.trim());
      row.setString("Signature", signature.value.trim());
      saveTable (pharmacistDetail, pharmacistDetailPath);
      page=4;
    } else {
      passwordFinal.showErrorText("Password doesn't match");
    }
  } else if (backBtn.clicked) {
    page=2;
  }
}
