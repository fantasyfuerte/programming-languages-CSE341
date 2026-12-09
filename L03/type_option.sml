fun max1(xs: int list)=
  if null xs
  then NONE
  else 
    let val tl_max = max1(tl xs)
    in if isSome tl_max andalso valOf tl_max > hd xs
       then tl_max
       else SOME (hd xs)
    end
