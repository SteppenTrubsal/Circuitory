module App.Router.Screen.Operations.Shared.QuickContact.Update where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Shared.QuickContact.Action
import           App.Router.Screen.Operations.Shared.QuickContact.Props
import           App.Type
import           App.Utility                                             (decodeBody)

import           Miso                                                    (mailParent)
import           Miso.Effect                                             (getProps)
import           Miso.State                                              (get, put)
import           Miso.String                                             (ms)

import           Protocol                                                (SavedEntry (..))


updateQuickContact :: QuickContactAct -> E QuickContactProps Editor QuickContactAct
updateQuickContact (QuickContactAct (Saved _ (Right raw))) =
  case decodeBody raw of
    Right (SavedEntry key) -> do
      mailParent (ms key)
      put emptyEditor
    Left (Failure _ problem) -> do
      state <- get
      put state { busy = False, message = problem }

updateQuickContact (QuickContactAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id QuickContactAct action
