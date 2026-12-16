module App.Session where

import           App.Session.Action
import           App.Session.Model
import           App.Session.Update
import           App.Session.View
import           App.Type.Miso

import           Miso.Types

session :: C () SessionModel SessionAction
session = (component initSessionModel updateSession viewSession)
  { mount = Just Restore }
