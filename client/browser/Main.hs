module Main (main) where

import Launch

foreign export javascript "hs_start" main :: IO ()

main :: IO ()
main = launch