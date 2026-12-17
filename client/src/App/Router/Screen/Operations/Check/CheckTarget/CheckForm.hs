module App.Router.Screen.Operations.Check.CheckTarget.CheckForm (checkForm) where

import           App.Router.Screen.Editor                                        (Edit (Open))
import           App.Router.Screen.Operations.Check.CheckTarget.CheckForm.Action
import           App.Router.Screen.Operations.Check.CheckTarget.CheckForm.Model  (CheckFormModel, initCheckFormModel)
import           App.Router.Screen.Operations.Check.CheckTarget.CheckForm.Props  (CheckFormProps)
import           App.Router.Screen.Operations.Check.CheckTarget.CheckForm.Update (updateCheckForm)
import           App.Router.Screen.Operations.Check.CheckTarget.CheckForm.View   (viewCheckForm)
import           App.Type

import           Miso.Types                                                      (Component (..), component)


checkForm :: C CheckFormProps CheckFormModel CheckFormAct
checkForm = (component initCheckFormModel updateCheckForm viewCheckForm)
  { mount = Just (CheckFormAct Open)
  , onPropsChanged = Just (\_ _ -> CheckFormAct Open)
  }
