module App.Router.Screen.Operations.Purchasing.Needs (needs) where

import           App.Router.Screen.Operations.Purchasing.Needs.Action
import           App.Router.Screen.Operations.Purchasing.Needs.Model  (NeedsModel, initNeedsModel)
import           App.Router.Screen.Operations.Purchasing.Needs.Update (updateNeeds)
import           App.Router.Screen.Operations.Purchasing.Needs.View   (viewNeeds)
import           App.Type

import           Miso.Types                                           (Component (..), component)


needs :: C () NeedsModel NeedsAct
needs = (component initNeedsModel updateNeeds viewNeeds)
  { mount = Just Load
  }
