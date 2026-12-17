module App.Router.Screen.Directories.Catalog.PartForm (partForm) where

import           App.Router.Screen.Directories.Catalog.PartForm.Action
import           App.Router.Screen.Directories.Catalog.PartForm.Props  (PartFormProps)
import           App.Router.Screen.Directories.Catalog.PartForm.Update
import           App.Router.Screen.Directories.Catalog.PartForm.View
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Types                                            (component)


partForm :: C PartFormProps Editor PartFormAct
partForm = component emptyEditor updatePartForm viewPartForm
