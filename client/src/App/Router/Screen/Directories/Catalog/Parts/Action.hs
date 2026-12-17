module App.Router.Screen.Directories.Catalog.Parts.Action where

import           App.Router.Screen.Table.Type
import           App.Type

import           Protocol.Catalog


data PartsAct
  = Init
  | Load
  | Received (Result [Part])
  | Filter FilterAction
