
int[] minutes = {36, 4, 6, 43, 88};
int[] purpose = {1, 2, 2, 1, 1};

void setup() {
  size(600, 400);
  background(0);

  for (int i = 0; i < minutes.length; i++) {

    if (purpose[i] == 1) {
      fill(255, 184, 77);
    } else {
      fill(85, 181, 255);
    }

    ellipse(60 + i * 120, 200, minutes[i], minutes[i]);
  }
}
