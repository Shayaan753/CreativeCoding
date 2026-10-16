
int[] minutes = {36, 4, 6, 43, 88};

void setup() {
  size(600, 400);
  background(0);

  fill(85, 181, 255);

  for (int i = 0; i < minutes.length; i++) {
    ellipse(60 + i * 120, 200, minutes[i], minutes[i]);
  }
}
