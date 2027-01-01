#import "/en/template/physics.typ": *

#ans-chapter([Section 4: Taylor Expansion])

#answer([4.1], aim: [Calculating the derivatives one after another, putting in $x = 0$, and finding the coefficients $f^((k))(0) \/ k!$. You may also use the forms of the common expansions.])[
  #strong[(1)] The derivatives of $upright(e)^(-x)$ are $-upright(e)^(-x), upright(e)^(-x), -upright(e)^(-x)$, and at $x = 0$ their values are $-1, 1, -1$. Therefore
  $ upright(e)^(-x) approx 1 - x + x^2 / 2 - x^3 / 6. $
  Replacing $x$ by $-x$ in the expansion of $upright(e)^x$ gives the same result.

  #strong[(2)] In the expansion of $(1 + x)^r$, set $r = 1 \/ 2$. Since $r (r - 1) \/ 2 = (1 \/ 2)(-1 \/ 2) \/ 2 = -1 \/ 8$,
  $ sqrt(1 + x) approx 1 + x / 2 - x^2 / 8. $

  #strong[(3)] Let $f = tan x$. Then $f' = 1 \/ cos^2 x = 1 + tan^2 x = 1 + f^2$. Using this, we can differentiate further: $f'' = 2 f f'$ and $f''' = 2 f'^2 + 2 f f''$. At $x = 0$ we have $f = 0$ and $f' = 1$, so $f''(0) = 0$ and $f'''(0) = 2$. Therefore
  $ tan x approx x + 2 / 3! x^3 = x + x^3 / 3. $

  #strong[(4)] In the expansion of $(1 + x)^r$, set $r = -1$ and replace $x$ by $-x$. The coefficient of $x^k$ is then the coefficient of $x^k$ in the common expansion multiplied by $(-1)^k$. These coefficients are
  $ 1, quad (-1) dot (-1) = 1, quad ((-1)(-2)) / 2 dot (-1)^2 = 1, quad ((-1)(-2)(-3)) / 6 dot (-1)^3 = 1. $
  Therefore
  $ 1 / (1 - x) approx 1 + x + x^2 + x^3. $
]

#answer([4.2], aim: [Following the steps that give the formula for the remainder: integrate by parts, with $F$ chosen so that it is 0 at $s = x$. The third integration by parts gives the next term. Finding a value from an expansion, and estimating the error from the upper bound on the remainder. The estimate becomes better when a vanishing term is taken into account.])[
  #strong[(1)] Set $G = f'''(s)$ and $F' = (x - s)^2 \/ 2$, and choose $F = -(x - s)^3 \/ 6$, which is 0 at $s = x$. Integration by parts gives
  $ integral_a^x (x - s)^2 / 2 f'''(s) dif s = [-(x - s)^3 / 6 f'''(s)]_(s = a)^(s = x) + integral_a^x (x - s)^3 / 6 f''''(s) dif s. $
  The expression in the square brackets is 0 at $s = x$ and $-(x - a)^3 f'''(a) \/ 6$ at $s = a$, so the boundary term is the difference, $f'''(a) (x - a)^3 \/ 3!$. The integral that is left is the remainder $R_3$ for $n = 3$.

  #strong[(2)] From $cos x approx 1 - x^2 \/ 2$ we get $cos 0.2 approx 1 - 0.04 \/ 2 = 0.98$. The third derivative of $cos x$ is $sin x$, which is 0 at $x = 0$, so the Taylor polynomial of degree 3 is also $1 - x^2 \/ 2$. We can therefore use Taylor's theorem with $n = 3$. The fourth derivative is $cos x$, and $|cos x| <= 1$, so with $M = 1$
  $ |R_3| <= 1 / 4! times 0.2^4 = 0.0016 / 24 approx 6.7 times 10^(-5). $
  The true value is $0.9800666 dots$, so the error is $6.66 times 10^(-5)$. This is indeed not larger than the upper bound.
]

#answer([4.3], aim: [Using the expansion of $(1 + x)^r$ to expand a potential energy to second order about the bottom of a valley. Reading the spring constant from the coefficient of the second-order term.])[
  #strong[(1)] We can write $U(x) = -U_0 \(1 + x^2 \/ b^2\)^(-1)$. In $(1 + y)^(-1) approx 1 - y$, set $y = x^2 \/ b^2$:
  $ U(x) approx -U_0 (1 - x^2 / b^2) = -U_0 + U_0 / b^2 x^2. $
  The terms that we left out here start from $y^2 = x^4 \/ b^4$, so they are of fourth order or higher in $x$.

  #strong[(2)] The force is $F = -upright(d) U \/ upright(d) x approx -\(2 U_0 \/ b^2\) x$, so $k = 2 U_0 \/ b^2$. The bottom of the valley is at $x = 0$. In the example “Near a valley of the potential energy,” we found $k = U''(a)$. With $a = 0$, this gives $U''(0) = 2 U_0 \/ b^2$, which agrees with our result.
]

#answer([4.4], aim: [Determining the order that we need from the upper bound on the remainder.])[
  #strong[(1)] The $(n + 1)$th derivative of $upright(e)^x$ is $upright(e)^x$, and for $0 <= s <= x <= 1$ we have $upright(e)^s <= upright(e) < 3$. Taylor's theorem with $M = upright(e)$ gives
  $ |R_n| <= upright(e) / (n + 1)! x^(n + 1) < 3 / (n + 1)! $
  (we used $upright(e) < 3$ and $0 < x^(n + 1) <= 1$).

  #strong[(2)] We look for an $n$ with $3 \/ (n + 1)! <= 10^(-4)$, that is, $(n + 1)! >= 30000$. Since $7! = 5040$ and $8! = 40320$, we get $n + 1 = 8$, so $n = 7$. The value at $x = 1$ is
  $ 1 + 1 + 1 / 2 + 1 / 6 + 1 / 24 + 1 / 120 + 1 / 720 + 1 / 5040 approx 2.71825. $
  The difference from the true value, $upright(e) = 2.71828 dots$, is about $3 times 10^(-5)$.
]
