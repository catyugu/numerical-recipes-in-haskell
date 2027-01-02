module Ch19Spec (cases) where

import qualified Numeric.Ch19 as R
import Check

cases :: [Case]
cases =
  [ expect "19.sor" (R.sor lap rhs3 z3 0 ctl) (u3)
  , expect "19.mglin" (R.mglin rhs3 2) (u3)
  , expect "19.rstrct" (R.rstrct pulse5) (scale 0.5 u3)
  , expect "19.interp" (R.interp u3) (tent)
  , expect "19.addint" (R.addint pulse5 u3) (plus pulse5 tent)
  , expect "19.slvsml" (R.slvsml rhs3) (u3)
  , expect "19.relax" (R.relax z3 rhs3) (u3)
  , expect "19.resid" (R.resid u3 rhs3) (z3)
  , expect "19.copy" (R.copy a) (a)
  , expect "19.fill0" (R.fill0 3) (z3)
  , expect "19.mgfas" (R.mgfas nonlin 2) (u3)
  , expect "19.relax2" (R.relax2 z3 nonlin) (scale (15/16) u3)
  , expect "19.slvsm2" (R.slvsm2 nonlin) (u3)
  , expect "19.lop" (R.lop u3) (nonlin)
  , expect "19.matadd" (R.matadd a eye) ([[3,1],[1,3]])
  , expect "19.matsub" (R.matsub a eye) (ones)
  , expect "19.anorm2" (R.anorm2 u3) (1/3)
  , expect "19.residual" (R.slvsml rhs3 >>= (\u -> R.resid u rhs3)) z3
  , expect "19.upwind" (R.upwind 1 [1,2,3]) ([3,1,2])
  , expect "19.lax" (R.lax 0 [1,2,3]) ([2.5,2,1.5])
  , expect "19.laxWendroff" (R.laxWendroff 1 [1,2,3]) ([3,1,2])
  , expect "19.leapfrog" (R.leapfrog 0.5 [1,2,3] [1,2,3]) ([1.5,1,3.5])
  , expect "19.diffusionExplicit" (R.diffusionExplicit 0.25 [0,1,0]) ([0,0.5,0])
  , expect "19.diffusionImplicit" (R.diffusionImplicit 0.5 [0,1,0]) ([0,0.5,0])
  , expect "19.crankNicolson" (R.crankNicolson 0.5 [0,1,0]) ([0,1/3,0])
  , expect "19.adi" (R.adi 0.5 0.5 u3) (scale (1/9) u3)
  , expect "19.poissonFFT" (R.poissonFFT rhs3) (u3)
  , expect "19.cyclicReduction" (R.cyclicReduction rhs3) (u3)
  , expect "19.jacobiSweep" (R.jacobiSweep z3 rhs3) (u3)
  ]
