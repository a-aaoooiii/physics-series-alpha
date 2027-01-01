#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 10.1: energy diagram of a spring; only U <= E is allowed
#let fig101 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.6, 1.0)
  let U(x) = 0.5 * 2.6 * x * x
  let E = 2.2
  let xa = calc.sqrt(2 * E / 2.6)
  rect((-xa * sx, 0), (xa * sx, E * sy), fill: c.gray-l, stroke: none)
  xy-axes(x0: -1.9, x1: 1.9, y0: 0, y1: 3.4, sx: sx, sy: sy, xt: (), yt: (), xl: [$x$], yl: [energy])
  fplot(U, -1.55, 1.55, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  line((-1.9 * sx, E * sy), (1.9 * sx, E * sy), stroke: (paint: c.red, thickness: 1.1pt))
  content((1.9 * sx + 0.08, E * sy), anchor: "west", lab(fill: c.red)[$E$])
  content((1.25 * sx, U(1.55) * sy + 0.1), anchor: "south-west", lab(fill: c.blue)[$U(x) = k x^2 \/ 2$])
  let x1 = 0.55
  line((x1 * sx, 0), (x1 * sx, U(x1) * sy), stroke: (paint: c.blue, thickness: 2.2pt))
  line((x1 * sx, U(x1) * sy), (x1 * sx, E * sy), stroke: (paint: c.orange, thickness: 2.2pt))
  content((x1 * sx + 0.1, U(x1) * sy / 2), anchor: "west", lab(size: 8pt, fill: c.blue)[$U$])
  content((x1 * sx + 0.1, (U(x1) + E) / 2 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$K$])
  for s in (-1, 1) {
    line((s * xa * sx, 0), (s * xa * sx, E * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    circle((s * xa * sx, E * sy), radius: 0.07, fill: c.red, stroke: none)
  }
  content((-xa * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.red)[turning point $-A$])
  content((xa * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.red)[turning point $A$])
})

// Figure 10.2: potential energy of a repulsive force, and the closest approach
#let fig102 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.2, 0.55)
  let U(x) = 0.8 / x
  let E = 2.0
  rect((0, 0), (0.4 * sx, 5.0 * sy), fill: c.red-l, stroke: none)
  xy-axes(x0: 0, x1: 3.3, y0: 0, y1: 5.2, sx: sx, sy: sy, xt: (), yt: (), xl: [$x$], yl: [energy])
  fplot(U, 0.16, 3.2, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  line((0, E * sy), (3.3 * sx, E * sy), stroke: (paint: c.red, thickness: 1.1pt))
  content((3.3 * sx + 0.08, E * sy), anchor: "west", lab(fill: c.red)[$E$])
  content((0.75 * sx, U(0.75) * sy + 0.1), anchor: "south-west", lab(fill: c.blue)[$U = alpha \/ x$])
  let xm = 0.8 / E
  line((xm * sx, 0), (xm * sx, E * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle((xm * sx, E * sy), radius: 0.07, fill: c.red, stroke: none)
  content((xm * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.red)[$x_"min" = alpha \/ E$])
  arr((3.0 * sx, (E + 0.55) * sy), (1.6 * sx, (E + 0.55) * sy), color: c.orange)
  content((2.3 * sx, (E + 0.7) * sy), anchor: "south", lab(size: 8pt, fill: c.orange)[coming from far away])
})


#opener(no: 10, title: [Potential Energy and Energy Conservation], display: [Potential Energy and\ Energy Conservation], subtitle: [Energy that depends only on position, and a quantity that does not change])

#goals(
  [Build the #strong[potential energy] $U(x)$ from a force that depends only on position, and explain $F = -upright(d) U \/ upright(d) x$],
  [Derive the #strong[conservation of mechanical energy], and say when it holds],
  [Read an #strong[energy diagram], and find the #strong[turning points], the range in which the object can move, and its greatest speed],
)

#prereq[Section 3 (the chain rule), Section 5 (the fundamental theorem of calculus, the properties of definite integrals, and the fact that a function whose derivative is 0 is constant), Section 7 (the equation of motion), Section 9 (work, kinetic energy, and the work–energy theorem) (reviewed in the Background box below).]

#part[Context]

In the spring example of Section 9, the work–energy theorem gave us $(1 \/ 2) m v^2 = (k \/ 2)(A^2 - x^2)$. If we move the $x$ term to the left-hand side, we get $(1 \/ 2) m v^2 + (1 \/ 2) k x^2 = (1 \/ 2) k A^2$. The right-hand side is a constant that does not change during the motion. When some quantity stays the same during a motion, the motion becomes much easier to understand. Once we calculate the value of this quantity at the start, we can calculate the speed at any position, and we also know how far the object can go.

For a force depending only on position in one dimension, integration defines the #strong[potential energy]. Its sum with kinetic energy is conserved.

#recall(src: [Sections 5 and 9])[
  - Work: when an object moves from $x_1$ to $x_2$, a force $F(x)$ that depends only on position does the work $W = integral_(x_1)^(x_2) F(x) dif x$.
  - Work–energy theorem: $(1 \/ 2) m v_2^2 - (1 \/ 2) m v_1^2 = W$.
  - Fundamental theorem (part 2): if $f$ is a function that varies smoothly, then $(dif \/ upright(d) x) integral_a^x f(s) dif s = f(x)$.
  - For definite integrals, $integral_a^b f dif s + integral_b^c f dif s = integral_a^c f dif s$, whatever the order of $a$, $b$, and $c$ (we agreed that $integral_b^a = -integral_a^b$).
]

#part[Potential energy]

#step(1, [Write the work as a difference of a function of position])[
  Choose one reference position $x_0$, and build the function of position
  $ U(x) = - integral_(x_0)^x F(s) dif s. $
  Now rewrite the work from $x_1$ to $x_2$ so that it goes through $x_0$. We use the rule from Section 5 ($integral_a^b + integral_b^c = integral_a^c$, whatever the order of $a$, $b$, and $c$):
  $ W = integral_(x_1)^(x_2) F dif x = integral_(x_0)^(x_2) F dif x - integral_(x_0)^(x_1) F dif x = - U(x_2) + U(x_1). $
  The work does not depend on how the object moves in between. It depends only on a difference: the first value of $U$ minus the last value of $U$.
]

#definition(title: [Definition: Potential energy])[
  For a force $F(x)$ that depends only on position, we call
  $ U(x) = - integral_(x_0)^x F(s) dif s $
  the #strong[potential energy] of this force. Here $x_0$ is the reference position, where $U = 0$. You can choose it freely. The unit is J. When the object moves from $x_1$ to $x_2$, the force does the work $W = U(x_1) - U(x_2)$.
]

What does the minus sign in front of the integral mean? Suppose we carry an object slowly from the reference position to $x$, against the force. To do this, we keep applying a force $-F$, which has the same magnitude as the force $F$ and the opposite direction. The work we do is $integral_(x_0)^x (-F) dif s = U(x)$. So we can read the potential energy as stored work: the work we did to carry the object to that position against the force. The energy is stored in the stretched or compressed spring, or in the object and the Earth, which attract each other. The position itself does not store anything.

#step(2, [Get the force back from the potential energy])[
  The potential energy $U(x) = - integral_(x_0)^x F(s) dif s$ is an integral whose upper limit moves. So, by the fundamental theorem (part 2), differentiating it with respect to $x$ gives
  $ F(x) = - (dif U) / (dif x). $
  The slope of the potential energy determines the force, and the force acts in the direction in which $U$ decreases. If you change the reference position $x_0$, a constant is added to $U$. The derivative of a constant is 0, so the force does not change.
]

