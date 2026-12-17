module App.Router.Screen.Operations.Production.Job.AssignRework (assignRework) where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Production.Job.AssignRework.Action
import           App.Router.Screen.Operations.Production.Job.AssignRework.Props  (AssignReworkProps)
import           App.Router.Screen.Operations.Production.Job.AssignRework.Update (updateAssignRework)
import           App.Router.Screen.Operations.Production.Job.AssignRework.View   (viewAssignRework)
import           App.Type

import           Miso.Types                                                      (component)


assignRework :: C AssignReworkProps Editor AssignReworkAct
assignRework = component emptyEditor updateAssignRework viewAssignRework
