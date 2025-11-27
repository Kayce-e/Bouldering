class Climber{
  //Fields
  float level, stamina, staminaMax, climbsCompleted, climbsCompletedPrev, climbsFailed, climbsFailedPrev, timer;
  String preferredStyle, like;
  PVector pos, walkVel, climbVel, fallVel; 
  boolean climbing, maxHeightReached, bounce, resting;
  Route routeChoice, routePlan;
  Bench benchChoice;
  color shirtCol, skinCol;
  int currentRock;
  
  //Constructors
  Climber(float l, String ps){
    this.level = l;
    this.preferredStyle = ps;
    this.like = "";
    this.staminaMax = int(random(25,50));
    this.stamina = this.staminaMax;
    this.climbsCompleted = 0;
    this.climbsCompletedPrev = 0;
    this.climbsFailed = 0;
    this.climbsFailedPrev = 0;
    this.timer = 0;
    this.shirtCol = color(255, random(0, 100), random(0,100));
    this.skinCol = color(random(230, 255), random(200, 220), random(180, 200));
    this.pos = new PVector(random(0, 800), random(375, 475));
    this.walkVel = new PVector(0, 0);
    this.climbVel = new PVector(1, 1);
    this.fallVel = new PVector(0, 0);
    this.benchChoice = null;
    this.routePlan = null;
    this.routeChoice = null;
    this.currentRock = 0;
    this.climbing = false;
    this.maxHeightReached = false;
    this.bounce = false;
    this.resting = false;
  }
  
  //To draw
  void drawClimber(){
    fill(this.shirtCol);
    rect(this.pos.x-10, this.pos.y-20, 20, 40);
    
    //Stamina bar
    fill(2000/this.stamina, 150* this.stamina, 0);
    rect(this.pos.x+12, this.pos.y-30, 10, this.stamina);
    
    fill(this.skinCol);
    circle(this.pos.x, this.pos.y-20, 20);
    
    //Displays stats
    textSize(18);
    fill(80, 255, 80);
    text(int(this.climbsCompleted), this.pos.x-20, this.pos.y-40);
    fill(255, 80, 80);
    text(int(this.climbsFailed), this.pos.x-20, this.pos.y-25);
    
    //Say something if climb complete
    if (this.climbsCompleted - this.climbsCompletedPrev != 0){
      if (this.timer > 0){
        //Be EXTRA excited if preferred style is completed
        if(this.like != ""){
          fill(255);
          rect(this.pos.x-5, this.pos.y-55, 115, 35);
          textSize(15);
          fill(50, 155, 50);
          text("HECK yes! I LOVE", this.pos.x, this.pos.y-40);
          text(this.like + "!", this.pos.x, this.pos.y-25);
          this.timer -= 0.125;
        }
        else{
          fill(255);
          rect(this.pos.x-5, this.pos.y-55, 35, 20);
          textSize(15);
          fill(50, 255, 50);
          text("YAY!", this.pos.x, this.pos.y-40);
          this.timer -= 0.125;
        }
      }
      else{
       this.like = "";
       this.climbsCompletedPrev = this.climbsCompleted;
      }
    }
    //Say something if climb failed
    else if (this.climbsFailed - this.climbsFailedPrev != 0){
      if (this.timer > 0){
        fill(255);
        rect(this.pos.x-5, this.pos.y-55, 40, 20);
        textSize(15);
        fill(255, 50, 50);
        text("OOF!", this.pos.x, this.pos.y-40);
        this.timer -= 0.125;
      }
      else{
        this.climbsFailedPrev = this.climbsFailed;
      }
    }
    
    //Displays experience level of climber
    textSize(18);
    fill(0);
    if (this.level <= 2){
      text("New", this.pos.x-12, this.pos.y+35);
    }
    else if (this.level <= 4){
      text("Mid", this.pos.x-12, this.pos.y+35);
    }
    else{
      text("Pro", this.pos.x-12, this.pos.y+35);
    }
    
    //Be sad if tired
    if (this.stamina <= 0){
      fill(255);
      rect(this.pos.x-5, this.pos.y-55, 60, 20);
      textSize(15);
      fill(80, 80, 20);
      text("Tired ;-;", this.pos.x, this.pos.y-40);
    }
  }
  
  //Wander or walking movement
  void wanderMovementUpdate(){
    //Only change position if it's within boundaries
    PVector test = new PVector();
    test.add(this.pos);
    test.add(this.walkVel);
    if (test.x > 0 && test.x < 800 && test.y > 375 && test.y < 475){
      this.pos = test; 
    }
    //Random direction and speed to walk in
    if (random(0, 100) > 95){
      this.walkVel = new PVector(random(-2,2), random(-0.5,0.5));
    }
  }
  
  //Selects route and toggles climb mode
  void chooseRoute(Route r){
    this.routeChoice = r;
    r.occupied = true;
    this.climbing = true;
    if (this.preferredStyle == r.style){
      this.like = r.style;
    }
  }
  
  //Climbs rocks in route
  void climbMovementUpdate(){
    this.climbVel.add(this.routeChoice.pos[this.currentRock]);
    this.climbVel.sub(this.pos);
    this.climbVel.normalize();
    if (this.pos.dist(this.routeChoice.pos[this.currentRock]) > 5){
      float s = this.level-this.routeChoice.level;
      if (s == 0) {
        s++;
      }
      this.pos.add(this.climbVel.mult(abs(s)));
    }
    //Set target to the next rock (if it exists)
    else{
      if (this.currentRock+1 < this.routeChoice.numRock){
        this.currentRock += 1;
      }
      //Climb completed, prepare to fall onto mat
      else{
        this.currentRock = 0;
        this.maxHeightReached = true;
        this.climbing = false;
        this.climbsCompleted += 1;
        this.timer = 20;
      }
    }
  }
  
  //Falls and bounces onto mat
  void fallMovementUpdate(){
    if (this.bounce == false){
      this.fallVel.add(0, 0.5);
      this.pos.add(this.fallVel);
      if (this.pos.y > 315){
        this.bounce = true;
        this.fallVel = new PVector(0, -6);
      }
    }
    else if (this.bounce == true){
      if (this.pos.y < 340){
        this.fallVel.add(0, 0.25);
        this.pos.add(this.fallVel);
      }
      //Move off the mat
      else if (this.pos.y < 380){
        this.pos.add(0, 0.5);
      }
      //Reset stats for next climb
      else{
        this.maxHeightReached = false;
        this.bounce = false;
        this.routeChoice.occupied = false;
        this.routePlan = null;
        this.routeChoice = null;
        this.stamina -= 20;
      } 
    }
  }
  
  //Pick a bench
  void chooseBench(Bench b){
    b.seaters.add(this);
    this.benchChoice = b;
    if (this.benchChoice.seaters.size() == this.benchChoice.seatNum){
      this.benchChoice.occupied = true;
    }
  }
  
  //Move to chosen bench position
  void benchMovementUpdate(){
    int seatingNum = this.benchChoice.seaters.indexOf(this);
    this.walkVel.add(this.benchChoice.seatPos[seatingNum]);
    this.walkVel.sub(this.pos);
    this.walkVel.normalize();
    this.pos.add(walkVel.mult(1.5));
    //When at seat, start to rest
    if (this.pos.dist(this.benchChoice.seatPos[seatingNum]) < 10){
      this.resting = true;
    }
  }
  
  //Rest!
  void rest(){
    if (this.stamina < this.staminaMax){
    this.stamina += 0.125;
    }
    //When energized, go back to wandering area
    else if (this.stamina >= this.staminaMax){
      if (this.pos.dist(new PVector(this.pos.x, 464)) > 10){
        this.pos.y -= 1;
      }
      //Reset for next rest
      else{
        this.resting = false;
        this.benchChoice.seaters.remove(this);
        this.benchChoice = null;
      }
    }
  }
}
