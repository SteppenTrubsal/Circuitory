{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Directories.Catalog.PartForm.Props where

import           App.Router.Screen.Directories.Catalog.Route
import           App.Router.Screen.Editor
import           App.Router.Screen.Shared.Doc                (upsert)
import           App.Type
import           App.Utility

import           Data.Text                                   (Text)

import           Protocol.Catalog


type PartFormProps = Maybe Part

formSpec :: PartFormProps -> Form
formSpec old = Form
  { caption     = maybe "Новый компонент" (const "Изменить") old
  , seed        = draftOf (seedValues old)
  , fields      = loadFields old
  , build       = formReq old
  , destination = refreshPage
  , standalone  = False
  }

seedValues :: PartFormProps -> [(Text, Text)]
seedValues Nothing     = []
seedValues (Just part) =
  [ ("sku", pSku part)
  , ("name", pName part)
  , ("unit", pUnitCode part)
  ]

loadFields :: PartFormProps -> IO (Result Layout)
loadFields old = do
  unit <- unitField old
  pure (partLayout <$> unit)

partLayout :: Field -> Layout
partLayout unit = Layout
  [ Entry "sku" "Артикул" "text" True
  , Entry "name" "Название" "text" True
  , unit
  ] []

unitField :: PartFormProps -> IO (Result Field)
unitField (Just part) | pUnitLocked part =
  pure (Right (Fixed "Единица измерения" (pUnitName part)))
unitField _ = do
  units <- choices "/auth/leader/unit" $ \(UnitChoice code name) -> (code, name)
  pure (Pick "unit" "Единица измерения" <$> units)

formReq :: PartFormProps -> Draft -> Either Text Request
formReq old (Draft values _) =
  Right $ payload method path $ PartInput
    (trim values "sku")
    (trim values "name")
    (value values "unit")
  where
    (method, path) = upsert pSku partsUrl old
