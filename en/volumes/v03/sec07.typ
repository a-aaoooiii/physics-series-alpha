#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 7.1: A e^(-iωt) rotates clockwise in the complex plane; its real part (shadow on the real axis) is x(t)
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.7
  let ph = 55deg
  let wt = 45deg
  axes2(r: R + 0.15, xl: [real axis], yl: [imaginary axis])
  circle((0, 0), radius: R, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  let A0 = (R * calc.cos(ph), R * calc.sin(ph))
  line((0, 0), A0, stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((A0.at(0) + 0.05, A0.at(1) + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$A$ ($t = 0$)])
  let At = (R * calc.cos(ph - wt), R * calc.sin(ph - wt))
  line((0, 0), At, stroke: (paint: c.blue, thickness: 1.2pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  content((At.at(0) + 0.1, At.at(1) + 0.02), anchor: "west", lab(size: 8pt, fill: c.blue)[$A upright(e)^(-ii omega t)$])
  line(At, (At.at(0), 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  circle((At.at(0), 0), radius: 0.07, fill: c.orange, stroke: none)
  content((At.at(0) - 0.04, -0.1), anchor: "north-east", lab(size: 8pt, fill: c.orange)[$x(t)$])
  arc((0, 0), start: 0deg, stop: ph, radius: 0.5, anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt))
  content((0.62 * calc.cos(ph / 2), 0.62 * calc.sin(ph / 2)), anchor: "west", lab(size: 8pt, fill: c.red)[$phi$])
  arc((0, 0), start: 240deg, stop: 205deg, radius: R + 0.22, anchor: "origin", stroke: (paint: c.blue, thickness: 0.7pt), mark: (end: "stealth", fill: c.blue, scale: 0.35))
  content(((R + 0.35) * calc.cos(235deg), (R + 0.35) * calc.sin(235deg)), anchor: "north-east", lab(size: 8pt, fill: c.blue)[rotates clockwise])
})

// Figure 7.2: to add oscillations with the same angular frequency, add their complex amplitudes
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.42
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.6, 0), (2.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.6), (0, 2.25), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.06, 0), anchor: "west", text(size: 8pt, fill: c.sub)[real axis])
  content((0, 2.31), anchor: "south", text(size: 8pt, fill: c.sub)[imaginary axis])
  line((0, 0), (3 * s, 0), stroke: (paint: c.orange, thickness: 1.2pt), mark: (end: "stealth", fill: c.orange, scale: 0.45))
  line((3 * s, 0), (3 * s, 4 * s), stroke: (paint: c.green, thickness: 1.2pt, dash: "dashed"), mark: (end: "stealth", fill: c.green, scale: 0.45))
  line((0, 0), (3 * s, 4 * s), stroke: (paint: c.blue, thickness: 1.3pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  content((1.5 * s, -0.1), anchor: "north", lab(size: 8pt, fill: c.orange)[$A_1 = 3$])
  content((3 * s + 0.1, 2 * s), anchor: "west", lab(size: 8pt, fill: c.green)[$A_2 = 4 ii$])
  content((3 * s, 4 * s + 0.12), anchor: "south", lab(size: 8pt, fill: c.blue)[$A = 3 + 4 ii$])
  arc((0, 0), start: 0deg, stop: calc.atan(4 / 3), radius: 0.45, anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt))
  content((0.55, 0.22), anchor: "west", lab(size: 8pt, fill: c.red)[$phi$])
})

#opener(no: 7, title: [Solving Oscillations with Complex Numbers], subtitle: [Differentiation becomes multiplication])

#goals(
  [When the solutions of the characteristic equation are complex numbers, find real solutions from the complex exponential solutions, and write the general solution],
  [Use the #strong[complex representation] $x(t) = op("Re") [A upright(e)^(-ii omega t)]$ of an oscillation, and read the amplitude and the phase lag from the absolute value and the argument of the complex amplitude $A$],
  [Use the fact that, in the complex representation, differentiating with respect to time means multiplying by $-ii omega$. Turn sums and derivatives of oscillations into calculations with complex numbers, and explain why, for products, we must take the real parts first],
)

