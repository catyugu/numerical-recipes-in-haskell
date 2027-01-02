module Ch10Spec (cases) where

import qualified Numeric.Ch10 as R
import Check
import Data.List (sort)

cases :: [Case]
cases =
  [ satisfies "10.mnbrak" (R.mnbrak bowl 0 1) (\(l,x,h) -> l<x && x<h && bowl x<min (bowl l) (bowl h))
  , expect "10.golden" (R.golden bowl (0,1,4) ctl) (2)
  , expect "10.brent" (R.brent bowl (0,1,4) ctl) (2)
  , expect "10.dbrent" (R.dbrent bowl (\x -> 2*x-4) (0,1,4) ctl) (2)
  , satisfies "10.amoeba" (R.amoeba norm2 triangle ctl) (\v -> length v==2 && norm2 v<1e-6)
  , expect "10.amotry" (R.amotry norm2 triangle 0 (-1)) ([1,1])
  , expect "10.powell" (R.powell norm2 [2,3] eye ctl) ([0,0])
  , expect "10.linmin" (R.linmin norm2 [2,1] [1,0] ctl) ([0,1])
  , expect "10.f1dim" (R.f1dim norm2 [1,2] [1,0] 2) (13)
  , expect "10.frprmn" (R.frprmn norm2 (map (*2)) [2,3] ctl) ([0,0])
  , expect "10.dlinmin" (R.dlinmin norm2 (map (*2)) [2,1] [1,0] ctl) ([0,1])
  , expect "10.df1dim" (R.df1dim (map (*2)) [1,2] [1,0] 2) (6)
  , expect "10.dfpmin" (R.dfpmin norm2 (map (*2)) [2,3] ctl) ([0,0])
  , expect "10.simplx" (R.simplx [2,1] eye [3,4]) (([3,4],10))
  , expect "10.simp1" (R.simp1 [-1,3,2]) (1)
  , expect "10.simp2" (R.simp2 [2,1] [4,3]) (0)
  , expect "10.simp3" (R.simp3 [[2,4],[1,3]] 0 0) ([[1,2],[0,1]])
  , satisfies "10.anneal" (R.anneal square 17) (\p -> sort p==[0..3] && p/=[] && tour p<=4.01)
  , expect "10.revcst" (R.revcst square 1 2) (2*sqrt 2-2)
  , expect "10.reverse" (R.reverse "abcd" 1 2) ("acbd")
  , expect "10.trncst" (R.trncst square 1 1 2) (2*sqrt 2-2)
  , expect "10.trnspt" (R.trnspt "abcd" 1 1 2) ("acbd")
  , expect "10.metrop" (R.metrop 1 1 0.5) (False)
  , expect "10.amebsa" (R.amebsa norm2 triangle 1 17) ([0,0])
  , expect "10.amotsa" (R.amotsa norm2 triangle 1 0 0 0.5) ([0,0.5])
  , expect "10.brent" (R.brent (\x -> sq (x+1)) (-3,0,1) ctl) (-1)
  ]
