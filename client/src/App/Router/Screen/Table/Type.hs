{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Table.Type where

import           Data.Text (Text)


data Filters = Filters
  { search   :: Text
  , choice   :: Text
  , onlyLate :: Bool
  , startDay :: Text
  , endDay   :: Text
  }
  deriving (Eq)

data FilterAction
  = Search Text
  | Choose Text
  | ToggleLate
  | FromDay Text
  | ToDay Text
  | Reset

initial :: Filters
initial = Filters "" "" False "" ""
