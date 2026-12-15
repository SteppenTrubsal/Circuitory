module App.Type.Result where

import           Data.Text (Text)


data Failure = Failure Int Text
  deriving (Eq)

type Result a = Either Failure a


data Remote a
  = Loading
  | Loaded a
  | Failed Failure
  deriving (Eq)
