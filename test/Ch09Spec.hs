module Ch09Spec (cases) where

import qualified Numeric.Ch09 as R
import Check
import Numeric.Types
import Data.Complex (Complex((:+)))

cases :: [Case]
cases =
  [ expect "09.scrsho" (R.scrsho sq unit 3) ([(0,0),(0.5,0.25),(1,1)])
  , satisfies "09.zbrac" (R.zbrac root (0,1)) (\(l,h) -> l<h && root l*root h<=0)
  , expect "09.zbrak" (R.zbrak root (0,2) 4) ([(1,1.5)])
  , expect "09.rtbis" (R.rtbis root (0,2) ctl) (sqrt 2)
  , expect "09.rtflsp" (R.rtflsp root (0,2) ctl) (sqrt 2)
  , expect "09.rtsec" (R.rtsec root (0,2) ctl) (sqrt 2)
  , expect "09.zriddr" (R.zriddr root (0,2) ctl) (sqrt 2)
  , expect "09.zbrent" (R.zbrent root (0,2) ctl) (sqrt 2)
  , expect "09.rtnewt" (R.rtnewt root (*2) (1,2) ctl) (sqrt 2)
  , expect "09.rtsafe" (R.rtsafe root (*2) (1,2) ctl) (sqrt 2)
  , expect "09.laguer" (R.laguer [1,0,1] (0:+0.8) ctl) (0:+1)
  , expect "09.zroots" (R.zroots [-1,0,1] ctl) ([-1,1])
  , expect "09.zrhqr" (R.zrhqr [-1,0,1]) ([-1,1])
  , expect "09.qroot" (R.qroot [-1,0,1] (0.1,-0.9) ctl) ((0,-1))
  , expect "09.mnewt" (R.mnewt shift (const eye) [0,0] ctl) ([1,2])
  , expect "09.lnsrch" (R.lnsrch norm2 [1,1] [2,2] [-1,-1]) ([0,0])
  , satisfies "09.newt" (R.newt shift [0,0] ctl) (\(x,status) -> status==RootFound && close x [1,2])
  , expect "09.fdjac" (R.fdjac shift [2,3]) (eye)
  , expect "09.fmin" (R.fmin shift [0,0]) (2.5)
  , satisfies "09.broydn" (R.broydn shift [0,0] ctl) (\(x,status) -> status==RootFound && close x [1,2])
  , reject "09.rtbis" (R.rtbis sq (1,2) ctl)
  , expect "09.rtbis" (R.rtbis sin (3,4) ctl) pi
  ]
