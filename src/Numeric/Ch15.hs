-- | 第 15 章　数据拟合
module Numeric.Ch15 where

import Numeric.Types

-- | §15.2（节首 p. 661）　可选标准差，返回线性拟合及上尾概率，无权时概率约定为1。
fit :: Points -> Maybe V -> Result (Fit, Double)
fit _ _ = Left Pending

-- | §15.3（节首 p. 666）　给横纵坐标与两标准差，返回截距斜率、两者标准误、卡方与上尾概率。
fitexy :: [Quad] -> Result (Stat, Stat, Stat)
fitexy _ = Left Pending

-- | §15.3（节首 p. 666）　给直线角度消去截距，求有效方差加权残差平方和。
chixy :: [Quad] -> Double -> Result Double
chixy _ _ = Left Pending

-- | §15.4（节首 p. 671）　给标准差、基、初值及自由掩码，返回参数、完整协方差和卡方。
lfit :: Points -> V -> Basis -> V -> [Bool] -> Result (V, M, Double)
lfit _ _ _ _ _ = Left Pending

-- | §15.4（节首 p. 671）　将自由参数协方差展开到全空间，固定参数填零。
covsrt :: [Bool] -> M -> Result M
covsrt _ _ = Left Pending

-- | §15.4（节首 p. 671）　按观测标准差加权，返回参数、截断后的薄SVD和卡方。
svdfit :: Points -> V -> Basis -> Result (V, SVD, Double)
svdfit _ _ _ = Left Pending

-- | §15.4（节首 p. 671）　从奇异值及右奇异向量生成协方差，零值截断。
svdvar :: V -> M -> Result M
svdvar _ _ = Left Pending

-- | §15.4（节首 p. 671）　生成指定项数的幂基。
fpoly :: Int -> Double -> Result V
fpoly _ _ = Left Pending

-- | §15.4（节首 p. 671）　生成指定项数的Legendre基。
fleg :: Int -> Double -> Result V
fleg _ _ = Left Pending

-- | §15.5（节首 p. 681）　给标准差、初值和自由掩码，初始化、推进一次或完成LM，续算使用模式携带的状态。
mrqmin :: Model -> Points -> V -> V -> [Bool] -> LMMode -> Result LM
mrqmin _ _ _ _ _ _ = Left Pending

-- | §15.5（节首 p. 681）　返回自由子空间加权曲率、梯度和卡方。
mrqcof :: Model -> Points -> V -> V -> [Bool] -> Result (M, V, Double)
mrqcof _ _ _ _ _ = Left Pending

-- | §15.5（节首 p. 681）　参数每三项为幅度、中心、宽度，指数取负归一化距离平方，返回值及梯度。
fgauss :: Double -> V -> Result (Double, V)
fgauss _ _ = Left Pending

-- | §15.7（节首 p. 699）　绝对偏差拟合，返回截距斜率与平均绝对偏差。
medfit :: Points -> Result (Double, Double, Double)
medfit _ = Left Pending

-- | §15.7（节首 p. 699）　固定斜率后求截距中位数和以残差符号加权的横坐标和。
rofunc :: Points -> Double -> Result (Double, Double)
rofunc _ _ = Left Pending

-- | §15.6（节首 p. 689）　从协方差和卡方增量求置信椭球半轴长度，降序。
confidenceAxes :: M -> Double -> Result V
confidenceAxes _ _ = Left Pending
