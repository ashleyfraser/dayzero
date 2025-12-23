import tutorial

from Person person //, float height
//where exists(float f | f = person.getHeight() and f > 170.0)  
//where forall(float f | f = person.getHeight() | f > 170.0)  
//where exists(string s | s = person.getHairColor())  
//where exists(string s | s = person.getHairColor() | s != "NULL")
where forall(string s | s = person.getHairColor() | s != "NULL")
select person //, person.getHeight()
