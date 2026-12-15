module App.Session where

import           App.Context
import           App.Session.Action
import           App.Session.Model
import           App.Session.Update
import           App.Session.View

import           Miso.Types

session :: Component AppContext () SessionModel SessionAction
session = (component initSessionModel updateSession viewSession)
  { mount = Just Restore }
