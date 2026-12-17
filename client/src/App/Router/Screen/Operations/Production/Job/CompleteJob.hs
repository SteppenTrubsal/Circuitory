module App.Router.Screen.Operations.Production.Job.CompleteJob (completeJob) where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Production.Job.CompleteJob.Action
import           App.Router.Screen.Operations.Production.Job.CompleteJob.Props  (CompleteJobProps)
import           App.Router.Screen.Operations.Production.Job.CompleteJob.Update (updateCompleteJob)
import           App.Router.Screen.Operations.Production.Job.CompleteJob.View   (viewCompleteJob)
import           App.Type

import           Miso.Types                                                     (component)


completeJob :: C CompleteJobProps Editor CompleteJobAct
completeJob = component emptyEditor updateCompleteJob viewCompleteJob
