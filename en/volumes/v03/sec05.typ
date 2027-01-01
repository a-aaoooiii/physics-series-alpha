#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 5.1
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.2
  let th = 50deg
  circle((0, 0), radius: R, stroke: (paint: c.sub, thickness: 0.6pt))
  line((-R - 0.3, 0), (R + 0.4, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((R + 0.45, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  let P = (R * calc.cos(th), R * calc.sin(th))
  line((0, 0), P, stroke: (paint: c.blue, thickness: 1.0pt))
  circle(P, radius: 0.07, fill: c.blue, stroke: none)
  line(P, (P.at(0), 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  circle((P.at(0), 0), radius: 0.07, fill: c.orange, stroke: none)
  arc((0, 0), start: 0deg, stop: th, radius: 0.45, anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt))
  line((0.45 * calc.cos(20deg), 0.45 * calc.sin(20deg)), (R + 0.16, 0.5), stroke: (paint: c.red, thickness: 0.4pt))
  content((R + 0.2, 0.5), anchor: "west", lab(size: 8pt, fill: c.red)[$omega t - phi$])
  content((P.at(0) / 2 - 0.12, P.at(1) / 2 + 0.05), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$a$])
  arc((0, 0), start: 62deg, stop: 98deg, radius: R + 0.22, anchor: "origin", stroke: (paint: c.blue, thickness: 0.7pt), mark: (end: "stealth", fill: c.blue, scale: 0.35))
  content((0, R + 0.32), anchor: "south", lab(size: 8pt, fill: c.blue)[turns by $omega$ per second])
  let ox = 2.6
  let (sx, sy) = (0.55, R)
  group({
    translate((ox, 0))
    xy-axes(x0: 0, x1: 7.2, y0: -1.15, y1: 1.15, sx: sx, sy: sy, xt: (), yt: (), xl: [$t$], yl: [$x$])
    fplot(tt => calc.cos(tt - 0.9), 0, 7.2, sx: sx, sy: sy, n: 120, stroke: (paint: c.orange, thickness: 1.3pt))
    line((-0.06, sy), (0.06, sy), stroke: (paint: c.sub, thickness: 0.5pt))
    content((-0.1, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$a$])
    line((-0.06, -sy), (0.06, -sy), stroke: (paint: c.sub, thickness: 0.5pt))
    content((-0.1, -sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$-a$])
    line((0.9 * sx, 0), (0.9 * sx, sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    line(((0.9 + 2 * calc.pi) * sx, 0), ((0.9 + 2 * calc.pi) * sx, sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    line((0.9 * sx, 1.08 * sy), ((0.9 + 2 * calc.pi) * sx, 1.08 * sy), stroke: (paint: c.red, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.35))
    content(((0.9 + calc.pi) * sx, 1.1 * sy + 0.04), anchor: "south", lab(size: 8pt, fill: c.red)[period $T = 2 pi \/ omega$])
    content((0.9 * sx, -0.08), anchor: "north", lab(size: 8pt, fill: c.sub)[$phi \/ omega$])
  })
})

// Figure 5.2
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.6, 1.9)
  xy-axes(x0: 0, x1: 13, y0: 0, y1: 1.15, sx: sx, sy: sy, xt: (), yt: (), xl: [$t$], yl: [energy])
  line((0, sy), (13 * sx, sy), stroke: (paint: c.ink, thickness: 1.0pt))
  fplot(tt => calc.pow(calc.cos(tt), 2), 0, 13, sx: sx, sy: sy, n: 160, stroke: (paint: c.blue, thickness: 1.3pt))
  fplot(tt => calc.pow(calc.sin(tt), 2), 0, 13, sx: sx, sy: sy, n: 160, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  content((-0.1, sy), anchor: "east", lab(size: 8pt)[$E$])
  for (kk, lb) in ((2 * calc.pi, [$T$]), (4 * calc.pi, [$2 T$])) {
    line((kk * sx, -0.06), (kk * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((kk * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, lb))
  }
  line((-0.06, 0.5 * sy), (0.06, 0.5 * sy), stroke: (paint: c.sub, thickness: 0.5pt))
  content((-0.1, 0.5 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$E \/ 2$])
  content((13 * sx + 0.08, sy), anchor: "west", lab(size: 8pt)[sum])
  content((13 * sx + 0.08, calc.pow(calc.cos(13), 2) * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$U$])
  content((13 * sx + 0.08, calc.pow(calc.sin(13), 2) * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$K$])
})

#opener(no: 5, title: [Simple Harmonic Motion], subtitle: [Amplitude, angular frequency, and phase])

#goals(
  [Write the solution of the equation of motion of a spring in the form $a cos (omega t - phi)$, and describe #strong[simple harmonic motion] with its amplitude, #strong[angular frequency], and #strong[phase]],
  [Use the relations between the period, the frequency, and the angular frequency to find the period of a spring, of an object hanging from a spring, and of a pendulum],
  [Explain that the mechanical energy in simple harmonic motion is constant, and that kinetic energy and potential energy are exchanged],
)

#prereq[Section 1 (the general solution of the equation of motion of a spring); Volume 1, Section 10 (the potential energy of a spring); Volume 2, Section 3 (derivatives of trigonometric functions, the shadow of a point that moves around a circle); Volume 2, Section 7 (writing two oscillations as a single cosine); Volume 2, Section 8 (the equation of motion of a pendulum, the small-angle approximation). From high school physics: the mechanical energy of a pendulum (reviewed in the Background box below).]

#part[Context]

In Section 1 we showed that every solution of the equation of motion of a spring, $x'' = -omega^2 x$, has the form $A cos omega t + B sin omega t$. In Section 8 of Volume 2 we checked that the equation of motion of a pendulum with a small swing angle has the same form, $theta'' = -(g \/ ell) theta$. We will meet many other oscillations later: the vibrations of the atoms in a molecule, the oscillations in an electric circuit, and the vibrations of the strings and the air that make sound. When these oscillations are small, we can write them too with an equation of the same form.

Amplitude, angular frequency, and phase specify the solution of the equation of motion for simple harmonic motion.

#recall(src: [Section 1; Volume 1, Section 10; Volume 2, Sections 3, 7, and 8; high school physics])[
  - Section 1: for $omega > 0$, every solution of $x'' = -omega^2 x$ has the form $x = A cos omega t + B sin omega t$. If $x(0) = x_0$ and $x'(0) = v_0$, then $A = x_0$ and $B = v_0 \/ omega$. For a spring, $omega = sqrt(k \/ m)$.
  - Derivatives of trigonometric functions (Volume 2, Section 3): by the chain rule, $(cos (omega t - phi))' = -omega sin (omega t - phi)$.
  - Writing two oscillations as one (Volume 2, Section 7): let $a = sqrt(A^2 + B^2)$, and take the angle $phi$ for which $cos phi = A \/ a$ and $sin phi = B \/ a$. Then $A cos theta + B sin theta = a cos (theta - phi)$. This follows from the addition formula $cos (theta - phi) = cos theta cos phi + sin theta sin phi$.
  - The pendulum (Volume 2, Section 8): let $theta$ be the swing angle of a pendulum of length $ell$. The position of the bob along the circle is $s = ell theta$, and the equation of motion is $theta'' = -(g \/ ell) sin theta$. With the small-angle approximation $sin theta approx theta$, it becomes $theta'' = -(g \/ ell) theta$. The height of the bob above its lowest point is $ell (1 - cos theta)$ (high school physics).
  - The potential energy of a spring (Volume 1, Section 10) is $(1 \/ 2) k x^2$. If the spring force is the only force on an object, then $(1 \/ 2) m v^2 + (1 \/ 2) k x^2$ is constant.
]

#part[Amplitude, angular frequency, and phase]

#step(1, [Write the solution as a single cosine])[
  In Section 1 we found the solution $x = A cos omega t + B sin omega t$. As in Section 7 of Volume 2, let $a = sqrt(A^2 + B^2)$, and let $phi$ be the angle for which $cos phi = A \/ a$ and $sin phi = B \/ a$. Then we can write the solution as
  $ x(t) = a cos (omega t - phi). $
  The value of $cos$ is between $-1$ and 1, so the object moves back and forth between $x = -a$ and $x = a$. If we change the angle $phi$ by an integer multiple of $2 pi$, it still describes the same motion. So we choose $phi$ in the range $-pi < phi <= pi$. (This is the same range as for the principal value of the argument in Section 6 of Volume 2.)
]

#definition(title: [Definition: Simple harmonic motion, angular frequency, and phase])[
  Let $a > 0$, $omega > 0$, and $phi$ be constants. A motion given by $x(t) = a cos (omega t - phi)$ is called #strong[simple harmonic motion]. Simple harmonic motion is a motion that satisfies $x'' = -omega^2 x$. We call $a$ the amplitude, $omega$ the #strong[angular frequency], and the angle inside the cosine, $omega t - phi$, the #strong[phase].
]

The phase $omega t - phi$ is an angle that tells us which stage of the oscillation the object has reached at time $t$. When the phase increases by $2 pi$, the cosine returns to its original value. The time that this takes is the period $T$. From $omega T = 2 pi$ we get
$ T = (2 pi) / omega, quad f = 1 / T = omega / (2 pi). $
Here $f$ is the number of round trips per second. We call it the frequency (its unit is Hz, that is, 1/s). The angular frequency $omega$ is the angle by which the phase increases per second (its unit is rad/s). It is $2 pi$ times the frequency.

As in Figure 5.1, consider a point that moves counterclockwise around a circle of radius $a$ and turns through the angle $omega$ per second. Suppose that at time $t$ the angle of the point, measured from the $x$-axis, is $omega t - phi$. Then the $x$-coordinate of the point (its shadow) is $a cos (omega t - phi)$. So the phase is exactly the angle of this moving point.

#zu([5.1], fig51, [A point (blue) moves around a circle of radius $a$ and turns through the angle $omega$ per second. Simple harmonic motion is the motion of its shadow (orange) on the $x$-axis. The phase $omega t - phi$ is the angle of the moving point (red). The graph on the right shows the position $x(t)$ of the shadow. The value of $x$ is largest at the time $t = phi \/ omega$, when the phase is 0.])

#readeq[
  - #strong[Meaning]: The amplitude $a$ tells us how far the object swings, and the angular frequency $omega$ tells us how fast it goes back and forth. The constant $phi$ tells us the timing: how long after $t = 0$ the value of $x$ is largest.
  - #strong[Sign]: If $phi > 0$, the time $t = phi \/ omega$ at which $x$ is largest is after $t = 0$. If $phi < 0$, this time is before $t = 0$.
  - #strong[Units]: The unit of $a$ is m, the unit of $omega$ is rad/s (that is, 1/s), and the unit of $phi$ is rad. The phase is an angle, which is a number without units.
  - #strong[Check]: If $phi = 0$, then $x = a cos omega t$. The object starts at $t = 0$ from the position where $x$ is largest (it is released from rest). If $phi = pi \/ 2$, then $x = a sin omega t$. The motion starts when the object passes through the origin in the positive direction.
]

To find the velocity and the acceleration, we differentiate $x = a cos (omega t - phi)$:
$ v = - a omega sin (omega t - phi), quad (dif^2 x) / (dif t^2) = - a omega^2 cos (omega t - phi) = - omega^2 x. $
The speed is largest when the object passes through the origin, and its value there is $a omega$. The magnitude of the acceleration is largest at the two ends, and its value there is $a omega^2$. At the two ends the speed is 0, and the object turns around.

#misread[
  “If we make the amplitude larger, the period becomes longer.” In simple harmonic motion the period $2 pi \/ omega$ depends only on $omega$ (for a spring, $sqrt(k \/ m)$), and it does not depend on the amplitude $a$. The reason is that an object that swings farther also moves faster, in the same proportion. However, suppose that the swing angle of a pendulum becomes so large that we can no longer use the small-angle approximation. Then the period becomes a little longer (Volume 2, Section 8). The statement that the period does not depend on the amplitude is about the range where the equation of simple harmonic motion holds.
]

#part[Examples of simple harmonic motion]

#example(title: [An object hanging from a spring])[
  The upper end of a spring with spring constant $k$ is fixed to the ceiling, and an object of mass $m$ hangs from its lower end. Take downward as positive, and let the origin be the position of the object when the spring has its natural length. The equation of motion is
  $ m (dif^2 x) / (dif t^2) = -k x + m g. $
  The right-hand side is 0 at the position $x_e = m g \/ k$. This is the equilibrium position. Let $xi = x - x_e$ be the displacement from the equilibrium position. Then $x'' = xi''$ and $-k x + m g = -k (xi + x_e) + m g = -k xi$, so
  $ m (dif^2 xi) / (dif t^2) = -k xi. $
  The object moves in simple harmonic motion about the equilibrium position, with the angular frequency $omega = sqrt(k \/ m)$. Gravity only shifts the center of the oscillation. It does not change the period.
]

