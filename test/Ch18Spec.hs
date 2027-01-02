module Ch18Spec (cases) where

import qualified Numeric.Ch18 as R
import Check

cases :: [Case]
cases =
  [ satisfies "18.fred2" (R.fred2 (const 1) (\_ _ -> 0.5) unit 2) (\p -> length p==2 && close (map snd p) [2,2] && close (map fst p) [0.5-sqrt 3/6,0.5+sqrt 3/6])
  , expect "18.fredin" (R.fredin (const 1) (\_ _ -> 0.5) [(0.5,1)] [2] 0.3) (2)
  , expect "18.voltra" (R.voltra (const [1]) (\_ _ -> [[1]]) [0,0.5]) ([[1],[5/3]])
  , expect "18.wwghts" (R.wwghts [0,0.5,1] plainMoments) ([1/6,2/3,1/6])
  , expect "18.kermom" (R.kermom 1 0 2) [-1,-0.75]
  , expect "18.kermom" (R.kermom 0 1 2) [2/3,2/5]
  , expect "18.quadmx" (R.quadmx [0,1]) [[1+4/15,0.4*cos 1],[-cos 1/4,1-0.75*sq (cos 1)]]
  , expect "18.fredex" (R.fredex [0,pi/2]) [0,1]
  , expect "18.voltra" (R.voltra (\t -> [t]) (\_ _ -> [[0]]) [0,1]) [[0],[1]]
  , expect "18.normalInverse" (R.normalInverse eye [1,2] eye) ([1,2])
  , expect "18.tikhonov" (R.tikhonov eye [2,4] eye 1) ([1,2])
  , expect "18.backusGilbert" (R.backusGilbert eye eye [1,1] 1) ([0.5,0.5])
  , expect "18.maxEntropy" (R.maxEntropy eye [1,1] [1,1] 1 ctl) ([1,1])
  ]
