val empty_list = [];
val is_empty = null empty_list; (* true *)

val numlist = [2,4,6,1];
val first = hd numlist; (* 2 *)
val rest = tl numlist; (* [4,6,1] *)
val add_one_to_numlist = 1::numlist;
