{-# LANGUAGE TemplateHaskell #-}
module App.Router.Usermenu.Model where

import           Control.Lens

import           Protocol.Session


data UMModel = UMModel
  { _currUser  :: Me
  , _menuOpen  :: Bool
  , _changePwd :: Bool
  }
  deriving (Eq)
makeLenses ''UMModel

initUMModel :: Me -> UMModel
initUMModel me = UMModel me False False
