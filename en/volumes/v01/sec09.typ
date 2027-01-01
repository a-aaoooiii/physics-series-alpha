#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 9.1
#let fig91 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((0, 0), (0, 1.3), stroke: (paint: c.sub, thickness: 1.4pt))
  for k in range(6) { line((0, 0.2 + k * 0.22), (-0.18, 0.02 + k * 0.22), stroke: (paint: c.sub, thickness: 0.6pt)) }
  line((-0.2, 0), (5.2, 0), stroke: (paint: c.sub, thickness: 0.8pt))
  let zig = ((0, 0.55), (0.35, 0.55))
  let n = 8
  for k in range(n) {
    let x = 0.35 + (2.6 - 0.35) * (k + 0.5) / n
    zig.push((x, if calc.rem(k, 2) == 0 { 0.8 } else { 0.3 }))
  }
  zig.push((2.6, 0.55)); zig.push((2.9, 0.55))
  line(..zig, stroke: (paint: c.ink, thickness: 0.8pt))
  rect((2.9, 0.1), (3.9, 1.0), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  content((3.4, 0.55), lab(fill: c.blue)[$m$])
  line((2.4, -0.15), (2.4, 1.35), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((2.4, -0.2), anchor: "north", lab(size: 8pt, fill: c.sub)[$x = 0$])
  line((2.9, -0.15), (2.9, 0.08), stroke: (paint: c.sub, thickness: 0.5pt))
  content((3.0, -0.2), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$x$])
  arr((2.85, 1.25), (2.05, 1.25), color: c.red, w: 1.1pt)
  content((2.0, 1.4), anchor: "south-east", lab(size: 8pt, fill: c.red)[$F = -k x$])
  let ox = 7.2
  let (sx, sy) = (1.6, 0.9)
  group({
    translate((ox, 0.6))
    xy-axes(x0: -1.2, x1: 1.3, y0: -1.3, y1: 1.3, sx: sx, sy: sy, xt: (), yt: (), xl: [$x$], yl: [$F$])
    line((0, 0), (1 * sx, 0), (1 * sx, -1 * sy), close: true, fill: c.orange-l, stroke: none)
    line((-1.15 * sx, 1.15 * sy), (1.15 * sx, -1.15 * sy), stroke: (paint: c.red, thickness: 1.2pt))
    line((1 * sx, -0.06), (1 * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((1 * sx, 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[$A$])
    content((0.72 * sx, -0.3 * sy), lab(size: 8pt, fill: c.orange)[area])
    content((1.15 * sx + 0.05, -1.15 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[$F = -k x$])
  })
})

#opener(no: 9, title: [Work and Kinetic Energy], subtitle: [Eliminate the time and integrate over position])

#goals(
  [Multiply the equation of motion by the velocity and integrate it, and derive the #strong[work–energy theorem] using integration by substitution],
  [Explain the definitions, signs, and units of #strong[work] and #strong[kinetic energy]],
  [For a force that changes with position, such as the spring force, calculate the relation between position and speed without finding the time],
)

#prereq[Section 3 (the chain rule, $(v^2)' = 2 v v'$), Section 5 (the fundamental theorem of calculus), Section 6 (integration by substitution), Section 7 (the equation of motion), Section 8 (the formula without time), and the spring force from high school physics (reviewed in the Background box below).]

#part[Context]

When the force changes with position, like the spring force $F = -k x$, the acceleration $F \/ m$ contains $x(t)$, which we do not know yet. So integrating over time, as we did in Section 8, is not enough to find the motion.

However, we can answer some questions without finding the time. How far does the object go? How fast is the object when it passes a given position? Work and kinetic energy relate speed to position. In Section 8 we found the formula $v^2 - v_0^2 = 2 a (x - x_0)$ for a constant force. The goal of this section is to extend this formula to a form that we can use for any force.

#recall(src: [Sections 3 and 5–8, high school physics])[
  - Chain rule: $(dif \/ upright(d) t)(v^2) = 2 v (dif v \/ upright(d) t)$.
  - Fundamental theorem of calculus (part 1): if $F' = f$, then $integral_a^b f(t) dif t = F(b) - F(a)$.
  - Integration by substitution: $integral_a^b f(g(t)) g'(t) dif t = integral_(g(a))^(g(b)) f(u) dif u$.
  - Constant force: $v^2 - v_0^2 = 2 a (x - x_0)$.
  - Spring force (high school physics): when a spring is stretched by $x$ from its natural length (or compressed, if $x < 0$), it exerts a force of magnitude $k |x|$ in the direction opposite to the stretch. In one dimension this is $F = -k x$. We call $k$ (unit N/m) the spring constant.
]

#part[Multiply the equation of motion by the velocity]

#step(1, [Write the left-hand side as a derivative])[
  Take the equation of motion of an object of mass $m$, $m (dif v \/ upright(d) t) = F$, and multiply both sides by the velocity $v$:
  $ m v (dif v) / (dif t) = F v. $
  Now use the chain rule, $(dif \/ upright(d) t)(v^2) = 2 v (dif v \/ upright(d) t)$, in reverse. Since $m$ is a constant, the left-hand side can be written as $(dif \/ upright(d) t)((1 \/ 2) m v^2)$. Therefore
  $ (dif) / (dif t) (1 / 2 m v^2) = F v. $
  This equation says that the rate of change of the quantity $(1 \/ 2) m v^2$ is determined by the product of the force and the velocity.
]

#step(2, [Integrate over time, and change to an integral over position])[
  Integrate both sides from time $t_1$ to time $t_2$. By the fundamental theorem, the left-hand side becomes the difference between the values at the two ends. Let the velocities of the object be $v_1 = v(t_1)$ and $v_2 = v(t_2)$, and let its positions be $x_1 = x(t_1)$ and $x_2 = x(t_2)$. Then
  $ 1 / 2 m v_2^2 - 1 / 2 m v_1^2 = integral_(t_1)^(t_2) F v dif t. $
  If the force is determined by the position alone ($F = F(x)$), the right-hand side is the integral of $F(x(t)) dot (dif x \/ upright(d) t)$. This has exactly the form we need for integration by substitution. Set $u = x(t)$. Then $dif u = (dif x \/ upright(d) t) dif t$, and the interval of integration becomes the interval from $x_1$ to $x_2$. The value of an integral does not depend on the letter we use for the variable of integration (Section 5), so we can write $x$ again in place of $u$:
  $ integral_(t_1)^(t_2) F(x(t)) (dif x) / (dif t) dif t = integral_(x_1)^(x_2) F(x) dif x. $
  In Section 6 we checked integration by substitution by taking the difference of an antiderivative between the two ends. For this reason, the replacement holds without any change even if the object turns around on the way, so that $x(t)$ both increases and decreases. The time has disappeared from the equation, and only an integral over position is left.
]

#definition(title: [Definition: Kinetic energy and work])[
  The #strong[kinetic energy] of an object of mass $m$ and velocity $v$ is
  $ K = 1 / 2 m v^2. $
  Let $F(x)$ be a force determined by the position. The #strong[work] done by this force while the object moves from $x_1$ to $x_2$ is
  $ W = integral_(x_1)^(x_2) F(x) dif x. $
  If the force is constant, then $W = F (x_2 - x_1)$. The unit of both quantities is J (the joule), and $1 "J" = 1 "N" dot "m" = 1 "kg" dot "m"^2"/s"^2$. If the force also depends on time or velocity, we define the work as $W = integral_(t_1)^(t_2) F v dif t$. When the force is determined by the position alone, the replacement in Step 2 shows that the two definitions give the same value.
]

