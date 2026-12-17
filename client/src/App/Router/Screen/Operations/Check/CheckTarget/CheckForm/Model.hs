{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Check.CheckTarget.CheckForm.Model where

import           App.Router.Screen.Editor (Editor, emptyEditor)

import           Control.Lens             (makeLenses)


data CheckFormModel = CheckFormModel
  { _editor    :: Editor
  , _reviewing :: Bool
  }
  deriving (Eq)
makeLenses ''CheckFormModel

initCheckFormModel :: CheckFormModel
initCheckFormModel = CheckFormModel emptyEditor False
