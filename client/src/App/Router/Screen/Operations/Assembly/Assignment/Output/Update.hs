module App.Router.Screen.Operations.Assembly.Assignment.Output.Update where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Assembly.Assignment.Output.Action
import           App.Router.Screen.Operations.Assembly.Assignment.Output.Props
import           App.Type

import           Miso.Effect                                                    (getProps)
import           Miso.State                                                     (get)


updateOutput :: OutputAct -> E OutputProps Editor OutputAct
updateOutput (OutputAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id OutputAct action
