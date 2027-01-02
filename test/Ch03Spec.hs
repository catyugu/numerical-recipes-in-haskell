module Ch03Spec (cases) where

import qualified Numeric.Ch03 as R
import Check

cases :: [Case]
cases =
  [ expect "03.polint" (fst <$> R.polint par 1.5) (2.25)
  , expect "03.ratint" (fst <$> R.ratint [(0,1),(1,0.5),(2,1/3)] 0.5) (2/3)
  , expect "03.spline" (R.spline par Nothing) ([0,3,0])
  , expect "03.splint" (R.splint par [0,3,0] 0.5) (0.3125)
  , expect "03.locate" (R.locate [5,3,1] 4) (0)
  , expect "03.hunt" (R.hunt [1,3,5,7] 0 6) (2)
  , expect "03.polcoe" (R.polcoe par) ([0,0,1])
  , expect "03.polcof" (R.polcof par) ([0,0,1])
  , expect "03.polin2" (R.polin2 axis axis grid 0.2 0.5) (1.2)
  , expect "03.bcucof" (R.bcucof grid ones twos zeros 1 1) ([[0,2,0,0],[1,0,0,0],[0,0,0,0],[0,0,0,0]])
  , expect "03.bcuint" (R.bcuint grid ones twos zeros unit unit 0.2 0.5) ((1.2,1,2))
  , expect "03.splie2" (R.splie2 axis grid) (zeros)
  , expect "03.splin2" (R.splin2 axis axis grid zeros 0.2 0.5) (1.2)
  , reject "03.polint" (fst <$> R.polint [(0,1),(0,2)] 1)
  , expect "03.spline" (R.spline par (Just (0,4))) [2,2,2]
  , expect "03.natural" (R.spline par Nothing >>= (\s -> R.splint par s 1)) 1
  ]
