module Day02Spec where

import Day02 (part1, part2)
import Test.Hspec

spec :: Spec
spec = describe "Day02" $ do
  it "solves part 1" $ do
    input <- decodeUtf8 <$> readFileBS "test-input/day02"
    part1 input `shouldBe` 1227775554

  it "solves part 2" $ do
    input <- decodeUtf8 <$> readFileBS "test-input/day02"
    part2 input `shouldBe` 4174379265
