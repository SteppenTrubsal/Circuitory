module App.Router.Screen.Operations.Sales.Order.ResumeOrder.View where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Sales.Order.ResumeOrder.Action
import           App.Router.Screen.Operations.Sales.Order.ResumeOrder.Props
import           App.Type

import           Miso.Types                                                  (vprops)


viewResumeOrder :: Editor -> V ResumeOrderProps Editor ResumeOrderAct
viewResumeOrder editor = vprops $ \props ->
  renderEditor (formSpec props) editor ResumeOrderAct
