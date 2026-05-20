module Etna.Gens.Falsify
  ( gen_invert_mod_natural_unit
  , gen_invert_mod_word_unit
  ) where

import qualified Test.Falsify.Generator as F
import qualified Test.Falsify.Range     as FR

-- | invertMod (x :: Mod 1) — every Int reduces to 0 :: Mod 1, so the
-- bug surfaces on any input. We draw from the full Int range
-- (withOrigin 0) so the distribution mirrors the upstream
-- Bodigrim/mod 'Arbitrary (Mod m)' instance.
gen_invert_mod_natural_unit :: F.Gen Int
gen_invert_mod_natural_unit =
  F.inRange (FR.withOrigin (minBound :: Int, maxBound :: Int) 0)

-- | Same library-faithful distribution for the Word-backed module.
gen_invert_mod_word_unit :: F.Gen Int
gen_invert_mod_word_unit =
  F.inRange (FR.withOrigin (minBound :: Int, maxBound :: Int) 0)
