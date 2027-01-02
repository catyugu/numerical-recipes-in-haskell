module Ch02Spec (cases) where

import qualified Numeric.Ch02 as R
import Check
import Numeric.Types
import Data.List (transpose)

cases :: [Case]
cases =
  [ expect "02.gaussj" (R.gaussj [[0,2],[1,0]] [[4],[3]]) (([[0,1],[0.5,0]],[[3],[2]]))
  , expect "02.ludcmp" (R.ludcmp [[0,1],[2,3]]) (([1,0],eye,[[2,3],[0,1]]))
  , expect "02.lubksb" (R.lubksb ([1,0],eye,[[2,3],[0,1]]) [1,7]) ([2,1])
  , expect "02.tridag" (R.tridag [-1] [2,2] [-1] [1,1]) ([1,1])
  , expect "02.banmul" (R.banmul band [1,2]) ([4,5])
  , expect "02.bandec" (R.bandec band) (([0,1],[[1,0],[0.5,1]],[[2,1],[0,1.5]]))
  , expect "02.banbks" (R.banbks ([0,1],eye,[[2,1],[0,2]]) [4,4]) ([1,2])
  , expect "02.mprove" (R.mprove eye ([0,1],eye,eye) [2,3] [1,2]) ([2,3])
  , expect "02.svbksb" (R.svbksb (eye,[2,0],eye) [4,5]) ([2,0])
  , satisfies "02.svdcmp" (R.svdcmp [[3,0],[0,2]]) (\(u,s,v) -> close s [3,2] && close (mul (map (zipWith (*) s) u) (transpose v)) [[3,0],[0,2]])
  , expect "02.pythag" (R.pythag 3e200 4e200) (5e200)
  , expect "02.cyclic" (R.cyclic [0,0] [2,2,2] [0,0] 1 1 [3,2,3]) ([1,1,1])
  , expect "02.sprsin" (R.sprsin 0.5 [[2,0.1],[0,3]]) (sp)
  , expect "02.sprsax" (R.sprsax sp [2,3]) ([4,9])
  , expect "02.sprstx" (R.sprstx off [2,3]) ([0,4])
  , expect "02.sprstp" (R.sprstp off) ((2,2,[(1,0,2)]))
  , expect "02.sprspm" (R.sprspm sp sp [(1,1)]) ((2,2,[(1,1,9)]))
  , expect "02.sprstm" (R.sprstm sp sp 5) ((2,2,[(1,1,9)]))
  , satisfies "02.linbcg" (R.linbcg ident ident [1,2] [0,0] Residual2 ctl) (\(x,k,e) -> close x [1,2] && k==1 && abs e<1e-9)
  , expect "02.snrm" (R.snrm False [3,4]) (5)
  , expect "02.atimes" (R.atimes off True [1,2]) ([0,2])
  , expect "02.asolve" (R.asolve sp False [4,9]) ([2,3])
  , expect "02.vander" (R.vander [1,2] [3,5]) ([1,2])
  , expect "02.toeplz" (R.toeplz [1,3,2] [5,8]) ([1,2])
  , expect "02.choldc" (R.choldc [[4,2],[2,5]]) ([[2,0],[1,2]])
  , expect "02.cholsl" (R.cholsl [[2,0],[1,2]] [6,7]) ([1,1])
  , satisfies "02.qrdcmp" (R.qrdcmp a) (validQR a)
  , expect "02.qrsolv" (R.qrsolv (eye,aTri) [4,4]) ([1,2])
  , expect "02.rsolv" (R.rsolv aTri [4,4]) ([1,2])
  , satisfies "02.qrupdt" (R.qrupdt (eye,eye) [1,0] [0,2]) (validQR [[1,2],[0,1]])
  , expect "02.rotate" (R.rotate eye 0 0 1) ([[0,1],[-1,0]])
  , reject "02.choldc" (R.choldc [[1,2],[2,1]])
  , reject "02.gaussj" (R.gaussj ones eye)
  , expect "02.pythag" (R.pythag 0 0) 0
  , expect "02.solve" (R.ludcmp a >>= (\lu -> R.lubksb lu [4,5])) [1,2]
  , expect "02.ludcmp" (R.ludcmp eye) ([0,1],eye,eye)
  , reject "02.ludcmp" (R.ludcmp ones)
  , expect "02.ludcmp" (R.ludcmp [[4,2],[2,3]]) ([0,1],[[1,0],[0.5,1]],[[4,2],[0,2]])
  , satisfies "02.ludcmp" (R.ludcmp [[0,2],[1,3]]) (\(perm,l,r) -> perm==[1,0] && close (mul l r) [[1,3],[0,2]])
  , expect "02.scale" (R.ludcmp (scale 1e100 a) >>= (\lu -> R.lubksb lu [4e100,5e100])) [1,2]
  , expect "02.gaussian" (R.gaussian [[0,1],[2,3]] [1,7]) ([2,1])
  , expect "02.conjugateGradient" (R.conjugateGradient id [2,3] [0,0] ctl) ([2,3])
  , expect "02.strassen" (R.strassen a a) ([[5,4],[4,5]])
  ]
