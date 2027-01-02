module Ch05Spec (cases) where

import qualified Numeric.Ch05 as R
import Check

cases :: [Case]
cases =
  [ expect "05.eulsum" (R.eulsum [1,-1,1,-1]) (0.5)
  , expect "05.ddpoly" (R.ddpoly [1,2,3] 2 2) ([17,14,6])
  , expect "05.poldiv" (R.poldiv [-1,0,1] [-1,1]) (([1,1],[0]))
  , expect "05.ratval" (R.ratval [1,2] [2,1] 1) (1)
  , satisfies "05.dfridr" (R.dfridr sin 0 0.1) (\(v,e) -> close v 1 && e>=0 && e<1e-5)
  , expect "05.chebft" (R.chebft sq sym 3) ([0.5,0,0.5])
  , expect "05.chebev" (R.chebev [0.5,0,0.5] sym 0.3) (0.09)
  , expect "05.chder" (R.chder [0.5,0,0.5] sym) ([0,2])
  , expect "05.chint" (R.chint [1] sym) ([1,1])
  , expect "05.chebpc" (R.chebpc [0,0,1]) ([-1,0,2])
  , expect "05.pcshft" (R.pcshft [0,1] unit) ([-1,2])
  , expect "05.pccheb" (R.pccheb [0,0,1]) ([0.5,0,0.5])
  , expect "05.pade" (R.pade [1,1,0.5] 1 1) (([1,0.5],[1,-0.5]))
  , expect "05.ratlsq" (R.ratlsq id sym 1 0) ([0,1],[1],0)
  , expect "05.basis" (R.pccheb [1,2,3] >>= R.chebpc) [1,2,3]
  , expect "05.lentz" (R.lentz 1 [(1,2),(1,2)] ctl) (1.4)
  , expect "05.complexDivide" (R.complexDivide 1e200 1e200) (1)
  , expect "05.complexSqrt" (R.complexSqrt 4) (2)
  , expect "05.clenshaw" (R.clenshaw [1,2,3] [4] [-1] 1 2) (26)
  , expect "05.quadratic" (R.quadratic 1 (-3) 2) ([1,2])
  , expect "05.cubic" (R.cubic (-6) 11 (-6)) ([1,2,3])
  , expect "05.pathIntegral" (R.pathIntegral id [0,1,2] ctl) (2)
  ]
