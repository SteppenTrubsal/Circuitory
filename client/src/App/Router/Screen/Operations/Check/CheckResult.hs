module App.Router.Screen.Operations.Check.CheckResult (checkResult) where

import           App.Router.Screen.Operations.Check.CheckResult.Action
import           App.Router.Screen.Operations.Check.CheckResult.Model  (CheckResultModel, initCheckResultModel)
import           App.Router.Screen.Operations.Check.CheckResult.Update (updateCheckResult)
import           App.Router.Screen.Operations.Check.CheckResult.View   (viewCheckResult)
import           App.Type

import           Miso.Types                                            (Component (..), component)

import           Protocol                                              (DocumentNumber)


checkResult :: C DocumentNumber CheckResultModel CheckResultAct
checkResult = (component initCheckResultModel updateCheckResult viewCheckResult)
  { mount = Just Load
  , onPropsChanged = Just (\_ _ -> Load)
  }
