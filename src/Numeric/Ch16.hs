-- | 第 16 章　常微分方程
module Numeric.Ch16 where

import Numeric.Types

-- | §16.1（节首 p. 710）　经典四阶单步，给起始时刻、状态与步长。
rk4 :: RHS -> Double -> V -> Double -> Result V
rk4 _ _ _ _ = Left Pending

-- | §16.1（节首 p. 710）　固定步数积分，保留初值及每步时间。
rkdumb :: RHS -> Interval -> V -> Int -> Result Path
rkdumb _ _ _ _ = Left Pending

-- | §16.2（节首 p. 714）　分别用嵌入RK或Bulirsch–Stoer接受一步，返回新状态、实际步长与建议步长。
rkqs :: Stepper
rkqs _ _ _ _ _ _ = Left Pending

-- | §16.2（节首 p. 714）　Cash–Karp高阶解及嵌入差。
rkck :: RHS -> Double -> V -> Double -> Result (V, V)
rkck _ _ _ _ = Left Pending

-- | §16.2（节首 p. 714）　注入单步方法，按初始和最小步长控制积分，保存轨迹及未缩步和缩步计数。
odeint :: Stepper -> RHS -> Interval -> V -> OdeConfig -> Result OdeResult
odeint _ _ _ _ _ = Left Pending

-- | §16.3（节首 p. 722）　修正中点法，给总步长与子步数。
mmid :: RHS -> Double -> V -> Double -> Int -> Result V
mmid _ _ _ _ _ = Left Pending

-- | §16.4（节首 p. 724）　分别用嵌入RK或Bulirsch–Stoer接受一步，返回新状态、实际步长与建议步长。
bsstep :: Stepper
bsstep _ _ _ _ _ _ = Left Pending

-- | §16.4（节首 p. 724）　以步长平方为横坐标，分别用多项式、有理式外推至零。
pzextr :: Path -> Result V
pzextr _ = Left Pending

-- | §16.4（节首 p. 724）　以步长平方为横坐标，分别用多项式、有理式外推至零。
rzextr :: Path -> Result V
rzextr _ = Left Pending

-- | §16.5（节首 p. 732）　对位置相关加速度做Störmer积分，输入位置速度及总步长和子步数。
stoerm :: RHS -> Double -> V -> V -> Double -> Int -> Result (V, V)
stoerm _ _ _ _ _ _ = Left Pending

-- | §16.6（节首 p. 734）　分别用Rosenbrock和半隐式外推接受一步。
stiff :: DJac -> Stepper
stiff _ _ _ _ _ _ _ = Left Pending

-- | §16.6（节首 p. 734）　书中三分量刚性示例的时间偏导与状态Jacobian。
jacobn :: Double -> V -> Result (V, M)
jacobn _ _ = Left Pending

-- | §16.6（节首 p. 734）　书中三分量刚性示例右端。
derivs :: Double -> V -> Result V
derivs _ _ = Left Pending

-- | §16.6（节首 p. 734）　冻结Jacobian的半隐式中点，输入总步长和子步数。
simpr :: RHS -> DJac -> Double -> V -> Double -> Int -> Result V
simpr _ _ _ _ _ _ = Left Pending

-- | §16.6（节首 p. 734）　分别用Rosenbrock和半隐式外推接受一步。
stifbs :: DJac -> Stepper
stifbs _ _ _ _ _ _ _ = Left Pending
