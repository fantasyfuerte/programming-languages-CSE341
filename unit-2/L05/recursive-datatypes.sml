datatype int_list = Empty 
                  | Cons of int * int_list

val x = Cons(1, Cons(2, Cons(3, Empty)))

fun append_list(xs,ys) =
  case xs of
       Empty=> ys
     | Cons(h,t) => Cons(h,(append_list (t,ys)))
