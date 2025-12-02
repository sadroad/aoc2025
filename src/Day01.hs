module Day01 (part1, part2) where

import Data.Text qualified as T
import Text.Read (read)

data Rotation = L Int | R Int
  deriving stock (Show)

parseRotation :: Text -> Rotation
parseRotation t = case T.uncons t of
  Just ('L', rest) -> L (read (toString rest))
  Just ('R', rest) -> R (read (toString rest))
  _ -> error "Invalid rotation"

parseInput :: Text -> [Rotation]
parseInput = map parseRotation . lines

applyRotation :: Int -> Rotation -> Int
applyRotation pos (L n) = (pos - n) `mod` 100
applyRotation pos (R n) = (pos + n) `mod` 100

part1 :: Text -> Int
part1 input =
  let rotations = parseInput input
      positions = scanl applyRotation 50 rotations
   in length $ filter (== 0) (drop 1 positions)

countZeroHits :: Int -> Rotation -> Int
countZeroHits pos (R n) =
  let firstHit = (100 - pos) `mod` 100
      firstHit' = if firstHit == 0 then 100 else firstHit
   in if n >= firstHit' then (n - firstHit') `div` 100 + 1 else 0
countZeroHits pos (L n) =
  let firstHit = if pos == 0 then 100 else pos
   in if n >= firstHit then (n - firstHit) `div` 100 + 1 else 0

part2 :: Text -> Int
part2 input =
  let rotations = parseInput input
      (_, total) = foldl' step (50, 0) rotations
   in total
  where
    step (pos, count) rot =
      let newPos = applyRotation pos rot
          hits = countZeroHits pos rot
       in (newPos, count + hits)
