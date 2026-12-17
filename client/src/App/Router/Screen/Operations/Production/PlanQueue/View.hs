{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Production.PlanQueue.View where

import           App.Router.Screen.Operations.Production.PlanQueue.Action
import           App.Router.Screen.Operations.Production.PlanQueue.Model
import           App.Router.Screen.Shared.Doc                             (yesNo)
import           App.Router.Screen.Table                                  (listing)
import           App.Type
import           App.Utility

import           Control.Lens                                             ((^.))

import           Data.Text                                                (Text)

import           Protocol.Production


viewPlanQueue :: PlanQueueModel -> V Page PlanQueueModel PlanQueueAct
viewPlanQueue model = remote Load (model ^. planningQueue) $ \rows ->
  listing
    (model ^. filters)
    Filter
    Load
    "Нет заказов к планированию"
    []
    False
    ["Заказ", "Модель", "Срок", "Заказано", "Покрыто", "К выпуску", "Утверждён состав", "Пауза"]
    (map planRow rows)

planRow :: Planning -> (Text, Text, Bool, [V p m a])
planRow item =
  ( str (pOrderNumber item) <> " " <> device (pModel item)
  , ""
  , False
  , [ orderLink (pOrderNumber item)
    , txt (device (pModel item))
    , txt (day (pDueOn item))
    , quantity (pQuantity item)
    , quantity (pCoveredQty item)
    , quantity (pToPlanQty item)
    , txt (yesNo (pHasReleasedBom item))
    , pause (pPauseReason item)
    ]
  )
