import tutorial

newtype Head = HairColour(Person p) or Bald()

from Person person, Head haircolour, string s
where haircolour = person.getHairColor() and s = haircolour.toString()
select person, s
