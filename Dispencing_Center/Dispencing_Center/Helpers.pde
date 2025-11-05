void clearContainerValues(Container c) {
  for (int i = 0; i<c.size(); i++) {
    if (c.get(i).getClass() == TextField.class ) {
      TextField tf = (TextField) container6.get (i);
      tf.value = "";
    } else if (c.get(i).getClass() == DropDownMenu.class ) {
      DropDownMenu ddm = (DropDownMenu) container6.get (i);
      ddm.value = "";
    }
  }
}
boolean emptyTextFieldError(Container c) {
  boolean emptyField = false;
  for (int i = 0; i<c.size(); i++) {
    if (c.get(i).getClass() == TextField.class ) {
      TextField tf = (TextField) container6.get (i);
      if (tf.value == "") {
        emptyField = true;
        tf.showErrorText("This Field is required");
      }
    }
  }
  return emptyField;
}
String textFieldValuesJoin(Container c) {
  String joinedValue="";
  for (int i = 0; i<c.size(); i++) {
    if (c.get(i).getClass() == TextField.class ) {
      TextField tf = (TextField) container6.get (i);
      joinedValue+= tf.label.substring(0,2)+":" + tf.value + ",";
    }
  }
  joinedValue=joinedValue.substring(0,joinedValue.length()-1);
  return joinedValue;
}

void fileSelected(File selection) {
  if (selection == null) {
    println("Window was closed or the user hit cancel.");
  } else {
    signature.value = selection.getAbsolutePath().replace("\\","/"); 
    signature.active = false;
    println("Selected file " + selection.getAbsolutePath());
  }
}
