module App.Router.Screen.Operations.Warehouse.Shipping (shipping) where

import           App.Router.Screen.Operations.Warehouse.Shipping.Action
import           App.Router.Screen.Operations.Warehouse.Shipping.Model  (ShippingModel, initShippingModel)
import           App.Router.Screen.Operations.Warehouse.Shipping.Update (updateShipping)
import           App.Router.Screen.Operations.Warehouse.Shipping.View   (viewShipping)
import           App.Type

import           Miso.Types                                             (Component (..), component)


shipping :: C Page ShippingModel ShippingAct
shipping = (component initShippingModel updateShipping viewShipping)
  { mount = Just Init
  , onPropsChanged = Just (\_ _ -> Init)
  }
