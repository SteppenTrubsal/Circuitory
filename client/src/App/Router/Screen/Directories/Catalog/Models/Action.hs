module App.Router.Screen.Directories.Catalog.Models.Action where

import           App.Router.Screen.Table.Type
import           App.Type

import           Protocol.Catalog


data ModelsAct
  = Init
  | Load
  | Received (Result [DeviceSummary])
  | Filter FilterAction
