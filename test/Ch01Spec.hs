module Ch01Spec (cases) where

import qualified Numeric.Ch01 as R
import Check

cases :: [Case]
cases =
  [ satisfies "01.flmoon" (R.flmoon 0 0) (\(j,f) -> abs (fromIntegral j+f-2415021.08)<0.1)
  , expect "01.julday" (R.julday (2000,1,1)) (2451545)
  , expect "01.badluk" (R.badluk 2020 2020) ([])
  , expect "01.caldat" (R.caldat 2451545) ((2000,1,1))
  , expect "01.julday" (R.julday (1582,10,15)) 2299161
  , expect "01.roundtrip" (R.julday (2000,2,29) >>= R.caldat) (2000,2,29)
  ]