#readeq[
  - #strong[Meaning]: Think of the graph of $U(x)$ as a hill. The force acts downhill, and the steeper the hill, the stronger the force.
  - #strong[Sign]: Where $U$ goes up to the right ($dif U \/ upright(d) x > 0$), the force is in the negative direction. At the lowest point of $U$, $F = 0$.
  - #strong[Units]: We differentiate $U$ (J $= "N" dot "m"$) with respect to $x$ (m), so the unit is N.
  - #strong[Check]: Take the gravitational potential energy from high school physics, $m g x$ (vertically upward is positive). Differentiating it gives $F = -m g$, which is the force of gravity again.
]

#analogy[
  Thinking of the graph of $U(x)$ as a hill gives the correct direction of the force (downhill). It also gives the correct position where the object turns around (where the height of the hill is $E$). But the object moves only along the $x$-axis. It does not go up and down along the curve of the graph. The vertical axis shows energy, not height. A ball that slides on a real hill moves diagonally, along the surface of the hill. So the time it takes to turn around, for example, is not the same as for the object in this section.
]

#example(title: [The potential energy of different forces])[
  (1) Gravity near the ground: take vertically upward as positive. Then $F = -m g$. With $x_0 = 0$ as the reference position,
  $ U(x) = - integral_0^x (-m g) dif s = m g x. $
  This is the gravitational potential energy.

  (2) The spring force: $F = -k x$. Take the position where the spring has its natural length, $x_0 = 0$, as the reference position. Then
  $ U(x) = - integral_0^x (-k s) dif s = 1 / 2 k x^2. $

  (3) A repulsive force that is inversely proportional to the square of the distance: $F = alpha \/ x^2$, where $x > 0$ and $alpha > 0$ is a constant (we read $alpha$ as “alpha”). Take the reference position very far away ($x_0 -> infinity$). Then
  $ U(x) = - integral_infinity^x alpha / s^2 dif s = integral_x^infinity alpha / s^2 dif s = [- alpha / s]_x^infinity = alpha / x $
  (here $integral_infinity^x$ means the limit of $integral_X^x$ as $X -> infinity$). The closer the object is to the origin, the larger $U$ is. The force acts downhill, that is, in the direction away from the origin.
]

