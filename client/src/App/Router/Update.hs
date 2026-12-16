module App.Router.Update where

import           App.Context
import           App.Router.Action
import           App.Router.Model
import           App.Type.Miso

import           Control.Lens

import           Miso.Effect
import           Miso.Subscription (getURI)

import           Protocol.Session



updateRouter :: RouterAction -> E Me RouterModel RouterAction
updateRouter Init           = io $
  Location <$> getURI
updateRouter ToggleMenu     = do
  menuOpen %= not
updateRouter (Location uri) = do
  previous <- currUri <<?= uri
  menuOpen .= False

  case previous of
    Just old | old /= uri -> modifyContext_ $ do
      notice       .= Nothing
      accesRetried .= False
    _ -> pure ()
