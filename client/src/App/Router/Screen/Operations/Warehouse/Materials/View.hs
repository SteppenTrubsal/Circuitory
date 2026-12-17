{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Warehouse.Materials.View where

import           App.Router.Screen.Operations.Warehouse.Materials.Action
import           App.Router.Screen.Operations.Warehouse.Materials.Issue
import           App.Router.Screen.Operations.Warehouse.Materials.Model
import           App.Router.Screen.Operations.Warehouse.Materials.ReturnParts
import           App.Router.Screen.Shared
import           App.Router.Screen.Table                                      (listing)
import           App.Type
import           App.Utility

import           Control.Lens                                                 ((^.))

import           Data.Maybe                                                   (isNothing)
import           Data.Text                                                    (Text)
import qualified Data.Text                                                    as T

import           Miso.String                                                  (ms)
import           Miso.Types                                                   (mountWithProps_, vfrag)

import           Protocol                                                     (Item (..))
import           Protocol.Warehouse


viewMaterials :: MaterialsModel -> V Page MaterialsModel MaterialsAct
viewMaterials model = remote Load (model ^. materials) $ \rows ->
  listing
    (model ^. filters)
    Filter
    Load
    "Нет материалов к выдаче или возврату"
    [("", "Все"), ("job", "Сборка"), ("rework", "Доработка")]
    False
    ["Задание", "Заказ", "Исполнитель", "Статус", "Компонент", "Нужно", "На складе", "Выдано", "Возвращено", "Можно вернуть", "Действия"]
    (map materialRow rows)

materialRow :: IssueLine -> (Text, Text, Bool, [V p m a])
materialRow item =
  ( T.unwords [str (ilOrderNumber item), workLabel work, ilAssigneeName item, itemName (ilComponent item)]
  , workKind work
  , False
  , [ txt (workLabel work)
    , orderLink (ilOrderNumber item)
    , txt (ilAssigneeName item)
    , vfrag [workStatus work, pause (ilPauseReason item)]
    , txt (itemName (ilComponent item))
    , txt (maybe "-" decimal (ilRequiredQty item))
    , txt (decimal (ilOnHand item))
    , txt (decimal (ilIssuedQty item))
    , txt (decimal (ilReturnedQty item))
    , txt (decimal (ilReturnLimit item))
    , materialActions item
    ]
  )
  where
    work = ilWork item

materialActions :: IssueLine -> V p m a
materialActions item = box "actions" $
  [mountWithProps_ (ms ("issue-" <> key)) item issue | canIssue] ++
  [mountWithProps_ (ms ("return-" <> key)) item returnParts | ilCanReturn item]
  where
    key = workPath (ilWork item) <> "-" <> encodeParam (iSku (ilComponent item))
    canIssue = ilCanIssue item && isNothing (ilPauseReason item) && not (workPaused (ilWork item))
