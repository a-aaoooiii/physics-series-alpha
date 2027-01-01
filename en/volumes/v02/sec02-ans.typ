#import "/en/template/physics.typ": *

#ans-chapter([Section 2: Exponential and Logarithmic Functions])

#answer([2.1], aim: [Deriving the properties of the natural logarithm from the integral in its definition and integration by substitution. Using exponential and logarithmic functions together with the chain rule and integration by substitution.])[
  #strong[(1)] Set $t = 1 \/ s$. Then $dif t = -(1 \/ s^2) dif s$. When $t = 1$, we have $s = 1$. When $t = 1 \/ b$, we have $s = b$. So
  $ ln (1 / b) = integral_1^(1 \/ b) 1 / t dif t = integral_1^b s dot (-1 / s^2) dif s = - integral_1^b 1 / s dif s = - ln b. $
  Since $a \/ b = a dot (1 \/ b)$, the product property and this result give
  $ ln (a / b) = ln a + ln (1 / b) = ln a - ln b. $

  #strong[(2)] Use the chain rule and the product rule.
  $ (ln (1 + x^2))' &= 1 / (1 + x^2) dot 2 x = (2 x) / (1 + x^2) \
    (upright(e)^(-x^2 \/ 2))' &= upright(e)^(-x^2 \/ 2) dot (-x) = -x upright(e)^(-x^2 \/ 2) \
    (x upright(e)^(-x))' &= upright(e)^(-x) + x dot (- upright(e)^(-x)) = (1 - x) upright(e)^(-x) \
    (2^x)' &= (upright(e)^(x ln 2))' = upright(e)^(x ln 2) dot ln 2 = 2^x ln 2. $

  #strong[(3)] The first integral is $integral_1^upright(e) (1 \/ x) dif x = ln upright(e) - ln 1 = 1 - 0 = 1$ (the equation $ln upright(e) = 1$ is the definition of $upright(e)$ itself). For the second integral, set $u = x^2$. Then $dif u = 2 x dif x$, and $u$ goes from 0 to 1, so
  $ integral_0^1 x upright(e)^(x^2) dif x = 1 / 2 integral_0^1 upright(e)^u dif u = 1 / 2 [upright(e)^u]_0^1 = (upright(e) - 1) / 2. $
  For the third integral, set $u = 2 x + 1$. Then $dif u = 2 dif x$, and $u$ goes from 1 to 3, so
  $ integral_0^1 1 / (2 x + 1) dif x = 1 / 2 integral_1^3 1 / u dif u = 1 / 2 ln 3. $
]

#answer([2.2], aim: [Using the relation between the half-life and the decay constant, $T_(1 \/ 2) = ln 2 \/ lambda$, to calculate the fraction that remains and the time needed.])[
  #strong[(1)] The decay constant is $lambda = ln 2 \/ T_(1 \/ 2) = 0.693 \/ 8.0 approx 0.0866$ (in units of 1/day).

  #strong[(2)] The fraction that remains is $(1 \/ 2)^(30 \/ 8.0) = 2^(-3.75)$. Since $2^(-3) = 0.125$ and $2^(-0.75) approx 0.595$, this is about $0.125 times 0.595 approx 0.074$, or about 7.4%. You get the same value from $upright(e)^(-lambda t) = upright(e)^(-0.0866 times 30) = upright(e)^(-2.60)$.

  #strong[(3)] Take the natural logarithm of both sides of $upright(e)^(-lambda t) = 0.01$. This gives $- lambda t = ln 0.01 = - ln 100$, so
  $ t = (ln 100) / lambda = 4.605 / 0.0866 approx 53 "d", $
  where d stands for days. This is about $6.6$ times the half-life, which agrees with $(1 \/ 2)^(6.6) approx 0.01$.
]

#answer([2.3], aim: [Starting from the relation “the rate of change is proportional to the quantity,” and showing, with the same procedure as in Step 3, that the quantity must be an exponential function. Finding a value, or the height needed, from the formula of an exponential function.])[
  #strong[(1)] By the product rule and the chain rule,
  $ (dif) / (dif h) (p upright(e)^(h \/ H)) = (dif p) / (dif h) upright(e)^(h \/ H) + p dot 1 / H upright(e)^(h \/ H) = (- p / H + p / H) upright(e)^(h \/ H) = 0. $
  The derivative is 0 everywhere, so $p upright(e)^(h \/ H) = p(0) upright(e)^0 = p_0$, that is,
  $ p(h) = p_0 upright(e)^(-h \/ H). $
  This is the same as the result of Step 3 for $dif p \/ upright(d) h = k p$ with $k = -1 \/ H$.

  #strong[(2)] Since $h \/ H = 3.776 \/ 8.0 = 0.472$, we get $p \/ p_0 = upright(e)^(-0.472) approx 0.624$. The pressure at the top is about 0.62 times the pressure on the ground.

  #strong[(3)] From $upright(e)^(-h \/ H) = 1 \/ 2$ we get $h \/ H = ln 2$, that is, $h = 8.0 times 0.693 approx 5.5$~km.
]

#answer([2.4], aim: [Using the derivative of the natural logarithm (which is 1 at $x = 1$) to calculate a limit. Reading $upright(e)^x$, in a concrete situation, as the limit when a small increase is repeated in finer and finer steps.])[
  #strong[(1)] If $x = 0$, the value is 0 for every $n$, so the statement holds. If $x != 0$, set $h = x \/ n$. Then $n = x \/ h$, so
  $ n ln (1 + x / n) = x dot (ln (1 + h) - ln 1) / h. $
  As $n -> infinity$, we have $h -> 0$, and the fraction on the right approaches the derivative of $ln$ at $x = 1$, which is $1$. So the whole expression approaches $x$.

  #strong[(2)] The natural logarithm approaches $x$, so $(1 + x \/ n)^n$ approaches $upright(e)^x$. Take an interest rate of 100% per year. If the interest is added once a year, you have twice the principal after one year. If 50% is added every half year, you have $(1 + 1 \/ 2)^2 = 2.25$ times the principal. If the interest is added every month, you have $(1 + 1 \/ 12)^(12) approx 2.613$ times, and if it is added every day, $(1 + 1 \/ 365)^(365) approx 2.7146$ times. The more finely we divide the year, the larger the amount becomes. But however finely we divide it, the amount never exceeds $upright(e) approx 2.718$ times the principal, and it approaches this value.
]
