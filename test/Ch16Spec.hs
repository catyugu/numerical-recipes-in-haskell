module Ch16Spec (cases) where

import qualified Numeric.Ch16 as R
import Check
import Numeric.Types

cases :: [Case]
cases =
  [ expect "16.rk4" (R.rk4 growth 0 [1] 1) ([65/24])
  , expect "16.rkdumb" (R.rkdumb constant unit [1] 2) ([(0,[1]),(0.5,[2]),(1,[3])])
  , satisfies "16.rkqs" (R.rkqs constant 0 [1] 0.5 [1] ctl) (stepOK)
  , expect "16.rkck" (R.rkck constant 0 [1] 0.5) (([2],[0]))
  , satisfies "16.odeint" (R.odeint R.rkqs growth unit [1] (OdeConfig ctl 0.1 1e-14 0.1 100)) (\r -> close (finalState r) [exp 1] && fullSteps r+reducedSteps r>0 && not (null (trajectory r)))
  , expect "16.mmid" (R.mmid constant 0 [1] 1 4) ([3])
  , satisfies "16.bsstep" (R.bsstep constant 0 [1] 0.5 [1] ctl) (stepOK)
  , expect "16.pzextr" (R.pzextr [(1,[2]),(0.5,[2])]) ([2])
  , expect "16.rzextr" (R.rzextr [(1,[2]),(0.5,[2])]) ([2])
  , expect "16.stoerm" (R.stoerm constant 0 [1] [0] 1 4) (([2],[2]))
  , satisfies "16.stiff" (R.stiff jac0 constant 0 [1] 0.5 [1] ctl) (stepOK)
  , expect "16.jacobn" (R.jacobn 0 [1,0,0]) (([0,0,0],[[-0.013,0,-1000],[0,0,0],[-0.013,0,-1000]]))
  , expect "16.derivs" (R.derivs 0 [1,0,0]) ([-0.013,0,-0.013])
  , expect "16.simpr" (R.simpr constant jac0 0 [1] 1 4) ([3])
  , satisfies "16.stifbs" (R.stifbs jac0 constant 0 [1] 0.5 [1] ctl) (stepOK)
  , expect "16.rk4" (R.rk4 constant 1 [3] (-1)) [1]
  ]
