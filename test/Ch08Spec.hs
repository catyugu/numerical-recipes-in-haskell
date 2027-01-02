module Ch08Spec (cases) where

import qualified Numeric.Ch08 as R
import Check

cases :: [Case]
cases =
  [ expect "08.piksrt" (R.piksrt "cabba") ("aabbc")
  , expect "08.piksr2" (R.piksr2 [(2::Int,'a'),(1,'b')]) ([(1,'b'),(2,'a')])
  , expect "08.shell" (R.shell "cabba") ("aabbc")
  , expect "08.sort" (R.sort "cabba") ("aabbc")
  , expect "08.sort2" (R.sort2 [(2::Int,'a'),(1,'b')]) ([(1,'b'),(2,'a')])
  , expect "08.hpsort" (R.hpsort "cabba") ("aabbc")
  , expect "08.indexx" (R.indexx "cab") ([1,2,0])
  , expect "08.sort3" (R.sort3 [(2::Int,'a',True),(1,'b',False)]) ([(1,'b',False),(2,'a',True)])
  , expect "08.rank" (R.rank [1,2,0]) ([2,0,1])
  , expect "08.select" (R.select 1 "cabba") ('a')
  , expect "08.selip" (R.selip 1 "cabba") ('a')
  , expect "08.hpsel" (R.hpsel 3 "cabba") ("cbb")
  , expect "08.eclass" (R.eclass 4 [(2,3),(0,2)]) ([0,1,0,0])
  , expect "08.eclazz" (R.eclazz 4 (\i j -> even (i-j))) ([0,1,0,1])
  , reject "08.select" (R.select 3 "abc")
  , expect "08.sort" (R.sort "") ""
  , expect "08.permutation" (R.indexx "cab" >>= R.rank) [2,0,1]
  ]
