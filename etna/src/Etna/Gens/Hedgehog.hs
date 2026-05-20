module Etna.Gens.Hedgehog
  ( gen_invert_mod_natural_unit
  , gen_invert_mod_word_unit
  ) where

import           Hedgehog       (Gen)
import qualified Hedgehog.Gen   as Gen
import qualified Hedgehog.Range as Range

-- | invertMod (x :: Mod 1) — every Int reduces to 0 :: Mod 1, so the
-- bug surfaces on any input. We use the full Int range (linearFrom
-- with origin 0 covers Int from minBound to maxBound) so the
-- distribution mirrors the upstream Bodigrim/mod 'Arbitrary (Mod m)'
-- instance, which draws from arbitraryBoundedEnum / arbitrary.
gen_invert_mod_natural_unit :: Gen Int
gen_invert_mod_natural_unit =
  Gen.int (Range.linearFrom 0 minBound maxBound)

-- | Same library-faithful distribution for the Word-backed module.
gen_invert_mod_word_unit :: Gen Int
gen_invert_mod_word_unit =
  Gen.int (Range.linearFrom 0 minBound maxBound)
