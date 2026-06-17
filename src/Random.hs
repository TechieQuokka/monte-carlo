module Random
  ( normalSamples
  ) where

import System.Random

-- Box-Muller 변환으로 정규분포 샘플 생성
boxMuller :: Double -> Double -> Double
boxMuller u1 u2 =
  sqrt (-2.0 * log u1) * cos (2.0 * pi * u2)

-- n개의 정규분포 샘플 생성
normalSamples :: Int -> Int -> [Double]
normalSamples n s =
  let gen = mkStdGen s
      us  = take (n * 2) (randomRs (1e-10, 1.0) gen :: [Double])
      pairs = zip (evens us) (odds us)
  in map (uncurry boxMuller) pairs

evens :: [a] -> [a]
evens []     = []
evens (x:xs) = x : odds xs

odds :: [a] -> [a]
odds []     = []
odds (_:xs) = evens xs
