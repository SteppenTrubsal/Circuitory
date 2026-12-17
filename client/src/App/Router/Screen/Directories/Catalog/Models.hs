module App.Router.Screen.Directories.Catalog.Models (models) where

import           App.Router.Screen.Directories.Catalog.Models.Action
import           App.Router.Screen.Directories.Catalog.Models.Model  (initModelsModel, ModelsModel)
import           App.Router.Screen.Directories.Catalog.Models.Update
import           App.Router.Screen.Directories.Catalog.Models.View
import           App.Type

import           Miso.Types                                          (Component (..), component)


models :: C Page ModelsModel ModelsAct
models = (component initModelsModel updateModels viewModels)
  { mount = Just Init
  , onPropsChanged = Just (\_ _ -> Init)
  }
