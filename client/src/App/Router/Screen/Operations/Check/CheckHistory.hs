module App.Router.Screen.Operations.Check.CheckHistory (checkHistory) where

import           App.Router.Screen.Operations.Check.CheckHistory.Action
import           App.Router.Screen.Operations.Check.CheckHistory.Model  (CheckHistoryModel, initCheckHistoryModel)
import           App.Router.Screen.Operations.Check.CheckHistory.Update (updateCheckHistory)
import           App.Router.Screen.Operations.Check.CheckHistory.View   (viewCheckHistory)
import           App.Type

import           Miso.Types                                             (Component (..), component)


checkHistory :: C Page CheckHistoryModel CheckHistoryAct
checkHistory = (component initCheckHistoryModel updateCheckHistory viewCheckHistory)
  { mount = Just Init
  , onPropsChanged = Just (\_ _ -> Init)
  }
