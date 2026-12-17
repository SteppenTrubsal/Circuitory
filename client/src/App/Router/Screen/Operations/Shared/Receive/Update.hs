module App.Router.Screen.Operations.Shared.Receive.Update where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Shared.Receive.Action
import           App.Router.Screen.Operations.Shared.Receive.Props
import           App.Type

import           Miso.Effect                                        (getProps)
import           Miso.State                                         (get)


updateReceive :: ReceiveAct -> E ReceiveProps Editor ReceiveAct
updateReceive (ReceiveAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id ReceiveAct action
