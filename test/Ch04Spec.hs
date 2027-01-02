module Ch04Spec (cases) where

import qualified Numeric.Ch04 as R
import Check

cases :: [Case]
cases =
  [ expect "04.trapzd" (R.trapzd id unit 3) (0.5)
  , expect "04.qtrap" (R.qtrap sq unit ctl) (1/3)
  , expect "04.qsimp" (R.qsimp sq unit ctl) (1/3)
  , expect "04.qromb" (R.qromb sq unit ctl) (1/3)
  , expect "04.midpnt" (R.midpnt id unit 3) (0.5)
  , expect "04.qromo" (R.qromo midRule sq unit ctl) (1/3)
  , expect "04.midinf" (R.midinf (\x -> 1/(x*x)) (1,2) 2) (0.5)
  , expect "04.midsql" (R.midsql (recip . sqrt) unit 2) (2)
  , expect "04.midsqu" (R.midsqu (\x -> 1/sqrt (1-x)) unit 2) (2)
  , expect "04.midexp" (R.midexp (exp . negate) 0 2) (1)
  , expect "04.qgaus" (R.qgaus sq unit) (1/3)
  , expect "04.gauleg" (R.gauleg unit 2) ([(0.5-sqrt 3/6,0.5),(0.5+sqrt 3/6,0.5)])
  , expect "04.gaulag" (R.gaulag 1 0) ([(1,1)])
  , expect "04.gauher" (R.gauher 1) ([(0,sqrt pi)])
  , expect "04.gaujac" (R.gaujac 1 0 0) ([(0,2)])
  , expect "04.gaucof" (R.gaucof [0] [] 2) ([(0,2)])
  , expect "04.orthog" (R.orthog [2,0,2/3,0] (replicate 4 0) (replicate 4 0) 2) ([0,0],[2,1/3])
  , expect "04.quad3d" (R.quad3d (\x y z -> x+y+z) unit (const unit) (\_ _ -> unit)) (1.5)
  , expect "04.qsimp" (R.qsimp sin (pi,0) ctl) (-2)
  , expect "04.qromb" (R.qromb sin (0,pi) ctl) 2
  , expect "04.simpson" (R.simpson 0.5 [0,0.25,1]) (1/3)
  , expect "04.boole" (R.boole 1 [0,1,16,81,256]) (1024/5)
  ]
