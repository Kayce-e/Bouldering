//////////////////////////////////////////////////////////////////////////////////////////////////
// Purpose: This program simulates climbers at a bouldering gym. Optimistically, there would be //
//           a balanced variety of different levels and styles of routes, as well as climbers.  //
//                          Everything here is randomized, though ^-^.                          //
//                                                                                              //
// Display: - The green and red numbers represent number of climbs completed and failed         //
//          - The bar is a representation of the climber's remaining stamina                    //
//          - Each climber's climbing level is described at their feet                          //
//          - The level and style of each route is indicated at its top                         //
//////////////////////////////////////////////////////////////////////////////////////////////////

//Global variables
int numClimbers = 16;
String[] styles = {"jugs", "slopers", "crimps"};
Route[] routes = new Route[5];
Climber[] climbers = new Climber[numClimbers];
Bench[] benches = new Bench[5];

//Setup
void setup(){
  size(800, 600);
  
  //Create routes and benches
  for (int i = 0; i < 5; i++){
    routes[i] = new Route(int(random(0, 5)), styles[int(random(0,3))], i+1);
    benches[i] = new Bench(int(random(2, 4)), i+1);
  }
  
  //Create climbers
  for (int i = 0; i < numClimbers; i++){
    climbers[i] = new Climber(int(random(0, 6)), styles[int(random(0,3))]);//prob remove styles from climber
  }
}

void draw(){
  //Set background and safety mat
  background(150, 150, 150);
  fill(50, 50, 50);
  rect(0, 275, 800, 100);
  
  //Draws all routes and benches
  for (int i = 0; i < 5; i++){
    routes[i].drawRoute();
    textSize(15);
    fill(0);
    text(routes[i].style + "  lv: " + int(routes[i].level), i*160+25, 15);
    benches[i].drawBench();
  }
  
  //Loop for climbers
  for (int i = 0; i < numClimbers; i++){
    //Draw climbers
    climbers[i].drawClimber();

    //Pick a route
    if (climbers[i].routePlan == null){
      int choice = int(random(0,5));
      climbers[i].routePlan = routes[choice];
    }
    //Go for picked route if it's free
    else{
      if (climbers[i].routePlan.occupied == false){
        climbers[i].chooseRoute(climbers[i].routePlan);
      }
    }
    
    //See if rest is needed, and pick a bench if needed
    if (climbers[i].stamina <= 0 && climbers[i].benchChoice == null){
      int choice = int(random(0,5));
      //Only choose free benches
      if (benches[choice].occupied == false){
        climbers[i].chooseBench(benches[choice]);
      }
    }
    //Move to bench
    else if (climbers[i].resting == false && climbers[i].benchChoice != null ){
      climbers[i].benchMovementUpdate();
    }
    //Rest if on bench
    else if (climbers[i].resting == true){
      climbers[i].rest();
    }
   
    //Climb chosen route
    else if (climbers[i].climbing == true){
      //Completes route (given they are high enough level)
      if (climbers[i].level > climbers[i].routeChoice.level){
        climbers[i].climbMovementUpdate();
      }
      //If level not high enough, do their best
      else{
        if (climbers[i].currentRock != climbers[i].level+2){
          climbers[i].climbMovementUpdate();
        }
        //Preparing to fall
        else{
          climbers[i].currentRock = 0;
          climbers[i].maxHeightReached = true;
          climbers[i].climbing = false;
          climbers[i].climbsFailed += 1;
          climbers[i].timer = 20;
        }
      }
    }
    //Once reached the maximum height (top or as far as able to complete), fall onto mat
    else if (climbers[i].maxHeightReached == true){
      climbers[i].fallMovementUpdate();
    }
    
    //If idle, wander around
    else{
      climbers[i].wanderMovementUpdate();      
    }
  }
}
