module App.Router.Screen.Operations.Assembly.Assignment.StartWork (startWork) where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Assembly.Assignment.StartWork.Action
import           App.Router.Screen.Operations.Assembly.Assignment.StartWork.Props  (StartWorkProps)
import           App.Router.Screen.Operations.Assembly.Assignment.StartWork.Update (updateStartWork)
import           App.Router.Screen.Operations.Assembly.Assignment.StartWork.View   (viewStartWork)
import           App.Type

import           Miso.Types                                                        (component)


startWork :: C StartWorkProps Editor StartWorkAct
startWork = component emptyEditor updateStartWork viewStartWork
