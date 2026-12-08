{-# LANGUAGE TemplateHaskell #-}
module Core.App.Core where

import           Config
import           Config.Database
import           Config.Pool

import           Control.Lens

import           Core.Deps

import           Data.ByteString                (ByteString)
import           Data.Text                      (pack)
import           Data.Text.Encoding             (encodeUtf8)

import           Db.Interface

import           Monad

import           Squeal.PostgreSQL.Session.Pool

data AppEnv = AppEnv
  { _conf :: Config
  , _pool :: DbPool
  }
makeLenses ''AppEnv

type AppCore = App AppEnv

initEnv :: AppDeps -> IO AppEnv
initEnv deps = do
  pool' <- initDbPool $ config deps

  pure $ AppEnv
    { _conf = config deps
    , _pool = pool'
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
