
int[] minutes = {36, 4, 6, 43, 88};
int[] purpose = {1, 2, 2, 1, 1};

String[] apps = {"TikTok", "WhatsApp", "Snapchat",
                 "YouTube", "Netflix"};

void setup() {
  size(650, 400);
  background(0);

  textAlign(CENTER);
  textSize(14);

  for (int i = 0; i < minutes.length; i++) {

    int x = 65 + i * 130;

    if (purpose[i] == 1) {
      fill(255, 184, 77);
    } else {
      fill(85, 181, 255);
    }

    ellipse(x, 180, minutes[i], minutes[i]);

    fill(255);
    text(apps[i], x, 260);
    text(minutes[i] + " min", x, 285);
  }
}
