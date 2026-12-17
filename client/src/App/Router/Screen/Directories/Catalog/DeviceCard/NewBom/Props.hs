{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Directories.Catalog.DeviceCard.NewBom.Props where

import           App.Router.Screen.Directories.Catalog.Route
import           App.Router.Screen.Editor
import           App.Utility

import           Data.Text                                   (Text)

import           Protocol.Catalog                            (NewVersion (..))


data NewBomProps = NewBomProps
  { modelCode   :: Text
  , nextVersion :: Int
  }
  deriving (Eq)

formSpec :: NewBomProps -> Form
formSpec (NewBomProps code next) =
  ( checked "Создать версию" [("version", str next)]
      [ Entry "version" "Номер версии" "number" True ]
      (formReq code)
  )
  { destination = afterSave code }

formReq :: Text -> Values -> Either Text Request
formReq code values = do
  number <- integerField values "version"
  pure $ post (modelUrl code <> "/bom") (NewVersion number)

afterSave :: Text -> Destination
afterSave code (Draft values _) _ =
  Right (GoTo (versionPath code <> value values "version"))
