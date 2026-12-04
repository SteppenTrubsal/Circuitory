module Core.App.Runner where

import           Control.Monad.Reader

import           Core.App.App

runAppIO :: env -> App env a -> IO a
runAppIO env act = runReaderT (unApp act) env

krutka :: (outer -> inner) -> App inner a -> App outer a
krutka makeInner (App act) =
  App $ withReaderT makeInner act
