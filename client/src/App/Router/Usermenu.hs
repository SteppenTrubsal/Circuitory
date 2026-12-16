module App.Router.Usermenu where

import           App.Router.Usermenu.Action
import           App.Router.Usermenu.Model
import           App.Router.Usermenu.Update (updateUsermenu)
import           App.Router.Usermenu.View   (viewUM)
import           App.Type.Miso

import           Miso.Types

import           Protocol.Session


userMenu :: C Me UMModel UMAction
userMenu = component initUMModel updateUsermenu viewUM
