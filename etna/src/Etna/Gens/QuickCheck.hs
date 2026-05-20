module Etna.Gens.QuickCheck
  ( gen_invert_mod_natural_unit
  , gen_invert_mod_word_unit
  ) where

import qualified Test.QuickCheck as QC

-- | invertMod (x :: Mod 1) — every Int reduces to 0 :: Mod 1, so the
-- bug surfaces on any input. We follow the upstream Bodigrim/mod
-- 'Arbitrary (Mod m)' pattern: oneof [arbitraryBoundedEnum,
-- negate <$> arbitraryBoundedEnum, fromInteger <$> arbitrary]. Here
-- the property takes Int directly, so we draw from QC.arbitrary
-- (sized Int distribution covering the whole Int range, including
-- 0, +/-1, and Int extremes) plus an explicit 0 case so the
-- bug-trigger value appears within a small trial budget.
gen_invert_mod_natural_unit :: QC.Gen Int
gen_invert_mod_natural_unit =
  QC.frequency
    [ (1,  pure 0)
    , (1,  pure (negate (maxBound :: Int)))
    , (1,  pure (maxBound :: Int))
    , (12, QC.arbitrary)
    ]

-- | Same library-faithful distribution for the Word-backed module.
-- Mod 1 has 0 as its only inhabitant regardless of the Int value.
gen_invert_mod_word_unit :: QC.Gen Int
gen_invert_mod_word_unit =
  QC.frequency
    [ (1,  pure 0)
    , (1,  pure (negate (maxBound :: Int)))
    , (1,  pure (maxBound :: Int))
    , (12, QC.arbitrary)
    ]
