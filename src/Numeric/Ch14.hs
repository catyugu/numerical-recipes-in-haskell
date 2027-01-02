-- | 第 14 章　统计检验
module Numeric.Ch14 where

import Numeric.Types

-- | §14.1　均值、平均绝对偏差、样本标准差、样本方差、以样本标准差归一的偏度与超额峰度。
moment :: V -> Result V
moment _ = Left Pending

-- | §14.2　等方差与Welch双样本检验，返回t和双侧概率。
ttest :: V -> V -> Result Stat
ttest _ _ = Left Pending

-- | §14.2　均值和无偏样本方差。
avevar :: V -> Result (Double, Double)
avevar _ = Left Pending

-- | §14.2　等方差与Welch双样本检验，返回t和双侧概率。
tutest :: V -> V -> Result Stat
tutest _ _ = Left Pending

-- | §14.2　配对t检验。
tptest :: V -> V -> Result Stat
tptest _ _ = Left Pending

-- | §14.2　大方差除小方差及双侧概率。
ftest :: V -> V -> Result Stat
ftest _ _ = Left Pending

-- | §14.3　观测与期望频数卡方检验，末参为扣除自由度。
chsone :: V -> V -> Int -> Result Stat
chsone _ _ _ = Left Pending

-- | §14.3　两份频数的同质性检验，末参为扣除自由度。
chstwo :: V -> V -> Int -> Result Stat
chstwo _ _ _ = Left Pending

-- | §14.3　单样本KS距离与渐近尾概率。
ksone :: V -> F -> Result Stat
ksone _ _ = Left Pending

-- | §14.3　两样本KS距离和尾概率。
kstwo :: V -> V -> Result Stat
kstwo _ _ = Left Pending

-- | §14.3　Kolmogorov极限分布尾概率。
probks :: Double -> Result Double
probks _ = Left Pending

-- | §14.4　列联表独立性卡方统计量及概率。
cntab1 :: M -> Result Stat
cntab1 _ = Left Pending

-- | §14.4　列联表两边际熵与互信息，用自然对数。
cntab2 :: M -> Result Triple
cntab2 _ = Left Pending

-- | §14.5　分别求Pearson、Spearman、Kendall相关及双侧概率。
pearsn :: Points -> Result Stat
pearsn _ = Left Pending

-- | §14.6　分别求Pearson、Spearman、Kendall相关及双侧概率。
spear :: Points -> Result Stat
spear _ = Left Pending

-- | §14.6　有序样本并列取平均秩，从1起并返回各组t³−t之和。
crank :: V -> Result (V, Double)
crank _ = Left Pending

-- | §14.6　分别求Pearson、Spearman、Kendall相关及双侧概率。
kendl1 :: Points -> Result Stat
kendl1 _ = Left Pending

-- | §14.6　列联表Kendall相关及概率。
kendl2 :: M -> Result Stat
kendl2 _ = Left Pending

-- | §14.7　二维单样本KS与理论四象限比较。
ks2d1s :: Points -> Quadrants -> Result Stat
ks2d1s _ _ = Left Pending

-- | §14.7　右上起逆时针统计比例，轴上归左或下。
quadct :: Points -> Double -> Double -> Result Quad
quadct _ _ _ = Left Pending

-- | §14.7　标准正方形[−1,1]²均匀分布的四象限概率。
quadvl :: Double -> Double -> Result Quad
quadvl _ _ = Left Pending

-- | §14.7　二维双样本KS距离与概率。
ks2d2s :: Points -> Points -> Result Stat
ks2d2s _ _ = Left Pending

-- | §14.8　给左右窗口、导数阶、拟合次数，返回单位间距从左至右的导数权重。
savgol :: Int -> Int -> Int -> Int -> Result V
savgol _ _ _ _ = Left Pending
