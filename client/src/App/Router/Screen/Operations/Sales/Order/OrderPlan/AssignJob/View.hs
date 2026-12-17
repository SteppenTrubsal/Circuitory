{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.View where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.Action
import           App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.Norms
import           App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.Props
import           App.Type
import           App.Utility                                                         (blank, str)

import           Miso.String                                                         (ms)
import           Miso.Types                                                          (mountWithProps_, vprops)


viewAssignJob :: Editor -> V AssignJobProps Editor AssignJobAct
viewAssignJob editor = vprops $ \props ->
  renderEditorWith (formSpec props) editor AssignJobAct $
    case integerField values "bom" of
      Left _  -> blank
      Right n -> mountWithProps_ (ms (str n)) (BomAddress (modelCode props) n) norms
  where
    Draft values _ = draft editor
