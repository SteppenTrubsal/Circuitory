module App.Router.Screen.Operations.Warehouse.Acceptance.AcceptProducts (acceptProducts) where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Warehouse.Acceptance.AcceptProducts.Action
import           App.Router.Screen.Operations.Warehouse.Acceptance.AcceptProducts.Props  (AcceptProductsProps)
import           App.Router.Screen.Operations.Warehouse.Acceptance.AcceptProducts.Update (updateAcceptProducts)
import           App.Router.Screen.Operations.Warehouse.Acceptance.AcceptProducts.View   (viewAcceptProducts)
import           App.Type

import           Miso.Types                                                              (component)


acceptProducts :: C AcceptProductsProps Editor AcceptProductsAct
acceptProducts = component emptyEditor updateAcceptProducts viewAcceptProducts