#prereq[Section 5 (simple harmonic motion $a cos (omega t - phi)$); Section 6 (characteristic equation, general solution); Volume 2, Section 6 (complex numbers, polar form, real and imaginary parts); Volume 2, Section 7 (Euler's formula, derivative of the complex exponential function). These are reviewed in the Background box below.]

#part[Context]

Consider the method of Section 6 for simple harmonic motion, $x'' + omega^2 x = 0$. Its characteristic equation, $lambda^2 + omega^2 = 0$, has no real solutions. But in Volume 2 we extended the numbers to complex numbers. Over the complex numbers, $lambda^2 = -omega^2$ does have solutions, $lambda = plus.minus ii omega$. Euler's formula gives $upright(e)^(plus.minus ii omega t) = cos omega t plus.minus ii sin omega t$.

With complex numbers, the $cos$ and the $sin$ that describe an oscillation combine into a single exponential function, and differentiation becomes multiplication. Adding oscillations becomes adding arrows in a plane. To make full use of these advantages, we need a convention, that is, a fixed rule for representing an oscillation by a complex number. In this section we choose this convention, in the form that we use throughout the series.

#recall(src: [Sections 5 and 6; Volume 2, Sections 6 and 7])[
  - Complex numbers (Section 6 of Volume 2): for $z = x + ii y$, we call $x$ the real part, $op("Re") z$, and $y$ the imaginary part, $op("Im") z$. The polar form is $z = r (cos theta + ii sin theta)$, where $r = |z|$ and $theta = arg z$.
  - Euler's formula and the complex exponential function (Section 7 of Volume 2): since $upright(e)^(ii theta) = cos theta + ii sin theta$, we can also write the polar form as $z = r upright(e)^(ii theta)$. For a complex constant $lambda$, $(upright(e)^(lambda t))' = lambda upright(e)^(lambda t)$. To differentiate a function whose values are complex numbers, we differentiate its real part and its imaginary part separately.
  - Simple harmonic motion (Section 5): $x = a cos (omega t - phi)$. Here $a$ is the amplitude, $omega$ is the angular frequency, and $omega t - phi$ is the phase.
  - Characteristic equation (Section 6): putting $upright(e)^(lambda t)$ into $x'' + a x' + b x = 0$ gives $lambda^2 + a lambda + b = 0$. The proof in Step 3 of Section 6, which splits the equation into two first-order equations, still holds without any change when $lambda$ is a complex number.
]

#part[From complex solutions to real solutions]

#step(1, [The real part and the imaginary part are both solutions])[
  Let $a$ and $b$ be real numbers, and consider the equation $x'' + a x' + b x = 0$. Write a function whose values are complex numbers as $z(t) = x(t) + ii y(t)$, where the values of $x$ and $y$ are real numbers. Suppose that $z$ satisfies this equation. Since $z' = x' + ii y'$ and $z'' = x'' + ii y''$,
  $ z'' + a z' + b z = (x'' + a x' + b x) + ii (y'' + a y' + b y) = 0. $
  Since $a$ and $b$ are real, the expressions in both pairs of parentheses are real. When a complex number is 0, its real part and its imaginary part are both 0. Therefore $x$ and $y$ are both solutions of the original equation.
]

#step(2, [Use this for the equation of simple harmonic motion])[
  For $x'' + omega^2 x = 0$, the characteristic equation is $lambda^2 + omega^2 = 0$, and its solutions are $lambda = plus.minus ii omega$. If we take $lambda = -ii omega$, we get the complex solution $z = upright(e)^(-ii omega t) = cos omega t - ii sin omega t$. By Step 1, its real part $cos omega t$ and its imaginary part $-sin omega t$ are real solutions. Their superposition gives $A cos omega t + B sin omega t$, the same general solution as in Sections 1 and 5.
]

