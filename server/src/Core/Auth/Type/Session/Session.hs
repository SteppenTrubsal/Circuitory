module Core.Auth.Type.Session.Session where

import           Data.Text          (Text)
import           Data.Time

import           Db.Types.Common
import           Db.Types.Employees


newtype SessionId
  = SessionId { unSid :: Text }
  deriving (Eq, Ord)

data Session = Session
  { owner    :: Id Employee
  , expires  :: UTCTime
  , deadline :: UTCTime
  }
