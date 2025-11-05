TextField patientName, patientAge, patientWeight, patientPhoneNumber, diagnosis;
Button setting, about, nextBtn2;
DropDownMenu patientSex, region;
float tfh=70;
int prevPage = page;

void initPage6Elements() {

  helpersInit();
  tfs-=1;  
  patientName = new TextField("Patient Name", width/3.7, height/3.7, 500, tfh);
  patientAge = new TextField("Age", width/3.7, height/3.7 + tfs, 150, tfh);
  patientAge.acceptPrintableChars();
  patientWeight = new TextField("Weight", width/3.7 + 200, height/3.7 + tfs, 200, tfh);
  patientWeight.acceptPrintableChars();
  patientPhoneNumber = new TextField("Phone Number", width/3.7 + 450, height/3.7 + tfs, 300, tfh);
  patientPhoneNumber.acceptNumbersOnly(10);
  diagnosis = new TextField("Diagnosis", width/3.7, height/3.7+tfs*2, 500, tfh);
  String sexTypes [] = {"Male", "Female"};
  patientSex = new DropDownMenu ("Sex", sexTypes, width/3.7+ 550, height/3.7, 200, tfh);

  nextBtn2 = new Button ();
  nextBtn2.setProperties("Next", width/3.7+580, height/3.7+tfs*2, 170, tfh);
  nextBtn2.setFill( blue, 255, 255);
  nextBtn2.setSize(28);

  setting=new  Button ();
  setting.setProperties("  Settings", 50, 300, 200, 45);
  setting.setFill( #F9F8F8, blue, #F9F8F8);
  setting.setSize(25);
  setting.setIcon("/data/icons/settings.svg", LEFT);
  setting.mode=1;

  about=new  Button ();
  about.setProperties("  About", 50, 370, 200, 45);
  about.setFill( #F9F8F8, blue, #F9F8F8);
  about.setSize(25);
  about.setIcon("/data/icons/about.svg", LEFT);
  about.mode=1;

  container6 = new Container();
  container6.append(patientName);
  container6.append(patientSex);
  container6.append(patientAge);
  container6.append(patientWeight);
  container6.append(patientPhoneNumber);
  container6.append(diagnosis);
  container6.append(nextBtn2);
  container6.append(setting);
  container6.append(about);
}

void page6UI() {
  sideBar();
  image(logo, width-logo.width, height-logo.height);

  fill (#4A8CA4);
  textFont (fonts.roboto.medium);
  textSize (50);
  textAlign(CENTER, CENTER);
  text ("Personal Information", width/2, 50);

  fill (darkGray);
  textFont (fonts.roboto.regular);
  textAlign(LEFT, TOP);
  textSize(25);
  text (day()+"/"+month()+"/"+year(), width/3.7+600, 130);
  text ("Patient Id :", width/3.7, 130);
}
void page6Logic() {
  if (nextBtn2.clicked)   page++;
  else if (setting.clicked) {  
    page=prevPage;
    page=8;
  } else if (about.clicked)  page=9;
}
