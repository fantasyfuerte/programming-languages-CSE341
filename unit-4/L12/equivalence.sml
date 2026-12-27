fun g x = false

fun f x = x andalso g x
(* is equivalent to *)
fun f x = if x then g x else false

(*In general the rest of the lecture are examples like this
 * the key idea is that we can say that two functions are 
 * equivalent if they have the same observable behavior*)
