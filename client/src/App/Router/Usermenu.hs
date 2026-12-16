module App.Router.Usermenu where
import           App.Context
import           App.Router.Usermenu.Action
import           App.Router.Usermenu.Model
import           App.Router.Usermenu.Update (updateUsermenu)
import           App.Router.Usermenu.View   (viewUM)

import           Miso.Types

import           Protocol.Session


userMenu :: Me -> Component AppContext () UMModel UMAction
userMenu me = component (initUMModel me) updateUsermenu viewUM
