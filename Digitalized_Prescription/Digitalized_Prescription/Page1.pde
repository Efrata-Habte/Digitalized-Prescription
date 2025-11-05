TextField userName, loginPassword;
DropDownMenu phoneType;
Button loginBtn, registerBtn;
PImage logo, cross, pill;
float tfs = 108; //textField separation 
void initPage1Elements () {
  pill=loadImage ("pill.png");
  cross=loadImage ("cross.png");
  logo =loadImage ("logo.png");
  userName = new TextField ("Prescriber Name", (width/2)-250, (height/3), 500, 78);
  loginPassword = new TextField("Password", (width/2)-250, (height/3)+tfs, 500, 78 );
  loginPassword.acceptPrintableChars();
  doctorDetails=loadTable (doctorDetailsPath, "header");
  loginBtn = new Button();  



  //String phoneTypes [] = {"Home", "Mobile", "Office", "Friend's"};
  // DropDownMenu of page 1
  // If width and height are not given, default values will be set
  //phoneType = new DropDownMenu ("Phone Type", phoneTypes, 800, 180);

  container1 = new Container();

  if (doctorDetails.getRowCount()>=1) {
    loginBtn.setProperties("Log In", (width/2)-250, (height/3)+tfs*2, 500, 78);
    loginBtn.setFill( blue, 255, 255);
    loginBtn.setSize(28);

    registerBtn = new Button();
    registerBtn.setProperties("Register", (width/2)-250, (height/3)+tfs*3, 500, 78);
    registerBtn.setFill( #F9F8F8, #4A8CA4, #F9F8F8);
    registerBtn.setSize(28);
    registerBtn.mode = 1;
    container1.append (userName);
    container1.append(loginPassword);
    container1.append(loginBtn);
    container1.append(registerBtn);
  } else {
    registerBtn = new Button();
    registerBtn.setProperties("Register", (width/2)-150, (height/2.5), 300, 78);
    registerBtn.setFill( blue, 255, 255);
    registerBtn.setSize(28);
    container1.append(registerBtn);
  }
}

void page1UI () {
  image(logo, (width/2)-170, (height/7));
  image (pill, 1076, 466);
}
void page1Logic() {
  if (loginBtn.clicked) {
    if (userName.value.equals("")) userName.showErrorText("This field is required");
    if (loginPassword.value.equals("")) loginPassword.showErrorText("This field is required");
    //give each doctor a unique id, no two rows can contain the same id
    //find the row that contains that unique id, check if that row contains the password the doctor used to login
    else {
      TableRow doctorLoggingIn = doctorDetails.findRow(userName.value, "Prescriber");
      if (doctorLoggingIn != null) {
        if (doctorLoggingIn.getString("Password").equals(loginPassword.value)) {
          healthCenter.value= doctorLoggingIn.getString ("Health center");
          phoneNumber.value= doctorLoggingIn.getString ("Phone No");
          address.value=doctorLoggingIn.getString("Address");
          qualification.value=doctorLoggingIn.getString ("Qualification");
          page = 6;
        } else loginPassword.showErrorText("Wrong Password");
      } else  userName.showErrorText("User doesn't exist");
    }
  }

  if (registerBtn.clicked) {
    page=2;
  }
}