#step(2, [Find the period of a pendulum])[
  For a pendulum with a small swing angle, $theta'' = -(g \/ ell) theta$. This is simple harmonic motion with $omega = sqrt(g \/ ell)$. Suppose that we release the bob from rest at the swing angle $theta_0$, so that $theta(0) = theta_0$ and $theta'(0) = 0$. The theorem in Section 1 gives $A = theta_0$ and $B = 0$, so
  $ theta(t) = theta_0 cos sqrt(g / ell) t, quad T = 2 pi sqrt(ell / g). $
  The period does not depend on the mass of the bob. It does not depend on the swing angle either, as long as the angle is small. In Section 8 of Volume 2 we got a first idea of this period from dimensional analysis and the small-angle approximation. Now we have confirmed it by solving the equation of motion.
]

#part[The energy of simple harmonic motion]

#step(3, [Show that the energy is constant while its two forms are exchanged])[
  An object attached to a spring oscillates according to $x = a cos (omega t - phi)$. We write $alpha$ for the phase $omega t - phi$. The kinetic energy and the potential energy are
  $ K = 1 / 2 m v^2 = 1 / 2 m a^2 omega^2 sin^2 alpha, quad U = 1 / 2 k x^2 = 1 / 2 k a^2 cos^2 alpha. $
  Since $m omega^2 = k$, we have $K = (1 \/ 2) k a^2 sin^2 alpha$, and the sum is
  $ E = K + U = 1 / 2 k a^2 (sin^2 alpha + cos^2 alpha) = 1 / 2 k a^2. $
  The sum $E$ does not depend on time. It is constant.
]

