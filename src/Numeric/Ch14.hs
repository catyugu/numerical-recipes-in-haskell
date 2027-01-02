-- | 第 14 章　统计检验
module Numeric.Ch14 where

import Numeric.Types

-- | §14.1（节首 p. 610）　均值、平均绝对偏差、样本标准差、样本方差、以样本标准差归一的偏度与超额峰度。
moment :: V -> Result V
moment _ = Left Pending

-- | §14.2（节首 p. 615）　等方差与Welch双样本检验，返回t和双侧概率。
ttest :: V -> V -> Result Stat
ttest _ _ = Left Pending

-- | §14.2（节首 p. 615）　均值和无偏样本方差。
avevar :: V -> Result (Double, Double)
avevar _ = Left Pending

-- | §14.2（节首 p. 615）　等方差与Welch双样本检验，返回t和双侧概率。
tutest :: V -> V -> Result Stat
tutest _ _ = Left Pending

-- | §14.2（节首 p. 615）　配对t检验。
tptest :: V -> V -> Result Stat
tptest _ _ = Left Pending

-- | §14.2（节首 p. 615）　大方差除小方差及双侧概率。
ftest :: V -> V -> Result Stat
ftest _ _ = Left Pending

-- | §14.3（节首 p. 620）　观测与期望频数卡方检验，末参为扣除自由度。
chsone :: V -> V -> Int -> Result Stat
chsone _ _ _ = Left Pending

-- | §14.3（节首 p. 620）　两份频数的同质性检验，末参为扣除自由度。
chstwo :: V -> V -> Int -> Result Stat
chstwo _ _ _ = Left Pending

-- | §14.3（节首 p. 620）　单样本KS距离与渐近尾概率。
ksone :: V -> F -> Result Stat
ksone _ _ = Left Pending

-- | §14.3（节首 p. 620）　两样本KS距离和尾概率。
kstwo :: V -> V -> Result Stat
kstwo _ _ = Left Pending

-- | §14.3（节首 p. 620）　Kolmogorov极限分布尾概率。
probks :: Double -> Result Double
probks _ = Left Pending

-- | §14.4（节首 p. 628）　列联表卡方、自由度、尾概率、Cramér V和列联系数。
cntab1 :: M -> Result (Double, Int, Double, Double, Double)
cntab1 _ = Left Pending

-- | §14.4（节首 p. 628）　联合和两边际熵、Y给定X和X给定Y的条件熵、两方向及对称不确定性系数。
cntab2 :: M -> Result (Triple, Stat, Triple)
cntab2 _ = Left Pending

-- | §14.5（节首 p. 636）　Pearson相关、概率和Fisher变换。
pearsn :: Points -> Result Triple
pearsn _ = Left Pending

-- | §14.6（节首 p. 639）　秩差平方和、标准分数、差异概率及Spearman系数和双侧概率。
spear :: Points -> Result (Triple, Stat)
spear _ = Left Pending

-- | §14.6（节首 p. 639）　有序样本并列取平均秩，从1起并返回各组t³−t之和。
crank :: V -> Result (V, Double)
crank _ = Left Pending

-- | §14.6（节首 p. 639）　Kendall相关、概率和标准分数。
kendl1 :: Points -> Result Triple
kendl1 _ = Left Pending

-- | §14.6（节首 p. 639）　Kendall相关、概率和标准分数。
kendl2 :: M -> Result Triple
kendl2 _ = Left Pending

-- | §14.7（节首 p. 645）　二维单样本KS与理论四象限比较。
ks2d1s :: Points -> Quadrants -> Result Stat
ks2d1s _ _ = Left Pending

-- | §14.7（节首 p. 645）　右上起逆时针统计比例，轴上归左或下。
quadct :: Points -> Double -> Double -> Result Quad
quadct _ _ _ = Left Pending

-- | §14.7（节首 p. 645）　标准正方形[−1,1]²均匀分布的四象限概率。
quadvl :: Double -> Double -> Result Quad
quadvl _ _ = Left Pending

-- | §14.7（节首 p. 645）　二维双样本KS距离与概率。
ks2d2s :: Points -> Points -> Result Stat
ks2d2s _ _ = Left Pending

-- | §14.8（节首 p. 650）　给左右窗口、导数阶、拟合次数，返回单位间距从左至右的导数权重。
savgol :: Int -> Int -> Int -> Int -> Result V
savgol _ _ _ _ = Left Pending
