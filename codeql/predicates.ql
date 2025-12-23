import tutorial

/*
Predicate keyword for predicate WITHOUT result
Called with argument in brackets
Non-member predicate, does not belong to a class
*/
predicate iseasterner(Person p) {
  p.getLocation() = "east"
}

class Easterner extends Person {
  /*
	Field farParent defines a parent that lives in another location
	*/
	Person farParent;
  /*
  Charactersitic predicate, defines the class criteria
  */
  Easterner() {
    this.getLocation() = "east"
  }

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
}

/*
Predicate keyword is replaced with return type for predicate WITH result
Called with argument in brackets
Non-member predicate, does not belong to a class
*/
string wanderer(Person p) {
  result = "homebody" and p.getAParent().getLocation() = p.getLocation()
	or
  result = "wanderer" and p.getAParent().getLocation() != p.getLocation()
}

/*
Recursive predicate calls itself
Non-member predicate, does not belong to a class
*/
Person getARelative(Person p) {
  result = p.getAParent() 
	or
	result = getARelative(p).getAParent()
}

from Easterner easterner, Person parent, string location, string initial, string parentlocation
where parent = easterner.getAFarParent() and location = easterner.getLocation() and initial = easterner.getInitial() and parentlocation = parent.getLocation()
select easterner, location, initial, parent, parentlocation

//from Person p, Person q
//where iseasterner(p) and q = p.getAParent()
//select p, p.getAge(), p.getHeight(), p.getLocation(), p.getAParent(), p.getAParent().getLocation()
//select p, p.getLocation(), q, q.getLocation()

//where iseasterner(p) and s = p.getLocation() or "wanderer" = wanderer(p) and s = wanderer(p)
//select p, p.getAge(), p.getHeight(), p.getLocation(), p.getAParent(), p.getAParent().getLocation()
//select p, p.getHairColor(), p.getAge(), p.getHeight(), p.getLocation(), p.getAParent()
//select p, e, getARelative(p), p.getLocation(), s
