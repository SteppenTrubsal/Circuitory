module App.Router.Screen.Operations.Check.CheckTarget (checkTarget) where

import           App.Router.Screen.Operations.Check.CheckTarget.Action
import           App.Router.Screen.Operations.Check.CheckTarget.Model  (CheckTargetModel, initCheckTargetModel)
import           App.Router.Screen.Operations.Check.CheckTarget.Update (updateCheckTarget)
import           App.Router.Screen.Operations.Check.CheckTarget.View   (viewCheckTarget)
import           App.Type

import           Miso.Types                                            (Component (..), component)


checkTarget :: C WorkRoute CheckTargetModel CheckTargetAct
checkTarget = (component initCheckTargetModel updateCheckTarget viewCheckTarget)
  { mount = Just Load
  , onPropsChanged = Just (\_ _ -> Load)
  }
