-- | 第 13 章　频谱与小波
module Numeric.Ch13 where

import Numeric.Types

-- | §13.1（节首 p. 538）　循环卷积与反卷积，零延迟在首项。
convlv :: Direction -> V -> V -> Result V
convlv _ _ _ = Left Pending

-- | §13.2（节首 p. 545）　循环互相关，第k项为x的第i+k项乘y的第i项之和。
correl :: V -> V -> Result V
correl _ _ = Left Pending

-- | §13.4（节首 p. 549）　指定窗、是否半重叠和段长，返回按窗能量归一的单边平均功率。
spctrm :: Window -> Bool -> Int -> V -> Result V
spctrm _ _ _ _ = Left Pending

-- | §13.6（节首 p. 564）　Burg最大熵估计，返回预测系数与剩余功率。
memcof :: Int -> V -> Result (V, Double)
memcof _ _ = Left Pending

-- | §13.6（节首 p. 564）　把预测多项式的单位圆外根镜射入圆内。
fixrts :: V -> Result V
fixrts _ = Left Pending

-- | §13.6（节首 p. 564）　给历史、最近滞后优先的系数和预测长度。
predic :: V -> V -> Int -> Result V
predic _ _ _ = Left Pending

-- | §13.7（节首 p. 572）　由系数、噪声功率和周频率求谱。
evlmem :: V -> Double -> Double -> Result Double
evlmem _ _ _ = Left Pending

-- | §13.8（节首 p. 575）　直接计算Lomb谱，Automatic给过采样和最高频率倍数，返回频点、功率、峰下标和虚警概率。
period :: Points -> Frequencies -> Result Spectrum
period _ _ = Left Pending

-- | §13.8（节首 p. 575）　FFT加速计算Lomb谱，Automatic给过采样和最高频率倍数，返回频点、功率、峰下标和虚警概率。
fasper :: Points -> Frequencies -> Result Spectrum
fasper _ _ = Left Pending

-- | §13.8（节首 p. 575）　将值按分数下标用指定阶数的拉格朗日权重散布到格点。
spread :: Double -> Double -> Int -> V -> Result V
spread _ _ _ _ = Left Pending

-- | §13.9（节首 p. 584）　给等距样本、间距、角频率，求三次插值积分对矩形傅里叶和的加性修正，起点零。
dftcor :: V -> Double -> Double -> Result Z
dftcor _ _ _ = Left Pending

-- | §13.9（节首 p. 584）　计算带正号复指数的振荡积分。
dftint :: F -> Interval -> Double -> Result Z
dftint _ _ _ = Left Pending

-- | §13.10（节首 p. 591）　多层周期Daubechies四抽头小波，最粗长度2。
wt1 :: Direction -> V -> Result V
wt1 _ _ = Left Pending

-- | §13.10（节首 p. 591）　单层周期四抽头变换，低频在前。
daub4 :: Direction -> V -> Result V
daub4 _ _ = Left Pending

-- | §13.10（节首 p. 591）　给抽头数返回低通滤波器，和为根号二。
pwtset :: Int -> Result V
pwtset _ = Left Pending

-- | §13.10（节首 p. 591）　给低通系数进行单层周期小波变换。
pwt :: V -> Direction -> V -> Result V
pwt _ _ _ = Left Pending

-- | §13.10（节首 p. 591）　沿各轴做周期四抽头多层变换。
wtn :: [Int] -> Direction -> V -> Result V
wtn _ _ _ = Left Pending

-- | §13.3（节首 p. 547）　按频点给观测、响应、信号功率和噪声功率，返回最小均方估计。
wiener :: [Z] -> [Z] -> V -> V -> Result [Z]
wiener _ _ _ _ = Left Pending

-- | §13.5（节首 p. 558）　因果差分滤波，给前馈系数、反馈加项系数和输入，零初态。
digitalFilter :: V -> V -> V -> Result V
digitalFilter _ _ _ = Left Pending

-- | §13.11（节首 p. 606）　从零开始等距采样，按间距和样本重建指定位置。
sincInterpolate :: Double -> V -> Double -> Result Double
sincInterpolate _ _ _ = Left Pending
