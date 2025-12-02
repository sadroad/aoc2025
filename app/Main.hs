module Main where

import Day01 qualified
import Day02 qualified
import Main.Utf8 qualified as Utf8

{- |
Main entry point.

`just run` will invoke this function.
-}
main :: IO ()
main = do
  Utf8.withUtf8 $ do
    args <- getArgs
    case args of
      [day] -> runDay day
      [day, part] -> runDayPart day part
      _ -> putTextLn "Usage: aoc2025 <day> [part]"

runDay :: String -> IO ()
runDay day = do
  input <- readInput day
  case day of
    "1" -> do
      putTextLn $ "Part 1: " <> show (Day01.part1 input)
      putTextLn $ "Part 2: " <> show (Day01.part2 input)
    "2" -> do
      putTextLn $ "Part 1: " <> show (Day02.part1 input)
      putTextLn $ "Part 2: " <> show (Day02.part2 input)
    _ -> putTextLn $ "Day " <> toText day <> " not implemented"

runDayPart :: String -> String -> IO ()
runDayPart day part = do
  input <- readInput day
  case (day, part) of
    ("1", "1") -> putTextLn $ "Part 1: " <> show (Day01.part1 input)
    ("1", "2") -> putTextLn $ "Part 2: " <> show (Day01.part2 input)
    ("2", "1") -> putTextLn $ "Part 1: " <> show (Day02.part1 input)
    ("2", "2") -> putTextLn $ "Part 2: " <> show (Day02.part2 input)
    _ -> putTextLn $ "Day " <> toText day <> " part " <> toText part <> " not implemented"

readInput :: String -> IO Text
readInput day = decodeUtf8 <$> readFileBS ("input/day0" <> day)
