module App.Router.Screen.Operations.Sales.Order.ResumeOrder.Update where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Sales.Order.ResumeOrder.Action
import           App.Router.Screen.Operations.Sales.Order.ResumeOrder.Props
import           App.Type

import           Miso.Effect                                                 (getProps)
import           Miso.State                                                  (get)


updateResumeOrder :: ResumeOrderAct -> E ResumeOrderProps Editor ResumeOrderAct
updateResumeOrder (ResumeOrderAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id ResumeOrderAct action
