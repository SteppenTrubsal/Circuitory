module App.Router.Screen.Operations.Warehouse.Materials (materials) where

import           App.Router.Screen.Operations.Warehouse.Materials.Action
import           App.Router.Screen.Operations.Warehouse.Materials.Model  (MaterialsModel, initMaterialsModel)
import           App.Router.Screen.Operations.Warehouse.Materials.Update (updateMaterials)
import           App.Router.Screen.Operations.Warehouse.Materials.View   (viewMaterials)
import           App.Type

import           Miso.Types                                              (Component (..), component)


materials :: C Page MaterialsModel MaterialsAct
materials = (component initMaterialsModel updateMaterials viewMaterials)
  { mount = Just Init
  , onPropsChanged = Just (\_ _ -> Init)
  }
