module Db.Types.Suppliers
  ( Supplier (..)
  , SupplierTable
  , ContactDetails (ContactDetails)
  , listSuppliers
  , getSupplier
  , createSupplier
  , updateSupplier
  ) where

import           Db.Types.Clients.Query    (ContactDetails (ContactDetails))
import           Db.Types.Suppliers.Query
import           Db.Types.Suppliers.Scheme
import           Db.Types.Suppliers.Type
