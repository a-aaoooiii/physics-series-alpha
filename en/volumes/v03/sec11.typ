#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 11.1: U(x) = x^4 - 2x^2 and the second-order approximations (parabolas) at the equilibrium points
#let fig111 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.6, 1.05)
  let wl(body, col) = box(fill: white, inset: 1.2pt, lab(size: 8pt, fill: col, body))
  xy-axes(x0: -1.75, x1: 1.75, y0: -1.4, y1: 1.6, sx: sx, sy: sy, xt: (-1, 1), yt: (-1, 1), xl: [$x$], yl: [$U$])
  fplot(x => calc.pow(x, 4) - 2 * x * x, -1.62, 1.62, sx: sx, sy: sy, n: 200, stroke: (paint: c.ink, thickness: 1.3pt))
  fplot(x => -1 + 4 * calc.pow(x - 1, 2), 0.55, 1.45, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.0pt, dash: "dashed"))
  fplot(x => -2 * x * x, -0.55, 0.55, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 1.0pt, dash: "dashed"))
  circle((sx, -sy), radius: 0.07, fill: c.blue, stroke: none)
  circle((-sx, -sy), radius: 0.07, fill: c.blue, stroke: none)
  circle((0, 0), radius: 0.07, fill: c.red, stroke: none)
  content((0.12, 0.18), anchor: "south-west", wl([unstable], c.red))
  content((sx, -sy - 0.15), anchor: "north", wl([stable], c.blue))
  content((-sx, -sy - 0.15), anchor: "north", wl([stable], c.blue))
})

// Figure 11.2: a wooden board floating in water
#let fig112 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((-2.8, -2.1), (2.8, 0), fill: c.blue-l, stroke: none)
  line((-2.8, 0), (2.8, 0), stroke: (paint: c.blue, thickness: 0.9pt))
  content((2.75, 0.06), anchor: "south-east", lab(size: 8pt, fill: c.blue)[water surface])
  rect((-0.9, -1.0), (0.9, 0.55), fill: c.orange-l, stroke: (paint: c.orange, thickness: 1.0pt))
  content((-1.05, 0.38), anchor: "east", lab(size: 8pt, fill: c.orange, w: 2.5cm, al: right)[board \ (area $S$, mass $m$)])
  line((1.2, 0), (1.2, -1.0), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  line((0.95, -1.0), (1.3, -1.0), stroke: (paint: c.sub, thickness: 0.4pt))
  content((1.3, -0.5), anchor: "west", lab(size: 8pt)[$d$])
  line((0, -1.85), (0, -1.0), stroke: (paint: c.green, thickness: 1.2pt), mark: (end: "stealth", fill: c.green, scale: 0.5))
  content((0.12, -1.5), anchor: "west", lab(size: 8pt, fill: c.green)[buoyant force $rho S d g$])
})

#opener(no: 11, title: [Small Oscillations about an Equilibrium Point], subtitle: [At equilibrium, for $U''(x_0) > 0$ the linearized motion is harmonic. For $U''(x_0) = 0$ the test is inconclusive])

#goals(
  [Find the equilibrium points from the potential energy, and determine the #strong[stability of equilibrium] from the sign of $U''$],
  [Expand the potential energy to second order about a stable equilibrium point (the #strong[small-oscillation approximation]), and find the angular frequency $sqrt(U''(x_0) \/ m)$],
  [Use the next term of the expansion to estimate the range of amplitudes in which the approximation works, and explain why the displacement from an unstable equilibrium point grows exponentially],
)

#prereq[Section 5 (simple harmonic motion) and Section 6 (the growing solution $upright(e)^(kappa t)$, the inverted pendulum). From earlier volumes: Volume 1, Section 10 (potential energy, energy diagrams); Volume 2, Section 4 (Taylor expansion, motion near a valley of the potential energy); Volume 2, Section 8 (the equation of motion of a pendulum, the error of the small-angle approximation). These are reviewed in the Background box below and in the text.]

#part[Context]

Springs, pendulums, vibrations of atoms in molecules and crystals, and vertical oscillations of floating bodies involve different forces. Their linearized equations can have the same form.

The example “Near a valley of the potential energy” in Section 4 of Volume 2 gives the quadratic Taylor approximation. Positive curvature gives a linear restoring force. Negative curvature gives instability. If the second derivative vanishes, higher orders determine the motion.

#recall(src: [Sections 5 and 6; Volume 1, Section 10; Volume 2, Section 4])[
  - Potential energy (Volume 1, Section 10): for a force that depends only on position, $F = -upright(d) U \/ upright(d) x$. The mechanical energy $E = (1 \/ 2) m v^2 + U(x)$ is constant, and the object moves only in the range $U(x) <= E$ (the energy diagram).
  - Taylor expansion (Volume 2, Section 4): about $x = x_0$, we can expand $U(x)$ as
    $ U(x) approx U(x_0) + U'(x_0)(x - x_0) + (U''(x_0)) / 2 (x - x_0)^2 + (U'''(x_0)) / 6 (x - x_0)^3. $
  - Simple harmonic motion (Section 5): the solution of $xi'' = -omega^2 xi$ is $a cos (omega t - phi)$. The period is $2 pi \/ omega$, and the frequency is $f = omega \/ (2 pi)$.
  - Growing solutions (Section 6): the general solution of $xi'' = kappa^2 xi$ ($kappa > 0$) is $C_1 upright(e)^(kappa t) + C_2 upright(e)^(-kappa t)$.
]

