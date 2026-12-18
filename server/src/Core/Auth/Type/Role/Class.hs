{-# LANGUAGE KindSignatures #-}
{-# LANGUAGE DataKinds      #-}
module Core.Auth.Type.Role.Class where

import           Data.Proxy

import           Protocol.Code (Role (..))

class KnownRole (r :: Role) where
  roleVal :: Proxy r -> Role

instance KnownRole 'Admin     where roleVal _ = Admin
instance KnownRole 'ProdLead  where roleVal _ = ProdLead
instance KnownRole 'Assembler where roleVal _ = Assembler
instance KnownRole 'SalesProc where roleVal _ = SalesProc
instance KnownRole 'Warehouse where roleVal _ = Warehouse
instance KnownRole 'Quality   where roleVal _ = Quality
