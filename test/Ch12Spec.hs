module Ch12Spec (cases) where

import qualified Numeric.Ch12 as R
import Check
import Numeric.Types
import Data.Complex (Complex((:+)))

cases :: [Case]
cases =
  [ expect "12.four1" (R.four1 Forward [0,1,0,0]) ([1,0:+(-1),-1,0:+1])
  , expect "12.twofft" (R.twofft [1,2] [2,3]) (([3,-1],[5,-1]))
  , expect "12.realft" (R.realft [1,2,3,4]) ([10,(-2):+2,-2])
  , expect "12.sinft" (R.sinft [1,0,0]) ([sqrt 0.5,1,sqrt 0.5])
  , expect "12.cosft1" (R.cosft1 [1,2,3]) ([4,-1,0])
  , expect "12.cosft2" (R.cosft2 Forward [1,1]) ([2,0])
  , expect "12.fourn" (R.fourn Forward [2,2] [1,2,3,4]) ([10,-2,-4,0])
  , expect "12.rlft3" (R.rlft3 [1,2,4] [1,0,0,0,0,0,0,0]) (replicate 6 1)
  , expect "12.fourfs" (R.fourfs Forward [4] [[1,0],[0,0]]) ([[1,1],[1,1]])
  , expect "12.fourew" (R.fourew (1::Int,2,3,4)) ((3,4,1,2))
  , expect "12.four1" (R.four1 Inverse [1,1,1,1]) [1,0,0,0]
  , expect "12.roundtrip" (R.four1 Forward [1,3,2,4] >>= R.four1 Inverse) [1,3,2,4]
  ]
