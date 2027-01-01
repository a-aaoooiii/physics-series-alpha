#import "/en/template/physics.typ": *

#ans-chapter([Section 3: Rules for Differentiation])

#answer([3.1], aim: [Building a derivative from the derivatives of the parts, with the product rule and the quotient rule. When the expression can be expanded, checking the answer against the result of expanding.])[
  #strong[(1)] Let $f = t^2 + 1$ and $g = t^3 - t$. Then $f' = 2 t$ and $g' = 3 t^2 - 1$. The product rule gives
  $ x' &= f' g + f g' = 2 t (t^3 - t) + (t^2 + 1)(3 t^2 - 1) \
    &= (2 t^4 - 2 t^2) + (3 t^4 - t^2 + 3 t^2 - 1) = 5 t^4 - 1. $
  Expanding first gives $x = t^5 - t^3 + t^3 - t = t^5 - t$, and the derivative of this is $5 t^4 - 1$. The two results agree.

  #strong[(2)] Let $f = t^2 - 1$ and $g = t^2 + 1$. Then $f' = g' = 2 t$. The quotient rule gives
  $ x' = (2 t (t^2 + 1) - (t^2 - 1) dot 2 t) / (t^2 + 1)^2 = (2 t ((t^2 + 1) - (t^2 - 1))) / (t^2 + 1)^2 = (4 t) / (t^2 + 1)^2. $
  The denominator is always positive, so this formula gives a value for every $t$.
]

#answer([3.2], aim: [Multiplying by the derivative of the inner function in the chain rule. Treating a square root as a power with exponent $1 \/ 2$.])[
  #strong[(1)] Let $u = 2 - 5 t$ and $y = u^3$. Then $dif y \/ upright(d) u = 3 u^2$ and $dif u \/ upright(d) t = -5$, so
  $ (dif y) / (dif t) = 3 (2 - 5 t)^2 dot (-5) = -15 (2 - 5 t)^2. $
  The derivative of the inner function is negative, so the whole result has a minus sign.

  #strong[(2)] Let $u = 1 + t^2$ and $y = sqrt(u)$. Then $dif y \/ upright(d) u = 1 \/ (2 sqrt(u))$ and $dif u \/ upright(d) t = 2 t$, so
  $ (dif y) / (dif t) = 1 / (2 sqrt(1 + t^2)) dot 2 t = t / sqrt(1 + t^2). $

  #strong[(3)] Let $u = 1 + 2 t$ and $y = u^(-2)$. Then $dif y \/ upright(d) u = -2 u^(-3)$ and $dif u \/ upright(d) t = 2$, so
  $ (dif y) / (dif t) = -2 (1 + 2 t)^(-3) dot 2 = - 4 / (1 + 2 t)^3. $

  #strong[(4)] We use the product rule, and we use the chain rule to differentiate $sqrt(1 + t)$ (the derivative of the inner function $1 + t$ is 1). The result is
  $ (t sqrt(1 + t))' = 1 dot sqrt(1 + t) + t dot 1 / (2 sqrt(1 + t)) = (2 (1 + t) + t) / (2 sqrt(1 + t)) = (3 t + 2) / (2 sqrt(1 + t)). $
  At the second equals sign, we wrote the two terms over a common denominator. To do this, we treated the first term, $sqrt(1 + t)$, as $sqrt(1 + t) \/ 1$, and multiplied its numerator and denominator by $2 sqrt(1 + t)$.
]

#answer([3.3], aim: [Using the chain rule as “multiplying rates of change” through a quantity that changes with time (the radius), and reading it in words. Reading the meaning of the resulting expression from the geometry.])[
  #strong[(1)] The volume $V$ is a function of $r$, and $r$ is a function of $t$. So the chain rule gives
  $ (dif V) / (dif t) = (dif V) / (dif r) dot (dif r) / (dif t) = 4 pi r^2 (dif r) / (dif t) $
  (because $(4 \/ 3) pi dot 3 r^2 = 4 pi r^2$). In words: the volume increases at a rate of $4 pi r^2$ per unit of radius, and the radius increases at a rate of $dif r \/ upright(d) t$ per second. So the rate at which the volume increases per second is the product of these two rates. The units also agree: (cm³/cm) $times$ (cm/s) $=$ cm³/s.

  #strong[(2)] At $t = 2$~s, $r = 2 + 0.5 times 2 = 3$~cm and $dif r \/ upright(d) t = 0.5$~cm/s. Therefore
  $ (dif V) / (dif t) = 4 pi times 3^2 times 0.5 = 18 pi approx 56.5 space "cm"^3"/s". $

  #strong[(3)] The factor $4 pi r^2$ is the surface area of a sphere of radius $r$. When the radius increases by $Delta r$, the volume increases by the volume of a thin shell of thickness $Delta r$ that covers the surface. The volume of this shell is about “surface area $times$ thickness” $= 4 pi r^2 Delta r$. Divide this by the time $Delta t$ and take the limit. The result is the equation in (1).
]
