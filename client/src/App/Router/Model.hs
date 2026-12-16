{-# LANGUAGE TemplateHaskell #-}
module App.Router.Model where

import           Control.Lens

import           Miso.Subscription

import           Protocol.Session


data RouterModel = RouterModel
  { _currUser :: Me
  , _currUri  :: Maybe URI
  , _menuOpen :: Bool
  }
  deriving (Eq)
makeLenses ''RouterModel

initRouterModel :: Me -> RouterModel
initRouterModel me = RouterModel
  me
  Nothing
  False
