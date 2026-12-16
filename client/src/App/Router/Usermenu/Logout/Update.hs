{-# LANGUAGE OverloadedStrings #-}
module App.Router.Usermenu.Logout.Update where

import           App.Context
import           App.Router.Usermenu.Logout.Action
import           App.Router.Usermenu.Logout.Model
import           App.Type
import           App.Utility.Http
import           App.Utility.Route

import           Control.Lens

import           Miso.Effect


updateLogout :: LogoutAction -> E () LogoutModel LogoutAction
updateLogout SignOut = do
  busy   .= True
  errMsg .= ""
  io (Finished <$> request (Request "DELETE" "/auth/session" Nothing))

updateLogout (Finished reply) = case reply of
  Left (Failure code message) | code /= 401 -> do
    busy   .= False
    errMsg .= message
  _ -> do
    io_ (replace "/login")
    putContext (AppContext Guest False 0 Nothing)
