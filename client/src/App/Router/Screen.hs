module App.Router.Screen where

import           App.Router.Screen.Administration
import           App.Router.Screen.Directories
import           App.Router.Screen.Operations
import           App.Router.Utility
import           App.Type

import           Data.Maybe

import           GHC.Base


screen :: Page -> V p m a
screen page = fromMaybe notFound $
  operations page <|> directories page <|> administration page
