{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE TypeApplications #-}
{-# LANGUAGE DataKinds        #-}
module Db.Types.Views.Query where

import           Db.Interface.Actions
import           Db.Interface.Type
import           Db.Types.Common
import           Db.Types.Components.Type     (Component)
import           Db.Types.CustomerOrders.Type (CustomerOrder)
import           Db.Types.OrderLines.Type     (OrderLine)
import           Db.Types.PurchaseLines.Type  (PurchaseLine)
import           Db.Types.Views.Type          (ComponentStock, ModelStock, OrderLineStock, OrderTotal, PurchaseLineProgress)

import           Squeal.PostgreSQL


componentStock :: DbAct [ComponentStock]
componentStock = rows statement ()
  where
    statement = query $ select Star $ orderBy [Asc #component_id] $
      from (view (relation #component_stock))

componentBalance :: Id Component -> DbAct (Maybe ComponentStock)
componentBalance component = optionalRow statement (Only component)
  where
    statement = query $ select Star $
      where_ (#component_id .== param @1) $ from (view (relation #component_stock))

modelStock :: DbAct [ModelStock]
modelStock = rows statement ()
  where
    statement = query $ select Star $ orderBy [Asc #model_id] $
      from (view (relation #model_stock))

orderLineStock :: Id CustomerOrder -> DbAct [OrderLineStock]
orderLineStock order = rows statement (Only order)
  where
    statement = query $ select (DotStar #s) $ orderBy [Asc (#s ! #order_line_id)] $
      where_ (#l ! #order_id .== param @1) $ from $
      view (#electronics ! #order_line_stock `as` #s)
        & innerJoin (table (#electronics ! #order_lines `as` #l)) (#l ! #id .== #s ! #order_line_id)

lineStock :: Id OrderLine -> DbAct (Maybe OrderLineStock)
lineStock line = optionalRow statement (Only line)
  where
    statement = query $ select Star $
      where_ (#order_line_id .== param @1) $ from (view (relation #order_line_stock))

purchaseLineProgress :: Id PurchaseLine -> DbAct (Maybe PurchaseLineProgress)
purchaseLineProgress line = optionalRow statement (Only line)
  where
    statement = query $ select Star $
      where_ (#purchase_line_id .== param @1) $ from (view (relation #purchase_line_progress))

orderTotal :: Id CustomerOrder -> DbAct (Maybe OrderTotal)
orderTotal order = optionalRow statement (Only order)
  where
    statement = query $ select Star $
      where_ (#order_id .== param @1) $ from (view (relation #order_totals))
