#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 8.1: a pendulum. Gravity split into components along the circle and along the string
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 3.2
  let th = 32
  let (sn, cs) = (calc.sin(th * 1deg), calc.cos(th * 1deg))
  let P = (L * sn, -L * cs)
  line((-1.0, 0), (1.2, 0), stroke: (paint: c.sub, thickness: 1.2pt))
  for k in range(9) { line((-1.0 + k * 0.25, 0), (-1.0 + k * 0.25 + 0.18, 0.18), stroke: (paint: c.sub, thickness: 0.5pt)) }
  line((0, 0), (0, -L - 0.05), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, 0), P, stroke: (paint: c.ink, thickness: 0.9pt))
  content((P.at(0) / 2 + 0.12, P.at(1) / 2), anchor: "west", lab[$ell$])
  arc((0, 0), start: -90deg, stop: (-90 + th) * 1deg, radius: 1.0, anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt))
  content((0.28, -1.12), anchor: "north", lab(size: 8pt, fill: c.red)[$theta$])
  arc((0, 0), start: -90deg, stop: (-90 + th) * 1deg, radius: L, anchor: "origin", stroke: (paint: c.blue, thickness: 1.2pt))
  content((0.62, -L + 0.3), anchor: "south", lab(size: 8pt, fill: c.blue)[$s = ell theta$])
  circle(P, radius: 0.15, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  let G = 1.9
  let Gt = (P.at(0) - G * sn * cs, P.at(1) - G * sn * sn)
  let Gr = (P.at(0) + G * cs * sn, P.at(1) - G * cs * cs)
  let Gg = (P.at(0), P.at(1) - G)
  line(Gt, Gg, stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line(Gr, Gg, stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line(P, Gr, stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P, Gg, stroke: (paint: c.red, thickness: 1.0pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
  content((Gg.at(0), Gg.at(1) - 0.08), anchor: "north", lab(size: 8pt, fill: c.red)[$m g$])
  line(P, Gt, stroke: (paint: c.green, thickness: 1.3pt), mark: (end: "stealth", fill: c.green, scale: 0.45))
  content((Gt.at(0) - 0.04, Gt.at(1) - 0.1), anchor: "north-east", lab(size: 8pt, fill: c.green)[$m g sin theta$])
})

// Figure 8.2: sin θ and θ
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (3.0, 3.0)
  xy-axes(x1: 1.25, y1: 1.25, sx: sx, sy: sy, xt: (0.5, 1), yt: (0.5, 1), xl: [$theta$], yl: [$y$])
  fplot(t => t, 0, 1.2, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  fplot(t => calc.sin(t), 0, 1.2, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  content((1.2 * sx + 0.05, 1.2 * sy), anchor: "west", lab(fill: c.orange)[$y = theta$])
  content((1.2 * sx + 0.05, calc.sin(1.2) * sy), anchor: "west", lab(fill: c.blue)[$y = sin theta$])
  for t in (0.5, 1.0) {
    line((t * sx, calc.sin(t) * sy), (t * sx, t * sy), stroke: (paint: c.red, thickness: 1.4pt))
  }
})

#opener(no: 8, title: [Approximation and Estimation in Physics], subtitle: [Simplify equations, and estimate the size of an answer])

#goals(
  [Simplify the equation of motion of a pendulum with the #strong[small-angle approximation], and estimate the size of the error of the approximation],
  [Use #strong[dimensional analysis] to find the form of a relation between physical quantities, and to find mistakes in equations],
  [Get a rough idea of the size of an answer with an #strong[order-of-magnitude estimate], and decide whether an approximation is acceptable],
)

#prereq[Section 1 (linear approximation), Section 3 (the period of a spring), and Section 4 (common expansions); Volume 1, Section 7 (the equation of motion). From high school physics: the pendulum and simple harmonic motion (reviewed in the Background box below).]

#part[Context]

The pendulum equation contains $sin theta$. The Taylor expansion in Section 4 gives an approximation for small angles and an estimate of the neglected terms.

Dimensional analysis constrains the combinations of quantities in a formula. An order-of-magnitude estimate gives the approximate power of 10 that sets the scale of the result.

#recall(src: [Sections 3 and 4; high school physics])[
  - Common expansions (Section 4): when $x$ is small, the expansions to second order are as follows (for $sin x$, the second-order term is 0). We found the coefficients from the values of the derivatives, as $f^((k))(0) \/ k!$.
    $ sin x approx x, quad cos x approx 1 - x^2 / 2!. $
  - The pendulum (high school physics): the weight at the end of a string of length $ell$, called the bob, moves on a circle of radius $ell$. Let $theta$ (in radians) be the angle between the string and the vertical. Then the position along the circle is $s = ell theta$. Along the circle, the only force is the component of gravity $-m g sin theta$ (the tension of the string is perpendicular to the circle). So the equation of motion is $m s'' = -m g sin theta$ (Figure 8.1).
  - Simple harmonic motion (high school physics): this is a motion of the form $x'' = -omega^2 x$ ($omega$ is a positive constant). It repeats with the period $T = 2 pi \/ omega$. (We derived this for a spring in an example in Section 3.)
]

#part[The small-angle approximation and the pendulum]

#zu([8.1], fig81, [A pendulum of length $ell$. The bob moves on a circle of radius $ell$. When the string is at an angle $theta$ from the vertical, the position along the circle is $s = ell theta$ (the length of the blue arc). We split gravity $m g$ (red) into a component along the circle (green) and a component along the string (dashed gray). The component along the circle is $m g sin theta$, and it points in the direction in which $theta$ decreases.])

#step(1, [Write the equation of motion in terms of the angle])[
  Put the position along the circle, $s = ell theta$, into the equation of motion of the pendulum, $m s'' = -m g sin theta$. The length $ell$ of the string is constant, so $s'' = ell theta''$. Dividing both sides by $m ell$, we get
  $ theta'' = - g / ell sin theta. $
  The right-hand side contains $sin theta$. Because of this, we cannot write $theta$ for a swinging pendulum as a function of time with the functions that we have met so far, such as exponential and trigonometric functions.
]

#step(2, [Replace $sin theta$ by $theta$])[
  From the expansion in Section 4, $sin theta = theta - theta^3 \/ 6 + dots.c$. When the swing angle is small, $theta^3 \/ 6$ is much smaller than $theta$. So we set $sin theta approx theta$ and get
  $ theta'' = - g / ell theta. $
  This is the equation of simple harmonic motion with $omega^2 = g \/ ell$. The pendulum oscillates again and again with the period
  $ T = (2 pi) / omega = 2 pi sqrt(ell / g). $
]

#definition(title: [Definition: Small-angle approximation])[
  When the magnitude of an angle $theta$ (in radians) is much smaller than 1, we can keep only the terms up to second order in the Taylor expansions:
  $ sin theta approx theta, quad cos theta approx 1 - theta^2 / 2, quad tan theta approx theta. $
  This is called the #strong[small-angle approximation]. To get the formula for $tan theta$, set the denominator $cos theta$ in $tan theta = sin theta \/ cos theta$ equal to 1. This is allowed because using $1 - theta^2 \/ 2$ for the denominator would change only third-order terms, as we see from $(1 + x)^(-1) approx 1 - x$ in Section 1.
]

#readeq[
  - #strong[Meaning]: When the bob is displaced from the vertical by $theta$, the second derivative $theta''$ is in the direction that brings the bob back. The size of $theta''$ is proportional to the displacement.
  - #strong[Sign]: If $theta > 0$ (displaced to the right), then $theta'' < 0$, which is the direction back to the left. If $theta < 0$, the directions are reversed.
  - #strong[Units]: The unit of $g \/ ell$ is m/s² divided by m, which is 1/s². This is the same as the unit of $theta''$ ($theta$ is a number without units). The unit of the period $2 pi sqrt(ell \/ g)$ is s.
  - #strong[Check]: For a longer string, $g \/ ell$ is smaller, so the bob is brought back less strongly, and the period is longer. For $ell = 1.0$~m, we get $T = 2 pi sqrt(1.0 \/ 9.8) approx 2.0$~s.
]

