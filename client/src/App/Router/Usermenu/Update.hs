module App.Router.Usermenu.Update where

import           App.Context
import           App.Router.Usermenu.Action
import           App.Router.Usermenu.Model

import           Control.Lens

import           Miso.Effect


updateUsermenu :: UMAction -> Effect AppContext () UMModel UMAction
updateUsermenu Toggle         = do
  menuOpen  %= not
  changePwd .= False
updateUsermenu ChangePassword = do
  menuOpen  .= True
  changePwd .= True
updateUsermenu Close          = do
  menuOpen  .= False
  changePwd .= False
