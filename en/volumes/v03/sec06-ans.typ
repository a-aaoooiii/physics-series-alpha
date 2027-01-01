#import "/en/template/physics.typ": *

#ans-chapter([Section 6: Second-Order Linear Differential Equations])

#answer([6.1], aim: [Writing and solving the characteristic equation, and writing the general solution according to the type of its solutions (two different real solutions, or a repeated solution). Splitting the equation into two first-order equations to show that every solution has this form.])[
  #strong[(1)] The characteristic equation is $lambda^2 - 5 lambda + 6 = (lambda - 2)(lambda - 3) = 0$, so $lambda = 2, 3$. The general solution is
  $ x = C_1 upright(e)^(2 t) + C_2 upright(e)^(3 t). $

  #strong[(2)] The characteristic equation is $lambda^2 - 4 = 0$, so $lambda = plus.minus 2$. The general solution is
  $ x = C_1 upright(e)^(2 t) + C_2 upright(e)^(-2 t). $
  Since $upright(e)^(2 t) = cosh 2 t + sinh 2 t$ and $upright(e)^(-2 t) = cosh 2 t - sinh 2 t$, we can also write it as
  $ x = (C_1 + C_2) cosh 2 t + (C_1 - C_2) sinh 2 t = A cosh 2 t + B sinh 2 t $
  ($A$ and $B$ are constants).

  #strong[(3)] The characteristic equation is $lambda^2 + 4 lambda + 4 = (lambda + 2)^2 = 0$, and it has the repeated solution $lambda = -2$. Let $x$ be any solution, and set $y = x' + 2 x$. Then
  $ y' + 2 y = x'' + 2 x' + 2 x' + 4 x = x'' + 4 x' + 4 x = 0, $
  so $y$ must have the form $y = C upright(e)^(-2 t)$. This means that $x' + 2 x = C upright(e)^(-2 t)$. Multiplying by the integrating factor $upright(e)^(2 t)$, we get $(upright(e)^(2 t) x)' = C$. We integrate and get $upright(e)^(2 t) x = C t + D$. So every solution has the form
  $ x = (C t + D) upright(e)^(-2 t). $
  This is the general solution. It has the same form as $(C_1 + C_2 t) upright(e)^(-2 t)$ in Step 2.
]

#answer([6.2], aim: [Finding the two constants in the general solution from the initial conditions. Finding the largest value from the time at which the derivative is 0.])[
  The characteristic equation $lambda^2 + 5 lambda + 4 = (lambda + 1)(lambda + 4) = 0$ gives $lambda = -1, -4$, so $x = C_1 upright(e)^(-t) + C_2 upright(e)^(-4 t)$. The initial conditions give
  $ C_1 + C_2 = 0, quad -C_1 - 4 C_2 = 3, $
  so $C_2 = -1$ and $C_1 = 1$, and
  $ x(t) = upright(e)^(-t) - upright(e)^(-4 t). $
  The derivative $x' = -upright(e)^(-t) + 4 upright(e)^(-4 t) = 0$ when $upright(e)^(3 t) = 4$, that is, when $t = (ln 4) \/ 3 approx 0.46$. At this time $upright(e)^(-t) = 4^(-1 \/ 3)$, so
  $ x = 4^(-1 \/ 3) - 4^(-4 \/ 3) = 4^(-1 \/ 3) (1 - 1 / 4) approx 0.63 times 0.75 approx 0.47. $
  The value of $x$ increases from 0, reaches this largest value, and then approaches 0.
]

#answer([6.3], aim: [Checking the principle of superposition by putting a function into the equation. Checking that, when the right-hand side of an equation is not 0, a constant multiple of a solution is not a solution.])[
  #strong[(1)] Since $x''_1 = 4 upright(e)^(2 t) = 4 x_1$ and $x''_2 = 4 upright(e)^(-2 t) = 4 x_2$, both functions satisfy $x'' - 4 x = 0$. For $x = 3 x_1 - x_2 = 3 upright(e)^(2 t) - upright(e)^(-2 t)$, we have
  $ x'' - 4 x = (12 upright(e)^(2 t) - 4 upright(e)^(-2 t)) - 4 (3 upright(e)^(2 t) - upright(e)^(-2 t)) = 0, $
  so it is a solution.

  #strong[(2)] For the constant function $x = -2$, we have $x' = x'' = 0$. The left-hand side is $-2 times (-2) = 4$, so $x = -2$ is a solution. For $x = -4$, we get $x'' + x' - 2 x = 8$. This is not 4, so $x = -4$ is not a solution. The 4 on the right-hand side does not depend on $x$. So if we multiply $x$ by 2, only the left-hand side is doubled, and the two sides are no longer equal. The principle of superposition holds only for equations whose right-hand side is 0 (homogeneous equations).
]

#answer([6.4], aim: [Putting numbers into the growing solution $theta_0 cosh kappa t$, and using the exponential function to find the time.])[
  From the length of the rod, $kappa = sqrt(g \/ ell) = sqrt(10) approx 3.16$~1/s. The tilt angle $theta(t) = theta_0 cosh kappa t$ reaches $0.10$ when $cosh kappa t = 100$. Here $kappa t$ is large, so we can use $cosh kappa t approx upright(e)^(kappa t) \/ 2$. This gives $upright(e)^(kappa t) approx 200$, so
  $ t approx (ln 200) / kappa approx 5.30 / 3.16 approx 1.7 "s". $
  Even when the tilt angle at the start is only 0.001 rad, it becomes 100 times as large, 0.1 rad, in less than 2 seconds.
]
