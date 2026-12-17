module App.Router.Screen.Operations.Assembly.Assignment (assignment) where

import           App.Router.Screen.Operations.Assembly.Assignment.Action
import           App.Router.Screen.Operations.Assembly.Assignment.Model  (AssignmentModel, initAssignmentModel)
import           App.Router.Screen.Operations.Assembly.Assignment.Update (updateAssignment)
import           App.Router.Screen.Operations.Assembly.Assignment.View   (viewAssignment)
import           App.Type

import           Miso.Types                                              (Component (..), component)


assignment :: C WorkRoute AssignmentModel AssignmentAct
assignment = (component initAssignmentModel updateAssignment viewAssignment)
  { mount = Just Load
  , onPropsChanged = Just (\_ _ -> Load)
  }
