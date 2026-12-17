module App.Router.Screen.Operations.Purchasing.Needs.NeedSelection (needSelection) where

import           App.Router.Screen.Operations.Purchasing.Needs.NeedSelection.Action
import           App.Router.Screen.Operations.Purchasing.Needs.NeedSelection.Model  (NeedSelectionModel, initNeedSelectionModel)
import           App.Router.Screen.Operations.Purchasing.Needs.NeedSelection.Update (updateNeedSelection)
import           App.Router.Screen.Operations.Purchasing.Needs.NeedSelection.View   (viewNeedSelection)
import           App.Type

import           Miso.Types                                                         (component)

import           Protocol.Purchase                                                  (Need)


needSelection :: C [Need] NeedSelectionModel NeedSelectionAct
needSelection = component initNeedSelectionModel updateNeedSelection viewNeedSelection
