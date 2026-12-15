module App.Context where

import           Data.Text        (Text)

import           Protocol.Session

data AppContext = AppContext
  { authState    :: SessionState
  , accesRetried :: Bool
  , revision     :: Int
  , notice       :: Maybe Text
  }
  deriving (Eq)

data SessionState
  = Checking
  | Guest
  | Authed Me
  | Unavailable Text
  deriving (Eq)


initContext :: AppContext
initContext = AppContext
  Checking
  False
  0
  Nothing
