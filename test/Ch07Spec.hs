module Ch07Spec (cases) where

import qualified Numeric.Ch07 as R
import Check
import Numeric.Types

cases :: [Case]
cases =
  [ satisfies "07.ran0" (draw 256 R.ran0 (Seed 17)) (uniform)
  , satisfies "07.ran1" (draw 256 R.ran1 (Seed 17)) (uniform)
  , satisfies "07.ran2" (draw 256 R.ran2 (Seed 17)) (uniform)
  , satisfies "07.ran3" (draw 256 R.ran3 (Seed 17)) (uniform)
  , satisfies "07.expdev" (draw 4096 R.expdev (Seed 17)) (sample 1 1 (>=0))
  , satisfies "07.gasdev" (draw 4096 R.gasdev (Seed 17)) (sample 0 1 (const True))
  , satisfies "07.gamdev" (draw 4096 (R.gamdev 2 ) (Seed 17)) (sample 2 2 (>=0))
  , satisfies "07.poidev" (draw 4096 (R.poidev 3 ) (Seed 17)) (sample 3 3 natural)
  , satisfies "07.bnldev" (draw 4096 (R.bnldev 10 0.3 ) (Seed 17)) (sample 3 2.1 (\x -> natural x && x<=10))
  , satisfies "07.irbit1" (draw 256 R.irbit1 (Seed 17)) (\xs -> length xs==256 && or xs && not (and xs))
  , satisfies "07.irbit2" (draw 256 R.irbit2 (Seed 17)) (\xs -> length xs==256 && or xs && not (and xs))
  , expect "07.psdes" (R.psdes 1 1) ((0x604d1dce,0x509c0c23))
  , satisfies "07.ran4" (draw 256 R.ran4 (Seed 17)) (uniform)
  , expect "07.sobseq" (R.sobseq 1 3) ([[0.5],[0.25],[0.75]])
  , satisfies "07.vegas" (R.vegas (const . sum) [unit,unit] Cold Nothing 10000 3 (Seed 17)) (\(v,e,_,st) -> rounds st==3 && abs (v-1)<0.05 && e>=0 && e<0.05)
  , expect "07.rebin" (R.rebin [3,1] 2) ([0,1/3,1])
  , satisfies "07.miser" (R.miser sum [unit,unit] 10000 0.1 (Seed 17)) (\(v,e,_) -> abs (v-1)<0.05 && e>=0 && e<0.05)
  , satisfies "07.ranpt" (fst <$> R.ranpt [(2,3),(-2,-1)] (Seed 17)) (\v -> case v of { [x,y] -> x>=2 && x<=3 && y>=(-2) && y<=(-1); _ -> False })
  , satisfies "07.ran1" (draw 256 R.ran1 (Seed 17)) (\xs -> draw 256 R.ran1 (Seed 17) == Right xs)
  , expect "07.monteCarlo" (R.monteCarlo (const 2) [(0,3)] 256 (Seed 4)) ((6,0))
  ]

draw :: Int -> Generator a -> RandomState -> Result [a]
draw 0 _ _ = Right []
draw n g state = do
  (x,next) <- g state
  (x:) <$> draw (n-1) g next
