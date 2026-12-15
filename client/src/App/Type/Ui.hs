{-# LANGUAGE OverloadedStrings #-}
module App.Type.Ui where

import           App.Context
import           App.Type.Result

import           Data.Text          (Text)
import qualified Data.Text          as T
import           Data.Time          (defaultTimeLocale, formatTime)

import           Miso.Html.Element  hiding (data_, title_)
import           Miso.Html.Event
import           Miso.Html.Property hiding (form_, label_)
import           Miso.Types

import           Protocol

type V m a = View AppContext () m a

str :: Show a => a -> Text
str = T.pack . show

txt :: Text -> View c p m a
txt = text . ms

blank :: View c p m a
blank = vfrag []

css :: Text -> Attribute m a
css = class_ . ms

box :: Text -> [View c p m a] -> View c p m a
box name = div_ [css name]

hint :: Text -> View c p m a
hint caption = span_ [css "hint"] [txt caption]

link, primaryLink :: Text -> Text -> View c p m a
link path label = a_ [href_ (ms path), data_ "spa" ""] [txt label]
primaryLink path label = a_ [href_ (ms path), data_ "spa" "", css "button primary"] [txt label]

button :: Text -> a -> View c p m a
button label action = button_ [type_ "button", onClick action] [txt label]

submit :: Text -> Bool -> View c p m a
submit label busy = button_ ([type_ "submit", css "primary"] ++ [disabled_ | busy])
  [txt (if busy then "Отправляем…" else label)]

title :: Text -> [View c p m a] -> View c p m a
title caption actions = header_ [css "heading"] [h1_ [] [txt caption],box "actions" actions]

panel :: Text -> [View c p m a] -> View c p m a
panel caption children = section_ [css "panel"] (h2_ [] [txt caption] : children)

facts :: [(Text,Text)] -> View c p m a
facts values = dl_ [css "facts"] [div_ [] [dt_ [] [txt k],dd_ [] [txt v]] | (k,v) <- values]

alert :: Text -> View c p m a
alert message = p_ [css "warning",role_ "alert"] [txt message]

pause :: Maybe Text -> View c p m a
pause = maybe blank (alert . ("Приостановлено · " <>))

empty :: Text -> View c p m a
empty message = box "empty" [strong_ [] [txt message]]

remote :: a -> Remote b -> (b -> View c p m a) -> View c p m a
remote retry state render = case state of
  Loading -> p_ [role_ "status",css "loading"] ["Загружаем…"]
  Failed (Failure code message) -> box "empty"
    [if code == 404 then hint message else alert message, button "Обновить" retry]
  Loaded value -> render value

table :: [Text] -> [[View c p m a]] -> View c p m a
table _ [] = empty "Нет записей"
table labels rows = box "scroll" [table_ []
  [ thead_ [] [tr_ [] [th_ [] [txt label] | label <- labels]]
  , tbody_ [] [tr_ [] (zipWith cell labels row) | row <- rows] ]]
  where cell label node' = td_ [data_ "label" (ms label)] [node']

tabs :: Text -> Text -> [(Text,Text)] -> View c p m a
tabs base selected choices = nav_ [css "tabs"]
  [a_ [href_ (ms (base <> k)), data_ "spa" "", css (if k == selected then "current" else "")]
    [txt label] | (k,label) <- choices]

quantity :: Show n => n -> View c p m a
quantity n = span_ [css "number"] [txt (str n)]

day :: Day -> Text
day = T.pack . formatTime defaultTimeLocale "%d.%m.%Y"

moment :: Timestamp -> Text
moment = T.pack . formatTime defaultTimeLocale "%d.%m.%Y %H:%M" . localTimestamp

due :: Day -> Bool -> View c p m a
due date late = span_ [css (if late then "late" else "")]
  [txt (day date), if late then small_ [] ["Просрочен"] else blank]

device :: Device -> Text
device d = dCode d <> " · " <> dName d

orderLink :: DocumentNumber -> View c p m a
orderLink n = link ("/orders/" <> str n) ("№" <> str n)

jobLink :: DocumentNumber -> View c p m a
jobLink n = link ("/production/jobs/" <> str n) ("№" <> str n)

decimal :: Quantity -> Text
decimal = T.replace "." "," . quantityText

money :: Money -> Text
money = T.replace "." "," . moneyText

statuses :: [(Text, Text)]
statuses =
  [ ("accepted","Принят"),("production","В производстве"),("ready","Готов к отгрузке")
  , ("completed","Завершено"),("paused","Приостановлено"),("cancelled","Отменено")
  , ("ordered","Заказана"),("partial","Получена частично"),("received","Получена")
  , ("pending","Требует назначения")
  , ("planned","Запланировано"),("assembling","В работе"),("quality","На контроле")
  , ("assigned","Назначено"),("in_progress","В работе"),("awaiting_check","Ожидает повторной проверки")
  ]

status :: WireCode s => s -> View c p m a
status = statusBadge . wireCode

statusBadge :: Text -> View c p m a
statusBadge code = span_ [css ("badge " <> code)] [txt (maybe code id (lookup code statuses))]

field :: Text -> View c p m a -> View c p m a
field label node' = label_ [css "field"] [span_ [] [txt label], node']

input :: Text -> Text -> (Text -> a) -> [Attribute m a] -> View c p m a
input kind value change attrs = input_
  ([type_ (ms kind), value_ (ms value),onInput (change . fromMisoString)] ++ attrs)

select :: Text -> [(Text,Text)] -> (Text -> a) -> View c p m a
select value choices change = select_ [onChange (change . fromMisoString)]
  [option_ [value_ (ms k), selected_ (value == k)] [txt label] | (k,label) <- choices]

check :: Text -> Bool -> a -> View c p m a
check label marked action = label_ [css "check"]
  [input_ [type_ "checkbox", checked_ marked, onClick action],txt label]
