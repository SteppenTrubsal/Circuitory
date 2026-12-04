module Nested.Nikto.Monad where

import           Core

import           Nested.Nikto.Env

type NiktoApp = App NiktoEnv

runNikto :: NiktoApp a -> App outer a
runNikto = krutka $ const NiktoEnv
