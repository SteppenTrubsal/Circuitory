{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Warehouse.Stock.ProductStock.View where

import           App.Router.Screen.Operations.Warehouse.Stock.ProductStock.Action
import           App.Router.Screen.Operations.Warehouse.Stock.ProductStock.Model
import           App.Router.Screen.Shared.Doc                                     (expanded)
import           App.Router.Screen.Table                                          (listing)
import           App.Type
import           App.Utility

import           Control.Lens                                                     ((^.))

import           Data.Text                                                        (Text)

import           Protocol
import           Protocol.Warehouse


viewProductStock :: ProductStockModel -> V Page ProductStockModel ProductStockAct
viewProductStock model = remote Load (model ^. products) $ \rows ->
  listing
    (model ^. filters)
    Filter
    Load
    "Нет остатков изделий"
    []
    False
    ["Модель", "Количество", "Распределение"]
    (map productRow rows)

productRow :: ProductStock -> (Text, Text, Bool, [V p m a])
productRow (ProductStock productModel amount distribution) =
  ( device productModel
  , ""
  , False
  , [ txt (device productModel)
    , link ("/warehouse?tab=history&type=products&model=" <> encodeParam (dCode productModel)) (str amount)
    , expanded "По заказам" [table ["Заказ", "Остаток"] (map stockRow distribution)]
    ]
  )
  where
    stockRow (LineStock number qty) = [orderLink number, quantity qty]