#theorem(title: [Work–energy theorem])[
  The work done on an object by the net force equals the change in the kinetic energy of the object:
  $ 1 / 2 m v_2^2 - 1 / 2 m v_1^2 = W. $
  This is called the #strong[work–energy theorem].
]

When several forces act on an object, the work done by the net force is the sum of the work done by each force. The reason is that the net force is the sum of the forces, and that the definite integral of a sum splits into a sum of integrals. The first equation in Step 2 shows that the work–energy theorem also holds when the force depends on time or velocity. The product $F v$ is the rate (per second) at which the work done by the force is increasing at that instant.

#readeq[
  - #strong[Meaning]: The kinetic energy of an object changes by the amount of work done on it by the net force. The kinetic energy increases if the work is positive, and decreases if the work is negative.
  - #strong[Sign]: The work done by one force is positive if the object moves in the direction of that force, and negative if the object moves in the opposite direction. Whether the object speeds up or slows down is determined by the sign of the work done by the net force, which is the work of all the forces added together. For example, suppose that a push and a friction force act at the same time. The work done by the push is positive, and the work done by the friction force is negative. The sum of the two determines whether the object speeds up. If the object does not move, the work is 0, no matter how large the force is.
  - #strong[Units]: The unit of $(1 \/ 2) m v^2$ is $"kg" dot "m"^2"/s"^2$, and the unit of work is $"N" dot "m" = "kg" dot "m/s"^2 dot "m"$, so the two sides match.
  - #strong[Check]: If the force is constant, dividing both sides by $m \/ 2$ gives $v_2^2 - v_1^2 = 2 (F \/ m)(x_2 - x_1)$. This is the formula from Section 8.
]

