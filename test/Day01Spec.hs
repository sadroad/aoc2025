module Day01Spec where

import Day01 (part1, part2)
import Test.Hspec

spec :: Spec
spec = describe "Day01" $ do
  it "solves part 1" $ do
    input <- decodeUtf8 <$> readFileBS "test-input/day01"
    part1 input `shouldBe` 3

  it "solves part 2" $ do
    input <- decodeUtf8 <$> readFileBS "test-input/day01"
    part2 input `shouldBe` 6
