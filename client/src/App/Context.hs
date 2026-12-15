{-# LANGUAGE TemplateHaskell #-}
module App.Context where

import           Control.Lens

import           Data.Text        (Text)

import           Protocol.Session


data SessionState
  = Checking
  | Guest
  | Authed Me
  | Unavailable Text
  deriving (Eq)

data AppContext = AppContext
  { _authState    :: SessionState
  , _accesRetried :: Bool
  , _revision     :: Int
  , _notice       :: Maybe Text
  }
  deriving (Eq)
makeLenses ''AppContext

initContext :: AppContext
initContext = AppContext
  Checking
  False
  0
  Nothing
