{-# LANGUAGE OverloadedStrings #-}
module App.Login.View where

import           App.Login.Action
import           App.Login.Model
import           App.Type.Miso
import           App.Utility.Ui

import           Control.Lens

import           Miso.Html.Element
import           Miso.Html.Event
import           Miso.Html.Property (autocomplete_, autofocus_, required_)

viewLogin :: LoginModel -> V () LoginModel LoginAction
viewLogin model = main_ [css "auth"]
  [ box "login"
    [ box "identity" [span_ [css "symbol"] ["C"],"Circuitory"]
    , h1_ [] ["Вход для сотрудников"]
    , form_ [onSubmit SignIn] (forma model)
    ]
  ]

forma :: LoginModel -> [V () LoginModel LoginAction]
forma model =
  [ field "Логин"
    ( input "text" (model ^. name) Username
      [ required_ True
      , autocomplete_ "username"
      , autofocus_ True
      ]
    )

  , field "Пароль"
    ( input "password" (model ^. pwd) Password
      [ required_ True
      , autocomplete_ "current-password"
      ]
    )

  , if (model ^. err) == ""
    then blank
    else alert $ model ^. err

  , submit "Войти" $ model ^. busy
  ]
