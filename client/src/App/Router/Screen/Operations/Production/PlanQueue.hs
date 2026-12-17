module App.Router.Screen.Operations.Production.PlanQueue (planQueue) where

import           App.Router.Screen.Operations.Production.PlanQueue.Action
import           App.Router.Screen.Operations.Production.PlanQueue.Model  (PlanQueueModel, initPlanQueueModel)
import           App.Router.Screen.Operations.Production.PlanQueue.Update (updatePlanQueue)
import           App.Router.Screen.Operations.Production.PlanQueue.View   (viewPlanQueue)
import           App.Type

import           Miso.Types                                               (Component (..), component)


planQueue :: C Page PlanQueueModel PlanQueueAct
planQueue = (component initPlanQueueModel updatePlanQueue viewPlanQueue)
  { mount = Just Init
  , onPropsChanged = Just (\_ _ -> Init)
  }
