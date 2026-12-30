-- SPDX-FileCopyrightText: 2026 The Freezing Chicken
-- SPDX-License-Identifier: AGPL-3.0-only

module MockCase (mockCase) where

import Data.Char (toLower, toUpper)
import System.Random (randomRIO)

-- | Return a randomized copy of the input in IO, starting with equal odds.
mockCase :: String -> IO String
mockCase = go False 0.5
  where
    -- Preserve uncased characters without drawing a random number.
    go _ _ [] = pure []
    go up p (c:cs)
      | lo == hi = (c :) <$> go up p cs
      | otherwise = do
          -- A repeat halves the probability for the next letter.
          draw <- randomRIO (0.0, 1.0 :: Double)
          let (next, chance) = if draw < p then (up, p / 2) else (not up, 0.25)
          ((if next then hi else lo) :) <$> go next chance cs
      where
        lo = toLower c
        hi = toUpper c
