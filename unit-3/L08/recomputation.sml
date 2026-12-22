fun filter (f,xs) =
  case xs of
       [] => []
     | h::t => if (f h)
                then h::(filter (f,t))
                else filter (f,t)

fun allShorterThan1 (xs,s) = 
  filter(fn x => 
  String.size.x < String.size s, xs)

fun sllShorterThan2 (xs,s) =
  let val i = String.size s
  in filter(fn x=>String.size x < i, xs) 
  end

fun fold(f,acc,xs) =
  case xs of
       []    => acc
     | x::xs => fold(f,f(acc,x),xs)
