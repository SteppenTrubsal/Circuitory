{-# LANGUAGE TemplateHaskell #-}
module App.Router.Usermenu.Model where

import           Control.Lens


data UMModel = UMModel
  { _menuOpen  :: Bool
  , _changePwd :: Bool
  }
  deriving (Eq)
makeLenses ''UMModel

initUMModel :: UMModel
initUMModel = UMModel False False
