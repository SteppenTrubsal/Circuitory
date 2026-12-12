{-# LANGUAGE LambdaCase #-}
{-# LANGUAGE OverloadedStrings #-}
module Counter where

import Miso
  ( Component, Effect, View, component
  , vfrag, text, startApp, defaultEvents
  )
import Miso.Lens (this, (+=), (-=))
import Miso.String (ms)
import Miso.Html.Element (button_)
import Miso.Html.Event (onClick)


counter :: IO ()
counter = startApp defaultEvents counterC


data Action = Add | Subtract

counterC
  :: Component context props Int Action
counterC = component m u v
  where
    m :: Int
    m = 0

    u :: Action
      -> Effect context props Int Action
    u = \case
      Add      -> this += 1
      Subtract -> this -= 1

    v :: Int
      -> View context props Int Action
    v n = vfrag
      [ button_ [ onClick Subtract ] [ "−" ]
      , text (ms n)
      , button_ [ onClick Add ] [ "+" ]
      ]
