

int[] minutes = {
  36, 4, 6, 43, 88,
  40, 10, 53, 23, 42,
  7, 37, 12, 8, 48
};

int[] purpose = {
  1, 2, 2, 1, 1,
  1, 3, 3, 2, 1,
  3, 1, 2, 2, 1
};

String[] apps = {
  "TikTok", "WhatsApp", "Snapchat", "YouTube", "Netflix",
  "TikTok", "SEATS", "Moodle", "Snapchat", "Netflix",
  "SEATS", "TikTok", "WhatsApp", "Snapchat", "Netflix"
};


int columns = 5;

int columnSpacing = 130;
int rowSpacing = 140;



void setup() {
  size(650, 650);
  textAlign(CENTER);
  textSize(14);
}

void draw() {
  background(0);
  
  
  fill(255);
  textSize(24);
  text("My Phone Usage Tracker", width / 2, 40);
  
  
  noStroke();

  
noStroke();
textSize(14);


fill(255, 184, 77);
ellipse(75, 590, 15, 15);

fill(255);
text("Entertainment", 155, 595);


fill(85, 181, 255);
ellipse(290, 590, 15, 15);

fill(255);
text("Communication", 375, 595);


fill(34, 139, 85);
ellipse(505, 590, 15, 15);

fill(255);
text("Education", 570, 595);




  for (int i = 0; i < minutes.length; i++) {
    drawObservation(i);
  }
}


void drawObservation(int i) {

  
   int x = getX(i);
   int y = getY(i);


  
  if (purpose[i] == 1) {
    fill(255, 184, 77);
  } else if (purpose[i] == 2) {
    fill(85, 181, 255);
  } else if (purpose[i] == 3) {
  fill(34, 139, 85);
  }


  float distance = dist(mouseX, mouseY, x, y);
  
  if (distance < minutes [i] / 2.0) {
    stroke(255);
    strokeWeight(4);
    
    fill(255);
    text(apps[i] + ": " + minutes[i] + " min", width / 2, 85);
    
  } else {
    noStroke();
  }


  ellipse(x, y, minutes[i], minutes[i]);

  fill(255);
  text(apps[i], x, y + 70);
  text(minutes[i] + " min", x, y + 90);
}


int getX(int i) {
  int col = i % columns;
  return 65 + col * columnSpacing;
}

int getY(int i) {
  int row = i / columns;
  return 145 + row * rowSpacing;
}
