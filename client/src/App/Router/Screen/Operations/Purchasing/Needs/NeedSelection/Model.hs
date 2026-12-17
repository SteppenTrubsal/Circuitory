{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Purchasing.Needs.NeedSelection.Model where

import           App.Type

import           Control.Lens (makeLenses)


newtype NeedSelectionModel
  = NeedSelectionModel { _selectedItems :: PurchaseDraft }
  deriving (Eq)
makeLenses ''NeedSelectionModel

initNeedSelectionModel :: NeedSelectionModel
initNeedSelectionModel = NeedSelectionModel []
