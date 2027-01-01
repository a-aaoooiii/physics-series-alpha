#import "/en/template/physics.typ": *

#ans-chapter([Section 5: Series and Convergence])

#answer([5.1], aim: [Recognizing a geometric series, reading off its first term and common ratio, and finding its sum. Finding a sum from the limit of the partial sums. Using a comparison with an integral to find that a series diverges even though its terms approach 0.])[
  #strong[(1)] This is a geometric series with common ratio $1 \/ 3$, so the sum is $1 \/ (1 - 1 \/ 3) = 3 \/ 2$.

  #strong[(2)] This is a geometric series with first term $-1 \/ 2$ and common ratio $-1 \/ 2$. Rewritten so that it starts from $k = 0$, it is $(-1 \/ 2) sum_(k=0)^infinity (-1 \/ 2)^k$, so the sum is
  $ (-1 / 2) dot 1 / (1 - (-1 \/ 2)) = (-1 / 2) dot 2 / 3 = - 1 / 3. $

  #strong[(3)] The first term is $9 \/ 10$ and the common ratio is $1 \/ 10$, so the partial sum is
  $ S_n = (9 \/ 10)(1 - (1 \/ 10)^(n + 1)) \/ (1 - 1 \/ 10) = 1 - 1 \/ 10^(n + 1). $
  As $n -> infinity$, this approaches 1. The number $0.999 dots$ is not a number that is only very close to 1. It is exactly 1.

  #strong[(4)] For $k <= x <= k + 1$ we have $1 \/ sqrt(x) <= 1 \/ sqrt(k)$, so $1 \/ sqrt(k) >= integral_k^(k + 1) dif x \/ sqrt(x)$. Adding these inequalities, we find that the partial sum is at least $integral_1^(n + 1) dif x \/ sqrt(x) = 2 sqrt(n + 1) - 2$, which grows without bound.
]

#answer([5.2], aim: [Finding a total over infinitely many events with a geometric series.])[
  #strong[(1)] First, $t_0 = sqrt(2 times 2.0 \/ 9.8) approx 0.639$~s. The time until the ball comes to rest is
  $ T = (1 + beta) / (1 - beta) t_0 = 1.5 / 0.5 times 0.639 approx 1.92 "s". $

  #strong[(2)] The ball first falls a distance $h$. After the $k$th bounce, it rises to the height $beta^(2 k) h$ and falls the same distance. So the distance traveled is
  $ h + 2 (beta^2 h + beta^4 h + dots.c) = h + (2 beta^2 h) / (1 - beta^2) = (1 + beta^2) / (1 - beta^2) h $
  (the sum in parentheses is a geometric series with first term $beta^2 h$ and common ratio $beta^2$). For $beta = 0.5$ and $h = 2.0$~m, this is $(1.25 \/ 0.75) times 2.0 = 10 \/ 3 approx 3.3$~m.
]

#answer([5.3], aim: [Finding the radius of convergence from the limit of the ratio of the coefficients, $|c_k \/ c_(k + 1)|$.])[
  #strong[(1)] Since $|c_k \/ c_(k + 1)| = k \/ (k + 1) -> 1$, we get $R = 1$.

  #strong[(2)] Since $c_k = 1 \/ 2^k$, we have $|c_k \/ c_(k + 1)| = 2^(k + 1) \/ 2^k = 2$, so $R = 2$. This agrees with another way to see it: the series is a geometric series with common ratio $x \/ 2$, so it converges for $|x \/ 2| < 1$.

  #strong[(3)] Since $|c_k \/ c_(k + 1)| = (k + 1)^2 \/ k^2 = (1 + 1 \/ k)^2 -> 1$, we get $R = 1$.

  #strong[(4)] Since $|c_k \/ c_(k + 1)| = k! \/ (k + 1)! = 1 \/ (k + 1) -> 0$, we get $R = 0$. Except at $x = 0$, the ratio of neighboring terms, $(k + 1)|x|$, grows without bound, so the series does not converge.
]

#answer([5.4], aim: [Comparing a series that converges slowly with one that converges fast. Combining two Taylor series to build a series that converges fast.])[
  #strong[(1)] From $1 \/ (n + 2) <= 0.01$ we get $n + 2 >= 100$, that is, $n >= 98$. An accuracy of 0.01 is guaranteed only after we add nearly 100 terms.

  #strong[(2)] For $|y| < 1$,
  $ ln (1 + y) &= y - y^2 / 2 + y^3 / 3 - y^4 / 4 + y^5 / 5 - dots.c \
    ln (1 - y) &= -y - y^2 / 2 - y^3 / 3 - y^4 / 4 - y^5 / 5 - dots.c $
  (the second equation is the first with $y$ replaced by $-y$). When we subtract, the terms with even powers cancel, and the terms with odd powers are doubled. The result is $2 (y + y^3 \/ 3 + y^5 \/ 5 + dots.c)$.

  #strong[(3)] If $y = 1 \/ 3$, then $(1 + y) \/ (1 - y) = (4 \/ 3) \/ (2 \/ 3) = 2$, so the left-hand side is $ln 2$. The first three terms on the right-hand side give
  $ 2 (1 / 3 + 1 / 81 + 1 / 1215) approx 2 times 0.346502 approx 0.69300. $
  The difference from the true value, $0.693147 dots$, is about $1.4 times 10^(-4)$. With only three terms, this is much more accurate than the 100 terms in (1).
]

#answer([5.5], aim: [Finding an upper bound on the remainder from an upper bound on the size of the derivatives. Showing that the remainder approaches 0, and so checking that the Taylor series equals the original function.])[
  However many times we differentiate $cos x$, the result is $plus.minus sin x$ or $plus.minus cos x$, so $|f^((n + 1))(s)| <= 1$ for every $s$. With $M = 1$ in Taylor's theorem, the remainder satisfies
  $ |R_n| <= (|x|^(n + 1)) / ((n + 1)!). $
  As we saw in the example “$upright(e)^x$ equals its Taylor series,” for every $x$ the quantity $|x|^(n + 1) \/ (n + 1)!$ approaches 0 as $n -> infinity$. The remainder approaches 0, so the Taylor polynomials (the partial sums of the series) approach $cos x$. Therefore the Taylor series equals $cos x$ for every $x$.
]
