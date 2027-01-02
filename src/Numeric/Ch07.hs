-- | 第 7 章　随机数与蒙特卡洛
module Numeric.Ch07 where

import Numeric.Types

-- | §7.1　给种子及数量，依次练习掩码、洗牌、组合、减法、计数器均匀生成器。
ran0 :: Int -> Int -> Result V
ran0 _ _ = Left Pending

-- | §7.1　给种子及数量，依次练习掩码、洗牌、组合、减法、计数器均匀生成器。
ran1 :: Int -> Int -> Result V
ran1 _ _ = Left Pending

-- | §7.1　给种子及数量，依次练习掩码、洗牌、组合、减法、计数器均匀生成器。
ran2 :: Int -> Int -> Result V
ran2 _ _ = Left Pending

-- | §7.1　给种子及数量，依次练习掩码、洗牌、组合、减法、计数器均匀生成器。
ran3 :: Int -> Int -> Result V
ran3 _ _ = Left Pending

-- | §7.2　单位均值指数样本。
expdev :: Int -> Int -> Result V
expdev _ _ = Left Pending

-- | §7.2　标准正态样本。
gasdev :: Int -> Int -> Result V
gasdev _ _ = Left Pending

-- | §7.3　形状为正整数、尺度为1的Gamma样本，形状在前。
gamdev :: Int -> Int -> Int -> Result V
gamdev _ _ _ = Left Pending

-- | §7.3　给均值、种子、数量产生Poisson样本。
poidev :: Double -> Int -> Int -> Result V
poidev _ _ _ = Left Pending

-- | §7.3　给次数、概率、种子、数量产生二项样本。
bnldev :: Int -> Double -> Int -> Int -> Result V
bnldev _ _ _ _ = Left Pending

-- | §7.4　用移位寄存器两种更新形式生成给定数量的位。
irbit1 :: Int -> Int -> Result [Bool]
irbit1 _ _ = Left Pending

-- | §7.4　用移位寄存器两种更新形式生成给定数量的位。
irbit2 :: Int -> Int -> Result [Bool]
irbit2 _ _ = Left Pending

-- | §7.5　四轮伪随机字混合，按32位回绕。
psdes :: W -> W -> Result (W, W)
psdes _ _ = Left Pending

-- | §7.5　给种子及数量，依次练习掩码、洗牌、组合、减法、计数器均匀生成器。
ran4 :: Int -> Int -> Result V
ran4 _ _ = Left Pending

-- | §7.7　给维数和点数，首点跳过原点。
sobseq :: Int -> Int -> Result M
sobseq _ _ = Left Pending

-- | §7.8　分别用自适应重要抽样与递归分层估计积分和标准误，预算在种子前。
vegas :: Objective -> [Interval] -> Int -> Int -> Result (Double, Double)
vegas _ _ _ _ = Left Pending

-- | §7.8　按旧等宽格的质量重分单位区间，返回全部边界。
rebin :: V -> Int -> Result V
rebin _ _ = Left Pending

-- | §7.8　分别用自适应重要抽样与递归分层估计积分和标准误，预算在种子前。
miser :: Objective -> [Interval] -> Int -> Int -> Result (Double, Double)
miser _ _ _ _ = Left Pending

-- | §7.8　由种子在盒内抽一点。
ranpt :: [Interval] -> Int -> Result V
ranpt _ _ = Left Pending
