module Core.Auth.Utilities.New where

import           Core.Auth.Type
import           Core.Auth.Utilities.Password

import           Crypto.Random

import           Data.ByteArray.Encoding
import           Data.ByteString              (ByteString)
import qualified Data.ByteString              as BS
import qualified Data.Text.Encoding           as TE


newSalt :: IO ByteString
newSalt = convertToBase Base16 <$> (getRandomBytes 16 :: IO ByteString)

newToken :: IO SessionId
newToken = SessionId . TE.decodeUtf8 . convertToBase Base64URLUnpadded
  <$> (getRandomBytes 32 :: IO ByteString)

dummySalt :: ByteString
dummySalt = BS.replicate 32 0x30

dummyHash :: ByteString
dummyHash = BS.replicate hashLength 0
