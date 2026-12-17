{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Purchasing (purchasing) where

import           App.Router.Screen.Operations.Purchasing.Needs
import           App.Router.Screen.Operations.Purchasing.NewPurchase
import           App.Router.Screen.Operations.Purchasing.Purchase
import           App.Router.Screen.Operations.Purchasing.Purchase.Props
import           App.Router.Screen.Operations.Purchasing.Purchases
import           App.Router.Utility
import           App.Type
import           App.Utility

import           Control.Lens                                           ((^.))

import           Data.Text                                              (Text)

import           Miso.Types                                             ((+>), mountWithProps_, vfrag)

import           Protocol
import           Protocol.Session                                       (mName)


purchasing :: Page -> [Text] -> V p m a
purchasing page [] = vfrag
  [ title "Закупки" [primaryLink "/purchases/new" "Новая закупка"]
  , tabs "/purchases?tab=" tab [("list", "Закупки"), ("needs", "Потребность")]
  , if tab == "needs"
      then "needs" +> needs
      else mountWithProps_ "list" page purchases
  ]
  where
    tab = selectedTab page "list"

purchasing page ["new"] =
  back "/purchases" "Закупки"
    [ title "Новая закупка" []
    , hint ("Оформляет " <> user page ^. mName)
    , case purchaseDraft page of
        Just items -> mountWithProps_ "new" items newPurchase
        Nothing    -> alert "Не удалось прочитать позиции закупки. Выберите их заново."
    ]

purchasing page [raw] | Just number <- parseNumber raw =
  back "/purchases" "Закупки"
    [ mountWithProps_ "purchase" (PurchaseProps number (has (user page) Warehouse)) purchase ]

purchasing _ _ = notFound
