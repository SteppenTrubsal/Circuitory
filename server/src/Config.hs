{-# LANGUAGE TemplateHaskell #-}
module Config where

import           Config.Common
import           Config.Cookies
import           Config.Database
import           Config.Failures
import           Config.Pool

import           Control.Lens

import           Data.Aeson.TH
import qualified Data.Yaml       as Y

import           System.Exit     (die)

confPath :: FilePath
confPath = "server.yaml"

data Config = Config
  { _common   :: CommonConf
  , _database :: DbConf
  , _dbPool   :: PoolConf
  , _cookies  :: CookieConf
  , _failure  :: FailuresConf
  }
makeLenses ''Config
$(deriveJSON defaultOptions {fieldLabelModifier = drop 1} ''Config)

loadConf :: IO Config
loadConf = do
  errs <- Y.decodeFileEither confPath
  case errs of
    Left err  -> die (Y.prettyPrintParseException err)
    Right cfg -> pure cfg
