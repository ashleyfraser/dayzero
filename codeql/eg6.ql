// Scan comments for a TODO note
import cpp

from Comment c
where c.getContents().regexpMatch("(?si).*\\bTODO\\b.*")
select c
