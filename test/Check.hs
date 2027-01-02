{-# LANGUAGE FlexibleInstances #-}
module Check where

import Control.Exception (SomeException, displayException, evaluate, try)
import Control.Monad (unless, when)
import Data.Complex (Complex((:+)))
import Data.List (intercalate, isPrefixOf, nub, partition, transpose)
import Data.Ratio (Ratio)
import Data.Word (Word8, Word16, Word32)
import Numeric.Types
import System.Environment (getArgs)
import System.Exit (die, exitFailure)

data Outcome = Deferred (IO Outcome) | Todo | Pass | Fail String
type Case = (String, Outcome)

class Eq a => Close a where
  close :: a -> a -> Bool
  close = (==)

instance Close Double where
  close x y = not (isInfinite x || isNaN x) && abs (x-y) <= 1e-7 + 1e-6 * abs y

instance Close Int
instance Close Integer
instance Close Char
instance Close Bool
instance Close Word8
instance Close Word16
instance Close Word32
instance Close (Ratio Integer)
instance Close Z where
  close (x:+y) (u:+v) = close x u && close y v
instance Close a => Close [a] where
  close xs ys = length xs == length ys && and (zipWith close xs ys)
instance (Close a, Close b) => Close (a,b) where
  close (x,y) (u,v) = close x u && close y v
instance (Close a, Close b, Close c) => Close (a,b,c) where
  close (x,y,z) (u,v,w) = close (x,y) (u,v) && close z w
instance (Close a, Close b, Close c, Close d) => Close (a,b,c,d) where
  close (x,y,z,t) (u,v,w,r) = close (x,y) (u,v) && close (z,t) (w,r)

expect :: (Show a, Close a) => String -> Result a -> a -> Case
expect name actual expected =
  check name actual ("expected " ++ show expected) (flip close expected)

satisfies :: Show a => String -> Result a -> (a -> Bool) -> Case
satisfies name actual = check name actual "property failed"

check :: Show a => String -> Result a -> String -> (a -> Bool) -> Case
check name actual msg ok = (name, case actual of
  Left Pending -> Todo
  Left err -> Fail (show err)
  Right x | ok x -> Pass
          | otherwise -> Fail (msg ++ ", got " ++ show x))

reject :: Show a => String -> Result a -> Case
reject name actual = (name, case actual of
  Left Pending -> Todo
  Left _ -> Pass
  Right x -> Fail ("expected error, got " ++ show x))

run :: [Case] -> IO ()
run cases = do
  args <- getArgs
  let (flags, filters) = partition ("--" `isPrefixOf`) args
      matches key name = key == name || key == take 2 name || key == drop 3 name
      selected = if null filters then cases else filter (\(n,_) -> any (`matches` n) filters) cases
  unless (all (`elem` ["--strict","--list"]) flags) (die "Unknown option")
  mapM_ (\k -> unless (any (matches k . fst) cases) (die ("Unknown exercise: " ++ k))) filters
  results <- mapM inspect selected
  let pending = [n | (n,Todo) <- results]
      passed = length [() | (_,Pass) <- results]
      failed = length [() | (_,Fail _) <- results]
  when ("--list" `elem` flags || not (null filters)) $
    putStrLn ("Pending: " ++ intercalate ", " (nub pending))
  putStrLn (show passed ++ " passed, " ++ show failed ++ " failed, "
            ++ show (length pending) ++ " pending (checks)")
  when (failed > 0 || ("--strict" `elem` flags && not (null pending))) exitFailure
  where
    inspect (n,o) = do
      result <- try (case o of { Deferred action -> action >>= evaluate; _ -> evaluate o }) :: IO (Either SomeException Outcome)
      let status = either (Fail . displayException) id result
      case status of
        Fail msg -> putStrLn ("FAIL " ++ n ++ " " ++ msg)
        _ -> pure ()
      pure (n,status)

ctl :: Control
ctl = Control 1e-10 1e-9 100000
unit, sym :: Interval
unit = (0,1)
sym = (-1,1)
sq, root, bowl :: F
sq x = x*x
root x = sq x - 2
bowl x = sq (x-2)
axis :: V
axis = [0,1]
par, line, square, wave :: Points
par = [(0,0),(1,1),(2,4)]
line = [(0,1),(1,3),(2,5)]
square = [(0,0),(1,0),(1,1),(0,1)]
wave = [(x,sin (pi*x/2)) | x <- [0..7]]
eye, a, aTri, grid, zeros, ones, twos, triangle :: M
eye = [[1,0],[0,1]]
a = [[2,1],[1,2]]
aTri = [[2,1],[0,2]]
grid = [[0,2],[1,3]]
zeros = replicate 2 [0,0]
ones = replicate 2 [1,1]
twos = replicate 2 [2,2]
triangle = [[0,0],[1,0],[0,1]]
band :: Band
band = (1,1,[[0,2,1],[1,2,0]])
sp, off :: Sparse
sp = (2,2,[(0,0,2),(1,1,3)])
off = (2,2,[(0,1,2)])
ident :: Operator
ident _ = id
mul :: M -> M -> M
mul m n = [[sum (zipWith (*) r c) | c <- transpose n] | r <- m]
orth :: M -> Bool
orth q = close (mul (transpose q) q) eye
validQR :: M -> QR -> Bool
validQR m (q,r) = orth q && close (mul q r) m && close (r!!1!!0) 0
eigen :: M -> (V,M) -> Bool
eigen m (s,q) = close s [1,3] && orth q && close (mul m q) (map (zipWith (*) s) q)
midRule :: Rule
midRule f (l,h) n = sum [f (l+(i+0.5)*dx)*dx | i <- [0..k-1]]
  where k = 3**fromIntegral (n-1)
        dx = (h-l)/k
uniform :: V -> Bool
uniform xs = length xs==256 && all (\x -> x>=0 && x<1) xs
             && abs (sum xs/256-0.5)<0.1 && length (nub xs)>200
natural :: Double -> Bool
natural x = x>=0 && x==fromInteger (round x)
sample :: Double -> Double -> (Double -> Bool) -> V -> Bool
sample mu var valid xs = length xs==4096 && all valid xs &&
  abs (avg-mu)<0.15 && abs (sum (map (sq . subtract avg) xs)/4096-var)<0.2*var
  where avg = sum xs/4096
shift :: System
shift xs = zipWith (-) xs [1,2]
norm2 :: Objective
norm2 = sum . map sq
tour :: [Int] -> Double
tour ids = sum (zipWith distance pts (tail pts ++ take 1 pts))
  where pts = map (square !!) ids
        distance (x,y) (u,v) = sqrt (sq (x-u)+sq (y-v))
haar :: V
haar = replicate 2 (sqrt 0.5)
observed :: [Quad]
observed = [(x,y,1,1) | (x,y) <- line]
linear :: Model
linear x [b,m] = (b+m*x,[1,x])
linear _ _ = error "fixture expects two parameters"
growth, constant :: RHS
growth _ = id
constant _ = map (const 2)
jac0 :: DJac
jac0 _ _ = ([0],[[0]])
stepOK :: Step -> Bool
stepOK (v,h,next) = h>0 && h<=0.5 && next>0 && close v [1+2*h]
plainMoments :: Moments
plainMoments l h n = [(h^k-l^k)/fromIntegral k | k <- [1..n]]
scale :: Double -> M -> M
scale = map . map . (*)
plus :: M -> M -> M
plus = zipWith (zipWith (+))
z3, u3, rhs3, nonlin, pulse5, tent :: M
z3 = replicate 3 [0,0,0]
u3 = [[0,0,0],[0,1,0],[0,0,0]]
rhs3 = scale (-16) u3
nonlin = scale (-15) u3
pulse5 = replicate 2 row ++ [[0,0,1,0,0]] ++ replicate 2 row
  where row = replicate 5 0
tent = [[x*y | y <- t] | x <- t] where t = [0,0.5,1,0.5,0]
lap :: Stencil
lap = (scale (-16) u3,g,g,g,g) where g = scale 4 u3
codes :: Codes
codes = [[False],[True,False],[True,True]]
prefixFree :: Codes -> Bool
prefixFree cs = all (\x -> length (filter (x `isPrefixOf`) cs)==1) cs
