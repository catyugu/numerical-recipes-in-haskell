-- | 第 12 章　快速傅里叶变换
module Numeric.Ch12 where

import Numeric.Types

-- | §12.2　基二复FFT。
four1 :: Direction -> [Z] -> Result [Z]
four1 _ _ = Left Pending

-- | §12.3　一次复FFT分离两组完整实信号谱。
twofft :: V -> V -> Result ([Z], [Z])
twofft _ _ = Left Pending

-- | §12.3　实输入FFT，仅保留非负频率。
realft :: V -> Result [Z]
realft _ = Left Pending

-- | §12.3　未归一化DST-I，隐含零端点。
sinft :: V -> Result V
sinft _ = Left Pending

-- | §12.3　DCT-I，两端权重减半。
cosft1 :: V -> Result V
cosft1 _ = Left Pending

-- | §12.3　DCT-II及逆，正向为余弦加权和。
cosft2 :: Direction -> V -> Result V
cosft2 _ _ = Left Pending

-- | §12.4　给维度按行主序做多维FFT。
fourn :: Direction -> [Int] -> [Z] -> Result [Z]
fourn _ _ _ = Left Pending

-- | §12.5　三维实变换，末轴截取非负频率。
rlft3 :: [Int] -> V -> Result [Z]
rlft3 _ _ = Left Pending

-- | §12.6　将外存建模成等长块流，保持分块进行FFT。
fourfs :: Direction -> [Int] -> [[Z]] -> Result [[Z]]
fourfs _ _ _ = Left Pending

-- | §12.6　四个流回卷后交换读写对。
fourew :: (a, a, a, a) -> Result (a, a, a, a)
fourew _ = Left Pending
