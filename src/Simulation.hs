module Simulation
  ( runSimulation
  ) where

import Types
import Random

-- 기하 브라운 운동 (GBM) 으로 주가 시뮬레이션
-- S(t+1) = S(t) * exp((mu - sigma^2/2) * dt + sigma * sqrt(dt) * Z)
simulatePath :: StockParams -> SimConfig -> [Double] -> Double
simulatePath params config zs =
  let dt    = 1.0 / 252.0
      mu    = drift params
      sigma = volatility params
      s0    = initialPrice params
      step s z = s * exp ((mu - 0.5 * sigma * sigma) * dt
                        + sigma * sqrt dt * z)
  in foldl step s0 (take (numDays config) zs)

-- 평균
mean :: [Double] -> Double
mean [] = 0
mean xs = sum xs / fromIntegral (length xs)

-- 표준편차
stdDev :: [Double] -> Double
stdDev [] = 0
stdDev xs =
  let m = mean xs
      v = sum (map (\x -> (x - m) ^ (2 :: Int)) xs) / fromIntegral (length xs)
  in sqrt v

-- 정렬
sortList :: [Double] -> [Double]
sortList [] = []
sortList (x:xs) =
  sortList [y | y <- xs, y <= x]
  ++ [x]
  ++ sortList [y | y <- xs, y > x]

-- 분위수
percentile :: Double -> [Double] -> Double
percentile _ [] = 0
percentile p xs =
  let sorted = sortList xs
      n      = length sorted
      idx    = floor (p * fromIntegral n) :: Int
  in sorted !! min idx (n - 1)

-- 전체 시뮬레이션 실행
runSimulation :: StockParams -> SimConfig -> SimResult
runSimulation params config =
  let n       = numPaths config
      d       = numDays config
      zs      = normalSamples (n * d) (seed config)
      chunks  = chunksOf d zs
      finals  = map (simulatePath params config) chunks
      s0      = initialPrice params
      m       = mean finals
      sd      = stdDev finals
      v90     = percentile 0.10 finals
      v95     = percentile 0.05 finals
      pProfit = fromIntegral (length (filter (> s0) finals)) / fromIntegral n
  in SimResult
      { symbol        = stockSymbol params
      , finalPrices   = finals
      , meanPrice     = m
      , stdDevPrice   = sd
      , varNinety     = v90
      , varNinetyFive = v95
      , probProfit    = pProfit
      }

-- 리스트를 n개씩 자르기
chunksOf :: Int -> [a] -> [[a]]
chunksOf _ [] = []
chunksOf n xs = take n xs : chunksOf n (drop n xs)
