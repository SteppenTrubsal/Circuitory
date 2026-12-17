{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Sales.Order.OrderPlan.View where

import           App.Router.Screen.Operations.Sales.Order.OrderPlan.Action
import           App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob
import           App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.Props (AssignJobProps (AssignJobProps))
import           App.Router.Screen.Operations.Sales.Order.OrderPlan.Model
import           App.Router.Screen.Operations.Sales.Order.Props
import           App.Type
import           App.Utility

import           Control.Lens                                                       ((^.))

import           Miso.Html.Element                                                  (h3_)
import           Miso.String                                                        (ms)
import           Miso.Types                                                         (mountWithProps_, vfrag, vprops)

import           Protocol                                                           (Device (..))
import           Protocol.Production


viewOrderPlan :: OrderPlanModel -> V OrderSectionProps OrderPlanModel OrderPlanAct
viewOrderPlan model = vprops $ \props -> remote Load (model ^. positions) $ \rows ->
  vfrag (map (planPosition props) rows)

planPosition :: OrderSectionProps -> PlanningPosition -> V p m a
planPosition props item = box "group"
  [ h3_ [] [txt (device (ppModel item))]
  , facts [("Покрыто", str (ppCoveredQty item)), ("К выпуску", str (ppToPlanQty item))]
  , planAction props item (ppAction item)
  , table ["Партия", "Версия", "Исполнитель", "План", "Факт", "Годно", "Списано", "Статус"]
      (map jobRow (ppJobs item))
  ]

planAction :: OrderSectionProps -> PlanningPosition -> PlanningAction -> V p m a
planAction _ _ Covered = hint "Объём покрыт"
planAction props _ _ | not (actionsEnabled props) = hint "Планирование недоступно"
planAction _ _ PlanningUnavailable = hint "Планирование недоступно"
planAction _ item NeedsBom =
  link ("/models/" <> encodeParam (dCode (ppModel item))) "Утвердите состав"
planAction props item (CanPlan versions) =
  mountWithProps_ (ms ("plan" <> encodeParam code)) jobProps assignJob
  where
    code = dCode (ppModel item)
    jobProps = AssignJobProps (sectionNumber props) code (ppToPlanQty item) versions

jobRow :: PlanJob -> [V p m a]
jobRow item =
  [ jobLink (pjNumber item)
  , quantity (pjVersionNo item)
  , txt (pjAssigneeName item)
  , quantity (pjPlannedQty item)
  , quantity (pjProducedQty item)
  , quantity (pjGoodQty item)
  , quantity (pjScrapQty item)
  , status (pjStatus item)
  ]
