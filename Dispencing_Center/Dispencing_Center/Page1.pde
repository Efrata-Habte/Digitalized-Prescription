TextField userName, loginPassword;
DropDownMenu phoneType;
Button loginBtn, registerBtn;
Fonts fonts;
PImage logo, cross, pill,signatureImage;
float tfs = 90; //textField separation 
void initPage1Elements () {
  fonts = new Fonts();
  pill=loadImage ("pill.png");
  cross=loadImage ("cross.png");
  logo =loadImage ("logo.png");
  userName = new TextField ("Prescriber Name", (width/2)-200, (height/3), 400, 60);
  loginPassword = new TextField("Password", (width/2)-200, (height/3)+tfs, 400, 60 );
  loginPassword.acceptPrintableChars();
  pharmacistDetail=loadTable (pharmacistDetailPath, "header");
  loginBtn = new Button();  

  container1 = new Container();

  if (pharmacistDetail.getRowCount()>=1) {
    loginBtn.setProperties("Log In", (width/2)-200, (height/3)+tfs*2, 400, 60);
    loginBtn.setFill( blue, 255, 255);
    loginBtn.setSize(28);

    registerBtn = new Button();
    registerBtn.setProperties("Register", (width/2)-200, (height/3)+tfs*3, 400, 60);
    registerBtn.setFill( #F9F8F8, #4A8CA4, #F9F8F8);
    registerBtn.setSize(28);
    registerBtn.mode = 1;
    container1.append (userName);
    container1.append(loginPassword);
    container1.append(loginBtn);
    container1.append(registerBtn);
  } else {
    registerBtn = new Button();
    registerBtn.setProperties("Register", (width/2)-100, (height/2), 200, 70);
    registerBtn.setFill( blue, 255, 255);
    registerBtn.setSize(28);
    container1.append(registerBtn);
  }
}

void page1UI () {
  image(logo, (width/2)-150, (height/7),300,100);
  image (pill, 400,530,250,250 );
}
void page1Logic() {
  if (loginBtn.clicked) {
    if (userName.value.equals("")) userName.showErrorText("This field is required");
    if (loginPassword.value.equals("")) loginPassword.showErrorText("This field is required");
    //give each doctor a unique id, no two rows can contain the same id
    //find the row that contains that unique id, check if that row contains the password the doctor used to login
    else {
      TableRow pharmacistLoggingIn = pharmacistDetail.findRow(userName.value, "Pharmacist");
      if (pharmacistLoggingIn != null) {
        if (pharmacistLoggingIn.getString("Password").equals(loginPassword.value)) {
          pharmacy.value= pharmacistLoggingIn.getString ("Pharmacy");
          pharmacist.value= pharmacistLoggingIn.getString ("Pharmacist");
          qualification.value=pharmacistLoggingIn.getString("Qualification");
          signatureImage = loadImage(pharmacistLoggingIn.getString("Signature"));
          page = 5;
        } else loginPassword.showErrorText("Wrong Password");
      } else  userName.showErrorText("User doesn't exist");
    }
  }

  if (registerBtn.clicked) {
    page=2;
  }
}
