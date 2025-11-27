class Route{
  //Fields
  float level;
  String style;
  boolean occupied;
  PVector[] pos;
  color c;
  int numRoute;
  int numRock;
  
  //Constructors
  Route(float l, String s, int nr){
    this.numRoute = nr;
    this.numRock = int(random(6, 10));
    this.level = l;
    this.style = s;
    this.occupied = false;
    this.c = color(random(100,255), random(100,255), random(100,255));
    this.pos = determinePos();
  }
  
  //Creates rock positions for route based on numRoute(location on wall) and number of rocks
  PVector[] determinePos(){
    this.pos = new PVector[this.numRock];
    for (int i = 0; i < this.pos.length; i++){
      this.pos[i] = new PVector(random((numRoute)*20+(numRoute-1)*136, (numRoute)*20+(numRoute)*136), 275-(i+1)*(250/numRock));
    }
    return this.pos;
  }
  
  //Draws rocks for each style
  void drawRoute(){
    if (this.style == "jugs"){
      for (int i = 0; i < this.pos.length; i++){
      fill(c);
      square(this.pos[i].x, this.pos[i].y, 20);
      }
    }
    else if (this.style == "slopers"){
      for (int i = 0; i < this.pos.length; i++){
      fill(c);
      ellipse(this.pos[i].x, this.pos[i].y, 20, 18);
      }
    }
    else{
      for (int i = 0; i < this.pos.length; i++){
      fill(c);
      rect(this.pos[i].x, this.pos[i].y, 20, 5);
      }
    }
  }  
}
