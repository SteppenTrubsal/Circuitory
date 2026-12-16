module App.Router where
import           App.Context
import           App.Router.Action
import           App.Router.Model
import           App.Router.Update
import           App.Router.View

import           Miso.Subscription
import           Miso.Types

import           Protocol.Session



router :: Me -> Component AppContext () RouterModel RouterAction
router me = (component (initRouterModel me) updateRouter viewRouter)
  { mount = Just Init, subs = [uriSub Location] }
