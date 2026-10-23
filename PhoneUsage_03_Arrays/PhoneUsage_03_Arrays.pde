
int[] minutes = {10, 20, 15};

void setup() {
  size(500, 500);
  background(0);

  fill(85, 181, 255);

  ellipse(100, 250, minutes[0] * 5, minutes[0] * 5);
  ellipse(250, 250, minutes[1] * 5, minutes[1] * 5);
  ellipse(400, 250, minutes[2] * 5, minutes[2] * 5);
}
