module App.Router.Screen.Operations.Production.Reworks (reworks) where

import           App.Router.Screen.Operations.Production.Reworks.Action
import           App.Router.Screen.Operations.Production.Reworks.Model  (ReworksModel, initReworksModel)
import           App.Router.Screen.Operations.Production.Reworks.Update (updateReworks)
import           App.Router.Screen.Operations.Production.Reworks.View   (viewReworks)
import           App.Type

import           Miso.Types                                             (Component (..), component)


reworks :: C Page ReworksModel ReworksAct
reworks = (component initReworksModel updateReworks viewReworks)
  { mount = Just Init
  , onPropsChanged = Just (\_ _ -> Init)
  }
