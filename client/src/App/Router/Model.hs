{-# LANGUAGE TemplateHaskell #-}
module App.Router.Model where

import           Control.Lens

import           Miso.Subscription

data RouterModel = RouterModel
  { _currUri  :: Maybe URI
  , _menuOpen :: Bool
  }
  deriving (Eq)
makeLenses ''RouterModel

initRouterModel :: RouterModel
initRouterModel = RouterModel
  Nothing
  False
