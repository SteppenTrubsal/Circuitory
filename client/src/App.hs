module App where

import           App.Action
import           App.Model
import           App.Update
import           App.View

import           Miso

app :: Component context props AppModel AppAction
app = component (initAppModel 0) updateApp viewApp
