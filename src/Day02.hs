module Day02 (part1, part2) where

import Data.Text qualified as T
import Data.Text.Read (decimal)

data IdRange = IdRange Int Int deriving stock (Show, Eq)

parseId :: Text -> IdRange
parseId input = case T.splitOn "-" input of
  [left, right] -> IdRange (extractInt left) (extractInt right)
  _ -> error "Unexpected input format"
  where
    extractInt t = case decimal t of
      Right (n, _) -> n
      Left err -> error $ toText ("Failed to parse: " <> err)

parseInput :: Text -> [IdRange]
parseInput = map parseId . T.splitOn "," . T.strip

countInvalidIds :: (Int -> Bool) -> Int -> IdRange -> Int
countInvalidIds f acc (IdRange left right) =
  let range = [left .. right]
      invalidIds = filter f range
   in acc + sum invalidIds

part1 :: Text -> Int
part1 input =
  let ranges = parseInput input
      total = foldl' (countInvalidIds invalidId) 0 ranges
   in total
  where
    invalidId g =
      let (left, right) = splitDigits g
       in left == right
      where
        splitDigits :: Int -> (Int, Int)
        splitDigits n = (n `div` divisor, n `mod` divisor)
          where
            numDigits = length (show n :: String)
            divisor = 10 ^ (numDigits `div` 2)

part2 :: Text -> Int
part2 input =
  let ranges = parseInput input
      total = foldl' (countInvalidIds invalidId) 0 ranges
   in total
  where
    invalidId n =
      let s = show n
          len = T.length s
          possibleLengths = [k | k <- [1 .. len `div` 2], len `mod` k == 0]
       in any (isRepeatedPattern s len) possibleLengths
    isRepeatedPattern s len k =
      let pattern = T.take k s
          repetitions = len `div` k
       in T.replicate repetitions pattern == s
