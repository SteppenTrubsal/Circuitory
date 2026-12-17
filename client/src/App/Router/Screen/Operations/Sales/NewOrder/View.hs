{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Sales.NewOrder.View where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Sales.NewOrder.Action
import           App.Router.Screen.Operations.Sales.NewOrder.Props
import           App.Router.Screen.Operations.Shared.QuickContact
import           App.Router.Screen.Operations.Shared.QuickContact.Props (QuickContactProps (Client))
import           App.Type

import           Miso.Types                                             (mountWithProps_, vprops)


viewNewOrder :: Editor -> V NewOrderProps Editor NewOrderAct
viewNewOrder editor = vprops $ \props ->
  renderEditorWith (formSpec props) editor NewOrderAct $
    mountWithProps_ "contact" Client quickContact
