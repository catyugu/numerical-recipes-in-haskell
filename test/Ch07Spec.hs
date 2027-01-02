module Ch07Spec (cases) where

import qualified Numeric.Ch07 as R
import Check

cases :: [Case]
cases =
  [ satisfies "07.ran0" (R.ran0 17 256) (uniform)
  , satisfies "07.ran1" (R.ran1 17 256) (uniform)
  , satisfies "07.ran2" (R.ran2 17 256) (uniform)
  , satisfies "07.ran3" (R.ran3 17 256) (uniform)
  , satisfies "07.expdev" (R.expdev 17 4096) (sample 1 1 (>=0))
  , satisfies "07.gasdev" (R.gasdev 17 4096) (sample 0 1 (const True))
  , satisfies "07.gamdev" (R.gamdev 2 17 4096) (sample 2 2 (>=0))
  , satisfies "07.poidev" (R.poidev 3 17 4096) (sample 3 3 natural)
  , satisfies "07.bnldev" (R.bnldev 10 0.3 17 4096) (sample 3 2.1 (\x -> natural x && x<=10))
  , satisfies "07.irbit1" (R.irbit1 17 256) (\xs -> length xs==256 && or xs && not (and xs))
  , satisfies "07.irbit2" (R.irbit2 17 256) (\xs -> length xs==256 && or xs && not (and xs))
  , expect "07.psdes" (R.psdes 1 1) ((0x604d1dce,0x509c0c23))
  , satisfies "07.ran4" (R.ran4 17 256) (uniform)
  , expect "07.sobseq" (R.sobseq 1 3) ([[0.5],[0.25],[0.75]])
  , satisfies "07.vegas" (R.vegas sum [unit,unit] 10000 17) (\(v,e) -> abs (v-1)<0.05 && e>=0 && e<0.05)
  , expect "07.rebin" (R.rebin [3,1] 2) ([0,1/3,1])
  , satisfies "07.miser" (R.miser sum [unit,unit] 10000 17) (\(v,e) -> abs (v-1)<0.05 && e>=0 && e<0.05)
  , satisfies "07.ranpt" (R.ranpt [(2,3),(-2,-1)] 17) (\v -> case v of { [x,y] -> x>=2 && x<=3 && y>=(-2) && y<=(-1); _ -> False })
  , satisfies "07.ran1" (R.ran1 17 256) (\xs -> R.ran1 17 256 == Right xs)
  ]
