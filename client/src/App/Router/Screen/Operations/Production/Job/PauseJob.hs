module App.Router.Screen.Operations.Production.Job.PauseJob (pauseJob) where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Production.Job.PauseJob.Action
import           App.Router.Screen.Operations.Production.Job.PauseJob.Props  (PauseJobProps)
import           App.Router.Screen.Operations.Production.Job.PauseJob.Update (updatePauseJob)
import           App.Router.Screen.Operations.Production.Job.PauseJob.View   (viewPauseJob)
import           App.Type

import           Miso.Types                                                  (component)


pauseJob :: C PauseJobProps Editor PauseJobAct
pauseJob = component emptyEditor updatePauseJob viewPauseJob
