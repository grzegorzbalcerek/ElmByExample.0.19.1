module HelloWorld2 exposing (..)

import Html exposing (..)
import Html.Attributes exposing (..)

main =
    div [
          style "border" "solid 3px red",
          style "background-color" "yellow",
          style "width" "200px"]
        [ p [ style "font-size" "20px", style "text-align" "center"] [ em [] [ text "Hello World"]] ]
