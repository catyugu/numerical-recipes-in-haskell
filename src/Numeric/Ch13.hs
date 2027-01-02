-- | 第 13 章　频谱与小波
module Numeric.Ch13 where

import Numeric.Types

-- | §13.1　循环卷积与反卷积，零延迟在首项。
convlv :: Direction -> V -> V -> Result V
convlv _ _ _ = Left Pending

-- | §13.2　循环互相关，第k项为x的第i+k项乘y的第i项之和。
correl :: V -> V -> Result V
correl _ _ = Left Pending

-- | §13.4　分段单边平均功率，矩形窗，段长在前，谱和等于均方。
spctrm :: Int -> V -> Result V
spctrm _ _ = Left Pending

-- | §13.6　Burg最大熵估计，返回预测系数与剩余功率。
memcof :: Int -> V -> Result (V, Double)
memcof _ _ = Left Pending

-- | §13.6　把预测多项式的单位圆外根镜射入圆内。
fixrts :: V -> Result V
fixrts _ = Left Pending

-- | §13.6　给历史、最近滞后优先的系数和预测长度。
predic :: V -> V -> Int -> Result V
predic _ _ _ = Left Pending

-- | §13.7　由系数、噪声功率和周频率求谱。
evlmem :: V -> Double -> Double -> Result Double
evlmem _ _ _ = Left Pending

-- | §13.8　分别直接与快速计算Lomb功率，频率等间隔，按样本方差归一。
period :: Points -> V -> Result V
period _ _ = Left Pending

-- | §13.8　分别直接与快速计算Lomb功率，频率等间隔，按样本方差归一。
fasper :: Points -> V -> Result V
fasper _ _ = Left Pending

-- | §13.8　将值按分数下标用指定阶数的拉格朗日权重散布到格点。
spread :: Double -> Double -> Int -> V -> Result V
spread _ _ _ _ = Left Pending

-- | §13.9　给等距样本、间距、角频率，求三次插值积分对矩形傅里叶和的加性修正，起点零。
dftcor :: V -> Double -> Double -> Result Z
dftcor _ _ _ = Left Pending

-- | §13.9　计算带正号复指数的振荡积分。
dftint :: F -> Interval -> Double -> Result Z
dftint _ _ _ = Left Pending

-- | §13.10　多层周期Daubechies四抽头小波，最粗长度2。
wt1 :: Direction -> V -> Result V
wt1 _ _ = Left Pending

-- | §13.10　单层周期四抽头变换，低频在前。
daub4 :: Direction -> V -> Result V
daub4 _ _ = Left Pending

-- | §13.10　给抽头数返回低通滤波器，和为根号二。
pwtset :: Int -> Result V
pwtset _ = Left Pending

-- | §13.10　给低通系数进行单层周期小波变换。
pwt :: V -> Direction -> V -> Result V
pwt _ _ _ = Left Pending

-- | §13.10　沿各轴做周期四抽头多层变换。
wtn :: [Int] -> Direction -> V -> Result V
wtn _ _ _ = Left Pending
