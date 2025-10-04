// --- Road Rash Simple Game Prototype in Processing ---

int roadW = 200;    // Road width
int playerX, playerY;
int playerW = 30, playerH = 50;
int speed = 6;
int score = 0;

ArrayList<EnemyBike> enemies;
int enemySpawnTimer = 0;

// Add key press tracking
boolean leftPressed = false;
boolean rightPressed = false;

void setup() {
  size(400, 600);
  playerX = width / 2;
  playerY = height - 100;
  enemies = new ArrayList<EnemyBike>();
}

void draw() {
  background(40, 120, 40); // Grass
  
  // Draw road
  fill(60);
  rect((width-roadW)/2, 0, roadW, height);
  
  // Road stripes
  stroke(255);
  for (int y=0; y<height; y+=40) {
    line(width/2, y+frameCount%40, width/2, y+20+frameCount%40);
  }
  noStroke();
  
  // Draw player bike
  fill(255, 0, 0);
  rect(playerX-playerW/2, playerY-playerH/2, playerW, playerH, 8);

  // Move player with arrow keys
  if (leftPressed && playerX-roadW/2 > (width-roadW)/2) playerX -= speed;
  if (rightPressed && playerX+roadW/2 < (width+roadW)/2) playerX += speed;

  // Move player with mouse
  playerX = constrain(mouseX, (width-roadW)/2+playerW/2, (width+roadW)/2-playerW/2);

  // Enemy spawn
  enemySpawnTimer--;
  if (enemySpawnTimer <= 0) {
    enemies.add(new EnemyBike((int)random((width-roadW)/2+20, (width+roadW)/2-20), -40));
    enemySpawnTimer = (int)random(60, 120);
  }
  
  // Update enemies
  for (int i=enemies.size()-1; i>=0; i--) {
    EnemyBike e = enemies.get(i);
    e.update();
    e.draw();
    // Collision
    if (abs(e.x - playerX) < (playerW/2+e.w/2) && abs(e.y - playerY) < (playerH/2+e.h/2)) {
      fill(255, 40, 40, 200);
      rect(0, 0, width, height);
      textAlign(CENTER, CENTER);
      fill(255);
      textSize(36);
      text("GAME OVER\nScore: " + score, width/2, height/2);
      noLoop();
    }
    // Remove if off screen
    if (e.y > height+50) {
      enemies.remove(i);
      score++;
    }
  }
  
  // Score
  fill(255);
  textSize(24);
  text("Score: " + score, 10, 30);
}

void keyPressed() {
  if (keyCode == LEFT) leftPressed = true;
  if (keyCode == RIGHT) rightPressed = true;
}
void keyReleased() {
  if (keyCode == LEFT) leftPressed = false;
  if (keyCode == RIGHT) rightPressed = false;
}

// Enemy bike class
class EnemyBike {
  int x, y, w=30, h=50, spd;
  EnemyBike(int x, int y) {
    this.x = x; this.y = y;
    spd = (int)random(4, 7);
  }
  void update() {
    y += spd;
  }
  void draw() {
    fill(0, 0, 255);
    rect(x-w/2, y-h/2, w, h, 8);
  }
}
