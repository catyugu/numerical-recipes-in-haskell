module Ch17Spec (cases) where

import qualified Numeric.Ch17 as R
import Check

cases :: [Case]
cases =
  [ expect "17.shoot" (R.shoot constant unit id (map (subtract 3)) [1] ctl) ([0])
  , expect "17.shootf" (R.shootf constant unit 0.5 [1] [3] ctl) ([0])
  , expect "17.solvde" (R.solvde (\m -> zipWith (zipWith (-)) m eye) zeros ctl) (eye)
  , expect "17.bksub" (R.bksub [eye,eye] [eye] [[3,4],[1,2]]) ([[2,2],[1,2]])
  , expect "17.pinvs" (R.pinvs [[0,1],[2,0]] eye) ([[0,0.5],[1,0]])
  , expect "17.red" (R.red a eye eye) (ones)
  , expect "17.sfroid" (R.sfroid 0 2 0 ctl) (6)
  , expect "17.difeq" (R.difeq 0 0 6 0 (-0.5,0)) ((0,3))
  , expect "17.sphoot" (R.sphoot 0 2 0 ctl) (6)
  , expect "17.sphfpt" (R.sphfpt 0 2 0 ctl) (6)
  , expect "17.shootf" (R.shootf constant unit 0.25 [0] [1] ctl) [1]
  ]
