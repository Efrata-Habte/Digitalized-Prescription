class DrawLine {

  String value ="";
  String label ="";
  float x, y, l, textSize;
  int mode=0;


  Fonts fonts;
  DrawLine (String label, float s, float x, float y, float l) {
    this.label = label;
    this.x = x;
    this.y = y;
    this.l = l;
    textSize = s;
    fonts = new Fonts();
  }
    DrawLine (String label, float s, float x, float y) {
    this.label = label;
    this.x = x;
    this.y = y;
    textSize = s;
    fonts = new Fonts();
  }

  void draw(String value) {
    if (mode==0)
      textFont (fonts.roboto.regular);
    else if (mode==1)
      textFont(fonts.roboto.bold);

    textSize(textSize);
    textAlign (LEFT, TOP);
    fill (0);
    text(label, x, y);
    float X = x + textWidth(label)+10;
    float Y = y+textSize; 
    stroke(12);
    strokeWeight(1);
    line(X, Y, X + l, Y);

    // value 
    fill (0);
    textAlign (LEFT, BOTTOM);
    text (value, X + 7, Y - 2);
  }
  void draw() {
    if (mode==0)
      textFont (fonts.roboto.regular);
    else if (mode==1)
      textFont(fonts.roboto.bold);

    textSize(textSize);
    textAlign (LEFT, TOP);
    fill (0);
    text(label, x, y);
    float X = x + textWidth(label)+10;
    float Y = y+textSize; 
    stroke(12);
    strokeWeight(1);
    line(X, Y, X + l, Y);

    // value 
    fill (0);
    textAlign (LEFT, BOTTOM);
    text (value, X + 7, Y - 2);
  }
}
