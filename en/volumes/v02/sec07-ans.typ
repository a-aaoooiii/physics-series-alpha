#import "/en/template/physics.typ": *

#ans-chapter([Section 7: Euler's Formula])

#answer([7.1], aim: [Going back and forth between the forms $r upright(e)^(ii theta)$ and $x + ii y$ with Euler's formula. Calculating a power by raising the absolute value to that power and multiplying the argument. Deriving the formula by a calculation that puts an imaginary number into a series and separates the real part from the imaginary part.])[
  #strong[(1)] From Euler's formula,
  $ upright(e)^(ii pi \/ 3) = cos pi / 3 + ii sin pi / 3 = 1 / 2 + sqrt(3) / 2 ii, quad upright(e)^(-ii pi \/ 2) = cos (- pi / 2) + ii sin (- pi / 2) = -ii. $
  Since $cos (3 pi \/ 4) = -sqrt(2) \/ 2$ and $sin (3 pi \/ 4) = sqrt(2) \/ 2$,
  $ 2 upright(e)^(3 ii pi \/ 4) = 2 (- sqrt(2) / 2 + sqrt(2) / 2 ii) = - sqrt(2) + sqrt(2) ii. $

  #strong[(2)] We have $|1 + ii| = sqrt(2)$, and the argument is $pi \/ 4$, so $1 + ii = sqrt(2) upright(e)^(ii pi \/ 4)$. Next, $|-sqrt(3) + ii| = sqrt(3 + 1) = 2$. The principal value with $cos theta = -sqrt(3) \/ 2$ and $sin theta = 1 \/ 2$ is $theta = 5 pi \/ 6$, so $-sqrt(3) + ii = 2 upright(e)^(5 ii pi \/ 6)$.

  For $(1 + ii)^10$, raise the absolute value to the 10th power and multiply the argument by 10:
  $ (1 + ii)^10 = (sqrt(2))^10 upright(e)^(10 ii pi \/ 4) = 32 upright(e)^(5 ii pi \/ 2) = 32 upright(e)^(ii pi \/ 2) = 32 ii $
  (here $5 pi \/ 2 = 2 pi + pi \/ 2$, and $upright(e)^(2 pi ii) = 1$).

  #strong[(3)] For $k = 0, 1, 2, 3, 4, 5$, the powers $(-ii theta)^k$ are $1$, $-ii theta$, $-theta^2$, $ii theta^3$, $theta^4$, and $-ii theta^5$, so
  $ sum_(k=0)^5 (-ii theta)^k / k! = (1 - theta^2 / 2! + theta^4 / 4!) - ii (theta - theta^3 / 3! + theta^5 / 5!). $
  The real part is the series for $cos theta$ up to order 5. The imaginary part is the series for $sin theta$ up to order 5, multiplied by $-1$. As in Step 1, the partial sums have this form wherever we stop. So the sum of the series is $cos theta - ii sin theta$, that is, $upright(e)^(-ii theta) = cos theta - ii sin theta$. This agrees with Euler's formula with $theta$ replaced by $-theta$ (where $cos (-theta) = cos theta$ and $sin (-theta) = -sin theta$).
]

#answer([7.2], aim: [Writing trigonometric functions in terms of exponential functions, calculating with the law of exponents, and then going back to trigonometric functions. Deriving a formula by comparing the real parts or the imaginary parts.])[
  #strong[(1)] Square both sides. Since $upright(e)^(ii theta) upright(e)^(-ii theta) = upright(e)^0 = 1$,
  $ cos^2 theta = (upright(e)^(2 ii theta) + 2 + upright(e)^(-2 ii theta)) / 4 = (2 cos 2 theta + 2) / 4 = (1 + cos 2 theta) / 2 $
  (we used $upright(e)^(2 ii theta) + upright(e)^(-2 ii theta) = 2 cos 2 theta$).

  #strong[(2)] As in the example, let $c = cos theta$ and $s = sin theta$. Then
  $ cos 3 theta + ii sin 3 theta = (c + ii s)^3 = (c^3 - 3 c s^2) + ii (3 c^2 s - s^3). $
  Comparing the imaginary parts and using $c^2 = 1 - s^2$, we get
  $ sin 3 theta = 3 c^2 s - s^3 = 3 (1 - s^2) s - s^3 = 3 sin theta - 4 sin^3 theta. $
]

