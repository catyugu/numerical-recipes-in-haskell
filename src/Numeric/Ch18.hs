-- | 第 18 章　积分方程
module Numeric.Ch18 where

import Numeric.Types

-- | §18.1（节首 p. 791）　二类Fredholm方程u=g+Ku，返回Gauss节点及解值。
fred2 :: F -> Kernel -> Interval -> Int -> Result Points
fred2 _ _ _ _ = Left Pending

-- | §18.1（节首 p. 791）　给节点权重及解值，在新点求Nyström延拓。
fredin :: F -> Kernel -> Points -> V -> Double -> Result Double
fredin _ _ _ _ _ = Left Pending

-- | §18.2（节首 p. 794）　梯形法逐点解第二类Volterra系统，传入时间网格。
voltra :: Basis -> MatrixKernel -> V -> Result M
voltra _ _ _ = Left Pending

-- | §18.3（节首 p. 797）　以区间核矩对节点Lagrange基积分，返回乘积积分权重。
wwghts :: V -> Moments -> Result V
wwghts _ _ = Left Pending

-- | §18.3（节首 p. 797）　给奇点x、端点y及矩数，在两点之间按递增方向积分。左侧核log(x−t)，右侧核√(t−x)。
kermom :: Double -> Double -> Int -> Result V
kermom _ _ _ = Left Pending

-- | §18.3（节首 p. 797）　按节点构造I加乘积积分矩阵，光滑因子为cos(x)cos(t)，不足四点时降阶。
quadmx :: V -> Result M
quadmx _ = Left Pending

-- | §18.3（节首 p. 797）　在给定节点上求解上述混合核方程，右端为sin(x)。
fredex :: V -> Result V
fredex _ = Left Pending

-- | §18.4（节首 p. 804）　给观测矩阵、数据和噪声协方差，解加权正规方程。
normalInverse :: M -> V -> M -> Result V
normalInverse _ _ _ = Left Pending

-- | §18.5（节首 p. 808）　给核、观测、惩罚算子与平方范数惩罚权重。
tikhonov :: M -> V -> M -> Double -> Result V
tikhonov _ _ _ _ = Left Pending

-- | §18.6（节首 p. 815）　给分辨率矩阵、噪声协方差、归一向量与噪声权重，求归一平均系数。
backusGilbert :: M -> M -> V -> Double -> Result V
backusGilbert _ _ _ _ = Left Pending

-- | §18.7（节首 p. 818）　给响应、观测、正先验与相对熵权重，以单位噪声恢复正图像。
maxEntropy :: M -> V -> V -> Double -> Control -> Result V
maxEntropy _ _ _ _ _ = Left Pending
