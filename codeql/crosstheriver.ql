import tutorial

class Cargo extends string {
  Cargo() {
    this = "Nothing" or
    this = "Goat" or
    this = "Cabbage" or
    this = "Wolf"
  }
}

class Shore extends string {
  Shore() {
    this = "Left" or
    this = "Right"
  }

	Shore other() {
	  if this = "Left"
		then result = "Right"
		else result = "Left"
	}
}

class State extends string {
  Shore man;
  Shore wolf;
  Shore goat;
  Shore cabbage;

  State() {
	  this = man + ", " + wolf + ", " + goat + ", " + cabbage
  }

	State ferry(Cargo thing) {
	  thing = "Wolf" and result = man.other() + ", " + wolf.other() + ", " + goat + ", " + cabbage
		or
	  thing = "Goat" and result = man.other() + ", " + wolf + ", " + goat.other() + ", " + cabbage
		or
	  thing = "Cabbage" and result = man.other() + ", " + wolf + ", " + goat + ", " + cabbage.other()
		or
	  thing = "Nothing" and result = man.other() + ", " + wolf + ", " + goat + ", " + cabbage
	}

	State safeFerry(Cargo thing) {
	  result = this.ferry(thing) and this.isSafe()
	}
	
	predicate isSafe() {
	  not (man != wolf and wolf = goat)
		and
	  not (man != goat and goat = cabbage)
	}

	/**
   * Returns all states that are reachable via safe ferrying.
   * `path` keeps track of how it is achieved and `steps` keeps track of the number of steps it takes.
   */
  State reachesVia(string path, int steps) {
    // Trivial case: a state is always reachable from itself
    steps = 0 and this = result and path = ""
    or
    // A state is reachable using pathSoFar and then safely ferrying cargo.
    exists(int stepsSoFar, string pathSoFar, Cargo cargo |
      result = this.reachesVia(pathSoFar, stepsSoFar).safeFerry(cargo) and
      steps = stepsSoFar + 1 and
      // We expect a solution in 7 steps, but you can choose any value here.
      steps <= 7 and
      path = pathSoFar + "\n Ferry " + cargo
    )
  }
}

class InitialState extends State {
  InitialState() {
	  this = "Right" + ", " + "Right" + ", " + "Right" + ", " + "Right"
  }
}

class GoalState extends State {
  GoalState() {
	  this = "Left" + ", " + "Left" + ", " + "Left" + ", " + "Left"
  }
}

//from Shore s, Shore t, GoalState u
//where t = s.other()
//select s, t, u

from string path
where any(InitialState i).reachesVia(path, _) = any(GoalState g)
select path

