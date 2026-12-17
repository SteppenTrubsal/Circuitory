{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Table.Utility where

import           App.Router.Screen.Table.Type
import           App.Type
import           App.Utility

import           Control.Monad                (void)

import           Miso.DSL                     (jsg1)
import           Miso.String                  (ms)

fromPage :: Page -> Filters
fromPage page = Filters (decodeSearch (param page "q")) (param page "filter")
  (param page "late" == "1") (param page "from") (param page "to")

apply :: FilterAction -> Filters -> Filters
apply (Search q) f  = f { search = q }
apply (Choose s) f  = f { choice = s }
apply ToggleLate f  = f { onlyLate = not (onlyLate f) }
apply (FromDay d) f = f { startDay = d }
apply (ToDay d) f   = f { endDay = d }
apply Reset _       = initial

saveFilters :: Filters -> IO ()
saveFilters f = void $ jsg1 "saveListFilters"
  (map ms
    [ search f
    , choice f
    , if onlyLate f
        then "1"
        else ""
    , startDay f
    , endDay f
    ]
  )
