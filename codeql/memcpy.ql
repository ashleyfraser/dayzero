/**
* @id cpp/buffero
* @severity error
* @kind problem
*/


import cpp
from FunctionCall fc, Expr ex
where fc.getTarget().getQualifiedName() = "memcpy" and ex = fc.getArgument(0)
//select fc, "Number of args: " + fc.getNumberOfArguments(), "Arg0: " + ex, "Arg1: " + fc.getArgument(1), "Arg2: " + fc.getArgument(2)
select fc.getFile(), "File ", "Calledfrom: " + fc.getEnclosingFunction(), "Arg0: " + ex.getType() + " and is: " + ex, "Arg1: " + fc.getArgument(1), "Arg2: " + fc.getArgument(2)
