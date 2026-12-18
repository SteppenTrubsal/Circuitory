{-# LANGUAGE OverloadedStrings #-}
module Logic.Employee where

import           Data.Char            (isAsciiLower, isDigit)
import           Data.Maybe           (mapMaybe)
import qualified Data.Set             as Set
import           Data.Text            (Text)
import qualified Data.Text            as T

import           Db.Advanced.Employee (Profile (..))
import           Db.Types.Common
import qualified Db.Types.Employees   as E
import qualified Db.Types.Roles       as R

import           Logic.Common

import qualified Protocol             as P
import qualified Protocol.Employee    as P
import qualified Protocol.Production  as P

employee :: Profile -> P.DirectoryEntry P.Employee
employee (Profile e account roles) = P.DirectoryEntry (handle $ E.id e) $
  P.Employee (E.full_name e) (E.position e) (E.phone e) (E.active e)
    (uncurry P.Account <$> account) (Set.fromList $ mapMaybe (P.parseCode . R.code) roles)

employeeDetails :: P.EmployeeInput -> Result E.EmployeeDetails
employeeDetails (P.EmployeeInput name position phone _) =
  E.EmployeeDetails <$> required name <*> pure (optionalText phone) <*> required position

username :: Text -> Result Text
username raw = do
  let login = T.toLower (T.strip raw)
      allowed c = isAsciiLower c || isDigit c || c `elem` ("._-" :: String)
  validate (T.length login >= 3 && T.length login <= 64 && T.all allowed login) "Некорректный логин"
  pure login

roleChoices :: [R.Role] -> [P.RoleChoice]
roleChoices = mapMaybe choice
  where choice r = (\code -> P.RoleChoice code (R.name r)) <$> P.parseCode (R.code r)

activeAssemblers :: [Profile] -> [(Text, E.Employee)]
activeAssemblers staff =
  [(login, e) | Profile e (Just (login, True)) roles <- staff, E.active e,
                any ((== P.wireCode P.Assembler) . R.code) roles]

assemblers :: [Profile] -> [P.AssemblerChoice]
assemblers = map (\(login, e) -> P.AssemblerChoice login (E.full_name e)) . activeAssemblers

assemblerId :: Text -> [Profile] -> Result (Id E.Employee)
assemblerId login staff =
  E.id . snd <$> findRow "Активный сборщик" ((== login) . fst) (activeAssemblers staff)
