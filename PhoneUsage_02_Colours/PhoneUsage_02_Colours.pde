
int minutes = 25;
int appType = 1;

void setup() {
  size(500, 500);
  background(0);

  if (appType == 1) {
    fill(85, 181, 255);
  } else if (appType == 2) {
    fill(255, 184, 77);
  } else if (appType == 3) {
    fill(103, 203, 149);
  } else {
    fill(195, 156, 255);
  }

  ellipse(250, 250, minutes * 10, minutes * 10);
}
