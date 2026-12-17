module App.Router.Screen.Operations.Assembly.Assignment.Output (output) where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Assembly.Assignment.Output.Action
import           App.Router.Screen.Operations.Assembly.Assignment.Output.Props  (OutputProps)
import           App.Router.Screen.Operations.Assembly.Assignment.Output.Update (updateOutput)
import           App.Router.Screen.Operations.Assembly.Assignment.Output.View   (viewOutput)
import           App.Type

import           Miso.Types                                                     (component)


output :: C OutputProps Editor OutputAct
output = component emptyEditor updateOutput viewOutput
