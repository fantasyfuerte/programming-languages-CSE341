fun exists predicate xs =
  case xs of
       [] => false
     | x::xs' => predicate x orelse exists predicate xs'

val no = exists (fn x => x = 7) [7,11,23]
val hasZero = exists (fn x => x=0)
