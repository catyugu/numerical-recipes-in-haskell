-- | 第 6 章　特殊函数
module Numeric.Ch06 where

import Numeric.Types

-- | §6.1（节首 p. 213）　正实数的对数Gamma。
gammln :: Double -> Result Double
gammln _ = Left Pending

-- | §6.1（节首 p. 213）　精确阶乘。
factrl :: Int -> Result Integer
factrl _ = Left Pending

-- | §6.1（节首 p. 213）　二项式系数。
bico :: Int -> Int -> Result Integer
bico _ _ = Left Pending

-- | §6.1（节首 p. 213）　阶乘的自然对数。
factln :: Int -> Result Double
factln _ = Left Pending

-- | §6.1（节首 p. 213）　完全Beta积分。
beta :: Double -> Double -> Result Double
beta _ _ = Left Pending

-- | §6.2（节首 p. 216）　正则下不完全Gamma，gser限定用级数。
gammp :: Double -> Double -> Result Double
gammp _ _ = Left Pending

-- | §6.2（节首 p. 216）　正则上不完全Gamma，gcf限定用连分式。
gammq :: Double -> Double -> Result Double
gammq _ _ = Left Pending

-- | §6.2（节首 p. 216）　级数求P并返回log Γ(a)。
gser :: Double -> Double -> Result (Double, Double)
gser _ _ = Left Pending

-- | §6.2（节首 p. 216）　连分式求Q并返回log Γ(a)。
gcf :: Double -> Double -> Result (Double, Double)
gcf _ _ = Left Pending

-- | §6.2（节首 p. 216）　误差函数。
erff :: Double -> Result Double
erff _ = Left Pending

-- | §6.2（节首 p. 216）　互补误差函数，后者用快速近似。
erffc :: Double -> Result Double
erffc _ = Left Pending

-- | §6.2（节首 p. 216）　互补误差函数，后者用快速近似。
erfcc :: Double -> Result Double
erfcc _ = Left Pending

-- | §6.3（节首 p. 222）　广义指数积分Eₙ。
expint :: Int -> Double -> Result Double
expint _ _ = Left Pending

-- | §6.3（节首 p. 222）　实指数积分主值。
ei :: Double -> Result Double
ei _ = Left Pending

-- | §6.4（节首 p. 226）　正则不完全Beta。
betai :: Double -> Double -> Double -> Result Double
betai _ _ _ = Left Pending

-- | §6.4（节首 p. 226）　不完全Beta连分式因子，乘xᵃ(1−x)ᵇ再除以aB得到I。
betacf :: Double -> Double -> Double -> Result Double
betacf _ _ _ = Left Pending

-- | §6.5（节首 p. 230）　零阶第一类Bessel。
bessj0 :: Double -> Result Double
bessj0 _ = Left Pending

-- | §6.5（节首 p. 230）　零阶第二类Bessel。
bessy0 :: Double -> Result Double
bessy0 _ = Left Pending

-- | §6.5（节首 p. 230）　一阶第一类Bessel。
bessj1 :: Double -> Result Double
bessj1 _ = Left Pending

-- | §6.5（节首 p. 230）　一阶第二类Bessel。
bessy1 :: Double -> Result Double
bessy1 _ = Left Pending

-- | §6.5（节首 p. 230）　整数阶Y。
bessy :: Int -> Double -> Result Double
bessy _ _ = Left Pending

-- | §6.5（节首 p. 230）　整数阶J。
bessj :: Int -> Double -> Result Double
bessj _ _ = Left Pending

-- | §6.6（节首 p. 236）　零阶修正I。
bessi0 :: Double -> Result Double
bessi0 _ = Left Pending

-- | §6.6（节首 p. 236）　零阶修正K。
bessk0 :: Double -> Result Double
bessk0 _ = Left Pending

-- | §6.6（节首 p. 236）　一阶修正I。
bessi1 :: Double -> Result Double
bessi1 _ = Left Pending

-- | §6.6（节首 p. 236）　一阶修正K。
bessk1 :: Double -> Result Double
bessk1 _ = Left Pending

