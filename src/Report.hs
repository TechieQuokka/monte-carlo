module Report
  ( printReport
  ) where

import Types

roundTo :: Int -> Double -> Double
roundTo n x =
  let factor = 10 ^ n
  in fromIntegral (round (x * factor) :: Int) / factor

printReport :: SimResult -> IO ()
printReport r = do
  putStrLn $ "===== " ++ symbol r ++ " ====="
  putStrLn $ "평균 최종가    : " ++ show (roundTo 2 (meanPrice r))
  putStrLn $ "표준편차       : " ++ show (roundTo 2 (stdDevPrice r))
  putStrLn $ "VaR 90%        : " ++ show (roundTo 2 (varNinety r))
  putStrLn $ "VaR 95%        : " ++ show (roundTo 2 (varNinetyFive r))
  putStrLn $ "수익 확률      : " ++ show (roundTo 2 (probProfit r * 100)) ++ "%"
  putStrLn ""