#part[Equilibrium points and their stability]

Suppose that the force is 0 at a position $x_0$, that is, $U'(x_0) = 0$. If we place an object there at rest, it does not move. We call such a position an #strong[equilibrium point]. It is the same as the “equilibrium position” of Section 5. In an energy diagram, an equilibrium point is at the bottom of a valley or at the top of a hill in the graph of the potential energy.

#step(1, [Expand about the equilibrium point])[
  Let $xi = x - x_0$ be the displacement from the equilibrium point. Expand $U$ about $x_0$ to second order in $xi$. Since $U'(x_0) = 0$,
  $ U(x) approx U(x_0) + 1 / 2 U''(x_0) xi^2. $
  The force is $F = -upright(d) U \/ upright(d) x approx -U''(x_0) xi$, so the equation of motion is
  $ m (dif^2 xi) / (dif t^2) = - U''(x_0) xi. $
  The sign of $U''(x_0)$ decides what kind of motion we get.
]

If $U''(x_0) > 0$ (the bottom of a valley), set $omega = sqrt(U''(x_0) \/ m)$. Then $xi'' = -omega^2 xi$, and the object moves in simple harmonic motion about the equilibrium point. When the object is displaced, it is pulled back. If $U''(x_0) < 0$ (the top of a hill), set $kappa = sqrt(-U''(x_0) \/ m)$. Then $xi'' = kappa^2 xi$, and the displacement grows as the exponential function $upright(e)^(kappa t)$, as for the inverted pendulum in Section 6.

#definition(title: [Definition: Stability of equilibrium])[
  Move an object slightly away from an equilibrium point. If the object stays near the equilibrium point as it moves, we say that the equilibrium point is stable. If the displacement becomes larger and larger, we say that the equilibrium point is unstable. Whether an equilibrium point is stable or unstable is called the #strong[stability of equilibrium]. The equilibrium point is stable if $U''(x_0) > 0$, and unstable if $U''(x_0) < 0$.
]

#definition(title: [Definition: Small-oscillation approximation])[
  Near a stable equilibrium point $x_0$, we expand the potential energy to second order in the displacement $xi = x - x_0$. We then treat the motion as simple harmonic motion with the angular frequency
  $ omega = sqrt((U''(x_0)) / m). $
  This approximation is called the #strong[small-oscillation approximation].
]

#readeq[
  - #strong[Meaning]: The amount of bending at the bottom of the valley, $U''(x_0)$, plays the role of the spring constant. The more sharply the valley bends, the faster the oscillation, as for a stronger spring.
  - #strong[Sign]: If $U''(x_0) < 0$, the expression under the square root is negative, and $omega$ is not a real number. In that case there is no oscillation, and the displacement grows (unstable). If $U''(x_0) = 0$, the second-order term does not decide the motion (see “Related topics”).
  - #strong[Units]: The unit of $U''$ is J/m², that is, N/m, the same as the unit of a spring constant. The unit of $U'' \/ m$ is 1/s².
  - #strong[Check]: For a spring, $U = k x^2 \/ 2$ and $U'' = k$, so we get back $omega = sqrt(k \/ m)$.
]

#zu([11.1], fig111, [The graph of $U(x) = x^4 - 2 x^2$ (black). The points $x = plus.minus 1$ are the bottoms of valleys, and they are stable (blue points). The point $x = 0$ is the top of a hill, and it is unstable (red point). The dashed lines show the second-order approximations about the equilibrium points. At the bottom of the valley $x = 1$, this is $-1 + 4 (x - 1)^2$, a parabola that opens upward (blue), the same form as for a spring. At the top of the hill $x = 0$, it is $-2 x^2$, a parabola that opens downward (red).])

