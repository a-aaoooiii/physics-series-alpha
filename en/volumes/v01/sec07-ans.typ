#import "/en/template/physics.typ": *

#ans-chapter([Section 7: The Laws of Motion])

#answer([7.1], aim: [Acceleration, signed forces, net force, and the reference frames in which the law of inertia holds.])[
  #strong[(1)] The acceleration is constant, so $a = (20 - 0) \/ 10 = 2 space "m/s"^2$. By the equation of motion, the net force is
  $ F = m a = 1500 times 2 = 3000 "N". $

  #strong[(2)] Take the direction in which the car moves as positive. Let $R$ be the magnitude of the force that holds the car back. The road pushes the car forward with 3600 N, so the net force is $3600 - R$. This is equal to the 3000 N from (1), so $R = 600$~N.

  #strong[(3)] The net force is $600 - 600 = 0$. By the law of inertia, the velocity stays at 20 m/s and does not change. Reducing the forward force does not in itself make the car slow down. The car slows down when the force that holds it back is the larger one (when the net force is negative).

  #strong[(4)] In the ground frame the package maintains its velocity as the car slows. In the car frame the package changes velocity despite zero net force. The law of inertia applies in the ground frame.
]

#answer([7.2], aim: [Gravity, the equation of motion, and the scale reading from the reaction to the normal force $N$.])[
  The forces acting on the person are the downward gravitational force $-m g$ and the upward force $N$ with which the scale pushes the person. The person moves with the same acceleration $a$ as the elevator, so the equation of motion is
  $ m a = N - m g quad "so" quad N = m (g + a). $
  The reading of the scale is determined by the downward force with which the person pushes the scale. By the law of action and reaction, the magnitude of this force is equal to the magnitude of $N$, the force with which the scale pushes the person.

  #strong[(1)] Here $a = 1.2$, so $N = 60 times (9.8 + 1.2) = 660$~N. The reading of the scale ($N$ divided by $g$) is $660 \/ 9.8 approx 67.3$~kg. This is larger than 60 kg, the reading when the elevator is at rest.

  #strong[(2)] Here $a = -1.2$, so $N = 60 times (9.8 - 1.2) = 516$~N. The reading is $516 \/ 9.8 approx 52.7$~kg, which is smaller. The answer is the same whether the elevator is slowing down while going up or speeding up while going down. The reason is that the equation of motion contains the acceleration, and not the direction of the velocity.

  #strong[(3)] When the elevator falls under gravity alone, $a = -g$, so $N = m (g - g) = 0$. The scale does not push the person, and its reading is 0. The person, the elevator, and the scale all fall with the same acceleration. So the person no longer feels a push from the floor, and feels as if their body were floating (this state is called weightlessness). Gravity has not disappeared. It still acts on the person as before.
]

#answer([7.3], aim: [Writing one equation of motion for each object when objects are connected. The fact that a string whose mass we can ignore transmits a force of the same magnitude to its two ends.])[
  #strong[(1)] P, the string, and Q move with the same acceleration $a$. Treat P, the string, and Q together as one combined object (mass $2 + 0 + 4 = 6$~kg). The forces between P and the string, and between the string and Q, are action–reaction pairs, so they cancel when we add them. (This is the same idea as in the paragraph after the example “Two boxes being pushed” in the text.) The only external force is 12 N, so $6 a = 12$ and $a = 2 space "m/s"^2$. The only forward force acting on Q is the tension $T$, so the equation of motion of Q is
  $ 4 a = T quad "so" quad T = 8 "N". $

  #strong[(2)] Let $F_P$ be the force with which the string pulls P. The equation of motion of P is $2 a = 12 + F_P$. Putting in $a = 2$ gives $F_P = -8$~N, that is, 8 N backward. Its magnitude is equal to $T = 8$~N. We look for the reason in (3).

  #strong[(3)] Let $m_s$ be the mass of the string itself. Let $T_1$ (forward) be the force with which P pulls the front end of the string, and let $-T_2$ (backward) be the force with which Q pulls the rear end. By the law of action and reaction, $T_1$ is the reaction to the force $-T_1$ with which the string pulls P. In the same way, $-T_2$ is the reaction to the force $T_2$ with which the string pulls Q. The string also moves with the same acceleration $a$, so the equation of motion of the string is
  $ m_s a = T_1 - T_2. $
  If we can ignore $m_s$ ($m_s = 0$), then $T_1 = T_2$. In other words, a string without mass takes the force that it receives at one end and transmits a force of the same magnitude to the other end. When a string has mass and is accelerating, the force at the front end is larger by $m_s a$.
]
