{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Shared.Inspect(inspection) where

import           App.Router.Screen.Shared.Doc
import           App.Router.Screen.Shared.Table
import           App.Type
import           App.Utility

import           Data.Maybe

import           Miso.Html.Element              (h3_)
import           Miso.Types

import           Protocol
import           Protocol.Production

inspection :: DocumentNumber -> Inspection -> V p m a
inspection number x = vfrag
  [ titl number x
  , insBody x
  , foot (iFollowUp x)
  ]


titl :: DocumentNumber -> Inspection -> V p m a
titl num x =
  h3_ []
    [ txt ("Проверка №" <> str num <> " · Цикл " <> str (iCycleNo x))
    ]

insBody :: Inspection -> V p m a
insBody x =
  facts
    [ ("Дата",moment (iCheckedAt x))
    , ("Контролёр",iInspectorName x)
    , ("Проверено",str (iCheckedQty x))
    , ("Годно",str (iGoodQty x))
    , ("На доработку",str (iReworkQty x))
    , ("Списано",str (iScrapQty x))
    , ("Дефект", fromMaybe "-" (iDefectNote x))
    , ("Принято на склад", yesNo (iAccepted x))
    ]

foot :: FollowUp -> V p m a
foot NoRework           = blank
foot NeedsAssignment    = hint "Требуется назначить доработку"
foot (AssignedRework r) =
  expanded ("Доработка №" <> str (rNumber r))
    [ status (rStatus r)
    , facts
      [ ("Исполнитель", rAssigneeName r)
      , ("Количество",str (rQuantity r))
      , ("Работы",rWorkDescription r)
      ]
    , materialTable (rMaterials r)
    ]
