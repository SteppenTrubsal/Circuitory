module App.Router.Screen.Operations.Warehouse.Stock.PartStock (partStock) where

import           App.Router.Screen.Operations.Warehouse.Stock.PartStock.Action
import           App.Router.Screen.Operations.Warehouse.Stock.PartStock.Model  (PartStockModel, initPartStockModel)
import           App.Router.Screen.Operations.Warehouse.Stock.PartStock.Update (updatePartStock)
import           App.Router.Screen.Operations.Warehouse.Stock.PartStock.View   (viewPartStock)
import           App.Type

import           Miso.Types                                                    (Component (..), component)


partStock :: C Page PartStockModel PartStockAct
partStock = (component initPartStockModel updatePartStock viewPartStock)
  { mount = Just Init
  , onPropsChanged = Just (\_ _ -> Init)
  }
