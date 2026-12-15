module App.Session.Action where

import           App.Type

import           Protocol.Session


data SessionAction
  = Restore
  | Restored (Result Me)
