fun map (f,xs) =
  case xs of
       [] => []
     | h::t => (f h)::(map(f,t))

fun filter (f,xs) =
  case xs of
       [] => []
     | h::t => if (f h)
                then h::(filter (f,t))
                else filter (f,t)
