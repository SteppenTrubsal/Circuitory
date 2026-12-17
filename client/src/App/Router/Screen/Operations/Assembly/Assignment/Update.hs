module App.Router.Screen.Operations.Assembly.Assignment.Update where

import           App.Router.Screen.Operations.Assembly.Assignment.Action
import           App.Router.Screen.Operations.Assembly.Assignment.Model
import           App.Router.Screen.Operations.Assembly.Assignment.Route
import           App.Type
import           App.Utility

import           Control.Lens                                            ((.=))

import           Miso.Effect                                             (getProps, io)


updateAssignment :: AssignmentAct -> E WorkRoute AssignmentModel AssignmentAct
updateAssignment Load = do
  target <- getProps
  assignment .= Loading
  io (Received <$> readApi (assignmentUrl target))

updateAssignment (Received reply) = do
  handleAccess reply
  assignment .= either Failed Loaded reply