The same method works when the solutions of the characteristic equation have the general form $lambda = -alpha plus.minus ii beta$ ($alpha$ and $beta$ are real numbers, and $beta > 0$). The real part and the imaginary part of $upright(e)^((-alpha + ii beta) t) = upright(e)^(-alpha t) (cos beta t + ii sin beta t)$ are both solutions, so their superposition
$ x(t) = upright(e)^(-alpha t) (C_1 cos beta t + C_2 sin beta t) $
is also a solution. Here $x(0) = C_1$ and $x'(0) = -alpha C_1 + beta C_2$. Since $beta > 0$, every initial condition determines exactly one pair of values for $C_1$ and $C_2$. So this is the general solution. For example, for $x'' + 2 x' + 5 x = 0$, the characteristic equation $lambda^2 + 2 lambda + 5 = 0$ has the solutions $lambda = -1 plus.minus 2 ii$, so
$ x = upright(e)^(-t) (C_1 cos 2 t + C_2 sin 2 t). $
This motion oscillates while it gets smaller and smaller. We study it in detail in the next section.

#part[A convention for representing oscillations by complex numbers]

#definition(title: [Definition: Complex representation of an oscillation])[
  Consider a quantity $x(t) = a cos (omega t - phi)$ that oscillates with angular frequency $omega$. With the complex number $A = a upright(e)^(ii phi)$, we write this quantity as
  $ x(t) = op("Re") [A upright(e)^(-ii omega t)]. $
  This is called the #strong[complex representation] of the oscillation, and $A$ is called the complex amplitude. The absolute value of the complex amplitude, $|A| = a$, is the amplitude of the oscillation. Its argument, $arg A = phi$, is the phase lag. In this series, we always write the time dependence as $upright(e)^(-ii omega t)$.
]

We check that this expression gives the original oscillation. Since $A upright(e)^(-ii omega t) = a upright(e)^(ii phi) upright(e)^(-ii omega t) = a upright(e)^(-ii (omega t - phi))$, Euler's formula gives
$ op("Re") [A upright(e)^(-ii omega t)] = a cos (-(omega t - phi)) = a cos (omega t - phi) $
(recall that $cos (-theta) = cos theta$). In the complex plane, the complex number $A upright(e)^(-ii omega t)$ is an arrow that rotates clockwise around the origin, through the angle $omega$ every second. The shadow of this arrow on the real axis is $x(t)$ (Figure 7.1).

#zu([7.1], fig71, [The complex representation. Multiplying the complex amplitude $A = a upright(e)^(ii phi)$ (dashed gray arrow, $t = 0$) by $upright(e)^(-ii omega t)$ gives $A upright(e)^(-ii omega t)$ (blue arrow), which rotates clockwise. Its shadow on the real axis (orange) is the oscillation $x(t) = a cos (omega t - phi)$.])

#step(3, [To differentiate, multiply by $-ii omega$])[
  We can take $op("Re")$ and differentiate with respect to time in either order. The reason is that, for a function whose values are complex numbers, we differentiate the real part and the imaginary part separately. (The order does not matter even when $omega$ is a complex number.) Since $(A upright(e)^(-ii omega t))' = -ii omega A upright(e)^(-ii omega t)$,
  $ (dif x) / (dif t) = op("Re") [(-ii omega A) upright(e)^(-ii omega t)], quad (dif^2 x) / (dif t^2) = op("Re") [(-ii omega)^2 A upright(e)^(-ii omega t)] = op("Re") [-omega^2 A upright(e)^(-ii omega t)]. $
  In the complex representation, differentiating once with respect to time means multiplying the complex amplitude by $-ii omega$.
]

