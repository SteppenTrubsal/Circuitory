module App.Router.Usermenu.Update where

import           App.Router.Usermenu.Action
import           App.Router.Usermenu.Model
import           App.Type.Miso

import           Control.Lens

import           Protocol.Session


updateUsermenu :: UMAction -> E Me UMModel UMAction
updateUsermenu Toggle         = do
  menuOpen  %= not
  changePwd .= False
updateUsermenu ChangePassword = do
  menuOpen  .= True
  changePwd .= True
updateUsermenu Close          = do
  menuOpen  .= False
  changePwd .= False
