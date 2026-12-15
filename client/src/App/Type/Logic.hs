module App.Type.Logic where

import           Data.Text        (Text)

import           Protocol
import           Protocol.Session


data WorkRoute
  = JobRoute DocumentNumber
  | ReworkRoute DocumentNumber
  deriving (Eq)

data BomAddress = BomAddress Text Int
  deriving (Eq)

type PurchaseDraft = [(Text, Quantity)]

data Page = Page
  { user     :: Me
  , segments :: [Text]
  , query    :: [(Text, Text)]
  }
  deriving (Eq)
