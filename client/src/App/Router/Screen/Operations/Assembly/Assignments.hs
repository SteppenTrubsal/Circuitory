module App.Router.Screen.Operations.Assembly.Assignments (assignments) where

import           App.Router.Screen.Operations.Assembly.Assignments.Action
import           App.Router.Screen.Operations.Assembly.Assignments.Model  (AssignmentsModel, initAssignmentsModel)
import           App.Router.Screen.Operations.Assembly.Assignments.Update (updateAssignments)
import           App.Router.Screen.Operations.Assembly.Assignments.View   (viewAssignments)
import           App.Type

import           Miso.Types                                               (Component (..), component)


assignments :: C Page AssignmentsModel AssignmentsAct
assignments = (component initAssignmentsModel updateAssignments viewAssignments)
  { mount = Just Init
  , onPropsChanged = Just (\_ _ -> Init)
  }