The fact that $E$ is constant is exactly the conservation of mechanical energy from Section 10 of Volume 1. At the two ends ($cos^2 alpha = 1$), all of the energy is potential energy. At the origin ($sin^2 alpha = 1$), all of it is kinetic energy. The two forms are exchanged twice in each period (Figure 5.2).

To find the average over one period, we integrate over one period and divide by the period. The function $cos 2 alpha$ repeats exactly twice in one period. The areas of its positive parts and its negative parts cancel, so its average is 0. Therefore $sin^2 alpha = (1 - cos 2 alpha) \/ 2$ and $cos^2 alpha = (1 + cos 2 alpha) \/ 2$ both have the average $1 \/ 2$. The time average of the kinetic energy and the time average of the potential energy are both $E \/ 2$. Conversely, if we know the energy $E$, we also know the amplitude: $a = sqrt(2 E \/ k)$.

#zu([5.2], fig52, [The potential energy $U$ (solid blue line) and the kinetic energy $K$ (dashed orange line) in simple harmonic motion. Their sum (black) is the constant $E$, and $U$ and $K$ are exchanged twice in each period. The time average of each one is $E \/ 2$.])

#stuck[
  #qa(
    [How does the sine form $x = A sin (omega t + delta)$ relate to the cosine form $a cos (omega t - phi)$?],
    [The two forms describe the same motion, and both are correct. If we shift the angle by $pi \/ 2$, the sine becomes a cosine: $sin alpha = cos (alpha - pi \/ 2)$. So, with $phi = pi \/ 2 - delta$, we can write $A sin (omega t + delta)$ as $A cos (omega t - phi)$. If we set $a = A$, the two forms agree. In this series we always use the form with $cos$ and $- phi$. (The box “Related topics” in this section gives the reason.)],
  )
]

