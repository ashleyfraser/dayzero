import tutorial

Person childOf(Person p){
  p = parentOf(result)
}

Person ancestorOf(Person p) {
  result = parentOf(p) or
  result = parentOf(ancestorOf(p))
}

Person relativeOf(Person p) {
  result = ancestorOf*(p) or
  result = childOf(ancestorOf*(p))
	//parentOf*(result) = parentOf*(p)
}

predicate hasCriminalRecord(Person p) {
  (p.getHeight() > 150 and not (p.getHeight() > 180 and p.getHeight() < 190)
  and p.getHeight() < avg(Person t || t.getHeight())
	and p.getAge() >= 30 
	//and exists(Person t | t.getAge() < t.getAge())
	and p.getLocation() = "east"
	and (p.getHairColor() = "black" or p.getHairColor() = "brown"))
	or
	(p.getLocation() = "south"
	and p.getAge() > 10
	and isBald(p))
}

predicate isBald(Person p) {
  not exists (string c | p.getHairColor() = c)
}

class Child extends Person {
  /* the characteristic predicate */
  Child() { this.getAge() < 10 }

  /* a member predicate */
  override predicate isAllowedIn(string region) {
    region = this.getLocation()
  }
}

from Person p
where relativeOf(p) = relativeOf("King Basil") 
  and not p = "King Basil"
  and not p.isDeceased()
  and not hasCriminalRecord(p)
//select relativeOf(p) + "  is related to " + p
select p
