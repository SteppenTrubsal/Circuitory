module App.Router.Screen.Editor.Type where

import           App.Type
import           App.Utility

import           Data.Map    (Map)
import           Data.Text   (Text)


type Values = Map Text Text

type Choices = [(Text,Text)]

data Field
  = UnavailableList Text Failure
  | Entry Text Text Text Bool
  | Pick Text Text Choices
  | Toggle Text Text
  | Fixed Text Text
  deriving (Eq)


data Layout = Layout [Field] [Field]
  deriving (Eq)

data Draft = Draft Values [Values]
  deriving (Eq)

data Editor = Editor
  { draft   :: Draft
  , layout  :: Remote Layout
  , opened  :: Bool
  , busy    :: Bool
  , message :: Text
  }
  deriving (Eq)

data Edit
  = Open
  | Reload
  | Close
  | Ready (Result Layout)
  | Set (Maybe Int) Text Text
  | Append
  | Remove Int
  | Submit
  | Saved Text (Result Text)

data AfterSave
  = RefreshPage
  | GoTo Text
  deriving (Eq)

type Destination = Draft -> Text -> Result AfterSave

refreshPage :: Destination
refreshPage _ _ = Right RefreshPage

data Form = Form
  { caption     :: Text
  , seed        :: Draft
  , fields      :: IO (Result Layout)
  , build       :: Draft -> Either Text Request
  , destination :: Destination
  , standalone  :: Bool
  }

