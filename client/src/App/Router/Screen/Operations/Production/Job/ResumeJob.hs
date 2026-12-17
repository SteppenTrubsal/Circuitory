module App.Router.Screen.Operations.Production.Job.ResumeJob (resumeJob) where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Production.Job.ResumeJob.Action
import           App.Router.Screen.Operations.Production.Job.ResumeJob.Props  (ResumeJobProps)
import           App.Router.Screen.Operations.Production.Job.ResumeJob.Update (updateResumeJob)
import           App.Router.Screen.Operations.Production.Job.ResumeJob.View   (viewResumeJob)
import           App.Type

import           Miso.Types                                                   (component)


resumeJob :: C ResumeJobProps Editor ResumeJobAct
resumeJob = component emptyEditor updateResumeJob viewResumeJob
