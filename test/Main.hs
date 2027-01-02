module Main where

import Check (run)
import qualified Ch01Spec
import qualified Ch02Spec
import qualified Ch03Spec
import qualified Ch04Spec
import qualified Ch05Spec
import qualified Ch06Spec
import qualified Ch07Spec
import qualified Ch08Spec
import qualified Ch09Spec
import qualified Ch10Spec
import qualified Ch11Spec
import qualified Ch12Spec
import qualified Ch13Spec
import qualified Ch14Spec
import qualified Ch15Spec
import qualified Ch16Spec
import qualified Ch17Spec
import qualified Ch18Spec
import qualified Ch19Spec
import qualified Ch20Spec

main :: IO ()
main = run $ concat
  [ Ch01Spec.cases
  , Ch02Spec.cases
  , Ch03Spec.cases
  , Ch04Spec.cases
  , Ch05Spec.cases
  , Ch06Spec.cases
  , Ch07Spec.cases
  , Ch08Spec.cases
  , Ch09Spec.cases
  , Ch10Spec.cases
  , Ch11Spec.cases
  , Ch12Spec.cases
  , Ch13Spec.cases
  , Ch14Spec.cases
  , Ch15Spec.cases
  , Ch16Spec.cases
  , Ch17Spec.cases
  , Ch18Spec.cases
  , Ch19Spec.cases
  , Ch20Spec.cases
  ]
