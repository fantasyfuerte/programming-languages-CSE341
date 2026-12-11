exception ListLengthMismatch

fun zip3 lists =
  case lists of
       ([],[],[]) => []
     | (hd1::tl1,hd2::tl2,hd3::tl3) => (hd1,hd2,hd3)::zip3(tl1,tl2,tl3)
     | _ => raise ListLengthMismatch


