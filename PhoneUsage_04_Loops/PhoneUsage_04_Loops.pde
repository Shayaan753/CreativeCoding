int[] minutes = {10, 20, 25};

void setup() {
  size(500, 500);
  background(0);

  fill(85, 181, 255);

  for (int i = 0; i < minutes.length; i++) {
    ellipse(100 + i * 150, 250, minutes[i] * 5, minutes[1] * 5);
  }
}
