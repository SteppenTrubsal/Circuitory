{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Warehouse.Movements.View where

import           App.Router.Screen.Operations.Warehouse.Movements.Action
import           App.Router.Screen.Operations.Warehouse.Movements.Model
import           App.Router.Screen.Operations.Warehouse.Movements.Props
import           App.Router.Screen.Table                                 (listing)
import           App.Router.Screen.Table.Type
import           App.Type
import           App.Utility

import           Control.Lens                                            ((^.))

import           Data.Maybe                                              (fromMaybe)
import           Data.Text                                               (Text)
import qualified Data.Text                                               as T
import           Data.Time                                               (localDay)

import           Miso.Types                                              (vfrag, vprops)

import           Protocol                                                (localTimestamp)
import           Protocol.Warehouse


viewMovements :: MovementsModel -> V Page MovementsModel MovementsAct
viewMovements model = vprops $ \page -> remote Load (model ^. movements) $ \rows ->
  let kinds = movementKinds (stockCategory page)
  in vfrag
    [ box "tools"
        [ field "С" (input "date" (startDay current) (Filter . FromDay) [])
        , field "По" (input "date" (endDay current) (Filter . ToDay) [])
        ]
    , listing
        current
        Filter
        Load
        "Нет движений"
        kinds
        False
        ["Дата", "Вид", "Позиция", "Количество", "Основание", "Заказ", "Кладовщик"]
        (map (movementRow kinds) (filter (inRange current) rows))
    ]
  where
    current = model ^. filters

movementKinds :: Text -> [(Text, Text)]
movementKinds category = [("", "Все движения"), ("receipt", "Приход")] ++
  if category == "components"
    then [("issue", "Выдача"), ("return", "Возврат")]
    else [("shipment", "Отгрузка")]

movementDay :: Movement -> Text
movementDay = str . localDay . localTimestamp . mOccurredAt

inRange :: Filters -> Movement -> Bool
inRange current item =
  startDay current <= date && (T.null (endDay current) || date <= endDay current)
  where
    date = movementDay item

movementRow :: [(Text, Text)] -> Movement -> (Text, Text, Bool, [V p m a])
movementRow kinds item =
  ( T.unwords [movementDay item, mItem item, mBasis item, mStorekeeperName item]
  , kind
  , False
  , [ txt (moment (mOccurredAt item))
    , txt (fromMaybe kind (lookup kind kinds))
    , txt (mItem item)
    , txt amount
    , txt (mBasis item)
    , maybe blank orderLink (mOrderNumber item)
    , txt (mStorekeeperName item)
    ]
  )
  where
    (kind, amount) = describe (mChange item)

describe :: StockChange -> (Text, Text)
describe (ReceivedParts qty unit) = ("receipt", decimal qty <> " " <> unit)
describe (IssuedParts qty unit)   = ("issue", decimal qty <> " " <> unit)
describe (ReturnedParts qty unit) = ("return", decimal qty <> " " <> unit)
describe (AcceptedProducts qty)   = ("receipt", str qty <> " шт.")
describe (ShippedProducts qty)    = ("shipment", str qty <> " шт.")
