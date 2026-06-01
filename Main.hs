module Main where

import qualified Streamly.Data.Stream as Stream
import qualified Streamly.Data.Fold as Fold

main :: IO ()
main = do
    putStrLn "Bazel, Nix, and Haskell really can work well together!"
    let sumStream = Stream.fold Fold.sum $ Stream.fromList [1..100 :: Int]
    result <- sumStream
    putStrLn $ "The sum of 1 to 100 is: " ++ show result
