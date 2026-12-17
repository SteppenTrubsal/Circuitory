{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE TypeApplications #-}
{-# LANGUAGE DataKinds        #-}
module Db.Types.Suppliers.Query where

import           Db.Interface.Type
import           Db.Types.Clients.Query  (ContactDetails (..))
import           Db.Types.Common
import           Db.Types.Suppliers.Type (Supplier)
import           Db.Utility

import           Squeal.PostgreSQL


listSuppliers :: DbAct [Supplier]
listSuppliers = readTable #suppliers id ()

getSupplier :: Id Supplier -> DbAct (Maybe Supplier)
getSupplier = findById #suppliers

createSupplier :: ContactDetails -> DbAct Supplier
createSupplier details = insertRow #suppliers
  (Values_ (Default `as` #id
    :* Set (param @1) `as` #name
    :* Set (param @2) `as` #phone
    :* Set (param @3) `as` #email))
  (name details, phone details, email details)

updateSupplier :: Id Supplier -> ContactDetails -> DbAct Supplier
updateSupplier key details = updateRow #suppliers
  (Set (param @2) `as` #name
    :* Set (param @3) `as` #phone
    :* Set (param @4) `as` #email)
  (#id .== param @1) (key, name details, phone details, email details)
