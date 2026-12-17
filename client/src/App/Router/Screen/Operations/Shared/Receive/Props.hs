{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Shared.Receive.Props where

import           App.Router.Screen.Editor
import           App.Router.Screen.Shared.Doc (itemName)
import           App.Utility

import           Data.Text                    (Text)

import           Protocol
import           Protocol.Warehouse           (Transfer (..))


data ReceiveProps = ReceiveProps
  { purchaseNumber :: DocumentNumber
  , part           :: Item
  , remainingQty   :: Quantity
  }
  deriving (Eq)

formSpec :: ReceiveProps -> Form
formSpec (ReceiveProps number item remaining) =
  checked "Принять" []
    [ Fixed "Компонент" (itemName item)
    , Fixed "Осталось" (decimal remaining)
    , Entry "qty" "Получено" "decimal" True
    ]
    (formReq number item)

formReq :: DocumentNumber -> Item -> Values -> Either Text Request
formReq number item values = do
  qty <- quantityField values "qty"
  pure $ post path (Transfer (iSku item) qty)
  where
    path = "/auth/warehouse/purchase/" <> str number <> "/receive"
