{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Warehouse (warehouse) where

import           App.Router.Screen.Operations.Warehouse.Acceptance
import           App.Router.Screen.Operations.Warehouse.Materials
import           App.Router.Screen.Operations.Warehouse.Movements
import           App.Router.Screen.Operations.Warehouse.Movements.Props
import           App.Router.Screen.Operations.Warehouse.Shipping
import           App.Router.Screen.Operations.Warehouse.Stock
import           App.Router.Screen.Operations.Warehouse.Supplies
import           App.Router.Utility
import           App.Type
import           App.Utility

import           Data.Text                                              (Text)

import           Miso.Types                                             (mountWithProps_, vfrag)


warehouse :: Page -> V p m a
warehouse page = vfrag
  [ title "Склад" []
  , tabs "/warehouse?tab=" tab
      [ ("supplies", "Поставки")
      , ("materials", "Материалы")
      , ("acceptance", "Приёмка изделий")
      , ("shipping", "Отгрузка")
      , ("stock", "Остатки")
      , ("history", "Журнал")
      ]
  , categoryTabs tab (stockCategory page)
  , section page tab
  ]
  where
    tab = selectedTab page "supplies"

categoryTabs :: Text -> Text -> V p m a
categoryTabs tab category
  | tab `elem` ["stock", "history"] =
      tabs ("/warehouse?tab=" <> tab <> "&type=") category
        [ ("components", "Компоненты")
        , ("products", "Изделия")
        ]
  | otherwise = blank

section :: Page -> Text -> V p m a
section page "materials"  = mountWithProps_ "materials" page materials
section page "acceptance" = mountWithProps_ "accept" page acceptance
section page "shipping"   = mountWithProps_ "shipping" page shipping
section page "stock"      = stock page
section page "history"    = history page
section page _            = mountWithProps_ "supplies" page supplies

history :: Page -> V p m a
history page = vfrag
  [ if any ((/= "") . param page) historyKeys
      then link ("/warehouse?tab=history&type=" <> stockCategory page)
                "Снять фильтр по заказу или позиции"
      else blank
  , mountWithProps_ "movements" page movements
  ]
