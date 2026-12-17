module App.Router.Screen.Operations.Warehouse.Stock.ProductStock (productStock) where

import           App.Router.Screen.Operations.Warehouse.Stock.ProductStock.Action
import           App.Router.Screen.Operations.Warehouse.Stock.ProductStock.Model  (ProductStockModel, initProductStockModel)
import           App.Router.Screen.Operations.Warehouse.Stock.ProductStock.Update (updateProductStock)
import           App.Router.Screen.Operations.Warehouse.Stock.ProductStock.View   (viewProductStock)
import           App.Type

import           Miso.Types                                                       (Component (..), component)


productStock :: C Page ProductStockModel ProductStockAct
productStock = (component initProductStockModel updateProductStock viewProductStock)
  { mount = Just Init
  , onPropsChanged = Just (\_ _ -> Init)
  }
