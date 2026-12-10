{-# LANGUAGE OverloadedStrings #-}
module Core.Auth.Type.Role.Code where

import           Data.Foldable
import           Data.Text     (Text)


data RoleCode
  = Admin
  | ProdLead
  | Assembler
  | SalesProc
  | Warehouse
  | Quality
  deriving (Eq, Ord, Show, Enum, Bounded)

roleCode :: RoleCode -> Text
roleCode Admin     = "administrator"
roleCode ProdLead  = "production_lead"
roleCode Assembler = "assembler"
roleCode SalesProc = "sales_procurement"
roleCode Warehouse = "warehouse"
roleCode Quality   = "quality"

fromCodeRole :: Text -> Maybe RoleCode
fromCodeRole code = find ((== code) . roleCode) [minBound .. maxBound]
