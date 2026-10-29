
Table phoneData;

int columns = 6;
int maxVisible = 30;

void setup() {
  size(650, 650);

  phoneData = loadTable("phone_usage.csv", "header");

  println("Displayed observations: " +
    min(maxVisible, phoneData.getRowCount()));


  textAlign(CENTER);
}

void draw() {
  background(15, 20, 30);

  // Project title
  fill(255);
  textSize(24);
  text("My Phone Usage Tracker", width / 2, 40);

  // Display information area
  fill(35, 45, 60);
  rect(110, 60, 430, 45, 8);

  fill(255);
  textSize(13);
  text("Hover over a circle to see its details",
    width / 2, 88);

  // Draw observations
  int total = min(maxVisible, phoneData.getRowCount());

  for (int i = 0; i < total; i++) {
    drawObservation(i);
  }

  // Colour legend at the bottom
  drawLegend();
}

void drawObservation(int i) {

  int minutes = phoneData.getInt(i, "Minutes");
  String app = phoneData.getString(i, "App");
  String purpose = phoneData.getString(i, "Purpose");
  String date = phoneData.getString(i, "Date");
  String time = phoneData.getString(i, "Time");

  int col = i % columns;
  int row = i / columns;

  int x = 55 + col * 108;
  int y = 170 + row * 70;

  // Keep circle sizes manageable
  float diameter = constrain(minutes * 0.4, 12, 38);

  noStroke();

  if (purpose.equals("Entertainment")) {
    fill(255, 184, 77);
  } else if (purpose.equals("Communication")) {
    fill(85, 181, 255);
  } else if (purpose.equals("Education")) {
    fill(34, 139, 85);
  } else {
    fill(180);
  }

  // Check whether mouse is over circle
  float distance = dist(mouseX, mouseY, x, y);
  boolean hovered = distance < diameter / 2;

  if (hovered) {
    stroke(255);
    strokeWeight(3);
  }

  ellipse(x, y, diameter, diameter);

  noStroke();

  // Show details when hovering
  if (hovered) {
    fill(35, 45, 60);
    rect(110, 60, 430, 45, 8);

    fill(255);
    textSize(13);


    text(app + " | " + minutes + " min | " +
      date + " | " + time + " | " + purpose,
      width / 2, 88);
  }
}

void drawLegend() {
  noStroke();
  textSize(13);

  fill(255, 184, 77);
  ellipse(70, 600, 13, 13);
  fill(255);
  text("Entertainment", 155, 605);

  fill(85, 181, 255);
  ellipse(295, 600, 13, 13);
  fill(255);
  text("Communication", 382, 605);

  fill(34, 139, 85);
  ellipse(510, 600, 13, 13);
  fill(255);
  text("Education", 575, 605);
}
