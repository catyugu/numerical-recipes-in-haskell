-- | 第 8 章　排序与选择
module Numeric.Ch08 where

import Numeric.Types

-- | §8.1（节首 p. 330）　分别用插入、Shell、快速、堆排序，保留重复元素。
piksrt :: Ord a => [a] -> Result [a]
piksrt _ = Left Pending

-- | §8.1（节首 p. 330）　按键插入排序或快速排序，保持键值关联。
piksr2 :: Ord a => [(a, b)] -> Result [(a, b)]
piksr2 _ = Left Pending

-- | §8.1（节首 p. 330）　分别用插入、Shell、快速、堆排序，保留重复元素。
shell :: Ord a => [a] -> Result [a]
shell _ = Left Pending

-- | §8.2（节首 p. 332）　分别用插入、Shell、快速、堆排序，保留重复元素。
sort :: Ord a => [a] -> Result [a]
sort _ = Left Pending

-- | §8.2（节首 p. 332）　按键插入排序或快速排序，保持键值关联。
sort2 :: Ord a => [(a, b)] -> Result [(a, b)]
sort2 _ = Left Pending

-- | §8.3（节首 p. 336）　分别用插入、Shell、快速、堆排序，保留重复元素。
hpsort :: Ord a => [a] -> Result [a]
hpsort _ = Left Pending

-- | §8.4（节首 p. 338）　返回升序排列的原下标。
indexx :: Ord a => [a] -> Result [Int]
indexx _ = Left Pending

-- | §8.4（节首 p. 338）　通过索引按首列同步排序。
sort3 :: Ord a => [(a, b, c)] -> Result [(a, b, c)]
sort3 _ = Left Pending

-- | §8.4（节首 p. 338）　求逆置换，拒绝重复下标。
rank :: [Int] -> Result [Int]
rank _ = Left Pending

-- | §8.5（节首 p. 341）　分别用划分、只读扫描选第k小，k从零起。
select :: Ord a => Int -> [a] -> Result a
select _ _ = Left Pending

-- | §8.5（节首 p. 341）　分别用划分、只读扫描选第k小，k从零起。
selip :: Ord a => Int -> [a] -> Result a
selip _ _ = Left Pending

-- | §8.5（节首 p. 341）　堆保留最大的k项并降序输出。
hpsel :: Ord a => Int -> [a] -> Result [a]
hpsel _ _ = Left Pending

-- | §8.6（节首 p. 345）　将关系对闭包，标签取类内最小下标。
eclass :: Int -> [(Int, Int)] -> Result [Int]
eclass _ _ = Left Pending

-- | §8.6（节首 p. 345）　按等价谓词划分类，标签取最小下标。
eclazz :: Int -> (Int -> Int -> Bool) -> Result [Int]
eclazz _ _ = Left Pending