We estimate the error of the approximation. With the next term of the expansion, the relative error of $sin theta approx theta$ is
$ (theta - sin theta) / (sin theta) approx (theta^3 \/ 6) / theta = theta^2 / 6. $
For $theta = 0.1$ (about $5.7 degree$), the relative error is 0.0017 (0.17%). Even for $theta = 0.5$ (about $29 degree$), it is 0.042 (4%). But $theta = 1$ (about $57 degree$) is not much smaller than 1. There this formula already gives 0.17 (17%), and an exact calculation gives an error of about 19%. The approximation can no longer be used (Figure 8.2).

#zu([8.2], fig82, [The graphs of $sin theta$ (blue) and $theta$ (dashed orange line). Where $theta$ is small, the two graphs almost overlap. The length of the red line is the difference $theta - sin theta$ at $theta = 1$, which is about 19% of $sin theta$. The difference at $theta = 0.5$ (about 4%) is only about as large as the thickness of the lines in this figure.])

#misread[
  “The period of a pendulum does not depend on the swing angle.” This is an approximation, and it holds only when the swing angle is small. We found the period $2 pi sqrt(ell \/ g)$ from the equation in which $sin theta$ is replaced by $theta$. When the swing angle is large, $sin theta < theta$, so the force that brings the bob back is weaker than in the approximate equation. The period is then longer than $2 pi sqrt(ell \/ g)$.
]

