module Numeric.Types where

import Data.Complex (Complex)
import Data.Word (Word8, Word32)

-- | 矩阵按行存，要求各行等长。多项式按幂次从低到高。
type V = [Double]
type M = [V]
type Z = Complex Double
type Interval = (Double, Double)
type Points = [(Double, Double)]
type Triple = (Double, Double, Double)
type Quad = (Double, Double, Double, Double)
type Date = (Int, Int, Int)

-- | 最大绝对误差、相对误差、最大迭代次数。
data Control = Control Double Double Int deriving (Eq, Show)

-- | 保留未完成状态，避免将数值失败误记为未做题。
data Failure = Pending | InvalidInput | Singular | NoConvergence | OutOfRange | Infeasible | Unbounded
  deriving (Eq, Show)
type Result a = Either Failure a

type F = Double -> Double
type Field = Double -> Double -> Double -> Double
type Rule = F -> Interval -> Int -> Double
type Objective = V -> Double
type System = V -> V
type Jacob = V -> M
type Operator = Bool -> V -> V

-- | 行列数与零基坐标三元组。省略零，坐标不可重复。
type Sparse = (Int, Int, [(Int, Int, Double)])
-- | 下带宽、上带宽、逐行紧凑存储，主元在下带宽所指的列，越界补零。
type Band = (Int, Int, M)
-- | A 按给定行下标重排后等于 L U。
type LU = ([Int], M, M)
type QR = (M, M)
type SVD = (M, V, M)

data Direction = Forward | Inverse deriving (Eq, Show)
type Stat = (Double, Double)
type Quadrants = Double -> Double -> Quad
type Fit = (Double, Double, Double, M)
type Basis = Double -> V
type Model = Double -> V -> (Double, V)
type RHS = Double -> V -> V
type DJac = Double -> V -> (V, M)
type Path = [(Double, V)]
type Step = (V, Double, Double)
type Residual = M -> M
type Kernel = Double -> Double -> Double
type MatrixKernel = Double -> Double -> M
type Moments = Double -> Double -> Int -> V
type Stencil = (M, M, M, M, M)
type W = Word32
type Bytes = [Word8]
type Codes = [[Bool]]

-- | §2.7 四种归一化残差或误差估计准则。
data StopRule = Residual2 | Preconditioned2 | Estimate2 | EstimateMax deriving (Eq, Show)
data SearchStatus = RootFound | Stationary | Stalled deriving (Eq, Show)

-- | §7 每次调用显式返回续算状态。缓存字段可存洗牌表、滞后序列与正态备用样本。
data RandomState = Seed Int | Stream
  { registers :: [Int], shuffleTable :: [Int], spareNormal :: Maybe Double }
  deriving (Eq, Show)
type Generator a = RandomState -> Result (a, RandomState)
data VegasMode = Cold | ReuseGrid | ResetStatistics | Continue deriving (Eq, Show)
data VegasState = VegasState
  { mesh :: M, weightedSum :: Double, weightSum :: Double, squareSum :: Double
  , rounds :: Int, cells :: [Int], generator :: RandomState } deriving (Eq, Show)

-- | §10 单纯形按行存储，目标值逐行对应。
data Simplex = Simplex { vertices :: M, values :: V, evaluations :: Int } deriving (Eq, Show)
data Cooling = Cooling { temperature :: Double, decay :: Double, budget :: Int } deriving (Eq, Show)
data Window = Rectangular | Bartlett | Welch | Hann deriving (Eq, Show)
data Frequencies = Explicit V | Automatic Double Double deriving (Eq, Show)
data Spectrum = Spectrum
  { frequencies :: V, powers :: V, peakIndex :: Int, falseAlarm :: Double } deriving (Eq, Show)

-- | §15 初次调用初始化，随后每次推进一步，结束时计算完整协方差。
data LMMode = Initialize | Advance LM | Finalize LM deriving (Eq, Show)
data LM = LM { parameters :: V, damping :: Double, curvature :: M
             , covariance :: M, chiSquare :: Double, gradient :: V } deriving (Eq, Show)

-- | §16 时间、状态、试探步长、各分量尺度及误差控制。
type Stepper = RHS -> Double -> V -> Double -> V -> Control -> Result Step
data OdeConfig = OdeConfig
  { accuracy :: Control, firstStep :: Double, minStep :: Double
  , sampleSpacing :: Double, sampleLimit :: Int } deriving (Eq, Show)
data OdeResult = OdeResult
  { finalState :: V, trajectory :: Path, fullSteps :: Int, reducedSteps :: Int } deriving (Eq, Show)

-- | §20 浮点环境、校验及有限精度算术编码。
data Machine = Machine
  { radix :: Int, digits :: Int, rounding :: Int, guardDigits :: Int
  , epsExponent :: Int, negExponent :: Int, exponentBits :: Int
  , minExponent :: Int, maxExponent :: Int, epsilon :: Double
  , negativeEpsilon :: Double, smallest :: Double, largest :: Double } deriving (Eq, Show)
data CRCInit = Resume | Fill Word8 deriving (Eq, Show)
data Arithmetic = Arithmetic
  { cumulative :: [Integer], base :: Int, low :: Bytes, high :: Bytes
  , cursor :: Int, buffer :: Bytes } deriving (Eq, Show)
data Coding = Encode Int | Decode | Finish deriving (Eq, Show)
