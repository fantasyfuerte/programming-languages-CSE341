fun pow (x: int,y: int) = (* only if y >= 0 *)
  if y=0
  then 1
  else x * pow(x,y-1)