#summary[Simple harmonic motion is $x = a cos (omega t - phi)$, with amplitude $a$, angular frequency $omega$, phase $omega t - phi$, and period $T = 2 pi \/ omega$. For a spring, $omega = sqrt(k \/ m)$, and the energy $k a^2 \/ 2$ is constant. For a pendulum, $omega$ is $sqrt(g \/ ell)$.]

#part[Problems]

#exercise([5.1])[
  An object moves according to $x(t) = 0.30 cos 2 t + 0.40 sin 2 t$ ($x$ in m, $t$ in s).
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Write this in the form $x = a cos (2 t - phi)$, and find the amplitude $a$ and the angle $phi$ (in rad).],
    [(2) Find the period and the frequency.],
    [(3) Find the largest value of the speed and the largest value of the magnitude of the acceleration.],
  )
]

#exercise([5.2])[
  An object of mass 0.20 kg is attached to a spring with spring constant 5.0 N/m, and it oscillates on a frictionless floor. At $t = 0$ its position was $x = 0.040$~m, and its velocity was $-0.15$~m/s.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the angular frequency. Then find $a$ and $phi$ in $x(t) = a cos (omega t - phi)$.],
    [(2) Find the mechanical energy from the amplitude. Then check that it agrees with the value that you get from the position and the velocity at $t = 0$.],
    [(3) Find the positions at which the kinetic energy and the potential energy are equal.],
  )
]

