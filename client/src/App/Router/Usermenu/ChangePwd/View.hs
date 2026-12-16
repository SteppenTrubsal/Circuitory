{-# LANGUAGE OverloadedStrings #-}
module App.Router.Usermenu.ChangePwd.View where

import           App.Router.Usermenu.ChangePwd.Action
import           App.Router.Usermenu.ChangePwd.Model
import           App.Type.Miso
import           App.Utility.Ui

import           Control.Lens

import           Miso.Html.Element
import           Miso.Html.Event
import           Miso.Html.Property                   (autocomplete_, required_)


viewChangePwd :: ChangePwdModel -> V () ChangePwdModel PasswordChangeAction
viewChangePwd model =
  form_ [onSubmit Save]
    [ field "Текущий пароль" (password "current-password" (model ^. currPwd) Old)
    , field "Новый пароль"   (password "new-password" (model ^. newPwd) New)
    , field "Повторите пароль" (password "new-password" (model ^. confirm) Repeat)
    , if model ^. errMsg == ""
        then blank
        else alert $ model ^. errMsg
    , submit "Сохранить" (model ^. busy)
    ]
  where
    password key val chng =
      input "password" val chng [autocomplete_ key, required_ True]