#readeq[
  - #strong[Meaning]: The complex amplitude of the velocity is $-ii omega A$. Since $-ii = upright(e)^(-ii pi \/ 2)$, its absolute value is $omega a$ and its argument is $phi - pi \/ 2$. So the velocity is $a omega cos (omega t - phi + pi \/ 2)$, and its phase is ahead of the phase of the position by $pi \/ 2$.
  - #strong[Sign]: The argument $phi - pi \/ 2$ is smaller by $pi \/ 2$. This makes the phase $omega t - (phi - pi \/ 2)$ larger by $pi \/ 2$, which means that the velocity is ahead. In the complex representation, a larger argument means a larger lag.
  - #strong[Units]: Since $omega$ is in 1/s, the unit of $-ii omega A$ is (the unit of $A$)/s, which is the unit of velocity.
  - #strong[Check]: In Section 5 we had $v = -a omega sin (omega t - phi)$. With $-sin theta = cos (theta + pi \/ 2)$, we can write this as $a omega cos (omega t - phi + pi \/ 2)$, which agrees.
]

#stuck[
  #qa(
    [The real part of $upright(e)^(ii omega t)$ is also $cos omega t$. Why do we choose the one with the minus sign?],
    [Both choices represent the same oscillation once we take the real part, so the physical results do not change. But in the complex expressions along the way, the sign of $ii$ is reversed when we change the convention. Comparisons between conventions require a corresponding sign change. In this series, every volume uses $upright(e)^(-ii omega t)$, including the volumes on waves and on quantum mechanics. (For the reason, see “Related topics” in this section.)],
  )
]

#example(title: [To add oscillations, add arrows])[
  We add two oscillations with the same angular frequency,
  $ x_1 = op("Re") [A_1 upright(e)^(-ii omega t)], quad x_2 = op("Re") [A_2 upright(e)^(-ii omega t)]. $
  We can take $op("Re")$ and add in either order, so the sum is
  $ x_1 + x_2 = op("Re") [(A_1 + A_2) upright(e)^(-ii omega t)]. $
  We only need to add the complex amplitudes. For example, take $3 cos omega t + 4 sin omega t$. The complex amplitude of the $cos omega t$ term is 3. Since $sin omega t = cos (omega t - pi \/ 2)$ has the complex amplitude $upright(e)^(ii pi \/ 2) = ii$, the complex amplitude of $4 sin omega t$ is $4 ii$. So the complex amplitude of the sum is $A = 3 + 4 ii$ (Figure 7.2). With $|A| = 5$ and $arg A = arctan (4 \/ 3)$, the sum is $5 cos (omega t - phi)$, the same result as in the example in Section 7 of Volume 2.
]

#zu([7.2], fig72, [To add oscillations with the same angular frequency, add their complex amplitudes. For the sum of $3 cos omega t$ (orange, $A_1 = 3$) and $4 sin omega t$ (dashed green arrow, $A_2 = 4 ii$), the complex amplitude is $A = 3 + 4 ii$ (blue). The amplitude is 5, and the phase lag is $phi = arctan (4 \/ 3)$.])

#misread[
  “To multiply two oscillations, we can multiply their complex representations.” We can take the real part before or after we add, and before or after we multiply by a real number. But for a product of two complex numbers, the order matters. For example, for $z = upright(e)^(-ii omega t)$ we have $(op("Re") z)^2 = cos^2 omega t$, but $op("Re") (z^2) = cos 2 omega t$, which is a different function. When the square of an oscillating quantity appears, as in the kinetic energy, take the real part first, and then calculate.
]

#part[From a differential equation to algebra with complex numbers]

In the complex representation, a differential equation becomes an algebraic equation for the complex amplitude. Take the equation of simple harmonic motion, $x'' + omega_0^2 x = 0$ ($omega_0$ is a positive constant), and put in an oscillation of the form $x = op("Re") [A upright(e)^(-ii omega t)]$. From Step 3,
$ op("Re") [(-omega^2 + omega_0^2) A upright(e)^(-ii omega t)] = 0. $
For this equation to hold at every $t$, we must have $(-omega^2 + omega_0^2) A = 0$. (The reason is that, as $t$ changes, the argument of $upright(e)^(-ii omega t)$ takes every value.) If $A != 0$, then $omega^2 = omega_0^2$, and since an angular frequency is a positive number, $omega = omega_0$. So $omega_0$ is the only angular frequency of oscillation that this equation allows. The $lambda$ of the characteristic equation and the $omega$ of the complex representation are related by $upright(e)^(lambda t) = upright(e)^(-ii omega t)$, which gives $lambda = -ii omega$.

