-- | 第 3 章　插值与外推
module Numeric.Ch03 where

import Numeric.Types

-- | §3.1（节首 p. 108）　Neville插值，返回值与最后一级有符号修正量。
polint :: Points -> Double -> Result (Double, Double)
polint _ _ = Left Pending

-- | §3.2（节首 p. 111）　有理插值，返回值与最后一级有符号修正量。
ratint :: Points -> Double -> Result (Double, Double)
ratint _ _ = Left Pending

-- | §3.3（节首 p. 113）　给端点斜率或用自然边界，返回节点二阶导。
spline :: Points -> Maybe (Double, Double) -> Result V
spline _ _ = Left Pending

-- | §3.3（节首 p. 113）　利用预计算二阶导求样条值。
splint :: Points -> V -> Double -> Result Double
splint _ _ _ = Left Pending

-- | §3.4（节首 p. 117）　单调表中返回区间起点，沿表方向越界用−1或末下标。
locate :: V -> Double -> Result Int
locate _ _ = Left Pending

-- | §3.4（节首 p. 117）　从提示下标指数扩展，约定同locate。
hunt :: V -> Int -> Double -> Result Int
hunt _ _ _ = Left Pending

-- | §3.5（节首 p. 120）　分别用节点乘积展开、逐次降阶求升幂插值系数。
polcoe :: Points -> Result V
polcoe _ = Left Pending

-- | §3.5（节首 p. 120）　分别用节点乘积展开、逐次降阶求升幂插值系数。
polcof :: Points -> Result V
polcof _ = Left Pending

-- | §3.6（节首 p. 123）　二维张量积多项式插值，行对应第一轴。
polin2 :: V -> V -> M -> Double -> Double -> Result Double
polin2 _ _ _ _ _ = Left Pending

-- | §3.6（节首 p. 123）　从四角值、两偏导、混合导及边长求归一化双三次系数。
bcucof :: M -> M -> M -> M -> Double -> Double -> Result M
bcucof _ _ _ _ _ _ = Left Pending

-- | §3.6（节首 p. 123）　双三次插值返回函数值和两偏导。
bcuint :: M -> M -> M -> M -> Interval -> Interval -> Double -> Double -> Result (Double, Double, Double)
bcuint _ _ _ _ _ _ _ _ = Left Pending

-- | §3.6（节首 p. 123）　沿第二轴逐行准备自然样条。
splie2 :: V -> M -> Result M
splie2 _ _ = Left Pending

-- | §3.6（节首 p. 123）　两轴样条插值，传入行二阶导。
splin2 :: V -> V -> M -> M -> Double -> Double -> Result Double
splin2 _ _ _ _ _ _ = Left Pending
