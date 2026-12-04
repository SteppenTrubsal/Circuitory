module Nested.Nikto.Monad where

import           Baza

import           Core

import           Nested.Nikto.Env

type NiktoApp = App NiktoEnv

runNikto :: NiktoApp a -> BasicApp a
runNikto = krutka $ const NiktoEnv
