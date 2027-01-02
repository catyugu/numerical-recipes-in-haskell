module Ch14Spec (cases) where

import qualified Numeric.Ch14 as R
import Check

cases :: [Case]
cases =
  [ expect "14.moment" (R.moment [1,2,3]) ([2,2/3,1,1,0,-7/3])
  , expect "14.ttest" (R.ttest [1,2,3] [2,3,1]) ((0,1))
  , expect "14.avevar" (R.avevar [1,2,3]) ((2,1))
  , expect "14.tutest" (R.tutest [1,2,3] [2,3,1]) ((0,1))
  , expect "14.tptest" (R.tptest [1,2,3] [2,3,1]) ((0,1))
  , expect "14.ftest" (R.ftest [1,2,3] [2,3,4]) ((1,1))
  , expect "14.chsone" (R.chsone [10,10,10] [8,12,10] 1) ((5/6,exp (-5/12)))
  , expect "14.chstwo" (R.chstwo [10,10,10] [10,10,10] 1) ((0,1))
  , satisfies "14.ksone" (R.ksone [0.25,0.75] id) (\(d,p) -> close d 0.25 && p>0 && p<=1)
  , expect "14.kstwo" (R.kstwo [1,2,3] [3,2,1]) ((0,1))
  , expect "14.probks" (R.probks 1) (0.269999672)
  , satisfies "14.cntab1" (R.cntab1 [[5,5],[5,5]]) (\(x,d,p,v,c) -> d==1 && close [x,p,v,c] [0,1,0,0])
  , expect "14.cntab2" (R.cntab2 [[5,0],[0,5]]) ((log 2,log 2,log 2),(0,0),(1,1,1))
  , expect "14.pearsn" (R.pearsn [(1,1),(2,4),(3,4),(4,1)]) (0,1,0)
  , expect "14.spear" (R.spear [(1,1),(2,4),(3,4),(4,1)]) ((9,0,1),(0,1))
  , expect "14.crank" (R.crank [1,2,2,4]) (([1,2.5,2.5,4],6))
  , expect "14.kendl1" (R.kendl1 [(1,1),(2,4),(3,4),(4,1)]) (0,1,0)
  , expect "14.kendl2" (R.kendl2 [[5,5],[5,5]]) (0,1,0)
  , satisfies "14.ks2d1s" (R.ks2d1s square (\_ _ -> (0.25,0.25,0.25,0.25))) (\(d,p) -> d>0 && d<=1 && p>=0 && p<=1)
  , expect "14.quadct" (R.quadct square 0.5 0.5) ((0.25,0.25,0.25,0.25))
  , expect "14.quadvl" (R.quadvl 0 0) ((0.25,0.25,0.25,0.25))
  , expect "14.ks2d2s" (R.ks2d2s square square) ((0,1))
  , expect "14.savgol" (R.savgol 1 1 1 2) ([-0.5,0,0.5])
  , expect "14.avevar" (R.avevar [1e10,1e10+1,1e10+2]) (1e10+1,1)
  ]
