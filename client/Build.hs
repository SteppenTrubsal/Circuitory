module Main (main) where

import Data.List (dropWhileEnd)
import System.Directory (copyFile, createDirectoryIfMissing)
import System.FilePath ((</>), replaceExtension)
import System.Process (callProcess, readProcess)

readPath :: FilePath -> [String] -> IO FilePath
readPath program args =
  dropWhileEnd (`elem` "\r\n") <$> readProcess program args ""

main :: IO ()
main = do
  let target =
        [ "--project-file=cabal.project.client"
        , "--builddir=dist-client"
        , "client:exe:client"
        ]
      assets = "public" </> "assets"

  callProcess "cabal" ("build" : target)
  wasm <- readPath "cabal" ("list-bin" : "-v0" : target)

  libdir <- readPath "wasm32-wasi-ghc-9.14" ["--print-libdir"]
  let js = replaceExtension wasm "js"
  callProcess "node"
    [libdir </> "post-link.mjs", "--input", wasm, "--output", js]

  createDirectoryIfMissing True assets
  copyFile wasm (assets </> "client.wasm")
  copyFile js   (assets </> "ghc_wasm_jsffi.js")