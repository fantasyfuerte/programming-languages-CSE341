val sorted3 = fn x => fn y => fn z => z >= y andalso y >= x

fun sorted3 x y z = z >= y andalso y>= x

fun fold f acc xs =
  case xs of
       []     => acc
     | x::xs' => fold f (f(acc,x)) xs'

fun sum xs = fold (fn (x,y) => x+y) 0 xs
