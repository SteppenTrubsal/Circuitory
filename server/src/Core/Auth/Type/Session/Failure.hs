module Core.Auth.Type.Session.Failure where

import           Data.Time (UTCTime)


data Failure = Failure
  { attempts    :: Int
  , lockedUntil :: UTCTime
  }
