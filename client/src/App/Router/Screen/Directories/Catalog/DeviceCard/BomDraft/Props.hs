{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Directories.Catalog.DeviceCard.BomDraft.Props where

import           App.Router.Screen.Directories.Catalog.Route
import           App.Router.Screen.Editor
import           App.Type
import           App.Utility

import qualified Data.Map.Strict                             as Map
import           Data.Text                                   (Text)

import           Protocol                                    (quantityText)
import           Protocol.Catalog


data BomDraftProps = BomDraftProps
  { modelCode :: Text
  , version   :: Version
  }
  deriving (Eq)

formSpec :: BomDraftProps -> Form
formSpec (BomDraftProps code bom) = Form
  { caption     = "Изменить состав"
  , seed        = Draft Map.empty (map itemValues (vItems bom))
  , fields      = loadFields
  , build       = formReq (BomAddress code (vVersionNo bom))
  , destination = refreshPage
  , standalone  = False
  }

itemValues :: BomItem -> Values
itemValues item = Map.fromList
  [ ("part", biSku item)
  , ("qty", quantityText (biQty item))
  ]

loadFields :: IO (Result Layout)
loadFields = do
  options <- choices partsUrl partChoice
  pure (bomLayout <$> options)

partChoice :: Part -> (Text, Text)
partChoice part =
  ( pSku part
  , pSku part <> " · " <> pName part <> ", " <> pUnitName part
  )

bomLayout :: Choices -> Layout
bomLayout options = Layout []
  [ Pick "part" "Компонент" options
  , Entry "qty" "Норма" "decimal" True
  ]

formReq :: BomAddress -> Draft -> Either Text Request
formReq address (Draft _ rows) = do
  norms <- traverse itemNorm rows
  pure $ payload "PUT" (bomPath address <> "/items") (Composition norms)

itemNorm :: Values -> Either Text Norm
itemNorm row = Norm <$> selectedValue row "part" <*> quantityField row "qty"
