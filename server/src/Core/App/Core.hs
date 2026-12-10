{-# LANGUAGE TemplateHaskell #-}
module Core.App.Core where

import           Config
import           Config.Database
import           Config.Pool

import           Control.Lens
import           Control.Monad.Reader

import           Core.Auth.Type.Session
import           Core.Deps

import           Data.ByteString                (ByteString)
import           Data.Text                      (pack)
import           Data.Text.Encoding             (encodeUtf8)

import           Db

import           Monad

import           Squeal.PostgreSQL.Session.Pool

data AppEnv = AppEnv
  { _conf  :: Config
  , _pool  :: DbPool
  , _store :: AuthStore
  }
makeLenses ''AppEnv

type AppCore = App AppEnv


class HasApp env where
  appEnv :: env -> AppEnv

instance HasApp AppEnv where
  appEnv = id

db :: HasApp env => DbAct a -> App env a
db action = do
  p <- asks (view pool . appEnv)
  liftIO $ runDb p action

initEnv :: AppDeps -> IO AppEnv
initEnv deps = do
  pool'  <- initDbPool $ config deps
  store' <- newAuthStore

  pure $ AppEnv
    { _conf  = config deps
    , _pool  = pool'
    , _store = store'
    }

initDbPool :: Config -> IO DbPool
initDbPool cfg =
  createConnectionPool
    (createConnString $ cfg ^. database)
    (cfg ^. dbPool . subPools)
    (fromIntegral $ cfg ^. dbPool . keepOn)
    (cfg ^. dbPool . conns)


createConnString :: DbConf -> ByteString
createConnString cfg = encodeUtf8 . pack . unwords $
  [ field "host"     (cfg ^. dbHost)
  , field "port"     (show $ cfg ^. dbPort)
  , field "dbname"   (cfg ^. dbName)
  , field "user"     (cfg ^. dbUser)
  , field "password" (cfg ^. dbPassword)
  ]
  where
    field key val = key <> "='" <> concatMap escape val <> "'"

    escape :: Char -> String
    escape '\'' = "\\'"
    escape '\\' = "\\\\"
    escape char = [char]
