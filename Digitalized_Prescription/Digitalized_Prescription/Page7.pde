TextField drugName, strength, dosage, duration, quantity, otherInfo;
DropDownMenu frequency, howToUse;
Button previewBtn, backBtn2, addBtn;

void initPage7Elements() {

  helpersInit();
  drugName = new TextField("Drug Name", width/3.7, height/5.7, 500, tfh);
  strength = new TextField("Sterngth", width/3.7 + 280, height/5.7 + tfs, 220, tfh);
  dosage = new TextField("Dosage", width/3.7 + 560, height/5.7 + tfs, 220, tfh);
  duration = new TextField("Duration", width/3.7, height/5.7+tfs*2, 220, tfh);
  quantity = new TextField("Quantity", width/3.7+280, height/5.7+tfs*2, 220, tfh);
  otherInfo = new TextField("Other Information", width/3.7, height/5.7+tfs*3, 500, tfh);
  String frequencyType [] = {"QD", "BID", "TID", "QID", "QHS", "QAM", "QPM", "QOD"};//,"Q2H","Q3H","PRN","QH"
  frequency = new DropDownMenu ("frequency", frequencyType, width/3.7, height/5.7+tfs, 220, tfh);
  String howType [] = {"PO", "NPO", "SC or SQ", "IC", "IV", "OTC"};
  howToUse = new DropDownMenu("How to use", howType, width/3.7+560, height/5.7+tfs*2, 220, tfh);

  backBtn2 = new Button ();
  backBtn2.setProperties("Back", (width/3.7), (height/5.7) + tfs*4, 200, tfh);
  backBtn2.setFill( blue, 255, 255);
  backBtn2.setSize(28);

  previewBtn=new  Button ();
  previewBtn.setProperties("Preview", width/3.7+280, height/5.7+tfs*4, 220, tfh);
  previewBtn.setFill( blue, 255, 255);
  previewBtn.setSize(28);

  addBtn=new  Button ();
  addBtn.setProperties("Add", width/3.7+560, height/5.7+tfs*3, 220, tfh);
  addBtn.setFill( #4A8CA4, 255, 255);
  addBtn.setSize(28);

  container7 = new Container();
  container7.append(drugName);
  container7.append(frequency);
  container7.append(strength);
  container7.append(dosage);
  container7.append(duration);
  container7.append(quantity);
  container7.append(otherInfo);
  container7.append(howToUse);
  container7.append(previewBtn);
  container7.append(setting);
  container7.append(about);
  container7.append(backBtn2);
  container7.append(addBtn);
}

void page7UI() {
  prevPage=page;
  sideBar();
  image(logo, width-logo.width, height-logo.height);

  fill (#4A8CA4);
  textFont (fonts.roboto.medium);
  textSize (50);
  textAlign(CENTER, CENTER);
  text ("Prescription Form", width/2, 50);
}
void page7Logic() {
  if (previewBtn.clicked)   page++;
  else if (backBtn2.clicked)  page--;
  else if (setting.clicked) {
    page=prevPage; 
    page=8;
  } else if (about.clicked)  page=9;
}