#part[Dimensional analysis]

Every physical quantity is of a certain kind. The kind tells us how many times we multiply or divide by a length, a mass, and a time to get the quantity. Speed is “length~$div$~time,” and force is “mass~$times$ length~$div$ time~squared” ($1 "N" = 1 "kg" dot "m/s"^2$). In a correct equation, both sides must be of the same kind.

#definition(title: [Definition: Dimension and dimensional analysis])[
  The #strong[dimension] of a physical quantity tells us which powers of length, mass, and time are combined in the quantity. We write the dimensions of length, mass, and time as $"L"$, $"M"$, and $"T"$, and we write the dimension of a physical quantity $q$ as $[q]$. For example, $[v] = "L" "T"^(-1)$ and $[F] = "M" "L" "T"^(-2)$. The two sides of an equation must have the same dimension. #strong[Dimensional analysis] is a method that uses this fact to find the form of a relation between physical quantities, or to find mistakes in equations.
]

An angle $theta = s \/ ell$ is “length~$div$~length,” so it has no dimension. In other words, it is dimensionless. Every quantity that goes into an exponential function or a trigonometric function is a dimensionless number.

#step(3, [Find the form of the period of a pendulum from dimensions])[
  Assume that the period $T$ of a pendulum is determined by the mass $m$ of the bob, the length $ell$ of the string, and the acceleration due to gravity $g$. Suppose that we can write $T = C m^a ell^b g^c$ ($C$ is a dimensionless number), and match the dimensions of the two sides. The dimension of the period $T$ is time, so $[T] = "T"$. (The italic $T$ is the period, and the upright $"T"$ is the symbol for the dimension of time. They are two different things.) Since $[m] = "M"$, $[ell] = "L"$, and $[g] = "L" "T"^(-2)$,
  $ "T"^1 = "M"^a "L"^b ("L" "T"^(-2))^c = "M"^a "L"^(b + c) space "T"^(-2 c). $
  Comparing the exponents of $"M"$, $"L"$, and $"T"$ one at a time, we get $a = 0$, $b + c = 0$, and $-2 c = 1$. So $c = -1 \/ 2$ and $b = 1 \/ 2$, and
  $ T = C sqrt(ell / g). $
  The period does not depend on the mass. The dimensions do not determine the number $C$, but the calculation with the small-angle approximation in Step 2 gave $C = 2 pi$.
]

#example(title: [The time it takes to fall])[
  A ball is released from rest at a height $h$. We write the time $t$ that it takes to reach the ground in terms of $h$ and $g$ (we ignore air resistance). Set $t = C h^b g^c$. Then $"T" = "L"^b ("L" "T"^(-2))^c$, so $b + c = 0$ and $-2 c = 1$, and we get $t = C sqrt(h \/ g)$. If we actually solve $h = (1 \/ 2) g t^2$, we get $t = sqrt(2 h \/ g)$, so $C = sqrt(2)$. The dimensions alone determined the form, and the calculation determined the number $sqrt(2)$.
]

