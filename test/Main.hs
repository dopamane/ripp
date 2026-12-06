module Main (main) where

import Data.Binary.Get
import qualified Data.ByteString.Lazy as BS
import qualified Data.ByteString.Lazy.Char8 as BSC
import Data.Rap
import Paths_ripp
import Ripp
import System.FilePath
import Test.Tasty
import Test.Tasty.Golden

main :: IO ()
main = getDataDir >>= \ddir -> defaultMain $ testGroup "Ripp"
  [ goldenVsString "hello" (ddir </> "hello" <.> "txt") $
    BSC.pack . show . ripp . runGet getRap <$> BS.readFile (ddir </> "hello" <.> "wav")
  ]
