module Ch15Spec (cases) where

import qualified Numeric.Ch15 as R
import Check
import Numeric.Types

cases :: [Case]
cases =
  [ expect "15.fit" (fst <$> R.fit line (Just [1,1,1])) ((1,2,0,[[5/6,-0.5],[-0.5,0.5]]))
  , satisfies "15.fitexy" (R.fitexy observed) (\(ab,(x,y),stat) -> close ab (1,2) && x>0 && y>0 && close stat (0,1))
  , expect "15.chixy" (R.chixy observed (atan 2)) (0)
  , expect "15.lfit" (R.lfit line [1,1,1] (\x -> [1,x]) [0,0] [True,True]) (([1,2],[[5/6,-0.5],[-0.5,0.5]],0))
  , expect "15.covsrt" (R.covsrt [False,True] [[2]]) ([[0,0],[0,2]])
  , satisfies "15.svdfit" (R.svdfit line [1,1,1] (\x -> [1,x])) (\(b,(_,w,_),e) -> close b [1,2] && length w==2 && close e 0)
  , expect "15.svdvar" (R.svdvar [2,1] eye) ([[0.25,0],[0,1]])
  , expect "15.fpoly" (R.fpoly 4 2) ([1,2,4,8])
  , expect "15.fleg" (R.fleg 4 0) ([1,0,-0.5,0])
  , satisfies "15.mrqmin" (do { let { step = R.mrqmin linear line [1,1,1] [1,0] [False,True] }; initial <- step Initialize; final <- foldl (>>=) (Right initial) (replicate 8 (step . Advance)); step (Finalize final) }) (\r -> close (parameters r) [1,2] && close (chiSquare r) 0 && close (covariance r) [[0,0],[0,0.2]])
  , expect "15.mrqcof" (R.mrqcof linear line [1,1,1] [0,0] [True,True]) (([[3,3],[3,5]],[9,13],35))
  , expect "15.fgauss" (R.fgauss 0 [2,0,1]) ((2,[1,0,0]))
  , expect "15.medfit" (R.medfit line) ((1,2,0))
  , expect "15.rofunc" (R.rofunc line 2) ((1,0))
  , expect "15.fpoly" (R.fpoly 3 (-2)) [1,-2,4]
  , expect "15.confidenceAxes" (R.confidenceAxes [[4,0],[0,1]] 4) ([4,2])
  ]
