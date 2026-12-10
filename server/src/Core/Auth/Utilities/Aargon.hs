module Core.Auth.Utilities.Aargon where

import           Crypto.KDF.Argon2

argon2Options :: Options
argon2Options = Options
  { iterations  = 2
  , memory      = 19456
  , parallelism = 1
  , variant     = Argon2id
  , version     = Version13
  }
