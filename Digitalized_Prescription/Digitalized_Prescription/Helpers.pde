PImage profileBackground;
PImage profile;
PShape moon;

void helpersInit() {
  profileBackground= loadImage("profileBackground.png");
  profile=loadImage ("prescriber.png");
  moon=loadShape("/data/icons/darkMode.svg");
}

void sideBar() {
  noTint();
  noStroke();
  fill(#F9F8F8);
  rect (0, 0, 293, 768);
  image(profileBackground, 0, 0);
  image (profile, 19, 36);
  fill(255);
  circle(240, 30, 33);

  moon.disableStyle();
  shapeMode(CENTER);
  fill(blue);
  shape(moon, 241, 30);

}
