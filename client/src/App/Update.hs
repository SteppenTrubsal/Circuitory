module App.Update where

import           App.Action
import           App.Context
import           App.Model
import           App.Type.Miso

import           Control.Lens

import           Miso.Effect

updateApp :: AppAction -> E () AppModel AppAction
updateApp Retry   = modifyContext_ $ authState .= Checking
updateApp Dismiss = modifyContext_ $ notice .= Nothing
