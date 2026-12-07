module Sequences where

import Data.Char (ord, chr)

-- | Returns the first argument if it is larger than the second,
-- the second argument otherwise
maxOf2 :: Int -> Int -> Int
maxOf2 n1 n2
  | n1 > n2 = n1
  | otherwise = n2

-- | Returns the largest of three Ints
maxOf3 :: Int -> Int -> Int -> Int
maxOf3 n1 n2 n3 = maxOf2 (maxOf2 n1 n2) n3

-- | Returns True if the character represents a digit '0'..'9';
-- False otherwise
isADigit :: Char -> Bool
isADigit c = c >= '0' && c <= '9'

-- | Returns True if the character represents an alphabetic
-- character either in the range 'a'..'z' or in the range 'A'..'Z';
-- False otherwise
isAlpha :: Char -> Bool
isAlpha c = c >= 'A' && c <= 'Z' || c >= 'a' && c <= 'z'

-- | Returns the integer [0..9] corresponding to the given character.
-- Note: this is a simpler version of digitToInt in module Data.Char,
-- which does not assume the precondition.
digitToInt :: Char -> Int
-- Pre: the character is one of '0'..'9'
digitToInt c = ord c - ord '0'

-- | Returns the upper case character corresponding to the input
-- where appropriate.
toUpper :: Char -> Char
toUpper c
  | c >= 'a' && c <= 'z' = chr (ord c - ord 'a' + ord 'A')
  | otherwise = c

--
-- Sequences and series
--

-- | Arithmetic sequence
arithmeticSeq :: Double -> Double -> Int -> Double
arithmeticSeq a d n = a + fromIntegral n * d

-- | Geometric sequence
geometricSeq :: Double -> Double -> Int -> Double
geometricSeq a r n = a * r ^ n

-- | Arithmetic series
arithmeticSeries :: Double -> Double -> Int -> Double
arithmeticSeries a d n = (n' + 1) * (a + d * n' / 2)
  where n' = fromIntegral n

-- | Geometric series
geometricSeries :: Double -> Double -> Int -> Double
geometricSeries a r n
  | r == 1 = a * (fromIntegral n + 1)
  | otherwise = a * (1 - r ^ (n + 1)) / (1 - r)
