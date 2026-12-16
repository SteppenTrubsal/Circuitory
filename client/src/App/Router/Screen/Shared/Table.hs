{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Shared.Table where

import           App.Type
import           App.Utility

import           Protocol.Production


materialTable :: [Material] -> V p m a
materialTable items =
  table
    [ "Артикул"
    , "Компонент"
    , "Единица"
    , "Норма"
    , "Нужно"
    , "Выдано"
    , "Возвращено"
    , "На руках"
    , "К выдаче"
    ]
    [
      [ txt (mSku x)
      , txt (mName x)
      , txt (mUnit x)
      , txt (decimal (mNorm x))
      , txt (maybe "-" decimal (mRequiredQty x))
      , txt (decimal (mIssuedQty x))
      , txt (decimal (mReturnedQty x))
      , txt (decimal (mNetIssued x))
      , txt (maybe "-" decimal (mRemainingQty x))
      ]
      | x <- items
    ]
