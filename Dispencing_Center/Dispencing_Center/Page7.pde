Button saveBtn2, discardBtn;
float medSeparation=0;
Table prescriptionStore;
String[] medTemp;

void initPage7Elements() {

  discardBtn = new Button ();
  discardBtn.setProperties("Discard", width/2 -180, 620, 150, 50);
  discardBtn.setFill( blue, 255, 255);
  discardBtn.setSize(20);

  saveBtn2 = new Button ();
  saveBtn2.setProperties("Save", width/2 +30, 620, 150, 50);
  saveBtn2.setFill( blue, 255, 255);
  saveBtn2.setSize(20);

  prescriptionStore=loadTable (prescriptionStorePath, "header");

  container7 = new Container();
  container7.append(discardBtn);
  container7.append(saveBtn2);
}

void page7UI() {
  textFont (fonts.roboto.regular);
  fill (#4A8CA4);
  for (int i=0; i<medicineInfo.length; i++) {
    //println(medicineInfo[i]);
    String[] medTempRaw = split((medicineInfo[i].replace(':', ',')), ',');
    medTemp = new String[0];
    textSize (25);
    textAlign(LEFT, TOP);
    for (int j =0; j<=medTempRaw.length - 2; j+=2) {
      medTemp = append(medTemp, medTempRaw[j+1]);
    }
    //for (int k =0; k<medTemp.length; k++)println("here"+medTemp[k]);
    text (medTemp[2].toUpperCase(), 10, 20+ medSeparation);
    textSize (15);
    fill(0);
    text ("Strength           Dosage           Duration           Quantity           Frequency           How", 10, 70 + medSeparation);
    fill (#4A8CA4);
    text (medTemp[0], 10, 100 + medSeparation);
    text (medTemp[1], 120, 100 + medSeparation);
    text (medTemp[3], 220, 100 + medSeparation);
    text (medTemp[4], 315, 100 + medSeparation);
    text (medTemp[7], 415, 100 + medSeparation);
    text (medTemp[6], 515, 100 + medSeparation);
    fill (0);
    text("Other Information: ", 10, 130 + medSeparation);
    fill (#4A8CA4);
    text(medTemp[5], 140, 130 + medSeparation);
    stroke(0);
    strokeWeight(1);
    line(0, 160  + medSeparation, width, 160 + medSeparation);
    if (i==medicineInfo.length-1) {
      medSeparation =0;
    } else medSeparation +=150;
  }
}

void page7Logic() {
  if (discardBtn.clicked) {
    page=5;
  } else if (saveBtn2.clicked) {
    TableRow newRow = prescriptionStore.addRow();
    newRow.setString("patientName",patientProfile[0]);
    newRow.setString("diagnosis", patientProfile[3]);
    newRow.setString( "prescriber", patientProfile[9]);
    newRow.setString( "qualification", patientProfile[10]);
    newRow.setString("medicine", medTemp[2]);
    newRow.setString("strength", medTemp[0]);
    newRow.setString("dosage", medTemp[1]);
    newRow.setString("dispenser", pharmacist.value);
    
    saveTable(prescriptionStore, prescriptionStorePath);
    page = 5;
  }
}
