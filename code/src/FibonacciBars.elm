module FibonacciBars exposing (..)


import Fibonacci exposing (fibonacciWithIndexes)
import List exposing (concat, drop, head, length, map)
import Maybe exposing (withDefault)
import Html

import String exposing (fromInt)
import Svg exposing (svg, rect, text_, text)
import Svg.Attributes exposing (fill, height, style, width, viewBox, x, y)

color n =
    let colors = [ "red", "orange", "yellow", "green", "blue", "purple", "brown" ]
    in
        drop (modBy (length colors) n) colors |> head |> withDefault "red"


bar (index, n) =
    [
        rect [ x "0", y (fromInt (index*20)), width (fromInt (n*20)), height (fromInt 20), fill (color index)] [],
        text_ [x (fromInt (n*20)), y (fromInt (index*20 + 15)), style ("font-size: 12px")] [text (fromInt n)]
    ]

main: Html.Html msg
main =
    svg [ width "1600", height "400", viewBox "0 0 1600 400"]
        (map bar (fibonacciWithIndexes 10) |> concat)
