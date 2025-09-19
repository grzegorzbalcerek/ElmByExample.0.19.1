module Calculator exposing (..)


import Browser
import Html exposing (..)
import Html.Attributes exposing (..)
import Html.Events exposing (onClick)
import Set
import String


main =
    Browser.sandbox { init = initialState, update = reactEvent, view = showCalculator}


type alias Model = {
         input: String,
         operator: String,
         number: Float
     }


reactEvent : String -> Model -> Model
reactEvent btn state =
    if btn == "C" then initialState
    else if btn == "CE" then { state | input = "0" }
    else if state.input == "" && isOper btn then { state | operator = btn }
    else if isOper btn then {
              number = calculate state.number state.operator state.input,
              operator = btn,
              input = ""
          }
    else
              { state |
                  input =
                       if (state.input == "" || state.input == "0") && btn == "." then "0."
                       else if state.input == "" || state.input == "0" then btn
                       else if String.length state.input >= 24 then state.input
                       else if btn == "." && String.any (\c -> c == '.') state.input then state.input
                       else state.input ++ btn }


initialState = { number = 0.0, input = "", operator = "" }


isOper : String -> Bool
isOper btn = Set.member btn (Set.fromList ["+","-","*","/","="])


calculate : Float -> String -> String -> Float
calculate number op input =
    let number2 =
            case String.toFloat input of
                Just n -> n
                Nothing -> 0.0
    in
        if op == "+" then number + number2
        else if op == "-" then number - number2
        else if op == "*" then number * number2
        else if op == "/" then number / number2
        else number2


showState : Model -> String
showState {number,input} =
    if input == ""
        then String.fromFloat number
        else input


type ButtonType = Regular | Large


makeButton : ButtonType -> String -> Html String
makeButton buttonType label =
    case buttonType of
        Large -> td [colspan 2] [button [style "width" "106px", style "height" "50px", onClick label][text label]]
        Regular -> td [] [button [style "width" "50px", style "height" "50px", onClick label][text label]]


showCalculator : Model -> Html String
showCalculator model =
    table [ style "border" "1px solid grey", style "font-size" "14px" ] [
        tr [] [td [colspan 4] [pre [style "width" "206px", style "margin" "0", style "padding" "12px 5px", style "border" "1px solid grey", style "text-align" "right" ] [ text (showState model) ]]],
        tr [] [ makeButton Large "CE", makeButton Large "C"],
        tr [] [ makeButton Regular "+", makeButton Regular "1", makeButton Regular "2", makeButton Regular "3"],
        tr [] [ makeButton Regular "-", makeButton Regular "4", makeButton Regular "5", makeButton Regular "6"],
        tr [] [ makeButton Regular "*", makeButton Regular "7", makeButton Regular "8", makeButton Regular "9"],
        tr [] [ makeButton Regular "/", makeButton Regular "0", makeButton Regular ".", makeButton Regular "="] ]
