module App.Type.Miso where

import           App.Context

import           Miso.Effect
import           Miso.Types


type V p m a = View AppContext p m a
type E p m a = Effect AppContext p m a
type C p m a = Component AppContext p m a
