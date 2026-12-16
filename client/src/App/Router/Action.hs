module App.Router.Action where

import           Miso.Types (URI)

data RouterAction
  = Init
  | Location URI
  | ToggleMenu