Dimensional analysis also helps us find mistakes in equations. For example, suppose that you wrote “$x = v_0 t + a t$.” Then $[a t] = "L" "T"^(-2) dot "T" = "L" "T"^(-1)$, which does not match $[x] = "L"$. So you know that there is a mistake somewhere (the correct term is $a t^2 \/ 2$).

#misread[
  “Dimensional analysis gives us the formula for the answer.” Dimensional analysis determines only how the quantities that have dimensions are combined. It does not determine numbers such as $C = 2 pi$. Also, if there is a dimensionless quantity, dimensional analysis does not tell us how to use it. For example, the initial swing angle $theta_0$ of a pendulum is dimensionless. So the period could also be $sqrt(ell \/ g)$ multiplied by a function of $theta_0$. Dimensional analysis alone cannot tell us whether the period depends on the swing angle.
]

#part[Order-of-magnitude estimates]

Consider the rough size of an answer as an order of magnitude, that is, as a power of 10. When two quantities $A$ and $B$ have the same order of magnitude, we write $A tilde B$. The symbols $approx$ and $tilde$ have different uses. The symbol $approx$ means “almost equal” (the values are close), and $tilde$ means “of the same order of magnitude” (one may be a few times as large as the other).

#definition(title: [Definition: Order-of-magnitude estimate])[
  In an #strong[order-of-magnitude estimate], we combine rough values of quantities that we know. The goal is to find the power of 10 that is closest to the quantity that we want. It does not matter if the result is a few times too large or too small. We use such estimates to decide which quantities are important and which quantities we can ignore.
]

#example(title: [The mass of the Earth's atmosphere])[
  The pressure of the atmosphere at the ground is about $1.0 times 10^5$~Pa (a force of $1.0 times 10^5$~N on each 1 m²). This force is the weight of the air above 1 m² of ground. Let the radius of the Earth be $R approx 6.4 times 10^6$~m. The surface area of the Earth is
  $ 4 pi R^2 approx 4 times 3.14 times (6.4 times 10^6)^2 approx 5.1 times 10^14 space "m"^2, $
  so the weight of the whole atmosphere is about $5.1 times 10^19$~N. Dividing by $g approx 9.8 space "m/s"^2$, we estimate that the mass of the atmosphere is about $5 times 10^18$~kg.
]

#example(title: [Can we ignore air resistance?])[
  Let $F$ be the magnitude of the air resistance on a ball that flies fast through the air. Assume that $F$ is determined by the density $rho$ of the air (the mass per 1 m³), the radius $r$ of the ball, and its speed $v$. (This is the case in which the stickiness of the air has no effect, and the resistance comes from the ball pushing the air out of its way.) Set $F = C rho^a r^b v^c$. Since $[rho] = "M" "L"^(-3)$,
  $ "M" "L" "T"^(-2) = "M"^a "L"^(-3 a + b + c) space "T"^(-c). $
  This gives $a = 1$, $c = 2$, and $b = 2$, so $F = C rho r^2 v^2$. The dimensions do not determine the number $C$. But if we assume that $C$ is of order 1, our estimate is $F tilde rho r^2 v^2$. Take a soccer ball ($r approx 0.11$~m, mass 0.43 kg) that flies at $v = 10$~m/s. With $rho approx 1.2 space "kg/m"^3$,
  $ F tilde 1.2 times 0.11^2 times 10^2 approx 1.5 "N". $
  This has the same order of magnitude as gravity, $m g approx 4.2$~N, so we cannot ignore air resistance at this speed. If $v = 1$~m/s, then $F tilde 0.015$~N. This is only about 1/300 of gravity, so we may ignore it.
]

#stuck[
  #qa(
    [In an order-of-magnitude estimate, is it all right to replace numbers such as $2$ and $pi$ by 1?],
    [Yes, if what you want to know is “which power of 10.” If you replace $2$ or $pi$ by 1, the answer becomes only a few times larger or smaller, and its order of magnitude hardly changes. We make an estimate to find out which of two quantities is larger, or whether we may ignore a certain quantity. For these questions, it is enough to know the order of magnitude. However, when the two quantities have the same order of magnitude, it matters which one is a few times as large as the other. In that case, put in the correct numbers and calculate again.],
  )
]

