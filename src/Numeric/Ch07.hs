-- | 第 7 章　随机数与蒙特卡洛
module Numeric.Ch07 where

import Numeric.Types

-- | §7.1（节首 p. 275）　掩码最小标准法，产生一个样本并返回下一状态。
ran0 :: RandomState -> Result (Double, RandomState)
ran0 _ = Left Pending

-- | §7.1（节首 p. 275）　洗牌最小标准法，产生一个样本并返回下一状态。
ran1 :: RandomState -> Result (Double, RandomState)
ran1 _ = Left Pending

-- | §7.1（节首 p. 275）　双序列洗牌，产生一个样本并返回下一状态。
ran2 :: RandomState -> Result (Double, RandomState)
ran2 _ = Left Pending

-- | §7.1（节首 p. 275）　减法生成器，产生一个样本并返回下一状态。
ran3 :: RandomState -> Result (Double, RandomState)
ran3 _ = Left Pending

-- | §7.2（节首 p. 287）　指数，产生一个样本并返回下一状态。
expdev :: RandomState -> Result (Double, RandomState)
expdev _ = Left Pending

-- | §7.2（节首 p. 287）　正态，缓存配对值，产生一个样本并返回下一状态。
gasdev :: RandomState -> Result (Double, RandomState)
gasdev _ = Left Pending

-- | §7.3（节首 p. 290）　整数形状Gamma，产生一个样本并返回下一状态。
gamdev :: Int -> RandomState -> Result (Double, RandomState)
gamdev _ _ = Left Pending

-- | §7.3（节首 p. 290）　给均值的Poisson，产生一个样本并返回下一状态。
poidev :: Double -> RandomState -> Result (Double, RandomState)
poidev _ _ = Left Pending

-- | §7.3（节首 p. 290）　给次数和概率的二项，产生一个样本并返回下一状态。
bnldev :: Int -> Double -> RandomState -> Result (Double, RandomState)
bnldev _ _ _ = Left Pending

-- | §7.4（节首 p. 296）　移位寄存器直接法，产生一个样本并返回下一状态。
irbit1 :: RandomState -> Result (Bool, RandomState)
irbit1 _ = Left Pending

-- | §7.4（节首 p. 296）　移位寄存器反馈法，产生一个样本并返回下一状态。
irbit2 :: RandomState -> Result (Bool, RandomState)
irbit2 _ = Left Pending

-- | §7.5（节首 p. 300）　四轮伪随机字混合，按32位回绕。
psdes :: W -> W -> Result (W, W)
psdes _ _ = Left Pending

-- | §7.5（节首 p. 300）　计数器混合，产生一个样本并返回下一状态。
ran4 :: RandomState -> Result (Double, RandomState)
ran4 _ = Left Pending

-- | §7.7（节首 p. 309）　给维数和点数，首点跳过原点。
sobseq :: Int -> Int -> Result M
sobseq _ _ = Left Pending

-- | §7.8（节首 p. 316）　被积函数接收样本与权重，给模式、历史、每轮预算、轮数和初始种子，返回积分、标准误、约化卡方和可续算状态。
vegas :: (V -> Double -> Double) -> [Interval] -> VegasMode -> Maybe VegasState -> Int -> Int -> RandomState -> Result (Double, Double, Double, VegasState)
vegas _ _ _ _ _ _ _ = Left Pending

-- | §7.8（节首 p. 316）　按旧等宽格的质量重分单位区间，返回全部边界。
rebin :: V -> Int -> Result V
rebin _ _ = Left Pending

-- | §7.8（节首 p. 316）　预算和切分抖动幅度控制递归分层，返回积分、方差、状态。
miser :: Objective -> [Interval] -> Int -> Double -> RandomState -> Result (Double, Double, RandomState)
miser _ _ _ _ _ = Left Pending

-- | §7.8（节首 p. 316）　盒内均匀点，产生一个样本并返回下一状态。
ranpt :: [Interval] -> RandomState -> Result (V, RandomState)
ranpt _ _ = Left Pending

-- | §7.6（节首 p. 304）　简单抽样，返回积分和标准误差。
monteCarlo :: Objective -> [Interval] -> Int -> RandomState -> Result (Double,Double)
monteCarlo _ _ _ _ = Left Pending
