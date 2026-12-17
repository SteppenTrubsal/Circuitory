{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Admin where

import           App.Router.Screen.Admin.Staff
import           App.Type

administration :: Page -> Maybe (V p m a)
administration page = case segments page of
  "employees" : rest -> Just (staff page rest)
  _                  -> Nothing
