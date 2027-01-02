-- | 第 15 章　数据拟合
module Numeric.Ch15 where

import Numeric.Types

-- | §15.2　可选纵向标准差，返回截距、斜率、残差平方和及协方差。
fit :: Points -> (Maybe V) -> Result Fit
fit _ _ = Left Pending

-- | §15.3　每项为x、y及各自标准差，返回截距斜率与卡方。
fitexy :: [Quad] -> Result (Double, Double, Double)
fitexy _ = Left Pending

-- | §15.3　给直线角度消去截距，求有效方差加权残差平方和。
chixy :: [Quad] -> Double -> Result Double
chixy _ _ = Left Pending

-- | §15.4　用正规方程或SVD做加权线性拟合，输入标准差，返回参数协方差与卡方。
lfit :: Points -> V -> Basis -> Result (V, M, Double)
lfit _ _ _ = Left Pending

-- | §15.4　将自由参数协方差展开到全空间，固定参数填零。
covsrt :: [Bool] -> M -> Result M
covsrt _ _ = Left Pending

-- | §15.4　用正规方程或SVD做加权线性拟合，输入标准差，返回参数协方差与卡方。
svdfit :: Points -> V -> Basis -> Result (V, M, Double)
svdfit _ _ _ = Left Pending

-- | §15.4　从奇异值及右奇异向量生成协方差，零值截断。
svdvar :: V -> M -> Result M
svdvar _ _ = Left Pending

-- | §15.4　生成指定项数的幂基。
fpoly :: Int -> Double -> Result V
fpoly _ _ = Left Pending

-- | §15.4　生成指定项数的Legendre基。
fleg :: Int -> Double -> Result V
fleg _ _ = Left Pending

-- | §15.5　给模型、数据、标准差、初猜，用LM法拟合。
mrqmin :: Model -> Points -> V -> V -> Control -> Result V
mrqmin _ _ _ _ _ = Left Pending

-- | §15.5　计算加权正规矩阵、残差投影与卡方。
mrqcof :: Model -> Points -> V -> V -> Result (M, V, Double)
mrqcof _ _ _ _ = Left Pending

-- | §15.5　参数每三项为幅度、中心、宽度，指数取负归一化距离平方，返回值及梯度。
fgauss :: Double -> V -> Result (Double, V)
fgauss _ _ = Left Pending

-- | §15.7　绝对偏差拟合，返回截距斜率与平均绝对偏差。
medfit :: Points -> Result (Double, Double, Double)
medfit _ = Left Pending

-- | §15.7　固定斜率后求截距中位数和以残差符号加权的横坐标和。
rofunc :: Points -> Double -> Result (Double, Double)
rofunc _ _ = Left Pending
