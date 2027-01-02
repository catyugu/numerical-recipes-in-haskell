-- | 第 9 章　非线性方程
module Numeric.Ch09 where

import Numeric.Types

-- | §9.0（节首 p. 347）　等距采样供绘图，含端点。
scrsho :: F -> Interval -> Int -> Result Points
scrsho _ _ _ = Left Pending

-- | §9.1（节首 p. 350）　扩张区间直到夹住符号变化。
zbrac :: F -> Interval -> Result Interval
zbrac _ _ = Left Pending

-- | §9.1（节首 p. 350）　等分扫描符号变化。
zbrak :: F -> Interval -> Int -> Result [Interval]
zbrak _ _ _ = Left Pending

-- | §9.1（节首 p. 350）　分别用二分、假位、割线、Ridders、Brent求根。
rtbis :: F -> Interval -> Control -> Result Double
rtbis _ _ _ = Left Pending

-- | §9.2（节首 p. 354）　分别用二分、假位、割线、Ridders、Brent求根。
rtflsp :: F -> Interval -> Control -> Result Double
rtflsp _ _ _ = Left Pending

-- | §9.2（节首 p. 354）　分别用二分、假位、割线、Ridders、Brent求根。
rtsec :: F -> Interval -> Control -> Result Double
rtsec _ _ _ = Left Pending

-- | §9.2（节首 p. 354）　分别用二分、假位、割线、Ridders、Brent求根。
zriddr :: F -> Interval -> Control -> Result Double
zriddr _ _ _ = Left Pending

-- | §9.3（节首 p. 359）　分别用二分、假位、割线、Ridders、Brent求根。
zbrent :: F -> Interval -> Control -> Result Double
zbrent _ _ _ = Left Pending

-- | §9.4（节首 p. 362）　给函数及导数，分别用Newton、带二分保护的Newton。
rtnewt :: F -> F -> Interval -> Control -> Result Double
rtnewt _ _ _ _ = Left Pending

-- | §9.4（节首 p. 362）　给函数及导数，分别用Newton、带二分保护的Newton。
rtsafe :: F -> F -> Interval -> Control -> Result Double
rtsafe _ _ _ _ = Left Pending

-- | §9.5（节首 p. 369）　Laguerre法从初值找一个复根。
laguer :: [Z] -> Z -> Control -> Result Z
laguer _ _ _ = Left Pending

-- | §9.5（节首 p. 369）　逐根降阶并用原式精化，按实部排序。
zroots :: [Z] -> Control -> Result [Z]
zroots _ _ = Left Pending

-- | §9.5（节首 p. 369）　伴随矩阵QR求根，按实部排序。
zrhqr :: V -> Result [Z]
zrhqr _ = Left Pending

-- | §9.5（节首 p. 369）　改进二次因子x²+bx+c的两个系数。
qroot :: V -> (Double, Double) -> Control -> Result (Double, Double)
qroot _ _ _ = Left Pending

-- | §9.6（节首 p. 379）　用显式Jacobian解非线性方程组。
mnewt :: System -> Jacob -> V -> Control -> Result V
mnewt _ _ _ _ = Left Pending

-- | §9.7（节首 p. 383）　给目标、位置、梯度、方向，回溯到充分下降点。
lnsrch :: Objective -> V -> V -> V -> Result V
lnsrch _ _ _ _ = Left Pending

-- | §9.7（节首 p. 383）　全局Newton，区分根、非根驻点和停滞。
newt :: System -> V -> Control -> Result (V, SearchStatus)
newt _ _ _ = Left Pending

-- | §9.7（节首 p. 383）　差分Jacobian，行对应输出。
fdjac :: System -> V -> Result M
fdjac _ _ = Left Pending

-- | §9.7（节首 p. 383）　残量平方和的一半。
fmin :: System -> V -> Result Double
fmin _ _ = Left Pending

-- | §9.7（节首 p. 383）　Broyden，区分根、非根驻点和停滞。
broydn :: System -> V -> Control -> Result (V, SearchStatus)
broydn _ _ _ = Left Pending
