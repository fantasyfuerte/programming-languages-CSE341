fun n_times (f,n,x) =
  if n = 0 
  then x
  else f (n_times(f,n-1,x))

fun double x = x * 2

fun double_n_times(n,x) = n_times(double,n,x)
