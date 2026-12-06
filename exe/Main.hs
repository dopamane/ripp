module Main (main) where

import Data.Binary.Get
import qualified Data.ByteString.Lazy as BS
import Data.Rap
import Data.Version
import Options.Applicative
import Paths_ripp
import Ripp

main :: IO ()
main = do
  iM <- customExecParser prefs' $
    info (parser <**> simpleVersioner (showVersion version) <**> helper)
    (progDesc "riff prettyprinter")
  print . ripp . runGet getRap =<< maybe BS.getContents BS.readFile iM
  where
    prefs' = prefs $ showHelpOnError <> showHelpOnEmpty

parser :: Parser (Maybe FilePath)
parser = optional $ strArgument $ metavar "FILE" <>
  completer (bashCompleter "file") <> help "input file otherwise STDIN"
