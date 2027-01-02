module Ch11Spec (cases) where

import qualified Numeric.Ch11 as R
import Check
import Data.List (transpose)
import Data.Complex (Complex((:+)))

cases :: [Case]
cases =
  [ satisfies "11.jacobi" (R.jacobi a) (\(v,q,k) -> k>0 && eigen a (v,q))
  , expect "11.eigsrt" (R.eigsrt ([1,2],eye)) (([2,1],[[0,1],[1,0]]))
  , satisfies "11.tred2" (R.tred2 a) (\(q,t) -> orth q && close (mul (mul q t) (transpose q)) a)
  , satisfies "11.tqli" (R.tqli [2,2] [1]) (eigen a)
  , expect "11.balanc" (R.balanc [[1,64],[1,1]]) ([[1,8],[8,1]])
  , satisfies "11.elmhes" (R.elmhes [[1,2,3],[2,3,4],[1,0,1]]) (\m -> length m==3 && close (last m!!0) 0 && close (sum (zipWith (!!) m [0..])) 5)
  , expect "11.hqr" (R.hqr [[0,-1],[1,0]]) ([0:+(-1),0:+1])
  , expect "11.hqr" (R.hqr [[2,7],[0,2]]) [2,2]
  , satisfies "11.hermitian" (R.hermitian [[2,0],[0,1]]) (\(w,_) -> close w [1,2])
  , satisfies "11.inverseIteration" (R.inverseIteration a 2.9 [1,0] ctl) (\(w,x) -> close w 3 && close (norm2 x) 1 && close (head x) (last x))
  ]
