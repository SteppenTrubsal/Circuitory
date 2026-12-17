{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Assembly (assembly) where

import           App.Router.Screen.Operations.Assembly.Assignment
import           App.Router.Screen.Operations.Assembly.Assignments
import           App.Router.Utility
import           App.Type
import           App.Utility

import           Data.Text                                         (Text)

import           Miso.Types                                        (mountWithProps_, vfrag)


assembly :: Page -> [Text] -> V p m a
assembly page [] = vfrag
  [ title "Мои задания" [orderFilter page "/assignments"]
  , tabs (tabBase page "/assignments") (selectedTab page "active")
      [ ("active", "В работе и назначенные")
      , ("sent", "Переданы")
      , ("completed", "Завершены")
      ]
  , mountWithProps_ "assignments" page assignments
  ]
assembly _ [kind, raw] | Just target <- parseWork kind raw =
  back "/assignments" "Мои задания"
    [ mountWithProps_ "assignment" target assignment ]
assembly _ _ = notFound
