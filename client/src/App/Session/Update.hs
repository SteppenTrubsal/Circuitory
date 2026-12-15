{-# LANGUAGE OverloadedStrings #-}
module App.Session.Update where

import           App.Context
import           App.Session.Action
import           App.Session.Model
import           App.Type
import           App.Utility.Http

import           Control.Lens

import           Miso.Effect


updateSession :: SessionAction -> Effect AppContext () SessionModel SessionAction
updateSession Restore         = io $
  Restored <$> readApi "/auth/session"
updateSession (Restored resp) = modifyContext_ $ do
  authState .= case resp of
    Right me             -> Authed me
    Left (Failure 401 _) -> Guest
    Left (Failure _ msg) -> Unavailable msg
