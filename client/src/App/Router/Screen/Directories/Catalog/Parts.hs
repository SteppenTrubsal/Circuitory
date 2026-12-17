module App.Router.Screen.Directories.Catalog.Parts (parts) where

import           App.Router.Screen.Directories.Catalog.Parts.Action
import           App.Router.Screen.Directories.Catalog.Parts.Model  (initPartsModel, PartsModel)
import           App.Router.Screen.Directories.Catalog.Parts.Update
import           App.Router.Screen.Directories.Catalog.Parts.View
import           App.Type

import           Miso.Types                                         (Component (..), component)


parts :: C Page PartsModel PartsAct
parts = (component initPartsModel updateParts viewParts)
  { mount = Just Init
  , onPropsChanged = Just (\_ _ -> Init)
  }
