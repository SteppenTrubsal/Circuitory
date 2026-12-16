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

import           Protocol.Session

viewUM :: UMModel -> V UMModel UMAction
viewUM model
  = box "user"
    [ usname model
    , if not (model ^. menuOpen)
        then blank
        else dropdown model
    ]

usname :: UMModel -> V UMModel UMAction
usname model =
  button_
    [ css "user-name"
    , onClick Toggle
    ]
    [ txt (model ^. currUser . mName)
    , " ▾"
    ]

dropdown :: UMModel -> V UMModel UMAction
dropdown model =
  box "dropdown"
    [ strong_ [] [txt (model ^. currUser . mName)]

    , ul_ []
      [ li_ [] [txt name]
      | (code, name) <- roles
      , has (model ^. currUser) code
      ]

    , if model ^. changePwd
        then "password" +> changePasswd
        else button "Сменить пароль" ChangePassword

    , "logout" +> logout

    , button "Закрыть" Close
    ]
