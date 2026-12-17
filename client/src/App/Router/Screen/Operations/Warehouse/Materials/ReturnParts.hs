module App.Router.Screen.Operations.Warehouse.Materials.ReturnParts (returnParts) where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Warehouse.Materials.ReturnParts.Action
import           App.Router.Screen.Operations.Warehouse.Materials.ReturnParts.Props  (ReturnPartsProps)
import           App.Router.Screen.Operations.Warehouse.Materials.ReturnParts.Update (updateReturnParts)
import           App.Router.Screen.Operations.Warehouse.Materials.ReturnParts.View   (viewReturnParts)
import           App.Type

import           Miso.Types                                                          (component)


returnParts :: C ReturnPartsProps Editor ReturnPartsAct
returnParts = component emptyEditor updateReturnParts viewReturnParts
