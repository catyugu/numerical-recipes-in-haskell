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
data Failure = Pending | InvalidInput | Singular | NoConvergence | OutOfRange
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
data Basic = Add | Subtract | ShortMultiply | ShortDivide | ShiftL | ShiftR
  deriving (Eq, Show)
