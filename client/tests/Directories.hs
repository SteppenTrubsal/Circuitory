{-# LANGUAGE OverloadedStrings #-}
-- Run from the project root after building the client library.
-- cabal exec -- runghc -package=prot -iclient/src client/tests/Directories.hs
module Main where

import           App.Context
import           App.Router.Screen (screen)
import qualified App.Router.Screen.Directories.Catalog.DeviceCard.BomDraft.Props as DraftForm
import qualified App.Router.Screen.Directories.Catalog.DeviceCard.NewBom.Props as NewBom
import qualified App.Router.Screen.Directories.Catalog.DeviceCard.ReleaseBom.Props as Release
import qualified App.Router.Screen.Directories.Catalog.DeviceCard.Props as Card
import           App.Router.Screen.Directories.Catalog.DeviceCard.View (composition)
import qualified App.Router.Screen.Directories.Catalog.ModelForm.Action as Model
import qualified App.Router.Screen.Directories.Catalog.ModelForm.Props as Model
import qualified App.Router.Screen.Directories.Catalog.ModelForm.Update as Model
import qualified App.Router.Screen.Directories.Catalog.PartForm.Props as Part
import qualified App.Router.Screen.Directories.Partners.ContactForm.Props as Contact
import qualified App.Router.Screen.Directories.Partners.Contacts.Action as Contacts
import qualified App.Router.Screen.Directories.Partners.Contacts.Model as Contacts
import qualified App.Router.Screen.Directories.Partners.Contacts.Props as Contacts
import qualified App.Router.Screen.Directories.Partners.Contacts.Update as Contacts
import qualified App.Router.Screen.Directories.Partners.Contacts.View as Contacts
import           App.Router.Screen.Editor
import           App.Router.Screen.Table.Type (FilterAction (Reset))
import           App.Type
import           App.Utility (Request (..), decodeBody, encodeParam)

import           Control.Monad (unless)

import           Data.Aeson (FromJSON)
import qualified Data.ByteString.Lazy as B
import           Data.Maybe (isJust)
import           Data.Text (Text)
import qualified Data.Text as T
import           Data.Text.Encoding (decodeUtf8)

import           Miso.DSL (jsNull)
import           Miso.Effect (mkComponentInfo, runEffect)
import           Miso.Html.Render (toHtmlWith)

import           Protocol
import           Protocol.Catalog
import           Protocol.Session (Me (..))


main :: IO ()
main = do
  checkRoutes
  checkContacts
  checkPart
  checkModel
  checkVersions
  checkDraft
  putStrLn "Directories checks passed"

check :: String -> Bool -> IO ()
check label ok = unless ok (fail label)

html :: p -> m -> V p m a -> Text
html props model = decodeUtf8 . B.toStrict . toHtmlWith initContext props model

sends :: (FromJSON a, Eq a) => Form -> Draft -> Text -> Text -> a -> Bool
sends form values method path body = case build form values of
  Right (Request verb url (Just json)) ->
    verb == method && url == path && decodeBody json == Right body
  _ -> False

page :: [Text] -> Page
page path = Page (Me "Test" mempty) path []

checkRoutes :: IO ()
checkRoutes = do
  let render path = html () () (screen (page path))
  check "clients"    ("Клиенты" `T.isInfixOf` render ["clients"])
  check "suppliers"  ("Поставщики" `T.isInfixOf` render ["suppliers"])
  check "parts"      ("Новый компонент" `T.isInfixOf` render ["components"])
  check "models"     ("Новая модель" `T.isInfixOf` render ["models"])
  check "model card" ("Загружаем" `T.isInfixOf` render ["models", "M1"])
  check "bad path"   ("Страница не найдена" `T.isInfixOf` render ["models", "M1", "extra"])

checkContacts :: IO ()
checkContacts = do
  let url = "/auth/sales/client"
      entry = DirectoryEntry "a+b" (ContactDetails "First" "123" Nothing)
      other = DirectoryEntry "c" (ContactDetails "Second" "456" Nothing)
      form = Contact.formSpec (Contact.ContactFormProps url (Just entry))
      props = Contacts.ContactsProps ((page ["clients"]) { query = [("q", "456")] }) url
      step state action = fst $ runEffect (Contacts.updateContacts action)
        (mkComponentInfo 0 0 jsNull props initContext) state
      loaded = step (step Contacts.initContactsModel Contacts.Init)
                    (Contacts.Received (Right [entry, other]))
      reset = step loaded (Contacts.Filter Reset)
      render state = html props state (Contacts.viewContacts state)
      targeted = (page ["clients"]) { query = [("contact", encodeParam "a+b")] }
  check "contact link" (Contacts.selectedContacts targeted [entry, other] == [entry])
  check "phone search from URL" $
    not ("First" `T.isInfixOf` render loaded) && "Second" `T.isInfixOf` render loaded
  check "filter reset preserves rows" ("First" `T.isInfixOf` render reset)
  check "edit contact" (sends form (seed form) "PUT" (url <> "/a%2bb") (deDetails entry))

checkPart :: IO ()
checkPart = do
  let part = Part "P/1" "Провод" "m" "м" True
      form = Part.formSpec (Just part)
  result <- fields form
  check "unit locked" (result == Right (Part.partLayout (Fixed "Единица измерения" "м")))
  check "preserve unit code" $
    sends form (seed form) "PUT" "/auth/leader/component/P%2f1" (PartInput "P/1" "Провод" "m")

checkModel :: IO ()
checkModel = do
  let old = Just (DeviceDetail "M/1" "Модель" Nothing [])
      form = Model.formSpec old
      open = Model.updateModelForm (Model.ModelFormAct Open)
      (editor, _) = runEffect open (mkComponentInfo 0 0 jsNull old initContext) emptyEditor
      new = draftOf [("code", "M"), ("name", "Модель"), ("info", " Описание ")]
      renamed = change (Set Nothing "code" "M+2") (seed form)
  check "opening form uses current props" (opened editor && draft editor == seed form)
  check "optional model description" $
    sends (Model.formSpec Nothing) new "POST" "/auth/leader/model" (ModelInput "M" "Модель" (Just "Описание"))
  check "rename targets original model" $
    sends form renamed "PUT" "/auth/leader/model/M%2f1" (ModelInput "M+2" "Модель" Nothing)
  check "redirect after rename" $
    destination form renamed "" == Right (GoTo "/models/M%2b2")
  check "refresh unchanged code" $
    destination form (seed form) "" == Right RefreshPage

checkVersions :: IO ()
checkVersions = do
  let versions = [Version 1 True [], Version 3 False [], Version 2 True []]
      render key = html () () (composition (Card.DeviceCardProps "M1" key) versions)
      item sku = BomItem sku "Провод" "м" (quantityFromThousandths 1000)
      approved = [Version 1 True [item "Part1"], Version 2 True [item "Part2"]]
      form = NewBom.formSpec (NewBom.NewBomProps "M1" 4)
      release = Release.formSpec (BomAddress "M1" 3)
  check "latest approved version first" $
    "Part2" `T.isInfixOf` html () () (composition (Card.DeviceCardProps "M1" "") approved)
  check "default skips newer drafts" ("только для чтения" `T.isInfixOf` render "")
  check "explicit draft" ("Изменить состав" `T.isInfixOf` render "3")
  check "cannot release empty draft" (not ("Утвердить состав" `T.isInfixOf` render "3"))
  check "new version" (sends form (seed form) "POST" "/auth/leader/model/M1/bom" (NewVersion 4))
  check "open new version" (destination form (seed form) "" == Right (GoTo "/models/M1?bom=4"))
  check "release without body" $ case build release (seed release) of
    Right (Request "POST" "/auth/leader/model/M1/bom/3/release" Nothing) -> True
    _ -> False

checkDraft :: IO ()
checkDraft = do
  let norm = quantityFromThousandths 1250
      bom = Version 3 False [BomItem "P" "Провод" "м" norm]
      form = DraftForm.formSpec (DraftForm.BomDraftProps "M1" bom)
      path = "/auth/leader/model/M1/bom/3/items"
      inputs = DraftForm.bomLayout [("P", "Провод")]
      fill key val = change (Set (Just 1) key val)
      duplicate = fill "part" "P" (fill "qty" "1" (change Append (seed form)))
  check "draft quantities" (sends form (seed form) "PUT" path (Composition [Norm "P" norm]))
  check "duplicate parts" (isJust (validate inputs duplicate))
  check "empty draft" (sends form (change (Remove 0) (seed form)) "PUT" path (Composition []))
  check "non-empty draft can be approved" $
    "Утвердить состав" `T.isInfixOf` html () () (composition (Card.DeviceCardProps "M1" "") [bom])
