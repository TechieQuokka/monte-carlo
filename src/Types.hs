module Types
  ( StockParams(..)
  , SimConfig(..)
  , SimResult(..)
  ) where

-- 주식 파라미터
data StockParams = StockParams
  { stockSymbol  :: String   -- 종목명
  , initialPrice :: Double   -- 현재가
  , drift        :: Double   -- 연간 기대 수익률 (예: 0.08 = 8%)
  , volatility   :: Double   -- 연간 변동성 (예: 0.2 = 20%)
  } deriving (Show, Eq)

-- 시뮬레이션 설정
data SimConfig = SimConfig
  { numPaths     :: Int      -- 시뮬레이션 경로 수 (예: 10000)
  , numDays      :: Int      -- 시뮬레이션 일수 (예: 252 = 1년)
  , seed         :: Int      -- 랜덤 시드
  } deriving (Show, Eq)

-- 시뮬레이션 결과
data SimResult = SimResult
  { symbol       :: String
  , finalPrices  :: [Double] -- 각 경로의 최종 가격
  , meanPrice    :: Double   -- 평균 최종 가격
  , stdDevPrice  :: Double   -- 표준편차
  , varNinety    :: Double   -- 90% VaR
  , varNinetyFive:: Double   -- 95% VaR
  , probProfit   :: Double   -- 수익 확률
  } deriving (Show, Eq)
