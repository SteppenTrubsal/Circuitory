module Main (main) where

import qualified MyLib (someFunc)

foreign export javascript "hs_start" main :: IO ()

main :: IO ()
main = putStrLn "Hello, Haskell!"