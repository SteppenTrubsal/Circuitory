module Main (main) where

import Counter

foreign export javascript "hs_start" main :: IO ()

main :: IO ()
main = counter