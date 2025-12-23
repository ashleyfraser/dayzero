// Get all functions with more than seven parameters
import cpp

from Function f
where count(f.getAParameter()) > 7
select f, f.getFile()
