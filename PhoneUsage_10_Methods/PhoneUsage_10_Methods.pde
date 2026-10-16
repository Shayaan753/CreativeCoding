
int[] minutes = {36, 4, 6, 43, 88};
int[] purpose = {1, 2, 2, 1, 1};

String[] apps = {"TikTok", "WhatsApp", "Snapchat",
                 "YouTube", "Netflix"};

int columns = 3;

void setup() {
  size(650, 500);
  background(0);

  textAlign(CENTER);
  textSize(14);

  for (int i = 0; i < minutes.length; i++) {
    drawObservation(i);
  }
}

void drawObservation(int i) {

  int col = i % columns;
  int row = i / columns;

  int x = 110 + col * 210;
  int y = 130 + row * 210;

  if (purpose[i] == 1) {
    fill(255, 184, 77);
  } else {
    fill(85, 181, 255);
  }

  ellipse(x, y, minutes[i], minutes[i]);

  fill(255);
  text(apps[i], x, y + 70);
  text(minutes[i] + " min", x, y + 90);
}
