{-# LANGUAGE DeriveGeneric  #-}
{-# LANGUAGE DeriveAnyClass #-}
module Protocol.Production where

import           Data.Aeson         (FromJSON, ToJSON)
import           Data.List.NonEmpty (NonEmpty)
import           Data.Text          (Text)

import           GHC.Generics       (Generic)

import           Protocol


data Work
  = Assembly
  { wJobNumber :: DocumentNumber
  , wJobStatus :: JobStatus
  }
  | RepairWork
  { wReworkNumber :: DocumentNumber
  , wReworkStatus :: ReworkStatus
  }
  deriving (Eq, Generic, FromJSON, ToJSON)


data WorkDetails
  = AssemblyDetails
  { wdJobStatus       :: JobStatus
  , wdAvailableOutput :: Int
  }
  | RepairDetails
  { wdReworkStatus   :: ReworkStatus
  , wdSourceCheckNum :: DocumentNumber
  , wdDefectNote     :: Text
  , wdWorkDesc       :: Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data CheckSource
  = InitialCheck
  { csJobNum :: DocumentNumber
  }
  | Recheck
  { csJobNum    :: DocumentNumber
  , csReworkNum :: DocumentNumber
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Closure
  = ReadyToClose
  | CannotClose Text
  | Closed
  deriving (Eq, Generic, FromJSON, ToJSON)

data FollowUp
  = NoRework
  | NeedsAssignment
  | AssignedRework Rework
  deriving (Eq, Generic, FromJSON, ToJSON)


data Planning = Planning
  { pOrderNumber    :: DocumentNumber
  , pModel          :: Device
  , pQuantity       :: Int
  , pCoveredQty     :: Int
  , pToPlanQty      :: Int
  , pDueOn          :: Day
  , pHasReleasedBom :: Bool
  , pPauseReason    :: Maybe Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Material = Material
  { mSku          :: Text
  , mName         :: Text
  , mUnit         :: Text
  , mNorm         :: Quantity
  , mRequiredQty  :: Maybe Quantity
  , mIssuedQty    :: Quantity
  , mReturnedQty  :: Quantity
  , mNetIssued    :: Quantity
  , mRemainingQty :: Maybe Quantity
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data SupplyNorm = SupplyNorm
  { snSku    :: Text
  , snName   :: Text
  , snUnit   :: Text
  , snNorm   :: Quantity
  , snOnHand :: Quantity
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data ReworkAssignment = ReworkAssignment
  { raAssigneeName :: Text
  , raStatus       :: ReworkStatus
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data ReworkSummary = ReworkSummary
  { rsJobNumber         :: DocumentNumber
  , rsSourceCheckNumber :: DocumentNumber
  , rsModel             :: Device
  , rsCycleNo           :: Int
  , rsDefectNote        :: Text
  , rsQuantity          :: Int
  , rsAssignment        :: Maybe ReworkAssignment
  , rsPauseReason       :: Maybe Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Rework = Rework
  { rNumber          :: DocumentNumber
  , rAssigneeName    :: Text
  , rStatus          :: ReworkStatus
  , rWorkDescription :: Text
  , rQuantity        :: Int
  , rMaterials       :: [Material]
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data JobCheck = JobCheck
  { jcNumber     :: DocumentNumber
  , jcInspection :: Inspection
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Inspection = Inspection
  { iCycleNo       :: Int
  , iCheckedAt     :: Timestamp
  , iInspectorName :: Text
  , iCheckedQty    :: Int
  , iGoodQty       :: Int
  , iReworkQty     :: Int
  , iScrapQty      :: Int
  , iDefectNote    :: Maybe Text
  , iAccepted      :: Bool
  , iFollowUp      :: FollowUp
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data CheckHistoryEntry = CheckHistoryEntry
  { cheNumber        :: DocumentNumber
  , cheJobNumber     :: DocumentNumber
  , cheOrderNumber   :: DocumentNumber
  , cheCycleNo       :: Int
  , cheCheckedAt     :: Timestamp
  , cheInspectorName :: Text
  , cheGoodQty       :: Int
  , cheReworkQty     :: Int
  , cheScrapQty      :: Int
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data CheckReport = CheckReport
  { crJobNumber         :: DocumentNumber
  , crOrderNumber       :: DocumentNumber
  , crModel             :: Device
  , crSourceCheckNumber :: Maybe DocumentNumber
  , crInspection        :: Inspection
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data JobSummary = JobSummary
  { jsNumber       :: DocumentNumber
  , jsOrderNumber  :: DocumentNumber
  , jsModel        :: Device
  , jsVersionNo    :: Int
  , jsAssigneeName :: Text
  , jsStatus       :: JobStatus
  , jsPlannedQty   :: Int
  , jsProducedQty  :: Int
  , jsNextStep     :: Maybe Text
  , jsPauseReason  :: Maybe Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data JobHeader = JobHeader
  { jhOrderNumber  :: DocumentNumber
  , jhModel        :: Device
  , jhVersionNo    :: Int
  , jhAssigneeName :: Text
  , jhStatus       :: JobStatus
  , jhPlannedQty   :: Int
  , jhProducedQty  :: Int
  , jhGoodQty      :: Int
  , jhPauseReason  :: Maybe Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Job = Job
  { jJob          :: JobHeader
  , jStartedAt    :: Maybe Timestamp
  , jFinishedAt   :: Maybe Timestamp
  , jMaterials    :: [Material]
  , jChecks       :: [JobCheck]
  , jAccountedQty :: Int
  , jAcceptedQty  :: Int
  , jOpenReworks  :: Int
  , jClosure      :: Closure
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data AssignmentSummary = AssignmentSummary
  { asWork           :: Work
  , asOrderNumber    :: DocumentNumber
  , asDueOn          :: Day
  , asModel          :: Device
  , asQuantity       :: Int
  , asPauseReason    :: Maybe Text
  , asMaterialsReady :: Bool
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Assignment = Assignment
  { aOrderNumber   :: DocumentNumber
  , aDueOn         :: Day
  , aModel         :: Device
  , aQuantity      :: Int
  , aPauseReason   :: Maybe Text
  , aVersionNo     :: Int
  , aMaterials     :: [Material]
  , aDetails       :: WorkDetails
  , aBlockedReason :: Maybe Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data QueuedCheck = QueuedCheck
  { qcSource       :: CheckSource
  , qcOrderNumber  :: DocumentNumber
  , qcDueOn        :: Day
  , qcModel        :: Device
  , qcAssigneeName :: Text
  , qcCheckedQty   :: Int
  , qcCycleNo      :: Int
  , qcPauseReason  :: Maybe Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data RecheckInfo = RecheckInfo
  { riJobNumber       :: DocumentNumber
  , riDefectNote      :: Text
  , riWorkDescription :: Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data CheckTarget = CheckTarget
  { ctRecheck         :: Maybe RecheckInfo
  , ctOrderNumber     :: DocumentNumber
  , ctModel           :: Device
  , ctAssigneeName    :: Text
  , ctCheckedQty      :: Int
  , ctCycleNo         :: Int
  , ctMaxReworkCycles :: Int
  , ctCanRework       :: Bool
  , ctPauseReason     :: Maybe Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data PlanJob = PlanJob
  { pjNumber       :: DocumentNumber
  , pjVersionNo    :: Int
  , pjAssigneeName :: Text
  , pjStatus       :: JobStatus
  , pjPlannedQty   :: Int
  , pjProducedQty  :: Int
  , pjGoodQty      :: Int
  , pjScrapQty     :: Int
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data PlanningAction
  = PlanningUnavailable
  | Covered
  | NeedsBom
  | CanPlan (NonEmpty Int)
  deriving (Eq, Generic, FromJSON, ToJSON)

data PlanningPosition = PlanningPosition
  { ppModel      :: Device
  , ppCoveredQty :: Int
  , ppToPlanQty  :: Int
  , ppJobs       :: [PlanJob]
  , ppAction     :: PlanningAction
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data AssemblerChoice = AssemblerChoice
  { acUsername :: Text
  , acFullName :: Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Plan = Plan
  { pModelCode       :: Text
  , pVersionNo       :: Int
  , pAssignee        :: Text
  , pPlannedQty      :: Int
  , pMaxReworkCycles :: Int
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Repair = Repair
  { rAssignee :: Text
  , rWorkDesc :: Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Output = Output
  { oProducedQty :: Int
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Check = Check
  { cGoodQty    :: Int
  , cReworkQty  :: Int
  , cScrapQty   :: Int
  , cDefectNote :: Maybe Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

