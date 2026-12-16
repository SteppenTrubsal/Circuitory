module App.Router where

import           App.Router.Action
import           App.Router.Model
import           App.Router.Update
import           App.Router.View
import           App.Type.Miso

import           Miso.Subscription
import           Miso.Types

import           Protocol.Session



router :: C Me RouterModel RouterAction
router = (component initRouterModel updateRouter viewRouter)
  { mount = Just Init
  , subs = [uriSub Location]
  }
