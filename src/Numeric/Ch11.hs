-- | 第 11 章　特征系统
module Numeric.Ch11 where

import Numeric.Types

-- | §11.1　对称旋转对角化，升序特征值配列向量。
jacobi :: M -> Result (V, M)
jacobi _ = Left Pending

-- | §11.1　特征值降序，同步重排列。
eigsrt :: (V, M) -> Result (V, M)
eigsrt _ = Left Pending

-- | §11.2　Householder约化，返回Q和三对角T。
tred2 :: M -> Result (M, M)
tred2 _ = Left Pending

-- | §11.3　主副对角输入，隐式QL求升序谱和列向量。
tqli :: V -> V -> Result (V, M)
tqli _ _ = Left Pending

-- | §11.5　以二的幂做对角相似平衡。
balanc :: M -> Result M
balanc _ = Left Pending

-- | §11.5　相似约化到上Hessenberg形。
elmhes :: M -> Result M
elmhes _ = Left Pending

-- | §11.6　上Hessenberg矩阵QR求复谱，按虚部升序。
hqr :: M -> Result [Z]
hqr _ = Left Pending
