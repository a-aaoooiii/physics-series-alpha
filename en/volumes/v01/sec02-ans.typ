#import "/en/template/physics.typ": *

#ans-chapter([Section 2: Velocity and Derivatives])

#answer([2.1], aim: [The difference between average and instantaneous velocity. The average velocity as the slope of the line through two points on an $x$-$t$ graph. How to take a limit step by step from the definition, and that the result agrees with the rules of differentiation. How to find the time at which an object turns around from the change of sign of the velocity.])[
  #strong[(1)] Since $x(1) = 2 - 8 + 3 = -3$ and $x(3) = 18 - 24 + 3 = -3$, the average velocity is
  $ macron(v) = (x(3) - x(1)) / (3 - 1) = (-3 - (-3)) / 2 = 0 "m/s". $
  The object does move during these 2 s (it turns around at $t = 2$~s, and at $t = 3$~s it is back where it started). But its first and last positions are the same, so the average velocity is 0. This is the slope of the line through the two points $(1, -3)$ and $(3, -3)$ on the $x$-$t$ graph. The two points are at the same height, so the line is parallel to the $t$-axis, and its slope is 0.

  #strong[(2)] Expand the numerator and simplify.
  $ x(t + h) - x(t) &= 2 (t + h)^2 - 8 (t + h) + 3 - (2 t^2 - 8 t + 3) \
    &= 2 (t^2 + 2 t h + h^2) - 8 t - 8 h + 3 - 2 t^2 + 8 t - 3 \
    &= 4 t h + 2 h^2 - 8 h. $
  Since $h != 0$, we can divide by $h$:
  $ (x(t + h) - x(t)) / h = 4 t + 2 h - 8. $
  In the limit $h -> 0$, the term $2 h$ approaches 0, so
  $ v(t) = 4 t - 8 $
  (here $v$ is a number measured in m/s). With the rules, $(2 t^2)' = 2 dot 2 t = 4 t$, $(-8 t)' = -8$, and $(3)' = 0$. This gives $v = 4 t - 8$, the same result.

  #strong[(3)] The velocity $v = 4 t - 8$ is negative for $t < 2$ and positive for $t > 2$, so the object turns around at $t = 2$~s (from moving in the negative direction to moving in the positive direction). Its position at that time is $x(2) = 8 - 16 + 3 = -5$~m.

  To find the distance traveled, split the motion at $t = 2$~s and add the parts. From $t = 0$ to 2 s, the object goes from $x(0) = 3$~m to $-5$~m, which is 8 m. From $t = 2$~s to 3 s, it goes from $-5$~m to $-3$~m, which is 2 m. The total is $8 + 2 = 10$~m. (The displacement is $x(3) - x(0) = -6$~m. Its magnitude, 6 m, is smaller than the distance traveled, 10 m.)
]

#answer([2.2], aim: [Deriving the derivative of $t^n$ directly from the definition by expanding. Using $(t^n)' = n t^(n-1)$ together with the rules for sums and constant multiples.])[
  #strong[(1)] Square $(t + h)^2 = t^2 + 2 t h + h^2$ to get
  $ (t + h)^4 = t^4 + 4 t^3 h + 6 t^2 h^2 + 4 t h^3 + h^4. $
  Subtract $t^4$ and divide by $h$ ($!= 0$):
  $ ((t + h)^4 - t^4) / h = 4 t^3 + 6 t^2 h + 4 t h^2 + h^3. $
  The limit as $h -> 0$ is $4 t^3$.

  #strong[(2)] Expanding gives $x = 4 t^2 + 4 t + 1$, so $dif x \/ upright(d) t = 8 t + 4$.

  #strong[(3)] Since $a$, $b$, and $c$ are constants, $dif x \/ upright(d) t = 3 a t^2 + b$. The constant $c$ disappears when we differentiate.
]

#answer([2.3], aim: [When a graph has a corner, the values approached from the left and from the right are different, so the limit (the velocity) is not defined. This comes from the idealization in the model.])[
  #strong[(1)] For $0 < h < 2$, the time $2 + h$ is between 2 and 4, so $x(2 + h) = 6$. Since $x(2) = 6$,
  $ (x(2 + h) - x(2)) / h = (6 - 6) / h = 0. $
  For $-2 < h < 0$, the time $2 + h$ is between 0 and 2, so we use the first formula, $x = 3 t$:
  $ (x(2 + h) - x(2)) / h = (3 (2 + h) - 6) / h = (3 h) / h = 3. $

  #strong[(2)] As $h$ approaches 0 from the positive side, the value stays at 0. As $h$ approaches 0 from the negative side, the value stays at 3. The two sides do not lead to the same value, so there is no single value that the expression approaches as $h$ approaches 0. The limit does not exist, and in this model the velocity at $t = 2$~s is not defined. On the $x$-$t$ graph, this corresponds to the corner at $t = 2$~s, where there is no single tangent line.

  A real person cannot go from 3 m/s to rest in an instant. A real person slows down gradually and stops, taking about 0.5 s, for example. The real $x$-$t$ graph has a rounded corner, so the velocity is defined at every time, and it changes from 3 to 0 within that short time. The model with a corner is an idealized approximation that we can use when this short time does not matter.
]
