module App.Router.Screen.Operations.Sales.Order.ResumeOrder (resumeOrder) where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Sales.Order.ResumeOrder.Action
import           App.Router.Screen.Operations.Sales.Order.ResumeOrder.Props  (ResumeOrderProps)
import           App.Router.Screen.Operations.Sales.Order.ResumeOrder.Update (updateResumeOrder)
import           App.Router.Screen.Operations.Sales.Order.ResumeOrder.View   (viewResumeOrder)
import           App.Type

import           Miso.Types                                                  (component)


resumeOrder :: C ResumeOrderProps Editor ResumeOrderAct
resumeOrder = component emptyEditor updateResumeOrder viewResumeOrder
