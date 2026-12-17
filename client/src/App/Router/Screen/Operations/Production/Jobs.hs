module App.Router.Screen.Operations.Production.Jobs (jobs) where

import           App.Router.Screen.Operations.Production.Jobs.Action
import           App.Router.Screen.Operations.Production.Jobs.Model  (JobsModel, initJobsModel)
import           App.Router.Screen.Operations.Production.Jobs.Update (updateJobs)
import           App.Router.Screen.Operations.Production.Jobs.View   (viewJobs)
import           App.Type

import           Miso.Types                                          (Component (..), component)


jobs :: C Page JobsModel JobsAct
jobs = (component initJobsModel updateJobs viewJobs)
  { mount = Just Init
  , onPropsChanged = Just (\_ _ -> Init)
  }
