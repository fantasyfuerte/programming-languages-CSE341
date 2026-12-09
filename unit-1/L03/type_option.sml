fun max1(xs: int list)=
  if null xs
  then NONE
  else 
    let val tl_max = max1(tl xs)
    in if isSome tl_max andalso valOf tl_max > hd xs
       then tl_max
       else SOME (hd xs)
    end

fun max2(xs: int list)=
  if null xs
  then NONE
  else let
    fun max_nonempty (xs: int list) = 
      if null (tl xs)
      then hd xs
      else
        let val tl_max = max_nonempty (tl xs)
        in 
          if hd xs > tl_max
          then hd xs
          else tl_max
        end
      in
        SOME(max_nonempty xs)
      end
