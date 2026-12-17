{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Purchasing.Needs.View where

import           App.Router.Screen.Operations.Purchasing.Needs.Action
import           App.Router.Screen.Operations.Purchasing.Needs.Model
import           App.Router.Screen.Operations.Purchasing.Needs.NeedSelection
import           App.Type
import           App.Utility

import           Control.Lens                                                ((^.))

import           Miso.Html.Element                                           (li_, ul_)
import           Miso.Types                                                  (mountWithProps_, vfrag)

import           Protocol.Purchase


viewNeeds :: NeedsModel -> V () NeedsModel NeedsAct
viewNeeds model = remote Load (model ^. needs) $ \rows ->
  vfrag
    [ panel "К закупке" [mountWithProps_ "selection" (nComponents rows) needSelection]
    , panel "Открытые доработки"
        [table ["№", "Модель", "Работы", "Выдано"] (map repairRow (nReworks rows))]
    ]

repairRow :: RepairNeed -> [V p m a]
repairRow item =
  [ txt (str (rnNumber item))
  , txt (device (rnModel item))
  , txt (rnWorkDescription item)
  , ul_ [] (map issuedPart (rnIssued item))
  ]
  where
    issuedPart part = li_ [] [txt (ipName part <> " · " <> decimal (ipQuantity part) <> " " <> ipUnit part)]
