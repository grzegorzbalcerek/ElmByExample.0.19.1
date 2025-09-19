module Fibonacci exposing (..)


import List exposing ((::), map2, range, reverse)
import Tuple exposing (pair)

fibonacci : Int -> List Int
fibonacci n =
    let fibonacci1 k k1 k2 acc =
            if k <= 0
            then acc
            else fibonacci1 (k - 1) k2 (k1 + k2) (k2 :: acc)
    in
        fibonacci1 n 0 1 [] |> reverse


fibonacciWithIndexes : Int -> List (Int,Int)
fibonacciWithIndexes n = map2 pair (range 0 n) (fibonacci n)
