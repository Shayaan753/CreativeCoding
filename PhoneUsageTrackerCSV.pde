
Table phoneData;
UsageEntry[] entries;

int columns = 6;
int maxVisible = 100;

String hoverInfo = "";
float closestHoverDistance = Float.MAX_VALUE;

float[] placedX = new float[100];
float[] placedY = new float[100];
float[] placedDiameter = new float[100];
int placedCount = 0;

void setup() {
  size(1000, 1000);

  phoneData = loadTable("phone_usage.csv", "header");

  // Create an object for every CSV observation
  entries = new UsageEntry[phoneData.getRowCount()];

  for (int i = 0; i < phoneData.getRowCount(); i++) {

    int minutes = phoneData.getInt(i, "Minutes");
    String app = phoneData.getString(i, "App");
    String purpose = phoneData.getString(i, "Purpose");
    String date = phoneData.getString(i, "Date");
    String time = phoneData.getString(i, "Time");

    entries[i] = new UsageEntry(
      minutes, app, purpose, date, time
      );
  }

  println("Displayed observations: " +
    min(maxVisible, phoneData.getRowCount()));


  textAlign(CENTER);
}

void draw() {
  background(15, 20, 30);

  hoverInfo = "";
  closestHoverDistance = Float.MAX_VALUE;

  // Project title
  fill(255);
  textSize(24);
  text("My Phone Usage Tracker", width / 2, 40);

  // Display information area
  fill(35, 45, 60);
  rect(285, 60, 430, 45, 8);

  fill(255);
  textSize(13);
  text("Hover over a circle to see its details",
    width / 2, 88);

  drawClockFace();

  // Draw observations
  int total = min(maxVisible, entries.length);

  placedCount = 0;

  for (int i = 0; i < total; i++) {
    drawObservation(i);
  }

  // Display hover information once
  fill(35, 45, 60);
  rect(285, 60, 430, 45, 8);

  fill(255);
  textSize(13);

  if (hoverInfo.equals("")) {
    text("Hover over a circle to see its details",
      width / 2, 88);
  } else {
    text(hoverInfo, width / 2, 88);
  }

  // Colour legend at the bottom
  drawLegend();
}

void drawObservation(int i) {

  // Get the observation object
  UsageEntry entry = entries[i];

  // Read information from the object
  int minutes = entry.minutes;
  String app = entry.app;
  String purpose = entry.purpose;
  String date = entry.date;
  String time = entry.time;

  // Read the observation's time
  String[] timeParts = time.split(":");

  int hour = int(timeParts[0]);
  int minute = int(timeParts[1]);

  // Convert the time into an angle
  float angle = TWO_PI * (hour + minute / 60.0) / 24 - HALF_PI;

  float centreX = width / 2;
  float centreY = 500;

  // Spread observations across four rings
  float radius = 110 + (i % 4) * 55;

  float x = centreX + cos(angle) * radius;
  float y = centreY + sin(angle) * radius;

  // Keep circle sizes manageable
  float diameter = entry.getDiameter();

  // Check for overlapping circles
  boolean overlapping = true;
  int attempts = 0;

  while (overlapping && attempts < 30) {

    overlapping = false;

    for (int j = 0; j < placedCount; j++) {

      float distanceBetween = dist(
        x, y, placedX[j], placedY[j]);

      float minimumDistance =
        (diameter + placedDiameter[j]) / 2 + 3;

      if (distanceBetween < minimumDistance) {
        overlapping = true;
      }
    }

    if (overlapping) {
      radius = min(radius + 5, 320);

      x = centreX + cos(angle) * radius;
      y = centreY + sin(angle) * radius;

      attempts++;
    }
  }

  // Remember this circle's final position
  placedX[placedCount] = x;
  placedY[placedCount] = y;
  placedDiameter[placedCount] = diameter;

  placedCount++;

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

  if (hovered && distance < closestHoverDistance) {
    closestHoverDistance = distance;

    hoverInfo = app + " | " + minutes + " min | " +
      date + " | " + time + " | " + purpose;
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
  ellipse(110, 950, 13, 13);
  fill(255);
  text("Entertainment", 205, 955);

  fill(85, 181, 255);
  ellipse(405, 950, 13, 13);
  fill(255);
  text("Communication", 510, 955);

  fill(34, 139, 85);
  ellipse(720, 950, 13, 13);
  fill(255);
  text("Education", 815, 955);
}

void drawClockFace() {

  float centreX = width / 2;
  float centreY = 500;
  float radius = 350;

  // Draw the outside of the clock
  noFill();
  stroke(100, 120, 145);
  strokeWeight(2);
  ellipse(centreX, centreY, radius * 2, radius * 2);

  // Draw 24 hour markers
  for (int i = 0; i < 24; i++) {

    float angle = TWO_PI * i / 24 - HALF_PI;

    float x1 = centreX + cos(angle) * (radius );
    float y1 = centreY + sin(angle) * (radius );

    float x2 = centreX + cos(angle) * (radius + 15);
    float y2 = centreY + sin(angle) * (radius + 15);

    stroke(180);
    line(x1, y1, x2, y2);

    float labelRadius = radius + 25;

    float labelX = centreX + cos(angle) * labelRadius;
    float labelY = centreY + sin(angle) * labelRadius;

    fill(255);
    noStroke();
    textSize(11);
    textAlign(CENTER, CENTER);
    text(nf(i, 2), labelX, labelY);

    // Draw the outside of the clock
    noFill();
    stroke(100, 120, 145);
    strokeWeight(2);
    ellipse(centreX, centreY, radius * 2, radius * 2);

    // Draw four subtle guide rings
    noFill();
    stroke(65, 75, 90);
    strokeWeight(1);

    for (int r = 110; r <= 275; r += 55) {
      ellipse(centreX, centreY, r * 2, r * 2);
    }
  }
}

class UsageEntry {

  int minutes;
  String app;
  String purpose;
  String date;
  String time;

  UsageEntry(int minutes, String app,
    String purpose, String date, String time) {

    this.minutes = minutes;
    this.app = app;
    this.purpose = purpose;
    this.date = date;
    this.time = time;
  }

  float getDiameter() {
    return constrain(minutes * 0.4, 12, 38);
  }
}
