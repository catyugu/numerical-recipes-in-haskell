module Ch12Spec (cases) where

import qualified Numeric.Ch12 as R
import Check
import Control.Exception (bracket)
import System.IO
import System.Directory (removeFile, getTemporaryDirectory)
import Foreign (withArray, allocaArray, peekArray, sizeOf)
import Numeric.Types
import Data.Complex (Complex((:+)))

cases :: [Case]
cases =
  [ expect "12.four1" (R.four1 Forward [0,1,0,0]) ([1,0:+(-1),-1,0:+1])
  , expect "12.twofft" (R.twofft [1,2] [2,3]) (([3,-1],[5,-1]))
  , expect "12.realft" (R.realft [1,2,3,4]) ([10,(-2):+2,-2])
  , expect "12.sinft" (R.sinft [1,0,0]) ([sqrt 0.5,1,sqrt 0.5])
  , expect "12.cosft1" (R.cosft1 [1,2,3]) ([4,-1,0])
  , expect "12.cosft2" (R.cosft2 Forward [1,1]) ([2,0])
  , expect "12.fourn" (R.fourn Forward [2,2] [1,2,3,4]) ([10,-2,-4,0])
  , expect "12.rlft3" (R.rlft3 [1,2,4] [1,0,0,0,0,0,0,0]) (replicate 6 1)
  , expect "12.four1" (R.four1 Inverse [1,1,1,1]) [1,0,0,0]
  , expect "12.roundtrip" (R.four1 Forward [1,3,2,4] >>= R.four1 Inverse) [1,3,2,4]
  , expect "12.realftInverse" (R.realftInverse [10,(-2):+2,-2]) [1,2,3,4]
  , expect "12.rlft3Inverse" (R.rlft3Inverse [1,2,4] (replicate 6 1)) [1,0,0,0,0,0,0,0]
  , ("12.fourew", Deferred rewindTest)
  , ("12.fourfs", Deferred externalTest)
  , satisfies "12.dft" (R.dft Forward [1,2,3]) (\v -> length v==3 && close (head v) 6)
  ]

withTapes :: (R.Tapes -> IO Outcome) -> IO Outcome
withTapes test = do
  dir <- getTemporaryDirectory
  let tape = bracket (openBinaryTempFile dir "fft") (\(p,h) -> hClose h >> removeFile p)
  tape $ \(_,i) -> tape $ \(_,j) -> tape $ \(_,k) -> tape $ \(_,l) ->
    test (i,j,k,l)

rewindTest :: IO Outcome
rewindTest = withTapes $ \ts@(i,j,k,l) -> do
  mapM_ (\h -> hPutChar h 'x') [i,j,k,l]
  result <- R.fourew ts
  offsets <- mapM hTell [i,j,k,l]
  pure $ snd $ satisfies "12.fourew" result (\out -> out==(k,l,i,j) && all (==0) offsets)

-- Each tape contains half the signal, stored as native interleaved Doubles.
externalTest :: IO Outcome
externalTest = withTapes $ \ts@(i,j,_,_) -> do
  let bytes = 4 * sizeOf (0::Double)
      write h xs = withArray (xs::V) (\ptr -> hPutBuf h ptr bytes) >> hSeek h AbsoluteSeek 0
      readHalf h = allocaArray 4 $ \ptr -> do
        count <- hGetBuf h ptr bytes
        if count==bytes then peekArray 4 ptr else pure []
  write i [1,0,0,0]
  write j [0,0,0,0]
  result <- R.fourfs Forward [4] 2 ts
  samples <- case result of
    Left err -> pure (Left err)
    Right (x,y,_,_) -> Right <$> ((++) <$> readHalf x <*> readHalf y)
  pure $ snd $ expect "12.fourfs" samples ([1,0,1,0,1,0,1,0]::V)
