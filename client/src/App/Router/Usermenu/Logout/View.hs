{-# LANGUAGE OverloadedStrings #-}
module App.Router.Usermenu.Logout.View where

import           App.Router.Usermenu.Logout.Action
import           App.Router.Usermenu.Logout.Model
import           App.Type.Miso
import           App.Utility.Ui

import           Control.Lens

import           Miso.Html.Element                 (form_)
import           Miso.Html.Event                   (onSubmit)


viewLogout :: LogoutModel -> V () LogoutModel LogoutAction
viewLogout model =
  form_ [onSubmit SignOut]
    [ submit "Выйти" (model ^. busy)
    , if model ^. errMsg == ""
        then blank
        else alert $ model ^. errMsg
    ]
