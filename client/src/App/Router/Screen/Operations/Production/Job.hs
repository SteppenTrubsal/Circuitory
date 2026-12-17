module App.Router.Screen.Operations.Production.Job (job) where

import           App.Router.Screen.Operations.Production.Job.Action
import           App.Router.Screen.Operations.Production.Job.Model  (JobModel, initJobModel)
import           App.Router.Screen.Operations.Production.Job.Props
import           App.Router.Screen.Operations.Production.Job.Update (updateJob)
import           App.Router.Screen.Operations.Production.Job.View   (viewJob)
import           App.Type

import           Miso.Types                                         (Component (..), component)


job :: C JobProps JobModel JobAct
job = (component initJobModel updateJob viewJob)
  { mount = Just Load
  , onPropsChanged = Just (\_ _ -> Load)
  }
