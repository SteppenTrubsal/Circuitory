module App.Login.Action where

import           App.Type

import           Data.Text        (Text)

import           Miso.Types

import           Protocol.Session

data LoginAction
  = Prepare
  | Prepared URI
  | Username Text
  | Password Text
  | SignIn
  | Finished (Result Me)