#example(title: [A potential energy with two valleys])[
  An object of mass 1 kg moves along a straight line. The force on the object is given by the potential energy $U(x) = x^4 - 2 x^2$ ($U$ in J, $x$ in m) (Figure 11.1). The derivatives are
  $ U'(x) = 4 x^3 - 4 x = 4 x (x - 1)(x + 1), quad U''(x) = 12 x^2 - 4. $
  The equilibrium points are the solutions of $U'(x) = 0$, which are $x = -1, 0, 1$. Since $U''(plus.minus 1) = 8 > 0$, the points $x = plus.minus 1$ are stable. Since $U''(0) = -4 < 0$, the point $x = 0$ is unstable. For small oscillations about $x = 1$, the angular frequency is $omega = sqrt(8 \/ 1) approx 2.8$~rad/s, and the period is $2 pi \/ omega approx 2.2$~s. If the object is displaced slightly from $x = 0$, the displacement grows as $upright(e)^(2 t)$ ($kappa = sqrt(4 \/ 1) = 2$~1/s).
]

#part[Examples of small oscillations]

#step(2, [Look at the pendulum again, now with its potential energy])[
  For a pendulum of length $ell$, we describe the position of the bob by the length along the circle, $s = ell theta$. The height above the lowest point is $ell (1 - cos theta)$, so $U(s) = m g ell (1 - cos (s \/ ell))$. In Section 8 of Volume 2 we saw that the equation of motion along the circle is $m s'' = -m g sin theta$. (The tension of the string is perpendicular to the circle, so it does not appear.) Since $-upright(d) U \/ upright(d) s = -m g sin (s \/ ell)$, we can write this equation as $m s'' = -upright(d) U \/ upright(d) s$. This has the same form as for motion along a straight line. So the method of this section works without any change if we use $s$ in place of $x$. Differentiating twice with respect to $s$ gives $U''(s) = (m g \/ ell) cos (s \/ ell)$, so $U''(0) = m g \/ ell$. In the small-oscillation approximation, the angular frequency is
  $ omega = sqrt((U''(0)) / m) = sqrt(g / ell). $
  This is the same value that we found from the equation of motion in Section 5. Now replace the string with a light rod, as in Section 6. At the position straight up ($theta = pi$), $U''$ is negative, $-m g \/ ell$, so this equilibrium point is unstable. (A string cannot push, so the bob of a pendulum with a string cannot stay at rest straight up.)
]

#example(title: [The up-and-down motion of a floating board])[
  A wooden board of cross-sectional area $S$ and mass $m$ floats in water of density $rho$ (the mass per 1 m³). The board is under the water to a depth $d$ (Figure 11.2). We ignore the drag of the water, and also the surrounding water that moves together with the board. The force with which the water pushes the board up is called the buoyant force. As you learn in high school physics, the buoyant force is equal to the weight of the water that the board pushes aside, $rho S d g$. At equilibrium, $rho S d g = m g$. Take downward as positive, and suppose that the board goes down farther by $xi$ from the equilibrium position. The buoyant force increases by $rho S g xi$. The net force of gravity and the buoyant force is then $m g - rho S (d + xi) g = -rho S g xi$, which pushes the board back. The potential energy of this force is $U(xi) = rho S g xi^2 \/ 2$ (with the equilibrium position as the reference position), and $U''(0) = rho S g$ plays the role of the spring constant. The equation of motion is $m xi'' = -rho S g xi$. Using $m = rho S d$, we get
  $ omega = sqrt((rho S g) / m) = sqrt(g / d). $
  For a board that is under the water to a depth of 10 cm, $omega = sqrt(9.8 \/ 0.10) approx 9.9$~rad/s, and the period is about 0.63 s.
]

#zu([11.2], fig112, [A floating board. At equilibrium, the buoyant force $rho S d g$ (green) for the depth $d$ balances gravity. When the board goes down farther by $xi$, the buoyant force increases by $rho S g xi$ and pushes the board back.])

#part[The range in which the approximation works]

#step(3, [Compare with the next term of the expansion])[
  The approximation up to second order works when the next term of the expansion, the third-order term, is much smaller than the second-order term. Take the ratio of the third-order term $(U'''(x_0) \/ 6) xi^3$ to the second-order term $(U''(x_0) \/ 2) xi^2$:
  $ abs((U'''(x_0) xi^3 \/ 6) / (U''(x_0) xi^2 \/ 2)) = (abs(U'''(x_0)) thin abs(xi)) / (3 U''(x_0)). $
  So the condition is that the amplitude $abs(xi)$ is much smaller than $3 U''(x_0) \/ abs(U'''(x_0))$.
]

