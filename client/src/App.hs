module App where

import           App.Action
import           App.Context
import           App.Model
import           App.Update
import           App.View

import           Miso

app :: Component AppContext () AppModel AppAction
app = (component initAppModel updateApp viewApp)
  { useContext = True }
