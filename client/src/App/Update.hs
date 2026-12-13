module App.Update where

import           App.Action
import           App.Model

import           Control.Lens

import           Miso.Effect

updateApp :: AppAction -> Effect context props AppModel AppAction
updateApp Add = m += 1
updateApp Sub = m -= 1
