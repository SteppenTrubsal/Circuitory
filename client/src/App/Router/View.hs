{-# LANGUAGE OverloadedStrings #-}
module App.Router.View where

import           App.Router.Action
import           App.Router.Model
import           App.Router.Screen
import           App.Router.Usermenu
import           App.Router.Utility
import           App.Type.Miso
import           App.Utility

import           Control.Lens

import           Miso.Html.Element   hiding (data_)
import           Miso.Html.Event
import           Miso.Html.Property
import           Miso.Prelude        hiding (model, page, screen)

import           Protocol.Session


viewRouter :: RouterModel -> V Me RouterModel RouterAction
viewRouter model = vprops $ \me ->
  case model ^. currUri of
    Nothing  -> blank
    Just uri ->
      div_ [css (if open then "shell menu-open" else "shell")]
        [ header_ [css "topbar"]
          [ button_ [css "mobile-nav",onClick ToggleMenu]
              ["Разделы"]

          , a_ [ href_ (ms ("/" <> home me))
               , data_ "spa" ""
               , css "identity"
               ]
               [ span_ [css "symbol"] ["C"]
               , "Circuitory"
               ]

          , span_ [css "subtitle"] ["Учёт производства"]

          , mountWithProps_ "user" me userMenu
          ]

        , sidebar page

        , main_ [css "workspace"]
            [ vfrag_ key [if allowed page then screen page else denied] ]
        ]
      where
        open = model ^. menuOpen
        page = pageAt me uri
        key  = ms (str uri)
