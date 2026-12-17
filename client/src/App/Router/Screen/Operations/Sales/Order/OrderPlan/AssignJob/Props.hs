{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.Props where

import           App.Router.Screen.Editor
import           App.Router.Screen.Shared.Doc (assemblerOptions)
import           App.Utility

import           Data.List.NonEmpty           (NonEmpty, toList)
import           Data.Text                    (Text)

import           Protocol                     (DocumentNumber)
import           Protocol.Production          (Plan (..))


data AssignJobProps = AssignJobProps
  { orderNumber :: DocumentNumber
  , modelCode   :: Text
  , toPlanQty   :: Int
  , versions    :: NonEmpty Int
  }
  deriving (Eq)

formSpec :: AssignJobProps -> Form
formSpec props = Form "Создать задание" initial loadFields (formReq props)
  (createdDocument "/production/jobs/") False
  where
    initial = draftOf
      [ ("qty", str (toPlanQty props))
      , ("limit", "2")
      , ("bom", str (maximum (versions props)))
      ]
    loadFields = inputs <$> assemblerOptions
    inputs = fmap $ \people -> Layout
      [ Pick "bom" "Версия состава" [(str n, str n) | n <- toList (versions props)]
      , Pick "assembler" "Сборщик" people
      , Entry "qty" "Количество" "number" True
      , Entry "limit" "Лимит доработок (0–10)" "cycles" True
      ] []

formReq :: AssignJobProps -> Draft -> Either Text Request
formReq props (Draft values _) = do
  plan <- Plan (modelCode props)
    <$> integerField values "bom"
    <*> selectedValue values "assembler"
    <*> integerField values "qty"
    <*> integerField values "limit"
  pure $ post ("/auth/leader/order/" <> str (orderNumber props) <> "/jobs") plan
