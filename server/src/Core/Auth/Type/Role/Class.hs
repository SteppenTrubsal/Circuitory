{-# LANGUAGE KindSignatures #-}
{-# LANGUAGE DataKinds      #-}
module Core.Auth.Type.Role.Class where

import           Core.Auth.Type.Role.Code

import           Data.Proxy

class KnownRole (r :: RoleCode) where
  roleVal :: Proxy r -> RoleCode

instance KnownRole 'Admin     where roleVal _ = Admin
instance KnownRole 'ProdLead  where roleVal _ = ProdLead
instance KnownRole 'Assembler where roleVal _ = Assembler
instance KnownRole 'SalesProc where roleVal _ = SalesProc
instance KnownRole 'Warehouse where roleVal _ = Warehouse
instance KnownRole 'Quality   where roleVal _ = Quality
