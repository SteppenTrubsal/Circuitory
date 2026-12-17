module App.Router.Screen.Operations.Assembly.Assignment.StartWork.Update where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Assembly.Assignment.StartWork.Action
import           App.Router.Screen.Operations.Assembly.Assignment.StartWork.Props
import           App.Type

import           Miso.Effect                                                       (getProps)
import           Miso.State                                                        (get)


updateStartWork :: StartWorkAct -> E StartWorkProps Editor StartWorkAct
updateStartWork (StartWorkAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id StartWorkAct action
