{-# LANGUAGE DerivingStrategies         #-}
{-# LANGUAGE GeneralizedNewtypeDeriving #-}
module Core.Combinator.Value where

import           Servant.API

newtype CookieVal a
  = CookieVal { unCookie :: a }
  deriving newtype (FromHttpApiData)
