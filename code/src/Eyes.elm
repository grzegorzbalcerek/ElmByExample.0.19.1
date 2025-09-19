module Eyes exposing (..)


import EyesModel exposing (..)
import EyesView exposing (..)
import Browser
import Browser.Dom
import Browser.Events exposing (..)
import Json.Decode
import Html
import Task
import Platform.Sub

main =
    Browser.element { init = init, update = update, subscriptions = subscriptions, view = view }

type alias Pair = (Int, Int)
type Msg = MouseMove Pair | WindowResize Pair
type alias Model = { window: Pair, mouse: Pair }

init: () -> (Model, Cmd Msg)
init _ = ({window = (0,0), mouse = (0,0)}, Task.perform (\viewport -> WindowResize (round viewport.viewport.width,round viewport.viewport.height)) Browser.Dom.getViewport)

update : Msg -> Model -> (Model, Cmd Msg)
update msg model =
  case msg of
      WindowResize pair ->
        ({window = pair, mouse = model.mouse}, Cmd.none)
      MouseMove pair ->
        ({window = model.window, mouse = pair}, Cmd.none)

subscriptions: Model -> Sub Msg
subscriptions model =
  Platform.Sub.batch [
     Browser.Events.onResize (\x y -> WindowResize (x, y)),
     Browser.Events.onMouseMove (decodeMousePair (\x y -> MouseMove (x, y)))
  ]

decodeMousePair: (Int -> Int -> Msg) -> Json.Decode.Decoder Msg
decodeMousePair constructor = Json.Decode.map2 constructor
                              (Json.Decode.field "x" Json.Decode.int)
                              (Json.Decode.field "y" Json.Decode.int)

view : Model -> Html.Html Msg
view model =
  eyesView model.window (pupilsCoordinates model.window model.mouse)