#summary[For small angles, $sin theta approx theta$, and a pendulum moves in simple harmonic motion with period $2 pi sqrt(ell \/ g)$. Matching the dimensions shows the form of an equation, and an order-of-magnitude estimate ($tilde$) gives the rough size of an answer.]

#part[Problems]

#exercise([8.1])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Expand $sin x$, $upright(e)^x$, and $(1 + x)^r$ about $x = 0$ to second order. Find the coefficients from the derivatives.],
    [(2) Use the results of (1) to show that the equation of motion of a pendulum with a small swing angle becomes the equation of simple harmonic motion. Then find the period of a pendulum of length 0.25 m ($g = 9.8 space "m/s"^2$).],
    [(3) When the swing angle is 0.2 rad, about how large is the relative error of $sin theta approx theta$? Give your answer in percent.],
  )
]

#exercise([8.2])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) The speed $v$ of a wave on a deep sea is determined only by the acceleration due to gravity $g$ and the wavelength $lambda$. Write $v$ in terms of $g$ and $lambda$ (you may leave a dimensionless number $C$ in the answer).],
    [(2) An object of mass $m$ is attached to a spring with spring constant $k$. Use dimensional analysis to write the period $T$ of its oscillation in terms of $k$ and $m$.],
    [(3) In which of the following equations do the dimensions not match? Choose all of them, and give reasons for your answer.\ (a) $v^2 = v_0^2 + 2 a t$#h(1em) (b) $x = v_0 t + a t^2 \/ 2$#h(1em) (c) $E = m v^2 \/ 2 + m g$],
  )
]

#exercise([8.3])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) About how many times does a human heart beat in a lifetime (take 80 years)? Assume 70 beats per minute, and estimate the order of magnitude.],
    [(2) A raindrop of radius 1 mm falls through the air (the density of water is $1.0 times 10^3 space "kg/m"^3$). Estimate the speed at which the magnitude of the air resistance, $rho r^2 v^2$, has the same order of magnitude as gravity. Take $rho approx 1.2 space "kg/m"^3$ for the density of air. If there were no air resistance, what would be the speed of a raindrop that has fallen from a height of 1000 m? Compare the two speeds. What can you say about the motion of raindrops?],
  )
]

#deepdive[
  With the small-angle approximation we found the equation $theta'' = -(g \/ ell) theta$. In Section 5 of Volume 3, “Simple Harmonic Motion,” we solve it to find $theta$ as a function of time. This kind of motion is not limited to pendulums. Small motions around the bottom of a valley of the potential energy $U$ are simple harmonic motions (when $U'' > 0$ there). We show this in Section 11 of Volume 3, “Small Oscillations about an Equilibrium Point.” Section 3 of Volume 3, “Motion with Drag,” studies motion with air resistance, and there we check that a raindrop settles to a constant speed. In Section 4 of Volume 6, “The Equation of Motion in Polar Coordinates,” we use the acceleration in polar coordinates to check that the acceleration along the circle is $s''$.
]

#part[Topics and references]

#clear-check(
  ([Turn the equation of motion of a pendulum into the equation of simple harmonic motion with the small-angle approximation, and find the period], [Steps 1 and 2, the definition of the small-angle approximation, Problems 8.1(1) and 8.1(2)]),
  ([Estimate the error of the small-angle approximation with the next term of the expansion], [The paragraph on the error of the approximation, Figure 8.2, Common misconception, Problem 8.1(3)]),
  ([Match dimensions to find the form of a relation, and find mistakes in equations], [The definition of dimension and dimensional analysis, Step 3, the example “The time it takes to fall,” Problem 8.2]),
  ([Use an order-of-magnitude estimate to find the rough size of an answer, and to decide whether an approximation is acceptable], [The definition of an order-of-magnitude estimate, the examples “The mass of the Earth's atmosphere” and “Can we ignore air resistance?”, Problem 8.3]),
)

#nextsec([Volume 3: Solving the Equation of Motion])[
  Volume 3 treats the equation of motion as a differential equation. Exponential and trigonometric functions describe motion with linear drag and the approximate motion of a pendulum at small angles.
]
