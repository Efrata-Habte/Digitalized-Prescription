import com.cage.zxing4p3.*;
ZXING4P zxing;

import processing.video.*;
Capture video;

void initQRdecode () {

  video = new Capture(this, 640, 480);
  video.start();

  zxing = new ZXING4P();
}

String getQRcode () {

  String decodedText = "";
  try {
    if (video.available()) video.read();
    decodedText = zxing.decodeImage(false, video);
    zxing = new ZXING4P();
  }
  catch (Exception e) {  
    println("Exception: "+e);
    decodedText = "";
  }

  return decodedText;
}
