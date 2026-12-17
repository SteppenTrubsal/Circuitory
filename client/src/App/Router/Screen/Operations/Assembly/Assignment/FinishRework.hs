module App.Router.Screen.Operations.Assembly.Assignment.FinishRework (finishRework) where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Assembly.Assignment.FinishRework.Action
import           App.Router.Screen.Operations.Assembly.Assignment.FinishRework.Props  (FinishReworkProps)
import           App.Router.Screen.Operations.Assembly.Assignment.FinishRework.Update (updateFinishRework)
import           App.Router.Screen.Operations.Assembly.Assignment.FinishRework.View   (viewFinishRework)
import           App.Type

import           Miso.Types                                                           (component)


finishRework :: C FinishReworkProps Editor FinishReworkAct
finishRework = component emptyEditor updateFinishRework viewFinishRework
