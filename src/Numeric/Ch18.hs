-- | 第 18 章　积分方程
module Numeric.Ch18 where

import Numeric.Types

-- | §18.1　二类Fredholm方程u=g+Ku，返回Gauss节点及解值。
fred2 :: F -> Kernel -> Interval -> Int -> Result Points
fred2 _ _ _ _ = Left Pending

-- | §18.1　给节点权重及解值，在新点求Nyström延拓。
fredin :: F -> Kernel -> Points -> V -> Double -> Result Double
fredin _ _ _ _ _ = Left Pending

-- | §18.2　梯形法逐点解第二类Volterra系统，传入时间网格。
voltra :: Basis -> MatrixKernel -> V -> Result M
voltra _ _ _ = Left Pending

-- | §18.3　以区间核矩对节点Lagrange基积分，返回乘积积分权重。
wwghts :: V -> Moments -> Result V
wwghts _ _ = Left Pending

-- | §18.3　给奇点x、端点y及矩数，在两点之间按递增方向积分。左侧核log(x−t)，右侧核√(t−x)。
kermom :: Double -> Double -> Int -> Result V
kermom _ _ _ = Left Pending

-- | §18.3　按节点构造I加乘积积分矩阵，光滑因子为cos(x)cos(t)，不足四点时降阶。
quadmx :: V -> Result M
quadmx _ = Left Pending

-- | §18.3　在给定节点上求解上述混合核方程，右端为sin(x)。
fredex :: V -> Result V
fredex _ = Left Pending
