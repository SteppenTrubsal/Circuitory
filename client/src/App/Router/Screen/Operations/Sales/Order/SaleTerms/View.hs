{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Sales.Order.SaleTerms.View where

import           App.Router.Screen.Operations.Sales.Order.Props
import           App.Router.Screen.Operations.Sales.Order.SaleTerms.Action
import           App.Router.Screen.Operations.Sales.Order.SaleTerms.CancelOrder
import           App.Router.Screen.Operations.Sales.Order.SaleTerms.Model
import           App.Router.Screen.Shared.Doc                                   (contactInfo)
import           App.Type
import           App.Utility

import           Control.Lens                                                   ((^.))

import           Data.List.NonEmpty                                             (toList)

import           Miso.Types                                                     (mountWithProps_, vfrag, vprops)

import           Protocol                                                       (DirectoryEntry (..))
import           Protocol.Sales


viewSaleTerms :: SaleTermsModel -> V OrderSectionProps SaleTermsModel SaleTermsAct
viewSaleTerms model = vprops $ \props -> remote Load (model ^. terms) $ \details ->
  vfrag
    [ contactInfo (deDetails (stClient details))
    , link ("/clients?contact=" <> encodeParam (deEntry (stClient details))) "Открыть клиента"
    , table ["Модель", "Цена", "Сумма"] (map priceRow (toList (stLines details)))
    , facts [("Итого", money (stTotalAmount details))]
    , if actionsEnabled props && stCanCancel details
        then mountWithProps_ "cancel" (sectionNumber props) cancelOrder
        else blank
    ]

priceRow :: PricedItem -> [V p m a]
priceRow item =
  [ txt (device (piModel item))
  , txt (money (piUnitPrice item))
  , txt (money (piAmount item))
  ]
