import tutorial

from Person t
where t.getHeight() > 150 and not (t.getHeight() > 180 and t.getHeight() < 190)
  and t.getHeight() < avg(Person p || p.getHeight())
	//and exists(string c | t.getHairColor() = c)
	//and not t.getHairColor() = "blond"
	and t.getAge() >= 30 and exists(Person p | t.getAge() < p.getAge())
	and t.getLocation() = "east"
	and (t.getHairColor() = "black" or t.getHairColor() = "brown")
select t, t.getAge(), t.getLocation()
