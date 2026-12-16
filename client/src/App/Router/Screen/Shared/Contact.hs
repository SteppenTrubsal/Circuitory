{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Shared.Contact where
import           App.Router.Screen.Editor
import           App.Router.Screen.Shared.Doc
import           App.Utility

import           Data.Maybe
import           Data.Text                    (Text)

import           Protocol


contactSpec :: Text -> Maybe (DirectoryEntry ContactDetails) -> Form
contactSpec url old =
  simple (maybe "Добавить" (const "Изменить") old) seedValues
    [ Entry "name" "Название" "text" True
    , Entry "phone" "Телефон" "tel" True
    , Entry "email" "Почта" "email" False] $ \v ->
        payload method path (ContactDetails (trim v "name") (trim v "phone") (optional v "email"))
  where
    (method,path) = upsert deEntry url old
    seedValues = maybe []
      (\(DirectoryEntry _ x) ->
        [ ("name", cdName x)
        , ("phone", cdPhone x)
        , ("email", fromMaybe "" $ cdEmail x)
        ]
      ) old
