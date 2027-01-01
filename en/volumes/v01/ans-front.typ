#import "/en/template/physics.typ": *

#ans-chapter([Solutions to Prerequisite Problems])

#answer([1], kind: [Prerequisite Problem], aim: [Finding where a quadratic expression is smallest by completing the square. Expanding a cube.], back: [High school math (completing the square; expanding expressions). This volume uses them in Section 1 (completing the square) and Section 2 (expanding)])[
  #strong[(1)] Compare $x^2 - 6 x$ with $(x - 3)^2 = x^2 - 6 x + 9$. The square is larger by 9, so
  $ x^2 - 6 x + 5 = (x - 3)^2 - 9 + 5 = (x - 3)^2 - 4. $
  We have $(x - 3)^2 >= 0$, and it is equal to 0 when $x = 3$. So the expression is smallest at $x = 3$, and its value there is $-4$.

  #strong[(2)] Write the cube as a product, and expand: $(a + b)^3 = (a + b)(a + b)^2 = (a + b)(a^2 + 2 a b + b^2) = a^3 + 3 a^2 b + 3 a b^2 + b^3$.
]

#answer([2], kind: [Prerequisite Problem], aim: [Reading the summation symbol, and using the formulas for sums.], back: [High school math (sequences: the summation symbol and formulas for sums). This volume uses them in Section 5])[
  #strong[(1)] The formulas are $sum_(k=1)^n k = n (n + 1) \/ 2$ and $sum_(k=1)^n k^2 = n (n + 1)(2 n + 1) \/ 6$.

  #strong[(2)] The odd numbers from 1 to 19 are $2 k - 1$ for $k = 1, 2, dots, 10$. So the sum is
  $ sum_(k=1)^(10) (2 k - 1) = 2 sum_(k=1)^(10) k - 10 = 2 times (10 times 11) / 2 - 10 = 110 - 10 = 100. $
]

#answer([3], kind: [Prerequisite Problem], aim: [Finding the slope of the line through two points. Putting an expression into a function, expanding, and simplifying.], back: [High school math (functions and graphs; the equation of a straight line; expanding expressions). In Section 2 of this volume, we build the derivative from calculations of this form])[
  #strong[(1)] The slope is $(9 - 3) \/ (4 - 1) = 6 \/ 3 = 2$.

  #strong[(2)] Since $f(a + h) = (a + h)^2 - 2 (a + h) = a^2 + 2 a h + h^2 - 2 a - 2 h$,
  $ f(a + h) - f(a) = a^2 + 2 a h + h^2 - 2 a - 2 h - (a^2 - 2 a) = 2 a h + h^2 - 2 h. $
  We can also write this as $h (2 a + h - 2)$.
]

#answer([4], kind: [Prerequisite Problem], aim: [Using the formulas for motion in a straight line with constant acceleration.], back: [High school physics (motion in a straight line with constant acceleration). In Section 8 of this volume, we derive these formulas by integrating the equation of motion])[
  The speed is $v = a t = 2 times 3 = 6$~m/s, and the distance traveled is $x = (1 \/ 2) a t^2 = (1 \/ 2) times 2 times 3^2 = 9$~m.
]

#answer([5], kind: [Prerequisite Problem], aim: [Choosing a direction, finding the net force, and getting the acceleration from the equation of motion.], back: [High school physics (balance of forces; the laws of motion). This volume covers them in Section 7])[
  Take the direction to the right as positive. The net force is $10 - 4 = 6$~N. From the equation of motion $m a = F$, the magnitude of the acceleration is $6 \/ 2 = 3$~m/s². Its direction is the same as the direction of the net force, to the right.
]

#pagebreak(weak: true)
#answer([6], kind: [Prerequisite Problem], aim: [Using the fact that the sum of the gravitational potential energy and the kinetic energy is conserved.], back: [High school physics (conservation of mechanical energy). In Sections 9 and 10 of this volume, we derive this law from the equation of motion])[
  At the start, the mechanical energy is only the gravitational potential energy $m g h$ (we take the ground as the reference position). Just before the ball reaches the ground, it is only the kinetic energy $(1 \/ 2) m v^2$. So $(1 \/ 2) m v^2 = m g h$, and the speed is $sqrt(2 g h) = sqrt(98) approx 9.9$~m/s.
]
