module App where

import           App.Action
import           App.Model
import           App.Type.Miso
import           App.Update
import           App.View

import           Miso

app :: C () AppModel AppAction
app = (component initAppModel updateApp viewApp)
  { useContext = True }
