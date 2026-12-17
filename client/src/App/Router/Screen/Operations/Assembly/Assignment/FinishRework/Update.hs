module App.Router.Screen.Operations.Assembly.Assignment.FinishRework.Update where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Assembly.Assignment.FinishRework.Action
import           App.Router.Screen.Operations.Assembly.Assignment.FinishRework.Props
import           App.Type

import           Miso.Effect                                                          (getProps)
import           Miso.State                                                           (get)


updateFinishRework :: FinishReworkAct -> E FinishReworkProps Editor FinishReworkAct
updateFinishRework (FinishReworkAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id FinishReworkAct action
