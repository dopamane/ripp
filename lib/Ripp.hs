-- | riff prettyprinter
module Ripp (ripp) where

import qualified Data.ByteString.Lazy as BS
import Prettyprinter
import Data.Rap

ripp :: Rap -> Doc ann
ripp (Verse n bs) = pretty n <+> pretty (BS.length bs)
ripp (Stanza n t rs) = vsep[pretty n <+> pretty t,indent 2 $ vsep $ ripp <$> rs]
