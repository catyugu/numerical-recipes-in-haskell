module Ch20Spec (cases) where

import qualified Numeric.Ch20 as R
import Check
import Numeric.Types

cases :: [Case]
cases =
  [ satisfies "20.machar" R.machar (\m -> radix m==2 && digits m==53 && epsilon m==2**(-52) && negativeEpsilon m==2**(-53) && smallest m==2**(-1022) && largest m==encodeFloat (2^(53::Int)-1) 971)
  , expect "20.igray" (R.igray Forward 10) (15)
  , expect "20.icrc1" (R.icrc1 0 1) (0x1021)
  , expect "20.icrc" (R.icrc 0 Resume False [49..57]) (0x31c3)
  , expect "20.decchk" (snd <$> R.decchk [2,3,6]) 3
  , satisfies "20.hufmak" (R.hufmak [5,2,1]) (\cs -> map length cs==[1,2,2] && prefixFree cs)
  , expect "20.hufapp" (R.hufapp [4,1,2] [0,1,2]) ([1,0,2])
  , expect "20.hufenc" (R.hufenc codes [0,2,1]) ([False,True,True,True,False])
  , expect "20.hufdec" (R.hufdec codes [False,True,True,True,False]) ([0,2,1])
  , expect "20.arcmak" (cumulative <$> R.arcmak [3,2,1] 256 4) [0,3,5,6,7]
  , expect "20.arcode" roundTrip [1,0,1]
  , expect "20.arcsum" (R.arcsum [1,255] 2) ([2,1])
  , expect "20.mpmul" (R.mpmul [255] [255]) ([254,1])
  , expect "20.mpinv" (R.mpinv 2 [3]) ([85,85])
  , expect "20.mpdiv" (R.mpdiv [1,1] [3]) (([85],[2]))
  , expect "20.mpsqrt" (R.mpsqrt 1 [2]) ([1,106],[181])
  , expect "20.mp2dfr" (R.mp2dfr [128]) ("0.5")
  , expect "20.mppi" (R.mppi 12) ("3.141592653589")
  , reject "20.mpdiv" (R.mpdiv [1] [0])
  , expect "20.igray" (R.igray Inverse 15) 10
  , expect "20.huffman" (R.hufenc codes [2,1,0] >>= R.hufdec codes) [2,1,0]
  , expect "20.mpadd" (R.mpadd [255] [1]) [1,0]
  , expect "20.mpsub" (R.mpsub [0] [1]) (True,[255])
  , expect "20.mpsad" (R.mpsad [254] 3) [1,1]
  , expect "20.mpsmu" (R.mpsmu [128] 3) [1,128]
  , expect "20.mpsdv" (R.mpsdv [255] 2) ([127],1)
  , expect "20.mpneg" (R.mpneg [0,1]) [255,255]
  , expect "20.mpmov" (R.mpmov [0,1]) [0,1]
  , expect "20.mplsh" (R.mplsh [1,2]) [2,0]
  ]

roundTrip :: Result [Int]
roundTrip = do
  start <- R.arcmak [1,1] 256 4
  let emit state op = snd <$> R.arcode op state
      readNext state = do
        (symbol,next) <- R.arcode Decode state
        case symbol of
          Nothing -> Right []
          Just x -> (x:) <$> readNext next
  end <- foldl (>>=) (Right start) (map (flip emit) [Encode 1,Encode 0,Encode 1,Finish])
  readNext start { buffer = buffer end }