In the example “A potential energy with two valleys,” take $x_0 = 1$. From $U'''(x) = 24 x$ we get $U'''(1) = 24$, so $3 times 8 \/ 24 = 1$. If the amplitude is much smaller than 1 m, we can treat the motion as simple harmonic motion. This length of 1 m is the distance from the bottom of the valley, $x = 1$, to the top of the hill, $x = 0$. When the amplitude gets close to this distance, the object comes so close to the top that a small difference decides whether it goes over the hill. Its motion is then completely different from simple harmonic motion. If $U$ is symmetric about the equilibrium point, as for a pendulum, then $U''' = 0$, and we compare with the fourth-order term instead. For a pendulum, this is the fourth-order term in $U = m g ell (1 - cos theta) approx m g ell (theta^2 \/ 2 - theta^4 \/ 24)$. Differentiating this term with respect to $s = ell theta$ gives the error in the force, $m g theta^3 \/ 6$. It comes from the same error, $theta^3 \/ 6$, that we saw for $sin theta approx theta$ in Section 8 of Volume 2.

#misread[
  A particle placed exactly at rest at an equilibrium remains there. Near a maximum with negative curvature, the linearized solution has a growing component proportional to $upright(e)^(kappa t)$. A small displacement from rest excites this component, as for a pencil balanced on its tip.
]

#summary[An equilibrium point with $U''(x_0) > 0$ is stable. The linearized motion is simple harmonic with angular frequency $sqrt(U''(x_0) \/ m)$. If $U''(x_0) < 0$, the equilibrium point is unstable, and the displacement grows exponentially.]

#part[Problems]

#exercise([11.1])[
  An object of mass 1.5 kg moves under the force given by the potential energy $U(x) = x^3 - 3 x$ ($U$ in J, $x$ in m).
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the equilibrium points, and determine whether each one is stable or unstable.],
    [(2) Find the period of small oscillations about the stable equilibrium point.],
    [(3) How does the displacement from the unstable equilibrium point grow with time?],
  )
]

#exercise([11.2])[
  A wooden board floats in water. Its cross-sectional area is 0.010 m², and its mass is 0.60 kg. The density of water is $1.0 times 10^3 space "kg/m"^3$, and $g = 9.8 space "m/s"^2$.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) At equilibrium, to what depth in meters is the board under the water?],
    [(2) The board is pushed down slightly and released. Find the period of its up-and-down motion.],
  )
]

#exercise([11.3])[
  The potential energy between two atoms is given as a function of the distance $r$ between them by
  $ U(r) = epsilon ((r_0 / r)^12 - 2 (r_0 / r)^6), $
  where $epsilon$ and $r_0$ are positive constants. Assume that one of the atoms does not move.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Show that $r = r_0$ is an equilibrium point and that $U(r_0) = -epsilon$.],
    [(2) Show that $U''(r_0) = 72 epsilon \/ r_0^2$, and check that the equilibrium point is stable.],
    [(3) Let $epsilon = 1.0 times 10^(-21)$~J and $r_0 = 3.0 times 10^(-10)$~m, and let the mass of the moving atom be $6.6 times 10^(-26)$~kg. Find the frequency $f$ of small oscillations.],
  )
]

#exercise([11.4])[
  Consider $U(x) = x^3 - 3 x$ from Problem 11.1. Use the method of Step 3 to estimate the range of amplitudes in which the small-oscillation approximation about the stable equilibrium point works. Also, what is the ratio of this length to the distance from the stable equilibrium point to the unstable equilibrium point?
]

#deepdive[
  When $U''(x_0) = 0$, there is no second-order term, and the terms of third order or higher determine the motion. For example, at the bottom of the valley of $U = c x^4$ ($c > 0$), the object oscillates, but the period depends on the amplitude, and the motion is not simple harmonic motion. What if several objects exert forces on one another? We study their small oscillations in Section 4 of Volume 13, “General Theory of Small Oscillations,” where we extend the idea of this section to many dimensions. We also use the same idea of stability for the circular orbit of a planet: if the orbit is shifted slightly, does the planet stay near the original circle? We study this question in Section 8 of Volume 6, “Stability of Circular Orbits.”
]

#part[Topics and references]

#clear-check(
  ([Find the equilibrium points, and determine their stability from the sign of $U''$], [Step 1 and the paragraph after it, the definition of the stability of equilibrium, Figure 11.1, the example “A potential energy with two valleys,” Problem 11.1(1)]),
  ([Find the angular frequency and the period with the small-oscillation approximation], [The definition of the small-oscillation approximation, Reading the equation, Step 2, the example “The up-and-down motion of a floating board,” Problems 11.1(2), 11.2, and 11.3]),
  ([Estimate the range of amplitudes in which the approximation works], [Step 3 and the paragraph after it, Problem 11.4]),
  ([Explain why the displacement from an unstable equilibrium point grows exponentially], [The paragraph after Step 1, Common misconception, Problem 11.1(3)]),
)

#nextsec([Volume 4: Vectors, Partial Derivatives, and Motion])[
  Volume 4 uses vectors and partial derivatives for motion in three dimensions, including projectile motion and circular motion in a plane. Work and potential energy from Volume 1 extend to three dimensions.
]
