datatype ('a,'b) tree = Node of 'a * ('a,'b) tree * ('a,'b) tree
                    | Leaf of 'b

val myTree = 
  Node ("root", 
        Node ("left", Leaf 1, Leaf 2), 
        Leaf 3)

