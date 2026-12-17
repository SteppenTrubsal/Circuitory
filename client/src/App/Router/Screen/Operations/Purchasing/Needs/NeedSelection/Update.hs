module App.Router.Screen.Operations.Purchasing.Needs.NeedSelection.Update where

import           App.Router.Screen.Operations.Purchasing.Needs.NeedSelection.Action
import           App.Router.Screen.Operations.Purchasing.Needs.NeedSelection.Model
import           App.Type

import           Control.Lens                                                       ((%=))

import           Protocol.Purchase                                                  (Need)


updateNeedSelection :: NeedSelectionAct -> E [Need] NeedSelectionModel NeedSelectionAct
updateNeedSelection (Toggle item) = selectedItems %= toggle
  where
    toggle items
      | elem item items = filter (/= item) items
      | otherwise       = item : items