#exercise([5.3])[
  An object of mass 0.50 kg hangs from a spring with spring constant 20 N/m ($g = 9.8 space "m/s"^2$).
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) At the equilibrium position, by how many meters is the spring stretched from its natural length?],
    [(2) The object is pulled down 0.10 m farther from the equilibrium position and released from rest. Find the period of the oscillation. Then write the displacement $xi(t)$ from the equilibrium position, with downward as positive.],
    [(3) When the object reaches its highest position, is the spring stretched or compressed?],
  )
]

#exercise([5.4])[
  A pendulum of length 2.45 m is released from rest at a swing angle of 0.10 rad ($g = 9.8 space "m/s"^2$).
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the period, and write $theta(t)$.],
    [(2) Find the largest value of the speed of the bob from $theta(t)$. Then check that it agrees with the value that you get from the conservation of mechanical energy and the small-angle approximation $cos theta_0 approx 1 - theta_0^2 \/ 2$.],
  )
]

#deepdive[
  Why do we write simple harmonic motion with $cos$ and $- phi$? In Section 7, “Solving Oscillations with Complex Numbers,” we make the convention that a complex number $upright(e)^(-ii omega t)$ represents an oscillation. The form with $- phi$ matches this convention. In the figure in Section 7, we draw the same shadow as the shadow of an arrow that turns clockwise. The arrow turns in the opposite direction, but its shadow on the $x$-axis is the same. Simple harmonic motion is not limited to springs and pendulums. At a minimum with $U''(x) > 0$, small oscillations are approximately harmonic. Zero curvature requires higher-order terms. We show this in Section 11, “Small Oscillations about an Equilibrium Point.” When two or more objects are connected by springs, their motion is a superposition of several simple harmonic motions. Section 7 of Volume 9, “Coupled Oscillations,” shows how to separate them.
]

#part[Topics and references]

#clear-check(
  ([Rewrite a solution as $a cos (omega t - phi)$, and read its amplitude, angular frequency, and phase], [Step 1, the definition of simple harmonic motion, Figure 5.1, Reading the equation, Problems 5.1(1), 5.1(3), and 5.2(1)]),
  ([Use the relations between the period, the frequency, and the angular frequency], [The paragraph after the definition, Common misconception, Problems 5.1(2), 5.3(2), and 5.4(1)]),
  ([Find the motion of an object hanging from a spring and the motion of a pendulum by treating them as simple harmonic motion], [The example “An object hanging from a spring,” Step 2, Problems 5.3 and 5.4]),
  ([Explain that the energy of simple harmonic motion is constant and that its two forms are exchanged], [Step 3, Figure 5.2, Problems 5.2(2), 5.2(3), and 5.4(2)]),
)

#nextsec([Section 6: Second-Order Linear Differential Equations])[
  The equation of simple harmonic motion, $x'' = -omega^2 x$, has no term with the velocity. If a drag force proportional to the speed also acts, the equation takes the form $x'' + gamma x' + omega_0^2 x = 0$. Here $gamma$ is a positive constant that represents the strength of the drag, and $omega_0 = sqrt(k \/ m)$. If we put $cos$ or $sin$ into this equation, neither is a solution. The next section solves equations of this form by putting in an exponential function $upright(e)^(lambda t)$.
]
