// List unused parameters
import cpp

from Parameter p
where not exists(p.getAnAccess())
select p
