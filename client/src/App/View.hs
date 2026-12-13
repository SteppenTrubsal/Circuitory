{-# LANGUAGE OverloadedStrings #-}
module App.View where

import           App.Action
import           App.Model

import           Control.Lens

import           Miso.Html.Element
import           Miso.Html.Event
import           Miso.Html.Property
import           Miso.Types

viewApp :: AppModel -> View context props AppModel AppAction
viewApp appMod = vfrag
      [ button_
          [ onClick Add, id_ "add" ]
          [ "+" ]
      , text (ms (appMod ^. m))
      , button_
          [ onClick Sub, id_ "subtract" ]
          [ "-" ]
      ]
