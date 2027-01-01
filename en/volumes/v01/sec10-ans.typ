#import "/en/template/physics.typ": *

#ans-chapter([Section 10: Potential Energy and Energy Conservation])

#answer([10.1], aim: [Integrating a force that depends only on position to build a potential energy, and differentiating it to get the force back. The equilibrium position as the lowest point of the potential energy.])[
  #strong[(1)] From the definition,
  $ U(x) = - integral_0^x (-k s - m g) dif s = [k / 2 s^2 + m g s]_0^x = k / 2 x^2 + m g x. $
  Differentiating gives $dif U \/ upright(d) x = k x + m g$, so $-upright(d) U \/ upright(d) x = -k x - m g = F(x)$. This is the original force. The function $U$ is the sum of the potential energy of the spring, $(1 \/ 2) k x^2$, and the potential energy of gravity, $m g x$.

  #strong[(2)] From $F = -k x - m g = 0$, the equilibrium position is $x = -m g \/ k$. (It is lower by $m g \/ k$ than the position where the spring has its natural length.) Completing the square in $U$ gives
  $ U(x) = k / 2 (x^2 + (2 m g) / k x) = k / 2 (x + (m g) / k)^2 - (m g)^2 / (2 k). $
  The squared bracket is always 0 or greater. So $U$ is smallest at $x = -m g \/ k$, and its value there is $-(m g)^2 \/ (2 k)$.
]

#answer([10.2], aim: [Finding the mechanical energy from the position and the speed at one instant. Using it to find the turning points (where the kinetic energy is 0) and the greatest speed (where the potential energy is smallest). When the conservation of mechanical energy cannot be used.])[
  #strong[(1)] The mechanical energy is the sum of the kinetic energy and the potential energy, $E = (1 \/ 2) times 0.2 times 1^2 + (1 \/ 2) times 80 times 0.05^2 = 0.1 + 0.1 = 0.2$~J.

  #strong[(2)] At a turning point the speed is 0, so $(1 \/ 2) times 80 times x^2 = 0.2$. This gives $x^2 = 0.005$, that is, $x = plus.minus sqrt(0.005) approx plus.minus 0.071$~m. The speed is greatest where $U$ is smallest, at $x = 0$. There $(1 \/ 2) times 0.2 times v^2 = 0.2$, so $v^2 = 2$, and the speed is $sqrt(2) approx 1.41$~m/s.

  #strong[(3)] The direction of the friction force depends on the direction in which the object moves, so position alone does not determine this force. For this reason we cannot build a potential energy for it. The condition for the conservation law, that the net force depends only on position, does not hold. The value of $E$ is not constant. The friction force does negative work, and $E$ decreases by that amount. So we cannot use the $E$ from (1) to find the turning points or the greatest speed. (The position where the object turns around moves inward each time it goes back and forth.)
]

#answer([10.3], aim: [Finding $E$ from the kinetic energy far away, and finding the turning point from $U = E$. Using energy conservation also to read the motion after the object turns around.])[
  #strong[(1)] As $x -> infinity$, $U$ approaches 0, so $E = (1 \/ 2) times 0.001 times 10^2 = 0.05$~J. From $alpha \/ x_"min" = E$,
  $ x_"min" = alpha / E = 0.04 / 0.05 = 0.8 "m". $

  #strong[(2)] At $x_"min"$ the velocity is 0, but the force $alpha \/ x^2$ acts away from the origin (in the positive direction). So the object turns around and moves away. As it moves away, $U$ decreases, and the kinetic energy increases by the same amount. As the object gets farther and farther away, $U$ approaches 0. So the kinetic energy approaches $E = 0.05$~J, and the speed approaches 10 m/s, the same speed as when the object was approaching (but in the opposite direction).
]

#answer([10.4], aim: [How to read the direction of the force, the range in which the object can move, the greatest speed, and the energy needed to go over a hill, all from the graph of the potential energy (the energy diagram).])[
  #strong[(1)] The force is
  $ F = - (dif U) / (dif x) = -(3 x^2 - 3) = 3 - 3 x^2. $
  We have $F = 0$ at $x = plus.minus 1$, where $U(1) = 1 - 3 = -2$~J and $U(-1) = -1 + 3 = 2$~J. The point $x = 1$ is the bottom of a valley of $U$, and $x = -1$ is the top of a hill.

  #strong[(2)] Since $E = 0$, the object can move where $U(x) <= 0$. The solutions of $U(x) = x (x^2 - 3) = 0$ are $x = 0, plus.minus sqrt(3)$, and the range that contains $x = 1$ is $0 <= x <= sqrt(3) approx 1.73$~m. (In this range $x > 0$ and $x^2 - 3 <= 0$, so $U <= 0$.) For $x <= -sqrt(3)$ we also have $U <= 0$. But to get there, the object would have to pass through $-sqrt(3) < x < 0$, where $U > 0$, so it cannot reach that range. The object moves back and forth between two turning points, $x = 0$ and $x = sqrt(3)$~m. The speed is greatest where $U$ is smallest, at $x = 1$. The kinetic energy there is $0 - (-2) = 2$~J, so $(1 \/ 2) times 2 times v^2 = 2$, and the speed is $sqrt(2) approx 1.41$~m/s.

  #strong[(3)] To move to the left, the object must go over the hill at $x = -1$ ($U = 2$~J). Between $x = -1$ and $x = 1$, $U$ is largest at the top of this hill. So if $E$ is greater than 2 J, the object still has kinetic energy at the top, and it can go over. For $x < -1$, $U$ keeps going down toward the left. So once the object is over the hill, there are no more turning points, and it moves farther and farther away to the left without limit. If $E$ is exactly $E = 2$~J, the object moves more and more slowly as it approaches the top, $x = -1$, and it neither turns around nor goes over. Therefore we need $E > 2$~J.
]
