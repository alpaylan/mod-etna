module Etna.Gens.SmallCheck
  ( series_invert_mod_natural_unit
  , series_invert_mod_word_unit
  ) where

import qualified Test.SmallCheck.Series as SC

-- | invertMod (x :: Mod 1) — every Int reduces to 0 :: Mod 1, so the
-- bug surfaces on any input. Defer to the built-in Int 'Serial'
-- instance which yields 0, 1, -1, 2, -2, ... up to the depth
-- bound. This trivially exposes the bug at depth 0.
series_invert_mod_natural_unit :: Monad m => SC.Series m Int
series_invert_mod_natural_unit = SC.series

-- | Same library-faithful enumeration for the Word-backed module.
series_invert_mod_word_unit :: Monad m => SC.Series m Int
series_invert_mod_word_unit = SC.series
