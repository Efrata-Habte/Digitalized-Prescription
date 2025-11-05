DrawLine date, cardNo, Pname, age, sex, weight, Pphone ;
DrawLine diagnosis, drug, strength, dosage, frequency, duration, how, other, quantity;
DrawLine prescriber, qualificationLine, signatureLine, dispenser, qual, sign, day;
Button nextBtn2;
PImage pharmacistBackground, pharmacistSignature;

int fontSize =15, size = 20;


void initPage6Elements () {
  date = new DrawLine("Date", fontSize, 384, 130, 100);
  cardNo = new DrawLine("Card No", fontSize, 360, 165, 100);
  Pname = new DrawLine("Patient Name", fontSize, 70, 230, 200);
  age = new DrawLine("Age", fontSize, 70, 265, 85);
  sex = new DrawLine("Sex", fontSize, 230, 265, 85);
  weight = new DrawLine("Weight", fontSize, 380, 265, 85);
  Pphone = new DrawLine("Phone Number", fontSize, 70, 300, 200);
  diagnosis = new DrawLine("Diagnosis", size, 70, 335, 350);
  diagnosis.mode=1;


  drug = new DrawLine("Drug Name", size, 70, 340, 345);
  drug.mode=1;
  strength = new DrawLine("Strength", fontSize, 70, 385);
  dosage = new DrawLine("Dosage", fontSize, 170, 385);
  duration = new DrawLine("Duration", fontSize, 270, 385);
  frequency = new DrawLine("Frequency", fontSize, 370, 385);
  quantity = new DrawLine("Quantity", fontSize, 470, 385);
  how = new DrawLine("How To Use", fontSize, 570, 385);
  other = new DrawLine("Other Information", fontSize, 670, 385);

  prescriber = new DrawLine("Prescriber", fontSize, 70, 420, 135);
  qualificationLine = new DrawLine("Qualification", fontSize, 70, 455, 120);
  signatureLine = new DrawLine("Signature", fontSize, 70, 490, 140);
  dispenser = new DrawLine("Despenser", fontSize, 355, 420, 100);
  qual = new DrawLine("Qualification", fontSize, 355, 455, 90);
  sign = new DrawLine("Signature", fontSize, 355, 490, 110);
  //day = new DrawLine("Date", fontSize, 355, 475, 140);

  nextBtn2 = new Button ();
  nextBtn2.setProperties("Next", width/2 -75, 550, 150, 50);
  nextBtn2.setFill( blue, 255, 255);
  nextBtn2.setSize(20);
  pharmacistBackground=loadImage ("pharmacist.png");  



  container6 = new Container();
  container6.append(diagnosis);
  container6.append(date);
  container6.append(cardNo);
  container6.append(Pname);
  container6.append(age);
  container6.append(weight);
  container6.append(Pphone);
  container6.append(sex);
  container6.append(prescriber);
  container6.append(qualificationLine);
  container6.append(signatureLine);
  container6.append(dispenser);
  container6.append(qual);
  container6.append(sign);
  container6.append(nextBtn2);
} 

void page6UI () {
  image (pharmacistBackground, width/2, height/2);
  image (signatureImage, 480, 490,80,30);
  fill (#4A8CA4);
  textFont (fonts.roboto.bold);
  textSize (40);
  textAlign(CENTER, BOTTOM);
  text (patientProfile[7], width/2, 90);
  textSize (15);
  text (patientProfile[8], width/2, 110);

  //day.value = day () + "/" + month () + "/" + year ();
  date.value = day () + "/" + month () + "/" + year ();
  cardNo.value = (patientProfile[6]);
  Pname.value = (patientProfile[0]);
  age.value = (patientProfile[1]);
  sex.value = (patientProfile[5]);
  weight.value = (patientProfile[2]);
  Pphone.value = (patientProfile[4]);
  diagnosis.value = (patientProfile[3]);
  prescriber.value = (patientProfile[9]);
  qualificationLine.value = (patientProfile[10]);
  signatureLine.value = "";
  dispenser.value = (pharmacist.value);
  sign.value = "";
  //image(pharmacistSignature,355, 490);
  qual.value = (qualification.value);
}
void page6Logic() {
  if (nextBtn2.clicked) {
    page = 7;
  }
}
