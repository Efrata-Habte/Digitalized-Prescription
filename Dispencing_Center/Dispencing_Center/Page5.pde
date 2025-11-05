String prevQRcode="", qrCode, patientInfo;
String[]  patientInfoRow, medicineInfo, patientInfoBasic, patientProfile;
void initPage5Elements () {
  container5 = new Container();
} 

void page5UI () {
  imageMode(CENTER);
  image(video, width/2, height/2, 400, 400);
  //qrCode = "Pa:lisa,Ag:26 year,We:50.0,Di:Head ache,Ph:0911347982,sex:F,cn:2306,hc:Tedla,hcp:0114334434,doc:Tedla,qual:Doctor/St:500 mg,Do:-,Me:panadol,Du:7 days,Qu:1 tablet,Ot:PC (After meal),Ho:PO,fr:PRN/St:strength,Do:dosage,Me:naproxyn,Du:d,Qu:s,Ot:sd,Ho:PO,fr:BID";
  qrCode = getQRcode();
  if (!qrCode.isEmpty()) {
    patientProfile = new String[0];
    patientInfoRow = split(qrCode, '/');
    patientInfoBasic = split((patientInfoRow[0].replace(':', ',')), ',');
    medicineInfo = subset(patientInfoRow, 1, patientInfoRow.length-1);
    for (int i =0; i<medicineInfo.length; i++)println(medicineInfo[i]);
    for (int i =0; i<patientInfoBasic.length; i++)println(patientInfoBasic[i]);
    for (int i =0; i<=patientInfoBasic.length - 2; i+=2) {
      String info = patientInfoBasic[i+1];
      if (info==null) info="-"; 
      patientProfile = append(patientProfile, patientInfoBasic[i+1]);
    }
    for (int i=0; i< patientProfile.length; i++) {
      println(patientProfile[i]);
    } 
    printArray(patientProfile);
    println("====");
    //if (!qrCode.equals ("") && !prevQRcode.equals(qrCode)) {
    //  println ("here"+qrCode);
    //  String patientInfoRaw = qrCode.replace(',', ':');
    //  String[] patientInfoArr = split(patientInfoRaw, ':');
    //  patientInfo = new String[0];
    //  for (int i =0; i<=patientInfoArr.length - 2; i+=2) {
    //    patientInfo = append(patientInfo, patientInfoArr[i+1]);
    //  }
    //  for (int i=0; i< patientInfo.length; i++) {
    //    println(patientInfo[i]);
    //  } 
    //}
    page= 6;
  }
}
void page5Logic() {
}
