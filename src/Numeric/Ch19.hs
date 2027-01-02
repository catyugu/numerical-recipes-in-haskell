-- | 第 19 章　偏微分方程
module Numeric.Ch19 where

import Numeric.Types

-- | §19.5　五点模板按中心、北南西东给出，给右端、初值和松弛系数。
sor :: Stencil -> M -> M -> Double -> Control -> Result M
sor _ _ _ _ _ = Left Pending

-- | §19.6　单位方格Δu=f，零边界，给每层循环数。
mglin :: M -> Int -> Result M
mglin _ _ = Left Pending

-- | §19.6　半加权限制，中心一半，四邻各八分之一，边界注入。
rstrct :: M -> Result M
rstrct _ = Left Pending

-- | §19.6　双线性延拓至2n−1。
interp :: M -> Result M
interp _ = Left Pending

-- | §19.6　细网格加上延拓后的粗校正。
addint :: M -> M -> Result M
addint _ _ = Left Pending

-- | §19.6　直接解三乘三网格内部点。
slvsml :: M -> Result M
slvsml _ = Left Pending

-- | §19.6　给初值与右端做一轮红黑Gauss–Seidel。
relax :: M -> M -> Result M
relax _ _ = Left Pending

-- | §19.6　给近似解与右端返回f−Δu，边界清零。
resid :: M -> M -> Result M
resid _ _ = Left Pending

-- | §19.6　纯值拷贝，思考共享的安全性。
copy :: M -> Result M
copy _ = Left Pending

-- | §19.6　构造n阶零网格。
fill0 :: Int -> Result M
fill0 _ = Left Pending

-- | §19.6　全近似格式解Δu+u²=f，选零初猜附近解。
mgfas :: M -> Int -> Result M
mgfas _ _ = Left Pending

-- | §19.6　非线性红黑松弛，每点做一次Newton修正。
relax2 :: M -> M -> Result M
relax2 _ _ = Left Pending

-- | §19.6　非线性最粗层解，取模较小的根。
slvsm2 :: M -> Result M
slvsm2 _ = Left Pending

-- | §19.6　计算Δu+u²，边界置零。
lop :: M -> Result M
lop _ = Left Pending

-- | §19.6　同形网格相加。
matadd :: M -> M -> Result M
matadd _ _ = Left Pending

-- | §19.6　同形网格相减。
matsub :: M -> M -> Result M
matsub _ _ = Left Pending

-- | §19.6　所有网格点的均方根。
anorm2 :: M -> Result Double
anorm2 _ = Left Pending
