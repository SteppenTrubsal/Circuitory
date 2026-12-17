{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Check.CheckTarget.View where

import           App.Router.Screen.Operations.Check.CheckTarget.Action
import           App.Router.Screen.Operations.Check.CheckTarget.CheckForm
import           App.Router.Screen.Operations.Check.CheckTarget.CheckForm.Props (CheckFormProps (CheckFormProps))
import           App.Router.Screen.Operations.Check.CheckTarget.Model
import           App.Router.Screen.Shared.Doc                                   (kindName)
import           App.Type
import           App.Utility

import           Control.Lens                                                   ((^.))

import           Miso.Types                                                     (mountWithProps_, vfrag, vprops)

import           Protocol.Production


viewCheckTarget :: CheckTargetModel -> V WorkRoute CheckTargetModel CheckTargetAct
viewCheckTarget model = vprops $ \target -> remote Load (model ^. checkTarget) (targetCard target)

targetCard :: WorkRoute -> CheckTarget -> V p m a
targetCard target item = vfrag
  [ title (kindName kind <> " №" <> key) [orderLink (ctOrderNumber item)]
  , panel (device (ctModel item))
      [ facts
          [ ("Партия", maybe key (str . riJobNumber) (ctRecheck item))
          , ("Исполнитель", ctAssigneeName item)
          , ("К проверке", str (ctCheckedQty item))
          , ("Цикл", str (ctCycleNo item))
          , ("Лимит", str (ctMaxReworkCycles item))
          ]
      , maybe blank recheckInfo (ctRecheck item)
      ]
  , maybe (mountWithProps_ "form" props checkForm) alert (ctPauseReason item)
  ]
  where
    (kind, key) = workRoute target
    props = CheckFormProps target (ctCanRework item)

recheckInfo :: RecheckInfo -> V p m a
recheckInfo item = facts
  [ ("Дефект", riDefectNote item)
  , ("Описание работ", riWorkDescription item)
  ]
