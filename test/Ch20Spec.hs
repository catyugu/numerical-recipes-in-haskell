module Ch20Spec (cases) where

import qualified Numeric.Ch20 as R
import Check
import Numeric.Types

cases :: [Case]
cases =
  [ satisfies "20.machar" (R.machar ) (\(b,n,e,l,h) -> b==2 && n==53 && e==2**(-52) && l==2**(-1022) && h==encodeFloat (2^(53::Int)-1) 971)
  , expect "20.igray" (R.igray Forward 10) (15)
  , expect "20.icrc1" (R.icrc1 0 1) (0x1021)
  , expect "20.icrc" (R.icrc 0 [49..57]) (0x31c3)
  , expect "20.decchk" (R.decchk [2,3,6]) (3)
  , satisfies "20.hufmak" (R.hufmak [5,2,1]) (\cs -> map length cs==[1,2,2] && prefixFree cs)
  , expect "20.hufapp" (R.hufapp [4,1,2] [0,1,2]) ([1,0,2])
  , expect "20.hufenc" (R.hufenc codes [0,2,1]) ([False,True,True,True,False])
  , expect "20.hufdec" (R.hufdec codes [False,True,True,True,False]) ([0,2,1])
  , expect "20.arcmak" (R.arcmak [3,2,1]) ([0,3,5,6])
  , expect "20.arcode" (R.arcode [0,1,2] [1,0]) ((1/2,3/4))
  , expect "20.arcsum" (R.arcsum [1,255] 2) ([2,1])
  , expect "20.mpops" (R.mpops Add [255] [1]) ([1,0])
  , expect "20.mpmul" (R.mpmul [255] [255]) ([254,1])
  , expect "20.mpinv" (R.mpinv 2 [3]) ([85,85])
  , expect "20.mpdiv" (R.mpdiv [1,1] [3]) (([85],[2]))
  , expect "20.mpsqrt" (R.mpsqrt 1 [2]) ([1,106])
  , expect "20.mp2dfr" (R.mp2dfr [128]) ("0.5")
  , expect "20.mppi" (R.mppi 12) ("3.141592653589")
  , reject "20.mpdiv" (R.mpdiv [1] [0])
  , expect "20.igray" (R.igray Inverse 15) 10
  , expect "20.huffman" (R.hufenc codes [2,1,0] >>= R.hufdec codes) [2,1,0]
  ]
