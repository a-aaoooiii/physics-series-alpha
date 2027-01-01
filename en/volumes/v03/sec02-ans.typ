#import "/en/template/physics.typ": *

#ans-chapter([Section 2: Separation of Variables])

#answer([2.1], aim: [Using the steps of separation of variables correctly (divide, integrate both sides, determine the constant), and explaining that the method is integration by substitution. Including the constant solutions that are left out by the division. Determining the domain of the solution.])[
  #strong[(1)] For $y != 0$, divide both sides by $y$ and integrate with respect to $t$. On the left-hand side, substitute $u = y(t)$. Then $(dif y \/ upright(d) t) dif t$ becomes $dif u$, so
  $ integral 1 / y (dif y) / (dif t) dif t = integral (dif u) / u = integral t dif t, quad ln |y| = t^2 / 2 + C. $
  This gives $y = D upright(e)^(t^2 \/ 2)$, where $D$ is a constant ($y = 0$ is also included, as $D = 0$). Since $y(0) = D = 2$,
  $ y = 2 upright(e)^(t^2 \/ 2). $

  #strong[(2)] For $y != 0$, divide both sides by $y^2$ and integrate with respect to $t$:
  $ integral (dif y) / y^2 = - integral dif t, quad - 1 / y = -t + C. $
  From $y(0) = 1$ we get $-1 = C$, so $1 \/ y = t + 1$, that is,
  $ y = 1 / (1 + t) quad (t > -1). $
  When $y(0) = 0$, the answer is the constant solution $y = 0$, which we left out when we divided. (In $-1 \/ y = -t + C$, no value of $C$ gives $y = 0$ at $t = 0$.)

  #strong[(3)] Divide both sides by $1 + y^2$, which is always positive, and integrate with respect to $t$:
  $ integral (dif y) / (1 + y^2) = integral dif t, quad arctan y = t + C. $
  From $y(0) = 0$ we get $C = arctan 0 = 0$, so $arctan y = t$. The values of $arctan$ lie between $-pi \/ 2$ and $pi \/ 2$, so we can use this equation only for $-pi \/ 2 < t < pi \/ 2$. In this range,
  $ y = tan t. $
  As $t$ approaches $pi \/ 2$, $y$ grows without bound.
]

#answer([2.2], aim: [Determining the constants in the formula for a cooling object, $T = T_s + (T_0 - T_s) upright(e)^(-k t)$, from data. Using the fact that the difference becomes half in equal times.])[
  #strong[(1)] We use the formula from Step 2 of the text. The room temperature is $T_s = 20$~°C and the initial temperature is $T_0 = 90$~°C, so the initial difference is 70 °C. After 5 min the difference is 35 °C, which is half of the initial difference. So $upright(e)^(-5 k) = 1 \/ 2$, and $k = ln 2 \/ 5$ (in 1/min). Therefore
  $ T(t) = 20 + 70 upright(e)^(-(ln 2) t \/ 5) = 20 + 70 times (1 / 2)^(t \/ 5) $
  ($T$ in °C, $t$ in min).

  #strong[(2)] The difference is $28.75 - 20 = 8.75 = 70 \/ 8 = 70 times (1 \/ 2)^3$, so $t \/ 5 = 3$. The soup reaches this temperature 15 min after the start.
]

#answer([2.3], aim: [Solving the equation for the depth of water flowing out by separation of variables, and putting in numbers. Explaining why the first half and the second half take different times from the fact that $sqrt(h)$ decreases at a constant rate.])[
  #strong[(1)] In the formula from the example, $tau = (A \/ a) sqrt(2 h_0 \/ g)$, put in $A = 0.50$~m², $a = 1.0 times 10^(-4)$~m², and $h_0 = 0.80$~m:
  $ tau = 0.50 / (1.0 times 10^(-4)) sqrt((2 times 0.80) / 9.8) = 5000 times 0.404 approx 2.0 times 10^3 "s". $
  This is about 34 min.

  #strong[(2)] We have $sqrt(h) = sqrt(h_0) - c t \/ 2$, so $sqrt(h)$ decreases at a constant rate. It goes from its initial value $sqrt(h_0)$ to 0 in the time $tau$. The depth is $h_0 \/ 2$ when $sqrt(h)$ has decreased from $sqrt(h_0)$ to $sqrt(h_0) \/ sqrt(2)$, so the time is
  $ tau (1 - 1 / sqrt(2)) approx 0.29 tau approx 5.9 times 10^2 "s". $
  This is about 10 min, which is about three tenths of the time in (1). While the water is deep, the speed $sqrt(2 g h)$ of the water leaving the hole is large, so the water surface goes down quickly. When the water becomes shallow, it flows out more slowly, and the remaining half takes much longer.
]

#answer([2.4], aim: [Writing the speed as a function of position from conservation of mechanical energy, and finding the time by separation of variables. Choosing integration limits from the direction of motion.])[
  Conservation of mechanical energy gives $(1 \/ 2) m v^2 + (1 \/ 2) k x^2 = (1 \/ 2) k A^2$. So the speed is $omega sqrt(A^2 - x^2)$, where $omega = sqrt(k \/ m)$. The object moves in the direction of decreasing $x$, so $dif x \/ upright(d) t = -omega sqrt(A^2 - x^2)$. By separation of variables, the time from $x = A$ to $A \/ 2$ is
  $ t = integral_(A \/ 2)^A (dif x) / (omega sqrt(A^2 - x^2)) = 1 / omega [arcsin x / A]_(A \/ 2)^A = 1 / omega (pi / 2 - pi / 6) = pi / (3 omega) = pi / 3 sqrt(m / k). $
  Because the object moves in the negative direction, we exchanged the lower and upper limits of the integral over $x$ to make the time positive. The constant function $x = A$ also satisfies this differential equation. But at that point the spring force $-k A$ acts on the object, so this function is not a solution of the equation of motion. (This is the same situation as in “Notes” in the text.)
]