#part[Conservation of mechanical energy]

#step(3, [Rearrange the work–energy theorem])[
  Suppose that the net force on an object depends only on its position, $F(x) = -upright(d) U \/ upright(d) x$. Put $W = U(x_1) - U(x_2)$ into the work–energy theorem:
  $ 1 / 2 m v_2^2 - 1 / 2 m v_1^2 = U(x_1) - U(x_2). $
  Move $-U(x_2)$ from the right-hand side to the left-hand side, and move $-(1 \/ 2) m v_1^2$ from the left-hand side to the right-hand side. This gives
  $ 1 / 2 m v_2^2 + U(x_2) = 1 / 2 m v_1^2 + U(x_1). $
  Whichever two times we choose, the sum of the kinetic energy and the potential energy is the same.
]

We can also check this by differentiating with respect to time. Let $E = (1 \/ 2) m v^2 + U(x)$. By the chain rule, $dif U(x(t)) \/ upright(d) t = (dif U \/ upright(d) x) v = -F v$, so
$ (dif E) / (dif t) = m v (dif v) / (dif t) - F v = v (m a - F) = 0. $
As long as the equation of motion $m a = F$ holds, $E$ does not change. (Recall from Section 5 that a function whose derivative is 0 everywhere is constant.)

#theorem(title: [Conservation of mechanical energy])[
  When the net force on an object depends only on its position, $F(x) = -upright(d) U \/ upright(d) x$, the quantity
  $ E = 1 / 2 m v^2 + U(x) $
  is constant during the motion. We call $E$ the mechanical energy, and we call this law the #strong[conservation of mechanical energy].
]

#readeq[
  - #strong[Meaning]: During the motion, kinetic energy and potential energy are exchanged, and their sum does not change. When $U$ goes down, $K$ goes up by the same amount.
  - #strong[Sign]: The kinetic energy $K = (1 \/ 2) m v^2$ cannot be negative, so $U <= E$ (see Step 4 below). Depending on how you choose the reference position, $U$ and $E$ can be negative.
  - #strong[Units]: Every term is in J.
  - #strong[Check]: For a spring, we get $(1 \/ 2) m v^2 + (1 \/ 2) k x^2 = (1 \/ 2) k A^2$. This is the result of the spring example in Section 9.
]

#misread[
  “Mechanical energy is conserved in every motion.” The friction force from a floor acts opposite to the direction in which the object moves. When the direction of motion changes, the direction of the force changes too, so position alone does not determine this force. We cannot build a potential energy for such a force, and when friction acts, the mechanical energy decreases (the lost energy becomes heat). Under a force that changes with time, such as the force in “Kicking a ball” in Section 8, mechanical energy is not always conserved either. (In “Kicking a ball,” it increases by the work done by the force from the foot.)
]

