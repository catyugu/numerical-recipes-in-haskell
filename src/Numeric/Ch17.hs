-- | 第 17 章　两点边值问题
module Numeric.Ch17 where

import Numeric.Types

-- | §17.1　从左端参数化初值积分，返回右端边界残量。
shoot :: RHS -> Interval -> System -> System -> V -> Control -> Result V
shoot _ _ _ _ _ _ = Left Pending

-- | §17.2　从两端给定状态积分至匹配点，返回左减右。
shootf :: RHS -> Interval -> Double -> V -> V -> Control -> Result V
shootf _ _ _ _ _ _ = Left Pending

-- | §17.3　在整张网格上松弛离散边值残量，初猜逐节点给出。
solvde :: Residual -> M -> Control -> Result M
solvde _ _ _ = Left Pending

-- | §17.3　块上双对角回代，依次给对角块、超对角块、右端。
bksub :: [M] -> [M] -> M -> Result M
bksub _ _ _ = Left Pending

-- | §17.3　主块选主元消元，同步更新右块。
pinvs :: M -> M -> Result M
pinvs _ _ = Left Pending

-- | §17.3　用已归一的主行块消去左列，返回A−BC。
red :: M -> M -> M -> Result M
red _ _ _ = Left Pending

-- | §17.4　给m、l、c²，分别用松弛、单端及双端打靶求角向长球特征值。
sfroid :: Int -> Int -> Double -> Control -> Result Double
sfroid _ _ _ _ = Left Pending

-- | §17.4　长球方程去端点因子后的内部右端，参数m、c²、λ、x及函数导数对。
difeq :: Int -> Double -> Double -> Double -> (Double, Double) -> Result (Double, Double)
difeq _ _ _ _ _ = Left Pending

-- | §17.4　给m、l、c²，分别用松弛、单端及双端打靶求角向长球特征值。
sphoot :: Int -> Int -> Double -> Control -> Result Double
sphoot _ _ _ _ = Left Pending

-- | §17.4　给m、l、c²，分别用松弛、单端及双端打靶求角向长球特征值。
sphfpt :: Int -> Int -> Double -> Control -> Result Double
sphfpt _ _ _ _ = Left Pending
