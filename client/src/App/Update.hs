module App.Update where

import           App.Action
import           App.Context
import           App.Model

import           Miso.Effect

updateApp :: AppAction -> Effect AppContext () AppModel AppAction
updateApp Retry   = modifyContext $ \c -> c { authState = Checking }
updateApp Dismiss = modifyContext $ \c -> c { notice = Nothing }
