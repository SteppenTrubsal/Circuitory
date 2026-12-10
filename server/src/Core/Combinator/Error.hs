module Core.Combinator.Error where

import           Data.Text (Text)


data CookieErr
  = MissingCookie
  | ParseError Text
