module App.Router.Screen.Operations.Warehouse.Supplies (supplies) where

import           App.Router.Screen.Operations.Warehouse.Supplies.Action
import           App.Router.Screen.Operations.Warehouse.Supplies.Model  (SuppliesModel, initSuppliesModel)
import           App.Router.Screen.Operations.Warehouse.Supplies.Update (updateSupplies)
import           App.Router.Screen.Operations.Warehouse.Supplies.View   (viewSupplies)
import           App.Type

import           Miso.Types                                             (Component (..), component)


supplies :: C Page SuppliesModel SuppliesAct
supplies = (component initSuppliesModel updateSupplies viewSupplies)
  { mount = Just Init
  , onPropsChanged = Just (\_ _ -> Init)
  }
