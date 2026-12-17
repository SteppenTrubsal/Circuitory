module App.Router.Screen.Operations.Shared.Receive (receive) where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Shared.Receive.Action
import           App.Router.Screen.Operations.Shared.Receive.Props  (ReceiveProps)
import           App.Router.Screen.Operations.Shared.Receive.Update (updateReceive)
import           App.Router.Screen.Operations.Shared.Receive.View   (viewReceive)
import           App.Type

import           Miso.Types                                         (component)


receive :: C ReceiveProps Editor ReceiveAct
receive = component emptyEditor updateReceive viewReceive
