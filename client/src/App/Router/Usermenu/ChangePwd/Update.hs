{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE MultiWayIf #-}
{-# LANGUAGE FlexibleContexts #-}
module App.Router.Usermenu.ChangePwd.Update where

import           App.Context
import           App.Router.Usermenu.ChangePwd.Action
import           App.Router.Usermenu.ChangePwd.Model
import           App.Type
import           App.Utility.Http

import           Control.Lens                         (use, (.=))

import qualified Data.Text                            as T

import           Miso.Effect
import           Miso.State

import           Protocol.Session                     (PasswordChange (PasswordChange))


updatePassword :: PasswordChangeAction -> E () ChangePwdModel PasswordChangeAction
updatePassword (Old x)        = do
  busy    .= False
  errMsg  .= ""
  currPwd .= x

updatePassword (New x)        = do
  busy   .= False
  errMsg .= ""
  newPwd .= x

updatePassword (Repeat x)     = do
  busy    .= False
  errMsg  .= ""
  confirm .= x

updatePassword Save           = do
  isBusy   <- use busy
  password <- use newPwd
  repeated <- use confirm

  if | isBusy ->
         pure ()
     | T.length password < 8 ->
         warn "Минимум 8 символов"
     | password /= repeated ->
         warn "Пароли не совпадают"
     | otherwise ->
         save
  where
    warn msg = do
      busy   .= False
      errMsg .= msg


updatePassword (Finished (Left (Failure 401 msg))) =
  handleAccess (Left (Failure 401 msg))
updatePassword (Finished (Left (Failure _ msg)))   = do
  busy   .= False
  errMsg .= msg
updatePassword (Finished (Right _))                = do
  put initChangePwdModel
  modifyContext_ $ do
    notice .= Just "Пароль изменён"


save :: E () ChangePwdModel PasswordChangeAction
save = do
  busy   .= True
  errMsg .= ""
  curr <- use currPwd
  new' <- use newPwd

  let body = PasswordChange curr new'

  io (Finished <$> request (payload "PUT" "/auth/session/password" body))
