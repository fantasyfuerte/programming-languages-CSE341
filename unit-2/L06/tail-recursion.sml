fun sum1 xs =
  case xs of
       [] => 0
     | h::t => h + sum1 t

fun sum2 xs =
  let fun f(xs',acc) =
    case xs' of
         []=> acc
       | h::t => f(t,acc + h)
  in
    f (xs,0)
  end
