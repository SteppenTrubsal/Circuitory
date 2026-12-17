module App.Router.Screen.Operations.Check.CheckQueue (checkQueue) where

import           App.Router.Screen.Operations.Check.CheckQueue.Action
import           App.Router.Screen.Operations.Check.CheckQueue.Model  (CheckQueueModel, initCheckQueueModel)
import           App.Router.Screen.Operations.Check.CheckQueue.Update (updateCheckQueue)
import           App.Router.Screen.Operations.Check.CheckQueue.View   (viewCheckQueue)
import           App.Type

import           Miso.Types                                           (Component (..), component)


checkQueue :: C Page CheckQueueModel CheckQueueAct
checkQueue = (component initCheckQueueModel updateCheckQueue viewCheckQueue)
  { mount = Just Init
  , onPropsChanged = Just (\_ _ -> Init)
  }