#answer([7.3], aim: [Reading the motion of a point from the absolute value and the argument of a complex exponential function. Using the fact that differentiating $upright(e)^(lambda t)$ means multiplying it by $lambda$, to derive an equation that the real part satisfies.])[
  #strong[(1)] Since $z(t) = upright(e)^(-0.5 t) upright(e)^(2 ii t)$, we have $|z(t)| = upright(e)^(-0.5 t)$, and the argument is $2 t$. The point turns counterclockwise through an angle of 2 rad every second, while its distance from the origin gets smaller and smaller. Its path is a spiral that approaches the origin. In each full turn ($2 t = 2 pi$, that is, $pi$ seconds), the distance is multiplied by $upright(e)^(-0.5 pi) approx 0.21$.

  #strong[(2)] Let $lambda = -0.5 + 2 ii$. Then $z' = lambda z$ and $z'' = lambda^2 z$. Since
  $ lambda^2 = 0.25 + 2 times (-0.5)(2 ii) + (2 ii)^2 = 0.25 - 2 ii - 4 = -3.75 - 2 ii, $
  we get
  $ lambda^2 + lambda + 4.25 = (-3.75 - 2 ii) + (-0.5 + 2 ii) + 4.25 = 0. $
  Therefore $z'' + z' + 4.25 z = (lambda^2 + lambda + 4.25) z = 0$. To differentiate a function with complex values, we differentiate the real part and the imaginary part separately. So the real part $x$ of $z$ satisfies $(op("Re") z)' = op("Re") z'$. Now take the real part of the left-hand side. The coefficients 1, 1, and 4.25 are real numbers, so
  $ x'' + x' + 4.25 x = op("Re") (z'' + z' + 4.25 z) = 0. $
]

#answer([7.4], aim: [Working with hyperbolic functions from their definitions in terms of exponential functions, and comparing them with trigonometric functions. Finding an integral with the inverse function $op("arsinh")$. Getting a relation between hyperbolic functions from $cos$ and $sin$ extended to complex numbers.])[
  #strong[(1)] Since $(sinh x)' = cosh x$ and $(cosh x)' = sinh x$, the quotient rule gives
  $ (tanh x)' = (cosh x dot cosh x - sinh x dot sinh x) / (cosh^2 x) = 1 / (cosh^2 x) $
  (the numerator is $cosh^2 x - sinh^2 x = 1$). If we divide the numerator and the denominator of $tanh x$ by $upright(e)^x$, we get
  $ tanh x = (1 - upright(e)^(-2 x)) / (1 + upright(e)^(-2 x)). $
  As $x -> infinity$, $upright(e)^(-2 x) -> 0$, so $tanh x$ approaches 1.

  #strong[(2)] The derivative of $op("arsinh") x$ is $1 \/ sqrt(1 + x^2)$, so
  $ integral_0^(3 \/ 4) (dif x) / sqrt(1 + x^2) = op("arsinh") 3 / 4 = ln (3 / 4 + sqrt(1 + 9 / 16)) = ln (3 / 4 + 5 / 4) = ln 2 approx 0.693 $
  (we used $op("arsinh") 0 = ln 1 = 0$).

  #strong[(3)] From the definitions,
  $ cos^2 z = (upright(e)^(2 ii z) + 2 + upright(e)^(-2 ii z)) / 4, quad sin^2 z = (upright(e)^(2 ii z) - 2 + upright(e)^(-2 ii z)) / ((2 ii)^2) = - (upright(e)^(2 ii z) - 2 + upright(e)^(-2 ii z)) / 4. $
  Adding these gives $cos^2 z + sin^2 z = 4 \/ 4 = 1$. Now put in $z = ii x$. Since $cos (ii x) = cosh x$ and $sin (ii x) = ii sinh x$, we get
  $ cosh^2 x + (ii sinh x)^2 = cosh^2 x - sinh^2 x = 1. $
  So $cos^2 + sin^2 = 1$ for the trigonometric functions and $cosh^2 - sinh^2 = 1$ for the hyperbolic functions are the same equation.
]
