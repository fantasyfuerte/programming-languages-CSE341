fun f x =  (*f :int -> int*)
  if x > 3
  then 42
  else x * 2

fun g x =  (*error*)
  if x > 3
  then true
  else x * 2
