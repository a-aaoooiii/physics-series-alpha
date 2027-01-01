#import "/en/template/physics.typ": *

#ans-chapter([Section 4: First-Order Linear Differential Equations])

#answer([4.1], aim: [Rewriting an equation in the form $y' + p y = q$ and reading off $p$ and $q$. Finding the integrating factor $upright(e)^(integral p dif t)$, turning the left-hand side into the derivative of a product, and integrating. Determining the constant from the initial condition.])[
  #strong[(1)] Here $p = 2$ and $q = 4$, and the integrating factor is $upright(e)^(2 t)$. Integrating $(upright(e)^(2 t) y)' = 4 upright(e)^(2 t)$ gives $upright(e)^(2 t) y = 2 upright(e)^(2 t) + C$, that is, $y = 2 + C upright(e)^(-2 t)$. From $y(0) = 2 + C = 0$ we have $C = -2$, so
  $ y = 2 (1 - upright(e)^(-2 t)). $

  #strong[(2)] Here $p = 1$ and $q = t$, so the integrating factor is $upright(e)^t$, and $(upright(e)^t y)' = t upright(e)^t$. We integrate the right-hand side by parts:
  $ integral t upright(e)^t dif t = t upright(e)^t - integral upright(e)^t dif t = (t - 1) upright(e)^t + C. $
  So $y = t - 1 + C upright(e)^(-t)$. From $y(0) = -1 + C = 0$ we have $C = 1$, and
  $ y = t - 1 + upright(e)^(-t). $

  #strong[(3)] Dividing both sides by $t$ gives $y' + y \/ t = t$, so $p = 1 \/ t$ and $q = t$. An antiderivative of $p = 1 \/ t$ is $ln t$ (since $t > 0$), so the integrating factor is $upright(e)^(ln t) = t$. Integrating $(t y)' = t dot t = t^2$ gives $t y = t^3 \/ 3 + C$. From $y(1) = 1$ we have $1 = 1 \/ 3 + C$, so $C = 2 \/ 3$, and
  $ y = t^2 / 3 + 2 / (3 t). $
]

#answer([4.2], aim: [Checking that, for a linear equation, the difference between two solutions is a solution of the equation with the right-hand side set to 0. Using this to build the general solution.])[
  #strong[(1)] For $y_1 = upright(e)^t \/ 4$,
  $ y'_1 + 3 y_1 = (upright(e)^t) / 4 + (3 upright(e)^t) / 4 = upright(e)^t. $
  The function $y_2$ is $y_1$ plus $5 upright(e)^(-3 t)$. Since $(5 upright(e)^(-3 t))' + 3 dot 5 upright(e)^(-3 t) = -15 upright(e)^(-3 t) + 15 upright(e)^(-3 t) = 0$, we have $y'_2 + 3 y_2 = upright(e)^t + 0 = upright(e)^t$. Both are solutions.

  #strong[(2)] The difference is $y_2 - y_1 = 5 upright(e)^(-3 t)$, and the calculation in (1) shows that it satisfies $y' + 3 y = 0$. The only solutions of $y' + 3 y = 0$ are $C upright(e)^(-3 t)$, so the general solution is
  $ y = upright(e)^t / 4 + C upright(e)^(-3 t). $
]

#answer([4.3], aim: [Putting numbers into the formula from the example. Seeing that, after some time, the velocity follows the velocity at which the two forces balance (the balance velocity), with a delay of $tau$.])[
  #strong[(1)] Since $a tau = 0.50$~m/s²,
  $ v(30) = 0.50 times (30 - 10 + 10 upright(e)^(-3)) approx 0.50 times 20.50 approx 10.2 "m/s". $

  #strong[(2)] There is a velocity at which the pushing force and the drag force balance. We call it the balance velocity. At $t = 30$~s the balance velocity is $a tau t = 0.50 times 30 = 15$~m/s, so the difference is $15 - 10.2 approx 4.8$~m/s. At $t = 30$~s, $upright(e)^(-3) approx 0.05$ is small, so $v approx a tau (t - tau) = a tau (30 - 10)$. This is the value of the balance velocity $a tau t$ at $t = 20$~s. The velocity follows the balance velocity with a delay of $tau = 10$~s (the horizontal arrow in Figure 4.1). This delay alone would give a difference of $a tau times tau = 5.0$~m/s. At $t = 30$~s, the $upright(e)^(-3)$ term still remains ($a tau^2 upright(e)^(-3) approx 0.25$~m/s), so the difference is a little smaller than 5.0 m/s.
]

#answer([4.4], aim: [Finding numerical values of the amplitude $a_0 tau \/ sqrt(1 + omega^2 tau^2)$ and the lag angle $arctan omega tau$ for a periodic pushing force.])[
  When $omega tau = 1$, the amplitude is $a_0 tau \/ sqrt(2) approx 0.71 a_0 tau$, and the lag angle is $arctan 1 = 45 degree$.

  For a slow push, the amplitude is $a_0 tau$. When $omega tau = 10$, the amplitude is $a_0 tau \/ sqrt(101) approx 0.10 a_0 tau$, which is about 0.1 times the amplitude for a slow push. When we push fast, the object cannot keep up with the changes in the force.
]
