class Bench{
  //Fields
  int seatNum, len, wid;
  int benchNum;
  PVector pos1;
  boolean occupied;
  ArrayList<Climber> seaters;
  PVector[] seatPos;
  
  //Constructors
  Bench(int s, int bn){
    this.seatNum = s;
    this.benchNum = bn;
    this.occupied = false;
    this.seaters = new ArrayList<Climber>();
    this.len = 25;
    this.wid = 15;
    this.pos1 = new PVector((this.benchNum)*800/6-40, 520);
    this.seatPos = determineSeatPos();
  }
  
  //To draw
  void drawBench(){
    fill(0);
    rect(pos1.x , pos1.y, this.seatNum*this.len, this.wid);
  }
  
  //To set where individual seats are
  PVector[] determineSeatPos(){
    this.seatPos = new PVector[this.seatNum];
    for (int i = 0; i < seatNum; i++){
      this.seatPos[i] = new PVector(this.pos1.x+(i+1)*this.len-this.len*0.5, this.pos1.y);
    }
    return this.seatPos;
  }

}