-- | §6.6（节首 p. 236）　整数阶修正K。
bessk :: Int -> Double -> Result Double
bessk _ _ = Left Pending

-- | §6.6（节首 p. 236）　整数阶修正I。
bessi :: Int -> Double -> Result Double
bessi _ _ = Left Pending

-- | §6.7（节首 p. 240）　实阶ν及自变量，返回J、Y和各自导数。
bessjy :: Double -> Double -> Result Quad
bessjy _ _ = Left Pending

-- | §6.7（节首 p. 240）　小阶数辅助函数Γ₁、Γ₂、Γ₂−μΓ₁、Γ₂+μΓ₁。
beschb :: Double -> Result Quad
beschb _ = Left Pending

-- | §6.7（节首 p. 240）　实阶I、K及导数。
bessik :: Double -> Double -> Result Quad
bessik _ _ = Left Pending

-- | §6.7（节首 p. 240）　Ai、Bi及对应导数。
airy :: Double -> Result Quad
airy _ = Left Pending

-- | §6.7（节首 p. 240）　球Bessel的j、y及对应导数。
sphbes :: Int -> Double -> Result Quad
sphbes _ _ = Left Pending

-- | §6.8（节首 p. 252）　含Condon–Shortley相位的陪伴Legendre。
plgndr :: Int -> Int -> Double -> Result Double
plgndr _ _ _ = Left Pending

-- | §6.9（节首 p. 255）　Fresnel积分S和C，相位πt²/2。
frenel :: Double -> Result (Double, Double)
frenel _ = Left Pending

-- | §6.9（节首 p. 255）　余弦与正弦积分。
cisi :: Double -> Result (Double, Double)
cisi _ = Left Pending

-- | §6.10（节首 p. 259）　Dawson积分。
dawson :: Double -> Result Double
dawson _ = Left Pending

-- | §6.11（节首 p. 261）　Carlson对称第一类。
rf :: Double -> Double -> Double -> Result Double
rf _ _ _ = Left Pending

-- | §6.11（节首 p. 261）　Carlson退化第三类。
rd :: Double -> Double -> Double -> Result Double
rd _ _ _ = Left Pending

-- | §6.11（节首 p. 261）　Carlson对称第三类。
rj :: Double -> Double -> Double -> Double -> Result Double
rj _ _ _ _ = Left Pending

-- | §6.11（节首 p. 261）　Carlson退化第一类。
rc :: Double -> Double -> Result Double
rc _ _ = Left Pending

-- | §6.11（节首 p. 261）　非完全椭圆积分第一、第二类，输入幅角与模数。
ellf :: Double -> Double -> Result Double
ellf _ _ = Left Pending

-- | §6.11（节首 p. 261）　非完全椭圆积分第一、第二类，输入幅角与模数。
elle :: Double -> Double -> Result Double
elle _ _ = Left Pending

-- | §6.11（节首 p. 261）　第三类椭圆积分，幅角、特征数、模数。
ellpi :: Double -> Double -> Double -> Result Double
ellpi _ _ _ = Left Pending

-- | §6.11（节首 p. 261）　Jacobi椭圆函数，输入u和互补参数1−m。
sncndn :: Double -> Double -> Result (Double, Double, Double)
sncndn _ _ = Left Pending

-- | §6.12（节首 p. 271）　解析延拓超几何函数₂F₁，参数a、b、c、z。
hypgeo :: Z -> Z -> Z -> Z -> Result Z
hypgeo _ _ _ _ = Left Pending

-- | §6.12（节首 p. 271）　级数求₂F₁及其导数。
hypser :: Z -> Z -> Z -> Z -> Result (Z, Z)
hypser _ _ _ _ = Left Pending

-- | §6.12（节首 p. 271）　由a、b、c、z和函数导数对求一二阶导。
hypdrv :: Z -> Z -> Z -> Z -> (Z, Z) -> Result (Z, Z)
hypdrv _ _ _ _ _ = Left Pending
