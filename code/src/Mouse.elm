module Mouse exposing (..)


import Browser
import Html exposing (..)
import Json.Decode
import Browser.Events exposing (onClick)
import Platform.Sub
import String


main =
    Browser.element { init = init, update = update, subscriptions = subscriptions, view = view }


type alias Pair = { x: Int, y: Int }

type Msg = MouseClick Pair | MouseMove Pair | WindowResize Pair

type alias Model = { window: Pair, position: Pair, history: List Pair }

init: () -> (Model, Cmd Msg)
init _ = ({window = {x = 0, y = 0}, position = {x = 0, y = 0}, history = []}, Cmd.none)

update : Msg -> Model -> (Model, Cmd Msg)
update msg model =
  case msg of
      WindowResize pair ->
        ({window = pair, position = model.position, history = model.history}, Cmd.none)
      MouseClick pair ->
        ({window = model.window, position = model.position, history = pair :: model.history}, Cmd.none)
      MouseMove pair ->
        ({window = model.window, position = pair, history = model.history}, Cmd.none)

subscriptions: Model -> Sub Msg
subscriptions model =
  Platform.Sub.batch [
     Browser.Events.onResize (\x y -> WindowResize (Pair x y)),
     Browser.Events.onClick (decodeMousePair (\x y -> MouseClick (Pair x y))),
     Browser.Events.onMouseMove (decodeMousePair (\x y -> MouseMove (Pair x y)))
  ]

decodeMousePair: (Int -> Int -> Msg) -> Json.Decode.Decoder Msg
decodeMousePair constructor = Json.Decode.map2 constructor
                              (Json.Decode.field "x" Json.Decode.int)
                              (Json.Decode.field "y" Json.Decode.int)

view : Model -> Html Msg
view model = p [] <|
  text ("Window size: ") ::
  viewPair model.window ++
  text ("Mouse position: ") ::
  viewPair model.position ++
  [ text ("Click positions: "), br [] [] ] ++
   List.concat (List.map viewPair model.history)

viewPair pos =
    [ text ("(" ++ (String.fromInt pos.x) ++ "," ++ (String.fromInt pos.x) ++ ")"), br [] [] ]