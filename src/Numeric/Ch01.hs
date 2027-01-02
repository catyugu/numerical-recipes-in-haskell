-- | 第 1 章　历法与月相
module Numeric.Ch01 where

import Numeric.Types

-- | §1.0（节首 p. 1）　月序号从1900年首个新月起，月相0至3，返回儒略日整数和小数。
flmoon :: Int -> Int -> Result (Int, Double)
flmoon _ _ = Left Pending

-- | §1.1（节首 p. 5）　年月日转正午儒略日，采用1582年历改。
julday :: Date -> Result Int
julday _ = Left Pending

-- | §1.1（节首 p. 5）　枚举闭年份区间内星期五且满月的13日，按UTC日期。
badluk :: Int -> Int -> Result [Date]
badluk _ _ = Left Pending

-- | §1.1（节首 p. 5）　从儒略日还原民用日期，跳过公元零年。
caldat :: Int -> Result Date
caldat _ = Left Pending
