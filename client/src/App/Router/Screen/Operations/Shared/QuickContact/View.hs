module App.Router.Screen.Operations.Shared.QuickContact.View where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Shared.QuickContact.Action
import           App.Router.Screen.Operations.Shared.QuickContact.Props
import           App.Type

import           Miso.Types                                              (vprops)


viewQuickContact :: Editor -> V QuickContactProps Editor QuickContactAct
viewQuickContact editor = vprops $ \props ->
  renderEditor (formSpec props) editor QuickContactAct
