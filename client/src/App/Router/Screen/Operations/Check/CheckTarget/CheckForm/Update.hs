{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Check.CheckTarget.CheckForm.Update where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Check.CheckTarget.CheckForm.Action
import           App.Router.Screen.Operations.Check.CheckTarget.CheckForm.Model
import           App.Router.Screen.Operations.Check.CheckTarget.CheckForm.Props
import           App.Type

import           Control.Lens                                                    (use, (.=), (^.))

import           Data.Text                                                       (Text)

import           Miso.Effect                                                     (getProps)
import           Miso.State                                                      (get)


updateCheckForm :: CheckFormAct -> E CheckFormProps CheckFormModel CheckFormAct
updateCheckForm (CheckFormAct Close) = reviewing .= False

updateCheckForm (CheckFormAct Submit) = do
  confirmed <- use reviewing
  state <- use editor
  if confirmed
    then editResult Submit
    else case layout state of
      Loaded inputs -> case reviewError inputs (draft state) of
        Just problem -> editor .= state { message = problem }
        Nothing      -> reviewing .= True
      _ -> pure ()

updateCheckForm (CheckFormAct action) = editResult action

reviewError :: Layout -> Draft -> Maybe Text
reviewError inputs result@(Draft values _)
  | Just problem <- validate inputs result = Just problem
  | any positive ["rework", "scrap"], optional values "note" == Nothing =
      Just "Укажите причину дефекта"
  | otherwise = Nothing
  where
    positive = either (const False) (> 0) . integerField values

editResult :: Edit -> E CheckFormProps CheckFormModel CheckFormAct
editResult action = do
  props <- getProps
  model <- get
  let save next = CheckFormModel next (model ^. reviewing && busy next)
  edit (formSpec props) (model ^. editor) save CheckFormAct action
