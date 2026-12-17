module App.Router.Screen.Operations.Production.Job.Props where

import           Data.Text (Text)

import           Protocol  (DocumentNumber)


data JobProps = JobProps
  { jobNumber     :: DocumentNumber
  , selectedCheck :: Text
  }
  deriving (Eq)
