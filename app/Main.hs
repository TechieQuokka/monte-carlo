module Main (main) where

import Types
import Simulation
import Report

main :: IO ()
main = do
  putStrLn "=== Monte Carlo Stock Simulator ==="
  putStrLn ""

  let config = SimConfig
        { numPaths = 10000
        , numDays  = 252
        , seed     = 42
        }

  let stocks =
        [ StockParams "AAPL"   182.0  0.12  0.25
        , StockParams "TSLA"   240.0  0.15  0.55
        , StockParams "KOSPI"  2600.0 0.07  0.18
        ]

  let results = map (`runSimulation` config) stocks
  mapM_ printReport results
