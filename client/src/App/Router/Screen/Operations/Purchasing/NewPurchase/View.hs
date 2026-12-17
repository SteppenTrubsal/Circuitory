{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Purchasing.NewPurchase.View where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Purchasing.NewPurchase.Action
import           App.Router.Screen.Operations.Purchasing.NewPurchase.Props
import           App.Router.Screen.Operations.Shared.QuickContact
import           App.Router.Screen.Operations.Shared.QuickContact.Props     (QuickContactProps (Supplier))
import           App.Type

import           Miso.Types                                                 (mountWithProps_, vprops)


viewNewPurchase :: Editor -> V NewPurchaseProps Editor NewPurchaseAct
viewNewPurchase editor = vprops $ \props ->
  renderEditorWith (formSpec props) editor NewPurchaseAct $
    mountWithProps_ "contact" Supplier quickContact
