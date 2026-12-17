{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Production.Job.AssignRework.Props where

import           App.Router.Screen.Editor
import           App.Router.Screen.Shared.Doc (assemblerOptions)
import           App.Utility

import           Data.Maybe                   (fromMaybe)
import           Data.Text                    (Text)

import           Protocol.Production


type AssignReworkProps = JobCheck

formSpec :: AssignReworkProps -> Form
formSpec target = Form
  { caption     = "Назначить доработку"
  , seed        = draftOf []
  , fields      = fmap (reworkLayout (jcInspection target)) <$> assemblerOptions
  , build       = formReq target
  , destination = refreshPage
  , standalone  = False
  }

reworkLayout :: Inspection -> Choices -> Layout
reworkLayout result people = Layout
  [ Fixed "Дефект" (fromMaybe "-" (iDefectNote result))
  , Fixed "Количество" (str (iReworkQty result))
  , Pick "person" "Сборщик" people
  , Entry "work" "Описание работ" "text" True
  ] []

formReq :: AssignReworkProps -> Draft -> Either Text Request
formReq target (Draft values _) = do
  person <- selectedValue values "person"
  pure $ post path (Repair person (trim values "work"))
  where
    path = "/auth/leader/check/" <> str (jcNumber target) <> "/rework"
