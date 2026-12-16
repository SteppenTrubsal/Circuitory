{-# LANGUAGE OverloadedStrings   #-}
{-# LANGUAGE ScopedTypeVariables #-}
module App.Router.Screen.Shared.Doc where

import           App.Router.Screen.Editor
import           App.Type
import           App.Utility

import qualified Data.Map                 as M
import           Data.Maybe
import           Data.Text                (Text)

import           Miso.Html.Element        (details_, summary_)

import           Protocol
import           Protocol.Production


contactInfo :: ContactDetails -> V p m a
contactInfo c =
  facts
    [ ("Компания", cdName c)
    , ("Телефон", cdPhone c)
    , ("Почта", fromMaybe "-" (cdEmail c))]

contactOptions :: Text -> IO (Result Choices)
contactOptions url = choices url $ \(DirectoryEntry handle (c :: ContactDetails)) ->
  (handle, cdName c <> " · " <> cdPhone c)

assemblerOptions :: IO (Result Choices)
assemblerOptions = choices "/auth/leader/assembler" $ \(AssemblerChoice login name) ->
  (login, name <> " · " <> login)

directoryField :: Text -> Text -> Result Choices -> Result Field
directoryField key label (Right entries) = Right (Pick key label entries)
directoryField _ _ (Left failure@(Failure code _))
  | code == 401 || code == 403           = Left failure
directoryField _ label (Left failure)    = Right (UnavailableList label failure)

itemName :: Item -> Text
itemName c = iSku c <> " · " <> iName c <> ", " <> iUnit c

expanded :: Text -> [V p m a] -> V p m a
expanded label children = details_ [] (summary_ [] [txt label] : children)

matching :: Page -> Text -> DocumentNumber -> Bool
matching page key x = param page key == "" || param page key == str x

kindName :: Text -> Text
kindName "job" = "Сборка"
kindName _     = "Доработка"

upsert :: (a -> Text) -> Text -> Maybe a -> (Text,Text)
upsert _ base Nothing    = ("POST", base)
upsert key base (Just x) = ("PUT", base <> "/" <> encodeParam (key x))

document :: Text -> Text -> IO (Result Layout) -> (Draft -> Either Text Request) -> Form
document label next load send =
  Form label (Draft M.empty [M.empty]) load send (createdDocument next) True

yesNo :: Bool -> Text
yesNo True  = "Да"
yesNo False = "Нет"

flag :: Bool -> Text
flag True  = "true"
flag False = "false"