#misread[
  Holding a stationary bag requires a force. The displacement is zero, so the supporting force does no work on the bag. Muscles consume energy to maintain the force without increasing the kinetic energy of the bag.
]

#example(title: [The distance needed to stop (the car of Section 8)])[
  A 1200 kg car was moving at 25 m/s, and a constant friction force of 7500 N brought it to a stop. Let $d$ be the distance the car traveled. The friction force is opposite to the direction of motion, so its work is $W = -7500 d$. When the car has stopped, its kinetic energy is 0. By the work–energy theorem,
  $ 0 - 1 / 2 times 1200 times 25^2 = -7500 d quad "so" quad d = 375000 / 7500 = 50 "m". $
  This agrees with the answer to Problem 8.3 in Section 8. We found it without using the time at all.
]

#part[Forces that change with position]

#example(title: [An object attached to a spring])[
  On a frictionless floor, an object of mass $m$ is attached to a spring with spring constant $k$. We stretch the spring by $A$ from its natural length ($x = A$) and release the object from rest (Figure 9.1). We find the speed of the object when it passes the position $x$.

  The work done by the spring force $F = -k x$ from $A$ to $x$ is
  $ W = integral_A^x (-k s) dif s = [- k / 2 s^2]_A^x = k / 2 (A^2 - x^2) $
  (we used $s$ as the variable of integration). Recall that a definite integral is a signed area (Section 5). The work is the signed area under the $F$-$x$ graph from the initial position to the final position (Figure 9.1, right). While the spring is being stretched from 0 to $A$, the spring force is negative, so the work is the area of the triangle with a minus sign, $-k A^2 \/ 2$. When the object goes back from $A$ to 0, the direction of integration is reversed, so the work is $+k A^2 \/ 2$. This agrees with the formula above for $x = 0$.

  If $|x| < A$, then $W > 0$. From $A$ to 0, the spring force points in the direction of motion, so the work keeps increasing. After the object passes 0, the spring force is opposite to the direction of motion, and the work starts to decrease. Still, the work stays positive until the object reaches $x = -A$. Since the object starts from rest, the work–energy theorem gives
  $ 1 / 2 m v^2 = k / 2 (A^2 - x^2) quad "so" quad |v| = sqrt(k / m) sqrt(A^2 - x^2). $
  The speed is largest at the origin, $x = 0$, where it is $A sqrt(k \/ m)$. At $x = -A$ the speed is 0, and the object turns around there. For example, if $m = 0.5$~kg, $k = 200$~N/m, and $A = 0.1$~m, the largest speed is $sqrt(400) times 0.1 = 2$~m/s.
]

#zu([9.1], fig91, [Left: $x = 0$ is the position where the spring has its natural length. The spring force $F = -k x$ is opposite to the stretch $x$. Right: the graph of $F$ against $x$. The signed area of the shaded triangle, $-k A^2 \/ 2$, is the work done by the spring force while the spring is stretched from $0$ to $A$. When the object goes back from $A$ to 0, as in the example, the direction is reversed, so the work is $+k A^2 \/ 2$.])

In this example we did not find the position of the object as a function of time, and yet we found how fast the object is at each position. Even when it is hard to solve the equation of motion for the position as a function of time, we can calculate the work as an integral over position. This integral gives us the relation between speed and position.

