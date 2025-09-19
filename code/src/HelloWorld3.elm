module HelloWorld3 exposing (main)

import Svg exposing (svg, rect, text_, text)
import Svg.Attributes exposing (fill, height, rx, stroke, strokeWidth, style, width, viewBox, x, y)

main =
    svg [
          width "400",
          height "200",
          viewBox "0 0 400 200"]
        [ rect [ x "10", y "10", width "380", height "80", rx "7", fill "yellow", stroke "red", strokeWidth "3px"] [] ,
          text_ [x "75", y "65", style "font-size: 40px"] [text "Hello World"]]

