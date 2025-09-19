{-
  This module contains functions which draw
  the eyes.
-}
module EyesView exposing (..)

import Html
import List
import String exposing (fromInt, fromFloat)
import Svg exposing (ellipse, svg, rect, text_, text)
import Svg.Attributes exposing (fill, height, style, width, viewBox, cx, cy, rx, ry)

eyeBorder : Float -> Float -> Float -> Float -> List (Svg.Svg msg)
eyeBorder eRx eRy eCx eCy =
    [ellipse [rx (fromFloat eRx), ry (fromFloat eRy), cx (fromFloat eCx), cy (fromFloat eCy), fill "black"] [],
     ellipse [rx (fromFloat (eRx*9/10)), ry (fromFloat (eRy*9/10)),cx (fromFloat eCx), cy (fromFloat eCy),  fill "white"] [] ]

eyePupil : Float -> Float -> Float -> Float -> Svg.Svg msg
eyePupil pRx pRy pCx pCy = ellipse [rx (fromFloat pRx), ry (fromFloat pRy), cx (fromFloat pCx), cy (fromFloat pCy), fill "black"] []


eyesView : (Int, Int) -> ((Float, Float), (Float, Float)) -> Html.Html msg
eyesView (w, h) ((xPl, yPl), (xPr, yPr)) =
    let xC = (toFloat w) / 4
        yC = (toFloat h) / 2
    in
        svg [ width (fromInt w), height (fromInt h), viewBox ("0 0 " ++ (fromInt w) ++ " " ++ (fromInt h))] <|
            List.concat [
                eyeBorder xC yC xC yC,
                eyeBorder xC yC (3*xC) yC ] ++ [
                eyePupil (xC/10) (yC/10) xPl yPl,
                eyePupil (xC/10) (yC/10) xPr yPr
                ]


