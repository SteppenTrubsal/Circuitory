module Core.Auth.Utilities.Password where

import           Core.Auth.Utilities.Aargon

import           Crypto.Error
import           Crypto.KDF.Argon2

import           Data.ByteArray
import           Data.ByteString            (ByteString)
import           Data.Text                  (Text)
import qualified Data.Text.Encoding         as TE


hashLength :: Int
hashLength = 32

hashPassword :: Text -> ByteString -> Maybe ByteString
hashPassword pass salt =
  maybeCryptoError $ hash argon2Options (TE.encodeUtf8 pass) salt hashLength

verifyPassword :: Text -> ByteString -> ByteString -> Bool
verifyPassword pass salt expected =
  maybe False (`constEq` expected) (hashPassword pass salt)