#example(title: [The height of a ball thrown straight up, from energy])[
  If we ignore air resistance, the only force on a ball thrown straight up is gravity, $-m g$. This is a force that depends only on position, so the mechanical energy is conserved. Take vertically upward as positive, and let $x = 0$ be the position where the ball is thrown. At the instant of the throw, $E = (1 \/ 2) m v_0^2 + m g dot 0$. At the highest point, $x = h$, the velocity is 0, so $E = 0 + m g h$. These two values are equal, so
  $ h = v_0^2 / (2 g). $
  For $v_0 = 19.6$~m/s, this gives $h = 19.6^2 \/ 19.6 = 19.6$~m, which agrees with the example in Section 8.
]

#part[Energy diagrams and turning points]

#step(4, [Read the range in which the object can move])[
  The kinetic energy $(1 \/ 2) m v^2$ cannot be negative. So, from the conservation of mechanical energy,
  $ U(x) = E - 1 / 2 m v^2 <= E. $
  The object can move only where its potential energy is $E$ or less. Draw the graph of $U(x)$, and add a horizontal line at the height $E$. This picture is called an #strong[energy diagram]. The range in which the graph is below the line is the range in which the object can move (Figure 10.1). Sometimes the range $U(x) <= E$ is split into several separate parts. In that case, the object moves only within the part where it starts. To reach another part, it would have to pass through a place where $U > E$, and there its kinetic energy would be negative.
]

In Sections 1 and 2 we found when and where an object turns around, from its position as a function of time and from the sign of its velocity. Here we find that position from conservation of energy.

#definition(title: [Definition: Turning point])[
  At a position where $U(x) = E$, the speed is 0. If the force $F = -upright(d) U \/ upright(d) x$ is not 0 there, the object turns around at that position. We call this position a #strong[turning point].
]

At a turning point the velocity is 0, but the force $F = -upright(d) U \/ upright(d) x$ is usually not 0. The force points downhill, that is, toward the inside of the range in which the object can move. So the object does not stay at rest there, but turns around. This is how the cart turned around in Sections 2 and 4, expressed in terms of energy. A position where the force is also 0 is an exception. If the bottom of a valley of $U$ is exactly at the height $E$, the object stays at rest there. If the top of a hill of $U$ is exactly at the height $E$, the object moves more and more slowly as it approaches the top, and it neither turns around nor goes over.

#zu([10.1], fig101, [The energy diagram of a spring. The object can move only in the range $U(x) <= E$ (gray). At each position, take away $U$ (blue) from the total height $E$. What is left (orange) is the kinetic energy $K$. The points where $U = E$ are the turning points. For a spring, they are at $x = plus.minus A$, where $(1 \/ 2) k A^2 = E$. ($A$ is the length by which the spring was stretched at the start in the example in Section 9.)])

#example(title: [The distance of closest approach])[
  A small object of mass $m$ feels a repulsive force $F = alpha \/ x^2$ from an object fixed at the origin. The small object comes from far away and moves straight toward the origin. Let $v_infinity$ be its speed when it is still very far away ($x -> infinity$). As $x -> infinity$, $U = alpha \/ x$ approaches 0, so $E = (1 \/ 2) m v_infinity^2$. At the closest position, $x_"min"$, the speed is 0. So from $U(x_"min") = E$,
  $ alpha / x_"min" = 1 / 2 m v_infinity^2 quad "so" quad x_"min" = (2 alpha) / (m v_infinity^2) $
  (Figure 10.2). The faster the object approaches, the closer it gets. If the speed is twice as large, the distance of closest approach becomes $1 \/ 4$ as large.
]

#zu([10.2], fig102, [The potential energy of a repulsive force, $U = alpha \/ x$. An object with mechanical energy $E$ approaches from far away and turns around at $x_"min"$, where $U = E$. It cannot go any closer to the origin (the shaded range).])

