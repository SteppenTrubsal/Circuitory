module App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob (assignJob) where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.Action
import           App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.Props  (AssignJobProps)
import           App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.Update (updateAssignJob)
import           App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.View   (viewAssignJob)
import           App.Type

import           Miso.Types                                                          (component)


assignJob :: C AssignJobProps Editor AssignJobAct
assignJob = component emptyEditor updateAssignJob viewAssignJob
