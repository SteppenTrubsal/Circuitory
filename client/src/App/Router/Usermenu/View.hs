{-# LANGUAGE OverloadedStrings #-}
module App.Router.Usermenu.View where

import           App.Router.Usermenu.Action
import           App.Router.Usermenu.ChangePwd
import           App.Router.Usermenu.Logout
import           App.Router.Usermenu.Model
import           App.Type
import           App.Utility

import           Control.Lens                  ((^.))

import           Miso.Html.Element
import           Miso.Html.Event
import           Miso.Types                    (vprops, (+>))

import           Protocol.Session

viewUM :: UMModel -> V Me UMModel UMAction
viewUM model =
  box "user"
    [ usname
    , if model ^. menuOpen
        then dropdown model
        else blank
    ]

usname :: V Me UMModel UMAction
usname = vprops $ \me ->
  button_
    [ css "user-name"
    , onClick Toggle
    ]
    [ txt (me ^. mName)
    , " ▾"
    ]

dropdown :: UMModel -> V Me UMModel UMAction
dropdown model = vprops $ \me ->
  box "dropdown"
    [ strong_ [] [txt (me ^. mName)]

    , ul_ []
      [ li_ [] [txt name]
      | (code, name) <- roles
      , has me code
      ]

    , if model ^. changePwd
        then "password" +> changePasswd
        else button "Сменить пароль" ChangePassword

    , "logout" +> logout

    , button "Закрыть" Close
    ]
