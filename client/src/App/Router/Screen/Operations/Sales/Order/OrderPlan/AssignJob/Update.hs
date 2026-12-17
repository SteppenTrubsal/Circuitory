module App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.Update where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.Action
import           App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.Props
import           App.Type

import           Miso.Effect                                                         (getProps)
import           Miso.State                                                          (get)


updateAssignJob :: AssignJobAct -> E AssignJobProps Editor AssignJobAct
updateAssignJob (AssignJobAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id AssignJobAct action
