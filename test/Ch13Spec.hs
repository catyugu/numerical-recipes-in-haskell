module Ch13Spec (cases) where

import qualified Numeric.Ch13 as R
import Check
import Numeric.Types
import Data.Complex (Complex((:+)))

cases :: [Case]
cases =
  [ expect "13.convlv" (R.convlv Forward [1,2,3,4] [1,1,0,0]) ([5,3,5,7])
  , expect "13.correl" (R.correl [1,2,3,4] [1,0,0,0]) ([1,2,3,4])
  , expect "13.spctrm" (R.spctrm Rectangular False 4 [1,1,1,1,1,1,1,1]) ([1,0,0])
  , expect "13.memcof" (R.memcof 1 [1,1,1,1]) (([1],0))
  , expect "13.fixrts" (R.fixrts [2]) ([0.5])
  , expect "13.predic" (R.predic [1,2] [0.5] 3) ([1,0.5,0.25])
  , expect "13.evlmem" (R.evlmem [0.5] 1 0) (4)
  , satisfies "13.period" (R.period wave (Explicit [0.125,0.25,0.375])) (\r -> peakIndex r==1 && length (powers r)==3 && abs (powers r!!1-3.5)<0.02 && falseAlarm r>=0 && falseAlarm r<=1)
  , satisfies "13.fasper" (R.fasper wave (Explicit [0.125,0.25,0.375])) (\r -> peakIndex r==1 && length (powers r)==3 && abs (powers r!!1-3.5)<0.02 && falseAlarm r>=0 && falseAlarm r<=1)
  , expect "13.spread" (R.spread 2 1.5 2 [0,0,0,0]) ([0,1,1,0])
  , expect "13.dftcor" (R.dftcor [1,1,1,1,1,1,1,1] 1 0) ((-1))
  , expect "13.dftint" (R.dftint (const 1) (0,pi) 1) (0:+2)
  , expect "13.wt1" (R.wt1 Forward [1,1,1,1]) ([sqrt 2,sqrt 2,0,0])
  , expect "13.daub4" (R.daub4 Forward [1,1,1,1]) ([sqrt 2,sqrt 2,0,0])
  , satisfies "13.pwtset" (R.pwtset 4) (\v -> length v==4 && close (sum v) (sqrt 2) && close (norm2 v) 1)
  , expect "13.pwt" (R.pwt haar Forward [1,1,1,1]) ([sqrt 2,sqrt 2,0,0])
  , expect "13.wtn" (R.wtn [4,4] Forward (replicate 16 1)) ([2,2,0,0,2,2,0,0,0,0,0,0,0,0,0,0])
  , expect "13.wavelet" (R.daub4 Forward [1,2,4,3] >>= R.daub4 Inverse) [1,2,4,3]
  , expect "13.wiener" (R.wiener [2,4] [1,1] [1,1] [1,3]) ([1,1])
  , expect "13.digitalFilter" (R.digitalFilter [1] [0.5] [1,0,0]) ([1,0.5,0.25])
  , expect "13.sincInterpolate" (R.sincInterpolate 1 [1,0] 0.5) (2/pi)
  ]
