module Window exposing (..)


import Browser
import Html exposing (..)
import Browser.Dom
import Browser.Events
import Platform.Sub
import String
import Task


main =
    Browser.element { init = init, update = update, subscriptions = subscriptions, view = view }

type alias Pair = (Int, Int)
type alias Msg = Pair
type alias Model = Pair

update : Msg -> Model -> (Model, Cmd Msg)
update msg model = (msg, Cmd.none)

init: () -> (Model, Cmd Msg)
init _ = ((0, 0), Task.perform (\viewport -> (round viewport.viewport.width,round viewport.viewport.height)) Browser.Dom.getViewport )

subscriptions: Model -> Sub Msg
subscriptions _ =
     Browser.Events.onResize (\w h -> (w, h))

view : Model -> Html Msg
view (w, h) = p [] [
  text ("Window width: " ++ (String.fromInt w)),
  br [] [],
  text ("Window width: " ++ (String.fromInt h)),
  br [] [] ]
