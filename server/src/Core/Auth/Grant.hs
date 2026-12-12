{-# LANGUAGE RankNTypes          #-}
{-# LANGUAGE KindSignatures      #-}
{-# LANGUAGE TypeApplications    #-}
{-# LANGUAGE ScopedTypeVariables #-}
{-# LANGUAGE OverloadedStrings   #-}
{-# LANGUAGE RoleAnnotations     #-}
module Core.Auth.Grant(Grant, grant, guarded) where

import           Control.Monad.Reader

import           Core.App.Root.Auth
import           Core.Auth.Type
import           Core.Error

import           Data.Proxy
import qualified Data.Set             as S

import           Monad

import           Servant.Server


-- Доказательство того, что у пользователя запроса есть роль.
-- Конструктор не экспортируется: значение выдаёт только 'grant' после
-- проверки, поэтому ролевое окружение без неё не собрать.
type role Grant nominal
newtype Grant (r :: RoleCode)
  = Grant ()

grant :: forall r. KnownRole r => AppAuth (Grant r)
grant = do
  granted <- asks (roles . user)
  if roleVal (Proxy @r) `S.member` granted
    then pure (Grant ())
    else abort $ failure err403 "Недостаточно прав"

-- Построение ролевого окружения: роль выводится из типа поля Grant.
guarded :: KnownRole r => (AuthEnv -> Grant r -> child) -> AppAuth child
guarded make = asks make <*> grant
