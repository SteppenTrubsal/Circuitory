{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Editor
  ( module App.Router.Screen.Editor.Fields
  , module App.Router.Screen.Editor.Type
  , module App.Router.Screen.Editor.Utility
  , simple, checked, choices, edit, renderEditor, renderEditorWith
  ) where

import           App.Context
import           App.Router.Screen.Editor.Fields
import           App.Router.Screen.Editor.Type
import           App.Router.Screen.Editor.Utility
import           App.Type
import           App.Utility

import           Control.Lens                     ((%=), (+=), (?=))
import           Control.Monad                    (unless)

import           Data.Aeson.Types                 (FromJSON)
import           Data.Text                        (Text)
import qualified Data.Text                        as T

import           Miso.Effect                      (io, io_, modifyContext_)
import           Miso.Html.Element                (form_, h2_)
import           Miso.Html.Event                  (onSubmit)
import           Miso.State                       (put)


simple :: Text -> [(Text, Text)] -> [Field] -> (Values -> Request) -> Form
simple label initial inputs send =
  checked label initial inputs (Right . send)

checked :: Text -> [(Text, Text)] -> [Field] -> (Values -> Either Text Request) -> Form
checked label initial inputs send =
  Form label (draftOf initial) (plain inputs) (\(Draft v _) -> send v) refreshPage False

plain :: [Field] -> IO (Result Layout)
plain inputs = pure (Right (Layout inputs []))

choices :: FromJSON item => Text -> (item -> (Text,Text)) -> IO (Result Choices)
choices url item = fmap (map item) <$> readApi url


edit :: Form -> Editor -> (Editor -> m) -> (Edit -> a) -> Edit -> E p m a
edit spec _ wrap emit Open = do
  put $ wrap (initialEditor spec) { opened = True }
  io (emit . Ready <$> fields spec)

edit spec state wrap emit Reload = do
  put $ wrap state { layout = Loading, message = "" }
  io (emit . Ready <$> fields spec)

edit spec _ wrap _ Close =
  put (wrap (initialEditor spec))

edit _ state wrap _ (Ready reply) = do
  handleAccess reply
  put $ wrap state { layout = either Failed Loaded reply }

edit _ state wrap _ action@(Set _ _ _) =
  editDraft state wrap action

edit _ state wrap _ Append =
  editDraft state wrap Append

edit _ state wrap _ action@(Remove _) =
  editDraft state wrap action

edit spec state wrap emit Submit
  | busy state = pure ()
  | Loaded inputs <- layout state =
      case prepare inputs of
        Left problem -> warn state wrap problem
        Right req@(Request _ path _) -> do
          put $ wrap state { busy = True, message = "" }
          io (emit . Saved path <$> request req)
  | otherwise = pure ()
  where
    prepare inputs
      | Just problem <- validate inputs (draft state) = Left problem
      | otherwise = build spec (draft state)

edit _ state wrap _ (Saved _ (Left failure@(Failure code msg))) = do
  handleAccess (Left failure)
  warn state wrap problem
  where
    problem = case code of
      0   -> "Проверьте результат операции перед повтором"
      409 -> msg <> ". Обновите данные и сверьте ввод."
      _   -> msg

edit spec state wrap _ (Saved path (Right response)) =
  case destination spec (draft state) response of
    Left (Failure _ msg) -> warn state wrap msg
    Right (GoTo url)     -> io_ (replace url)
    Right RefreshPage    -> do
      put (wrap (initialEditor spec))
      modifyContext_ $ do
        authState %= refreshProfile
        revision  += 1
        notice    ?= confirmation
  where
    refreshProfile (Authed _) | "/auth/admin/employee/" `T.isPrefixOf` path = Checking
    refreshProfile profile = profile

    confirmation
      | "/auth/warehouse/" `T.isPrefixOf` path
      , Right number <- decodeCreated response =
          "Движение №" <> str number <> " зарегистрировано"
      | otherwise = "Изменения сохранены"

editDraft :: Editor -> (Editor -> m) -> Edit -> E p m a
editDraft state wrap action = unless (busy state) $
  put $ wrap state { draft = change action (draft state), message = "" }

warn :: Editor -> (Editor -> m) -> Text -> E p m a
warn state wrap problem =
  put $ wrap state { busy = False, message = problem }

renderEditor :: Form -> Editor -> (Edit -> a) -> V p m a
renderEditor spec state emit = renderEditorWith spec state emit blank

renderEditorWith :: Form -> Editor -> (Edit -> a) -> V p m a -> V p m a
renderEditorWith spec state emit extra
  | not (opened state) = button (caption spec) (emit Open)
  | otherwise = box (if standalone spec then "panel" else "dialog")
      [ box "sheet"
        [ h2_ [] [txt (caption spec)]
        , extra
        , remote (emit Reload) (layout state) render
        , if standalone spec || busy state then blank else button "Отмена" (emit Close)
        ]
      ]
  where
    Draft values rows = draft state
    submitLabel = if standalone spec then caption spec else "Подтвердить"

    render (Layout inputs lineFields) = form_ [onSubmit (emit Submit)]
      [ box "fields" (map (editorField emit Nothing values) inputs)
      , renderRows lineFields
      , if T.null (message state) then blank else alert (message state)
      , submit submitLabel (busy state)
      ]

    renderRows [] = blank
    renderRows lineFields = box "lines" $
      zipWith (renderRow lineFields) [0..] rows ++ [button "+ Позиция" (emit Append)]

    renderRow lineFields i row = box "fields line" $
      map (editorField emit (Just i) row) lineFields ++ [button "Убрать" (emit (Remove i))]
