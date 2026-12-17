module App.Router.Screen.Operations.Warehouse.Acceptance (acceptance) where

import           App.Router.Screen.Operations.Warehouse.Acceptance.Action
import           App.Router.Screen.Operations.Warehouse.Acceptance.Model  (AcceptanceModel, initAcceptanceModel)
import           App.Router.Screen.Operations.Warehouse.Acceptance.Update (updateAcceptance)
import           App.Router.Screen.Operations.Warehouse.Acceptance.View   (viewAcceptance)
import           App.Type

import           Miso.Types                                               (Component (..), component)


acceptance :: C Page AcceptanceModel AcceptanceAct
acceptance = (component initAcceptanceModel updateAcceptance viewAcceptance)
  { mount = Just Init
  , onPropsChanged = Just (\_ _ -> Init)
  }