#stuck[
  #qa(
    [In Step 1, why did we multiply the equation of motion by $v$? Could we multiply it by something else?],
    [When we multiply by $v$, the left-hand side becomes the derivative of $(1 \/ 2) m v^2$ with respect to time. On the right-hand side, $v$ is the derivative of $x$ with respect to time, so it plays the role of “the derivative of the inner function” in integration by substitution. Because we get both of these together, we could change the integral over time into an integral over position. If we multiply by something else, the equation is still correct, but we do not get both at the same time. For example, suppose that we do not multiply by anything and keep $m (dif v \/ upright(d) t) = F$. The left-hand side is the derivative of $m v$. But the right-hand side only becomes the integral of the force over time (Section 8), not an integral over position. When we work with equations of motion, we often look for something to multiply by that lets us integrate both sides neatly.],
  )
]

#summary[Multiply the equation of motion by $v$ and integrate: the change in kinetic energy $=$ the work $integral F dif x$. If the position determines the force, we get the relation between position and speed without finding the time.]

#part[Problems]

#exercise([9.1])[
  A box of mass 2 kg is at rest on a frictionless floor. You push the box horizontally with a constant force of 10 N and move it 4 m.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the work done by the push, and find the speed of the box when it has moved 4 m.],
    [(2) Now suppose that there is friction with the floor. A constant friction force of 4 N acts in the direction opposite to the motion. Find the speed of the box when it has moved 4 m.],
  )
]

#exercise([9.2])[
  On a frictionless floor, an object of mass 0.5 kg is attached to a spring with spring constant 50 N/m. You compress the spring by 0.2 m from its natural length ($x = -0.2$~m) and release the object from rest.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the work done by the spring force from $x = -0.2$~m to $x$.],
    [(2) Find the speed of the object when it passes $x = 0$ and when it passes $x = 0.1$~m.],
    [(3) Find the position where the object turns around.],
  )
]

#exercise([9.3])[
  A small object of mass 1 g (0.001 kg) is pushed away by another object, which is fixed at the origin. The repulsive force is inversely proportional to the square of the distance: $F(x) = 0.04 \/ x^2$ ($F$ in N, $x$ in m, $x > 0$). You release the small object from rest at $x = 0.1$~m. Ignore all other forces.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the speed of the small object when it passes $x = 0.2$~m.],
    [(2) As the small object moves farther and farther away, what value does its speed approach?],
  )
]

#exercise([9.4])[
  Answer the following questions about the example “Kicking a ball” in Section 8 ($m = 0.4$~kg, $F_0 = 1200$~N, $T = 0.01$~s).
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Calculate the work done by the force of the foot on the ball, using $W = integral_0^T F v dif t$. Check that this work equals the kinetic energy of the ball when the foot leaves it.],
    [(2) This force is determined by the time, not by the position. So we cannot directly use the method of Step 2, which replaced the integral over time with an integral over position. Why does the work–energy theorem still hold? In your explanation, show which equations in Steps 1 and 2 we should use.],
  )
]

#deepdive[
  In the spring example, put the work $W = (k \/ 2)(A^2 - x^2)$ into the equation for the kinetic energy. The result can be written as $(1 \/ 2) m v^2 + (1 \/ 2) k x^2 = (1 \/ 2) k A^2$. The left-hand side is a sum of quantities determined by the position and the speed of the object. The right-hand side is a constant that does not change during the motion. This “quantity that does not change” is what the conservation of mechanical energy is about. We study it in Section 10, “Potential Energy and Energy Conservation.” Also, now that we know the relation between speed and position, we can solve $dif x \/ upright(d) t = v(x)$ to find the position as a function of time. For the spring, we will see in Section 3 of Volume 2, “Derivatives of Trigonometric Functions,” that the answer is a trigonometric function.
]

#part[Topics and references]

#clear-check(
  ([Multiply the equation of motion by $v$, and derive the work–energy theorem using integration by substitution], [Steps 1 and 2, the work–energy theorem, Problem 9.4]),
  ([Explain the definitions, signs, and units of work and kinetic energy], [The definition, Reading the equation, Common misconception, Problem 9.1]),
  ([Find the speed, or the distance needed to stop, from the work under a constant force], [The example “The distance needed to stop,” Problem 9.1]),
  ([Integrate to find the work done by a force that changes with position, and find the relation between position and speed], [The example “An object attached to a spring,” Figure 9.1, Problems 9.2 and 9.3]),
)

#nextsec([Section 10: Potential Energy and Energy Conservation])[
  When a force is determined by the position alone, like the spring force or gravity, we can write its work as the difference between two values of a function of position. In the next section we define this function of position as the potential energy. Then we show that the sum of the potential energy and the kinetic energy is conserved.
]
