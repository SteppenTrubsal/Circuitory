{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Purchasing.Needs.NeedSelection.View where

import           App.Router.Screen.Operations.Purchasing.Needs.NeedSelection.Action
import           App.Router.Screen.Operations.Purchasing.Needs.NeedSelection.Model
import           App.Type
import           App.Utility

import           Control.Lens                                                       ((^.))

import           Miso.Types                                                         (vfrag, vprops)

import           Protocol
import           Protocol.Purchase                                                  (Need (..))


viewNeedSelection :: NeedSelectionModel -> V [Need] NeedSelectionModel NeedSelectionAct
viewNeedSelection model = vprops $ \items -> vfrag
  [ table ["Выбор", "Артикул", "Компонент", "Нужно", "На складе", "В пути", "Докупить", "Единица"]
      (map (needRow selected) items)
  , if null selected
      then hint "Отметьте позиции для закупки"
      else primaryLink (purchaseLink (reverse selected)) "Создать закупку"
  ]
  where
    selected = model ^. selectedItems

needRow :: PurchaseDraft -> Need -> [V p m NeedSelectionAct]
needRow selected item =
  [ if isPositive (nToBuy item)
      then check "В закупку" (selection `elem` selected) (Toggle selection)
      else blank
  , txt (iSku part)
  , txt (iName part)
  , txt (decimal (nNeeded item))
  , txt (decimal (nOnHand item))
  , txt (decimal (nInTransit item))
  , txt (decimal (nToBuy item))
  , txt (iUnit part)
  ]
  where
    part = nComponent item
    selection = (iSku part, nToBuy item)
