module App.Router.Screen.Operations.Shared.QuickContact (quickContact) where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Shared.QuickContact.Action
import           App.Router.Screen.Operations.Shared.QuickContact.Props  (QuickContactProps)
import           App.Router.Screen.Operations.Shared.QuickContact.Update (updateQuickContact)
import           App.Router.Screen.Operations.Shared.QuickContact.View   (viewQuickContact)
import           App.Type

import           Miso.Types                                              (component)


quickContact :: C QuickContactProps Editor QuickContactAct
quickContact = component emptyEditor updateQuickContact viewQuickContact
