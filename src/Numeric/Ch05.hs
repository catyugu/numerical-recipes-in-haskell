-- | 第 5 章　函数求值与逼近
module Numeric.Ch05 where

import Numeric.Types

-- | §5.1　Euler加速交错级数，输入含符号的项。
eulsum :: V -> Result Double
eulsum _ = Left Pending

-- | §5.3　在指定点求从零阶到给定阶的导数。
ddpoly :: V -> Double -> Int -> Result V
ddpoly _ _ _ = Left Pending

-- | §5.3　多项式长除，返回商余，零用单个0。
poldiv :: V -> V -> Result (V, V)
poldiv _ _ = Left Pending

-- | §5.3　求分子与分母多项式之比。
ratval :: V -> V -> Double -> Result Double
ratval _ _ _ = Left Pending

-- | §5.7　用初始步长外推一阶导及非负误差估计。
dfridr :: F -> Double -> Double -> Result (Double, Double)
dfridr _ _ _ = Left Pending

-- | §5.8　采样求Chebyshev系数，常数项直接使用。
chebft :: F -> Interval -> Int -> Result V
chebft _ _ _ = Left Pending

-- | §5.8　递推求Chebyshev展开值。
chebev :: V -> Interval -> Double -> Result Double
chebev _ _ _ = Left Pending

-- | §5.9　Chebyshev求导，去掉最高位。
chder :: V -> Interval -> Result V
chder _ _ = Left Pending

-- | §5.9　左端取零的Chebyshev原函数。
chint :: V -> Interval -> Result V
chint _ _ = Left Pending

-- | §5.10　Chebyshev转普通系数。
chebpc :: V -> Result V
chebpc _ = Left Pending

-- | §5.10　将标准域多项式变换到物理区间。
pcshft :: V -> Interval -> Result V
pcshft _ _ = Left Pending

-- | §5.11　普通系数转Chebyshev。
pccheb :: V -> Result V
pccheb _ = Left Pending

-- | §5.12　由级数和分子分母次数构造Padé近似，分母常数归一。
pade :: V -> Int -> Int -> Result (V, V)
pade _ _ _ = Left Pending

-- | §5.13　有理最小二乘，分母常数归一。
ratlsq :: F -> Interval -> Int -> Int -> Result (V, V)
ratlsq _ _ _ _ = Left Pending