#summary[For a linear homogeneous equation with real coefficients, the real part and the imaginary part of a complex solution are both solutions. We write an oscillation as $op("Re") [A upright(e)^(-ii omega t)]$, and to differentiate it, we multiply by $-ii omega$.]

#part[Problems]

#exercise([7.1])[
  Find the general solution of each equation. The values of the solution must be real numbers.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) $x'' + 9 x = 0$ #h(2em) (2) $x'' + 2 x' + 10 x = 0$ #h(2em) (3) $x'' - 2 x' + 5 x = 0$],
  )
]

#exercise([7.2])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Write the complex amplitude $A$ of $x = 2 cos (omega t - pi \/ 3)$ in both forms, $a upright(e)^(ii phi)$ and $p + ii q$.],
    [(2) Find the complex amplitude of $x = -3 sin omega t$. Then calculate $op("Re") \[A upright(e)^(-ii omega t)\]$ to check your answer.],
    [(3) Find the complex amplitude of the velocity of the oscillation in (1). Then write the velocity as a $cos$ function.],
  )
]

#exercise([7.3])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Write $2 cos omega t + 2 sin omega t$ in the form $a cos (omega t - phi)$ by adding complex amplitudes.],
    [(2) Show that $cos omega t + cos (omega t - 2 pi \/ 3) + cos (omega t + 2 pi \/ 3)$ is always 0 by adding complex amplitudes.],
  )
]

#exercise([7.4])[
  An object of mass $m$ oscillates according to $x = op("Re") [A upright(e)^(-ii omega t)]$ ($A = a upright(e)^(ii phi)$, $a > 0$).
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Write the velocity $v$ as a $cos$ function. Then find the average of the kinetic energy $(1 \/ 2) m v^2$ over one period, $2 pi \/ omega$.],
    [(2) Suppose that you use the complex representation of the velocity, $V = -ii omega A upright(e)^(-ii omega t)$, and calculate $(1 \/ 2) m op("Re") (V^2)$ instead of squaring the real velocity. What average over one period do you get?],
  )
]

#deepdive[
  We write the time dependence as $upright(e)^(-ii omega t)$ because we write a wave that travels through space as $upright(e)^(ii (k x - omega t))$. In this form, a wave with $k > 0$ travels in the positive $x$ direction, and the spatial part is $upright(e)^(ii k x)$, without a minus sign. We use the complex representation of waves in Section 4 of Volume 11, “Sinusoidal Waves.” In quantum mechanics, too, a state with energy $E$ changes with time as $upright(e)^(-ii E t \/ ℏ)$, so the same convention works there without any change.
]

#part[Topics and references]

#clear-check(
  ([Use the fact that the real part and the imaginary part of a complex solution are real solutions, and write the general solution], [Steps 1 and 2, the paragraph after Step 2, Problem 7.1]),
  ([Use the convention of the complex representation, and read the amplitude and the phase lag from the complex amplitude], [The definition of the complex representation, Figure 7.1, Notes, Problems 7.2(1) and 7.2(2)]),
  ([Use the fact that differentiating means multiplying by $-ii omega$, and find velocities and sums of oscillations], [Step 3, Reading the equation, the example “To add oscillations, add arrows,” Figure 7.2, Problems 7.2(3) and 7.3]),
  ([Explain why we take the real parts first when we multiply oscillations], [Common misconception, Problem 7.4]),
)

#nextsec([Section 8: Damped Oscillations])[
  The example after Step 2, $x = upright(e)^(-t) (C_1 cos 2 t + C_2 sin 2 t)$, was a motion that oscillates while it gets smaller and smaller. In the next section, a drag force proportional to the speed also acts on an object attached to a spring. We write the equation in the form $x'' + gamma x' + omega_0^2 x = 0$. Then we study how the strength of the drag decides whether the object oscillates before it comes to rest, or comes to rest without oscillating.
]