#stuck[
  #qa(
    [If we change the reference position of the potential energy, the value of $E$ changes too. Can we still say that the energy is “conserved”?],
    [Yes, we can. When you change the reference position, the same constant $C$ is added to $U$ at every position, so the same $C$ is added to $E$. It is still true that $E$ is constant during the motion. The value of $E$ itself has no physical meaning. What has physical meaning is a difference, such as the difference in $U$ between two positions, or $E - U(x) = (1 \/ 2) m v^2$. The turning points do not change either, because the same $C$ is added to both sides of $U(x) = E$.],
  )
]

#summary[If the net force depends only on position, $F = -upright(d) U \/ upright(d) x$, then $(1 \/ 2) m v^2 + U(x)$ is constant. The object moves only in the range $U <= E$, and it turns around at the turning points, where $U = E$.]

#part[Problems]

#exercise([10.1])[
  A mass $m$ hangs from a spring with spring constant $k$ and moves vertically. Take vertically upward as positive, and let $x = 0$ be the position of the mass when the spring has its natural length. The net force on the mass is then $F(x) = -k x - m g$.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the potential energy $U(x)$, with $x_0 = 0$ as the reference position. Then check that $-upright(d) U \/ upright(d) x$ gives $F(x)$ again.],
    [(2) Find the position where the force is 0 (the equilibrium position), and show that $U(x)$ is smallest there.],
  )
]

#exercise([10.2])[
  An object of mass 0.2 kg is on a smooth, frictionless floor and is attached to a spring with spring constant 80 N/m. It passed through the position $x = 0.05$~m at a speed of 1 m/s ($x = 0$ is the position where the spring has its natural length).
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Calculate the mechanical energy $E$.],
    [(2) Find the positions of the turning points and the greatest speed.],
    [(3) Now suppose that there is friction on the floor, and that a friction force of constant magnitude acts opposite to the direction of motion. Which part of the reasoning in (1) and (2) can we no longer use? Give a reason for your answer.],
  )
]

#exercise([10.3])[
  In the situation of Figure 10.2, let $alpha = 0.04 "J" dot "m"$ and $m = 0.001$~kg.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) The speed very far away (the value that the speed approaches as $x -> infinity$) is 10 m/s. Find the distance of closest approach.],
    [(2) How does the object move after its closest approach? What value does its speed approach as it moves very far away again?],
  )
]

#exercise([10.4])[
  An object of mass 2 kg moves along a straight line. Its potential energy is $U(x) = x^3 - 3 x$ ($U$ in J, $x$ in m).
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the force $F(x)$. Then find the positions where the force is 0 and the value of $U$ at each of them.],
    [(2) An object with $E = 0$ is near $x = 1$. Find the range in which it can move (between two turning points) and its greatest speed.],
    [(3) An object starts near $x = 1$ and moves farther and farther away to the left without limit. For this to happen, $E$ must be greater than a certain value. What is this value?],
  )
]

#deepdive[
  In one dimension, we can always build a potential energy for a force that depends only on position. In a plane or in space, the situation is different. There, some forces have no potential energy even though they depend only on position. Section 10 of Volume 4, “Conservative Forces and Potential Energy,” explains which forces have one. Energy diagrams and turning points also appear in Section 5 of Volume 6, “The Effective Potential,” where we study the orbits of planets.
]

#part[Topics and references]

#clear-check(
  ([Build a potential energy from a force that depends only on position, and check that $F = -upright(d) U \/ upright(d) x$], [Steps 1 and 2, the example “The potential energy of different forces,” Problem 10.1]),
  ([Derive the conservation of mechanical energy, and name cases in which it does not hold (friction, a force that depends on time)], [Step 3, the conservation of mechanical energy, the common misconception, Problem 10.2(3)]),
  ([Use the conservation of mechanical energy to find the speed at a given position, the highest point, or the distance of closest approach], [The examples “The height of a ball thrown straight up, from energy” and “The distance of closest approach,” Problems 10.2 and 10.3]),
  ([Read the range in which an object can move, and its turning points, from an energy diagram], [Step 4, the definition of a turning point, Figures 10.1 and 10.2, Problem 10.4]),
)

#nextsec([Volume 2: Taylor Expansion and Approximation])[
  Motion and energy calculations here use polynomials and combinations of powers of $t$, including $t^(1 \/ 2)$ and $t^(-2)$. Volume 2 develops derivatives and approximations for trigonometric functions in spring motion and exponentials in motion with linear drag.
]
