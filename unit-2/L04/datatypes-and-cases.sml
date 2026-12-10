datatype mytype = TwoInts of int*int
                | Str of string
                | Nothing

val a = Str "hi"
val b = TwoInts(4,9)
val c = Nothing

datatype card_value = Jack | Queen 
                    | King | Ace 
                    | Num of int
