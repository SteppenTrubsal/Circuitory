{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Warehouse.Stock.PartStock.View where

import           App.Router.Screen.Operations.Warehouse.Stock.PartStock.Action
import           App.Router.Screen.Operations.Warehouse.Stock.PartStock.Model
import           App.Router.Screen.Shared.Doc                                  (itemName)
import           App.Router.Screen.Table                                       (listing)
import           App.Type
import           App.Utility

import           Control.Lens                                                  ((^.))

import           Data.Text                                                     (Text)

import           Protocol
import           Protocol.Warehouse


viewPartStock :: PartStockModel -> V Page PartStockModel PartStockAct
viewPartStock model = remote Load (model ^. components) $ \rows ->
  listing
    (model ^. filters)
    Filter
    Load
    "Нет остатков компонентов"
    []
    False
    ["Артикул", "Название", "Количество", "Единица"]
    (map partRow rows)

partRow :: ComponentStock -> (Text, Text, Bool, [V p m a])
partRow (ComponentStock part amount) =
  ( itemName part
  , ""
  , False
  , [ txt (iSku part)
    , txt (iName part)
    , link ("/warehouse?tab=history&type=components&sku=" <> encodeParam (iSku part)) (decimal amount)
    , txt (iUnit part)
    ]
  )
