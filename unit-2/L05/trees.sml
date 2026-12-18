datatype ('a,'b) tree = Node of 'a * ('a,'b) tree * ('a,'b) tree
                    | Leaf of 'b
