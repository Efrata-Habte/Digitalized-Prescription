TextField passwordInit, passwordFinal;
Button saveBtn;
void initPage4Elements () {
  passwordInit = new TextField ("Password", (width/2)-250, (height/4), 500, 78);
  passwordFinal = new TextField("Confirm Password", (width/2)-250, (height/4) + tfs, 500, 78 );
  saveBtn = new Button ();
  saveBtn.setProperties("Save", (width/2)+50, (height/4) + tfs*3, 200, 68);
  saveBtn.setFill( blue, 255, 255);
  saveBtn.setSize(28);

  container4 = new Container();
  container4.append (passwordInit);
  container4.append(passwordFinal);
  container4.append(backBtn);
  container4.append(saveBtn);
} 


void page4UI () {
  image(cornerTop, width-cornerBottom.width, 0);
  image(cornerBottom, 0, height-cornerBottom.height);
  image(logo, width-logo.width, height-logo.height);
}
void page4Logic() {
  if (page==4 && saveBtn.clicked) {
    if (passwordInit.value.equals("")) passwordFinal.showErrorText("This field is required");
    if (passwordFinal.value.equals("")) passwordFinal.showErrorText("This field is required");
    else {
      if (passwordInit.value.equals(passwordFinal.value)) {
        TableRow row= doctorDetails.addRow();
        row.setString("Health center", healthCenter.value.trim());
        row.setString("Phone No", phoneNumber.value.trim());
        row.setString("Address", address.value.trim());
        row.setString("Prescriber", prescriberName.value.trim());
        row.setString("Qualification", qualification.value.trim());
        row.setString("Password", passwordInit.value.trim());
        saveTable (doctorDetails, doctorDetailsPath);
        page=5;
      } else {
        passwordFinal.showErrorText("Password doesn't match");
      }
    }
  } else if (backBtn.clicked) {
    page=3;
  }
}
