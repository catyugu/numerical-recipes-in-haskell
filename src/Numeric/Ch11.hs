-- | 第 11 章　特征系统
module Numeric.Ch11 where

import Numeric.Types

-- | §11.1（节首 p. 463）　返回升序谱、列特征向量和Jacobi旋转次数。
jacobi :: M -> Result (V, M, Int)
jacobi _ = Left Pending

-- | §11.1（节首 p. 463）　特征值降序，同步重排列。
eigsrt :: (V, M) -> Result (V, M)
eigsrt _ = Left Pending

-- | §11.2（节首 p. 469）　Householder约化，返回Q和三对角T。
tred2 :: M -> Result (M, M)
tred2 _ = Left Pending

-- | §11.3（节首 p. 475）　主副对角输入，隐式QL求升序谱和列向量。
tqli :: V -> V -> Result (V, M)
tqli _ _ = Left Pending

-- | §11.5（节首 p. 482）　以二的幂做对角相似平衡。
balanc :: M -> Result M
balanc _ = Left Pending

-- | §11.5（节首 p. 482）　相似约化到上Hessenberg形。
elmhes :: M -> Result M
elmhes _ = Left Pending

-- | §11.6（节首 p. 486）　上Hessenberg矩阵QR求复谱，按虚部升序。
hqr :: M -> Result [Z]
hqr _ = Left Pending

-- | §11.4（节首 p. 481）　实对称嵌入求Hermitian升序特征值与正交归一列向量。
hermitian :: [[Z]] -> Result (V,[[Z]])
hermitian _ = Left Pending

-- | §11.7（节首 p. 493）　移位逆迭代精化特征对，给移位与初猜。
inverseIteration :: M -> Double -> V -> Control -> Result (Double,V)
inverseIteration _ _ _ _ = Left Pending
