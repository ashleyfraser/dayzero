import tutorial

/*
Abstract class that allows us to refer to Northerners and Easterners together
*/
abstract class Northeasterner extends Person {
  /*
	Field farParent defines a parent that lives in another location
	Defined in the abstract class so that it can be used for Northerners AND Easterners
	*/
	Person farParent;

	Person getAFarParent() {
	  this.getAParent() = farParent and farParent.getLocation() != this.getLocation() and
	  result = farParent
	}

  /*
  Member predicate, performs an operation on the class
  */
	string getInitial() {
	  result = this.charAt(0)
	}

	/*
	Member predicate containing a range check formula
	*/
	predicate isTall() {
	  this.getHeight() in [170.0 .. 250.0]
	}
	
}

/*
Extends from abstract class which encompasses North ans East
*/
class Northerner extends Northeasterner {
  /*
  Charactersitic predicate, defines the class criteria
  */
  Northerner() {
	  /*
		Equality comparison formula
		*/
    this.getLocation() = "north"
  }
}

/*
Extends from abstract class which encompasses North ans East
*/
class Easterner extends Northeasterner {
  /*
  Charactersitic predicate, defines the class criteria
  */
  Easterner() {
	  /*
		Equality comparison formula
		*/
    this.getLocation() = "east"
  }

  /*
  Member predicate, performs an operation on the class
	Overrides abstract class and gives 2 letters
  */
	override string getInitial() {
	  result = this.charAt(0) + this.charAt(1)
	}
}

from Northeasterner northeasterner, Person parent, string location, string parentlocation, string initial, float height
where parent = northeasterner.getAFarParent() and location = northeasterner.getLocation() and parentlocation = parent.getLocation() and initial = northeasterner.getInitial() and height = northeasterner.getHeight() and not northeasterner.isTall()
select northeasterner, initial, location, height, parent, parentlocation
