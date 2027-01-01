#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 9.1: amplitude (left) and phase lag (right) of a forced oscillation. For smaller gamma, the peak at omega = omega_0 is sharper
#let amp(w, g) = 1 / calc.sqrt(calc.pow(1 - w * w, 2) + g * g * w * w)
#let lag(w, g) = { let v = calc.atan2(1 - w * w, g * w); v / 1deg }
#let fig91 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.75, 0.55)
  xy-axes(x0: 0, x1: 2.2, y0: 0, y1: 5.6, sx: sx, sy: sy, xt: (1, 2), yt: (1, 5), xl: [$omega \/ omega_0$], yl: [amplitude (in units of $f_0 \/ omega_0^2$)])
  for (g, col, d) in ((0.2, c.red, none), (0.5, c.blue, "dashed"), (1.0, c.green, "dotted")) {
    fplot(w => calc.min(amp(w, g), 5.6), 0, 2.2, sx: sx, sy: sy, n: 220, stroke: (paint: col, thickness: 1.2pt, dash: d))
  }
  for (i, (txt, col, d)) in (([$gamma = 0.2 omega_0$], c.red, none), ([$gamma = 0.5 omega_0$], c.blue, "dashed"), ([$gamma = omega_0$], c.green, "dotted")).enumerate() {
    let yy = (4.9 - 0.8 * i) * sy
    line((1.3 * sx, yy), (1.5 * sx, yy), stroke: (paint: col, thickness: 1.2pt, dash: d))
    content((1.54 * sx, yy), anchor: "west", lab(size: 8pt, fill: col, txt))
  }
  let ox = 5.8
  group({
    translate((ox, 0))
    let sy2 = 3.0 / 180
    xy-axes(x0: 0, x1: 2.2, y0: 0, y1: 190, sx: sx, sy: sy2, xt: (1, 2), yt: (90, 180), xl: [$omega \/ omega_0$], yl: [phase lag $phi$ (degrees)])
    line((0, 90 * sy2), (sx, 90 * sy2), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    line((sx, 0), (sx, 90 * sy2), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    for (g, col, d) in ((0.2, c.red, none), (0.5, c.blue, "dashed"), (1.0, c.green, "dotted")) {
      fplot(w => lag(w, g), 0.001, 2.2, sx: sx, sy: sy2, n: 220, stroke: (paint: col, thickness: 1.2pt, dash: d))
    }
  })
})

#opener(no: 9, title: [Forced Oscillations and Resonance], subtitle: [Amplitude and phase as functions of driving frequency])

#goals(
  [Explain that the equation for a spring pushed by a periodic force is an #strong[inhomogeneous equation], and that its general solution is the sum of “the general solution of the equation with the right-hand side set to 0” and “one solution”],
  [Use the complex representation to find the amplitude and the phase lag of a #strong[forced oscillation]],
  [Use the graphs of the amplitude and the phase lag to explain #strong[resonance]: the amplitude becomes large when the driving angular frequency is close to $omega_0$],
)

#prereq[Section 4 (how to build the general solution), Section 6 (the principle of superposition), Section 7 (the complex representation), and Section 8 (damped oscillations). From an earlier volume: Volume 2, Sections 3 and 6 (inverse trigonometric functions, the complex conjugate). (All of these are reviewed in the Background box below.)]

#part[Context]

A swing driven near its natural frequency can develop a large amplitude even under a small periodic force. The response is weaker away from resonance. Examples include a washing machine during spin-up and wind-driven vibrations of bridges and buildings.

In Section 8, drag causes free oscillations to decay. Under periodic forcing, the solution method of Section 4 and the complex representation of Section 7 give the amplitude as a function of driving frequency.

#recall(src: [Sections 4, 6, 7, and 8; Volume 2, Sections 3 and 6])[
  - Building solutions (Section 4): for a linear equation, the difference of two solutions is a solution of the equation with the right-hand side set to 0. So the general solution is the sum of “the general solution of the equation with the right-hand side set to 0” and “one solution of the original equation.”
  - Principle of superposition (Section 6): for a linear equation whose right-hand side is 0, if we multiply solutions by constants and add them, the result is also a solution.
  - Complex representation (Section 7): we write an oscillation as $x = op("Re") [A upright(e)^(-ii omega t)]$. Then $|A|$ is the amplitude, $arg A = phi$ is the phase lag, and $x = |A| cos (omega t - phi)$. To differentiate with respect to time, we multiply $A$ by $-ii omega$.
  - Damped oscillations (Section 8): in all three cases, the solutions of $x'' + gamma x' + omega_0^2 x = 0$ approach 0 as time passes.
  - Inverse trigonometric functions (Volume 2, Section 3): $arctan y$ is the value of $x$ in the range $-pi \/ 2 < x < pi \/ 2$ for which $tan x = y$.
  - Complex conjugate (Volume 2, Section 6): the complex conjugate of $z = x + ii y$ is $overline(z) = x - ii y$, and $z overline(z) = |z|^2$ is a real number. If we multiply the numerator and the denominator by the conjugate of the denominator, the denominator becomes real.
]

#part[Inhomogeneous equations and how to build their solutions]

#step(1, [Push with a periodic force])[
  An object of mass $m$ is attached to a spring with spring constant $k$, and a drag force $-b v$ acts on it. We push this object with a force $F_0 cos omega t$, which we call the driving force. The equation of motion is $m x'' = -k x - b x' + F_0 cos omega t$. Dividing by $m$, we get
  $ (dif^2 x) / (dif t^2) + gamma (dif x) / (dif t) + omega_0^2 x = f_0 cos omega t $
  (here $gamma = b \/ m$, $omega_0 = sqrt(k \/ m)$, and $f_0 = F_0 \/ m$). The quantity $f_0$ is the size of the driving force divided by the mass (its unit is m/s²). It is not the frequency $f$ of Section 5. The right-hand side now contains a function of time that does not involve $x$. The symbol $omega_0$ is the angular frequency at which the spring oscillates by itself when there is no drag (Section 5), and $omega$ is the angular frequency of the driving force. These are two different quantities.
]

#definition(title: [Definition: Inhomogeneous equation])[
  A linear differential equation that has a term without $x$ (a function of time only) is called an #strong[inhomogeneous equation]. The equation that we get by setting that term to 0 is called the homogeneous equation corresponding to the original equation.
]

#theorem(title: [General solution of an inhomogeneous equation])[
  The general solution of an inhomogeneous equation is the general solution of the corresponding homogeneous equation plus one solution of the inhomogeneous equation.
]

The reason is the same as in Section 4. Suppose that $x_1$ and $x_2$ are both solutions of the inhomogeneous equation. When we subtract one equation from the other, the right-hand side $f_0 cos omega t$ cancels, so the difference $x_1 - x_2$ is a solution of the homogeneous equation. The solutions of the homogeneous equation can only have the forms that we found in Section 8. So every solution can be written as the sum of “one solution $x_p$” and “a solution of the homogeneous equation.”

As we saw in Section 8, the solutions of the homogeneous equation approach 0 as time passes. Therefore, after a long time, only $x_p$ remains, and $x_p$ does not depend on the initial conditions. Any difference in how the oscillation started disappears in the end.

#part[Finding the forced oscillation with the complex representation]

#step(2, [Write the right-hand side in the complex representation too])[
  Since $f_0 cos omega t = op("Re") [f_0 upright(e)^(-ii omega t)]$, we solve the equation
  $ z'' + gamma z' + omega_0^2 z = f_0 upright(e)^(-ii omega t) $
  for a function $z(t)$ whose values are complex numbers, and then take the real part. The coefficients $gamma$ and $omega_0^2$ are real numbers, so the real part of $z$, $x = op("Re") z$, satisfies the original equation, as in Step 1 of Section 7. Set $z = A upright(e)^(-ii omega t)$. To differentiate, we multiply by $-ii omega$, so
  $ (-omega^2 - ii gamma omega + omega_0^2) A upright(e)^(-ii omega t) = f_0 upright(e)^(-ii omega t), quad A = f_0 / (omega_0^2 - omega^2 - ii gamma omega). $
  The differential equation has become a linear equation for $A$.
]

Multiply the numerator and the denominator by the complex conjugate of the denominator, $omega_0^2 - omega^2 + ii gamma omega$:
$ A = (f_0 (omega_0^2 - omega^2 + ii gamma omega)) / ((omega_0^2 - omega^2)^2 + gamma^2 omega^2). $
The absolute value and the argument of $A$ are given by
$ |A| = f_0 / sqrt((omega_0^2 - omega^2)^2 + gamma^2 omega^2), quad cos phi = (omega_0^2 - omega^2) / D, quad sin phi = (gamma omega) / D, $
where $D = sqrt((omega_0^2 - omega^2)^2 + gamma^2 omega^2)$. Since $sin phi > 0$, the phase lag $phi$ is between 0 and $pi$. In determining $phi$ from $tan phi = gamma omega \/ (omega_0^2 - omega^2)$, the principal value of $arctan$ is always between $-pi \/ 2$ and $pi \/ 2$. So we need two cases, depending on whether $omega$ is smaller or larger than $omega_0$:
$ phi = arctan (gamma omega) / (omega_0^2 - omega^2) quad (omega < omega_0), quad phi = pi - arctan (gamma omega) / (omega^2 - omega_0^2) quad (omega > omega_0). $
The forced oscillation is $x_p = |A| cos (omega t - phi)$. Its phase lags behind the driving force $F_0 cos omega t$ by $phi$.

#definition(title: [Definition: Forced oscillation])[
  Suppose that a periodic force keeps pushing an object. After the solution of the homogeneous equation has disappeared, the object continues to oscillate at the same angular frequency $omega$ as the driving force. This oscillation, $x_p = |A| cos (omega t - phi)$, is called a #strong[forced oscillation].
]

#readeq[
  - #strong[Meaning]: The object oscillates at the angular frequency $omega$ of the driving force, not at its own angular frequency $omega_0$. The amplitude $|A|$ and the phase lag $phi$ depend on the difference between $omega$ and $omega_0$ and on the strength of the drag, $gamma$.
  - #strong[Sign]: The phase lag $phi$ is between 0 and $pi$, so the displacement always lags behind the force. The phase lag is smaller than $pi \/ 2$ if $omega < omega_0$, and larger than $pi \/ 2$ if $omega > omega_0$.
  - #strong[Units]: The unit of $f_0 = F_0 \/ m$ is m/s², and the unit of the denominator is 1/s², so the unit of $|A|$ is m.
  - #strong[Check]: As $omega -> 0$ (pushing slowly), $|A| -> f_0 \/ omega_0^2 = F_0 \/ k$ and $phi -> 0$. This agrees with how far the spring stretches when we pull it gently with a force $F_0$.
]

#part[Resonance]

#zu([9.1], fig91, [The amplitude of a forced oscillation (left; the amplitude for slow pushing, $f_0 \/ omega_0^2$, is set to 1) and the phase lag $phi$ (right). The damping coefficient is $gamma = 0.2 omega_0$ (red), $0.5 omega_0$ (dashed blue), and $omega_0$ (dotted green). The smaller $gamma$ is, the more sharply the amplitude rises around $omega = omega_0$, and the more suddenly the phase lag changes as it passes through $90 degree$ at $omega = omega_0$.])

As Figure 9.1 shows, when $gamma$ is small, the amplitude becomes very large where the driving angular frequency $omega$ is close to $omega_0$. At $omega = omega_0$, the amplitude is $|A| = f_0 \/ (gamma omega_0)$. This is $omega_0 \/ gamma$ times the amplitude for slow pushing, $f_0 \/ omega_0^2$.

#definition(title: [Definition: Resonance])[
  The amplitude of a forced oscillation becomes large when the angular frequency $omega$ of the periodic force is close to $omega_0$, the object's own angular frequency without drag. This is called #strong[resonance].
]

#step(3, [Find where the amplitude is largest])[
  The amplitude $|A|$ is largest when the expression under the square root in the denominator, $(omega_0^2 - omega^2)^2 + gamma^2 omega^2$, is smallest. Set $u = omega^2$. The expression becomes $(u - omega_0^2)^2 + gamma^2 u$, and its derivative with respect to $u$ is $2 (u - omega_0^2) + gamma^2$. The derivative is 0 at $u = omega_0^2 - gamma^2 \/ 2$, and the expression is smallest there (when $gamma^2 < 2 omega_0^2$). So the amplitude is largest when
  $ omega = sqrt(omega_0^2 - gamma^2 / 2). $
  If $gamma$ is small, this is almost equal to $omega_0$.
]

The phase lag also changes a lot. If we push slowly, with $omega$ much smaller than $omega_0$, the object moves together with the force ($phi approx 0$). If we push fast, with $omega$ much larger than $omega_0$, the object moves in the direction opposite to the force ($phi approx pi$). Exactly at $omega = omega_0$, we have $cos phi = 0$, so $phi = pi \/ 2$. In this case the velocity $x'_p$ is ahead of the displacement by $pi \/ 2$, so the velocity changes exactly in phase with the driving force. The force always pushes in the direction of motion, and the object receives energy in the most efficient way. For a swing, power transfer is greatest when the applied force acts along the velocity at the midpoint, where the speed is greatest.

#example(title: [Resonance without drag])[
  Suppose that there is no drag ($gamma = 0$) and that we push exactly at $omega = omega_0$. Then the denominator of $A$ is 0, and there is no solution of the form $A upright(e)^(-ii omega t)$. In Section 6, when the characteristic equation had one repeated solution, a solution of the form $t upright(e)^(lambda t)$ appeared. In the same way, we now look for a solution of the form $t (B cos omega_0 t + C sin omega_0 t)$. Substituting this and comparing the coefficients of $cos omega_0 t$ and $sin omega_0 t$, we get $B = 0$ and $C = f_0 \/ (2 omega_0)$. So the following function is a solution:
  $ x_p = f_0 / (2 omega_0) t sin omega_0 t. $
  We check it. The derivatives are $x'_p = (f_0 \/ (2 omega_0)) (sin omega_0 t + omega_0 t cos omega_0 t)$ and
  $ x''_p = f_0 / (2 omega_0) (2 omega_0 cos omega_0 t - omega_0^2 t sin omega_0 t) = f_0 cos omega_0 t - omega_0^2 x_p, $
  so $x''_p + omega_0^2 x_p = f_0 cos omega_0 t$. The amplitude grows in proportion to the time, without bound. In a real system the growth stops at some point, because of drag, or because the spring stretches so far that the equation no longer holds.
]

#misread[
  “At resonance, an object oscillates at its own angular frequency $omega_0$.” The angular frequency of a forced oscillation is always $omega$, the angular frequency of the driving force. Resonance means that the amplitude of this oscillation becomes large when $omega$ is brought close to $omega_0$. Also, if $gamma$ is not 0, the value of $omega$ at which the amplitude is largest is slightly different from $omega_0$ (Step 3).
]

#summary[The forced oscillation of $x'' + gamma x' + omega_0^2 x = f_0 cos omega t$ follows from $A = f_0 \/ (omega_0^2 - omega^2 - ii gamma omega)$. The amplitude becomes large for $omega approx omega_0$ (resonance), and the phase lag is $pi \/ 2$ at $omega = omega_0$.]

#part[Problems]

#exercise([9.1])[
  From $t = 0$, a constant force acts on an object attached to a spring ($omega_0 = 2$~rad/s). The equation is $x'' + 4 x = 8$ ($x$ in m, $t$ in s; there is no drag).
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find one solution that is a constant, and write the general solution.],
    [(2) Find the solution for $x(0) = 0$ and $x'(0) = 0$. In what range does the object move?],
  )
]

#exercise([9.2])[
  Consider the forced oscillation with $gamma = 2.0$~1/s, $omega_0 = 10$~rad/s, and $f_0 = 0.50 space "m/s"^2$.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the amplitude and the phase lag $phi$ for the driving angular frequencies $omega = 5$, 10, and 20 rad/s.],
    [(2) When $omega = 10$~rad/s, how are the phases of the velocity of the object and of the driving force related? Explain how this relation makes the amplitude large.],
  )
]

#exercise([9.3])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) The general solution of the equation in the example “Resonance without drag” is $x = x_p + C_1 cos omega_0 t + C_2 sin omega_0 t$. Find $C_1$ and $C_2$ so that $x(0) = 0$ and $x'(0) = 0$.],
    [(2) Let $omega_0 = 10$~rad/s and $f_0 = 0.20 space "m/s"^2$. After about how many seconds does the amplitude become larger than 0.10 m?],
  )
]

#exercise([9.4])[
  When $gamma$ is much smaller than $omega_0$, the amplitude at resonance is about $omega_0 \/ gamma$ times the amplitude for slow pushing. A pendulum with a small swing angle ($omega_0 = 3.0$~rad/s) is driven at resonance, with drag $gamma = 0.030$~1/s. What is the ratio of its amplitude to the amplitude for slow pushing? Also, how different from $omega_0$ is the value of $omega$ at which the amplitude is largest?
]

#deepdive[
  If we change the angular frequency of the driving force little by little and measure the amplitude, we can find $omega_0$ and $gamma$ of the object itself. In Section 11 of Volume 10, “Linear Response,” we extend this idea of “push, and study the response” to a force that is a mixture of many frequencies. Also, the electric field of light pushes the electrons in atoms, and the electrons make forced oscillations. This explains why the refractive index of glass depends on the color of the light. We study it in Section 6 of Volume 23, “Dispersion and Absorption.”
]

#part[Topics and references]

#clear-check(
  ([Explain how the general solution of an inhomogeneous equation is built, and use it], [Step 1, the definition of an inhomogeneous equation, the theorem, Problems 9.1 and 9.3(1)]),
  ([Find the amplitude and the phase lag of a forced oscillation with the complex representation], [Step 2, the definition of a forced oscillation, Reading the equation, Problem 9.2(1)]),
  ([Explain resonance with the graphs of the amplitude and the phase lag], [Figure 9.1, the definition of resonance, Step 3, the paragraph on the phase lag, Common misconception, Problems 9.2(2) and 9.4]),
  ([Show that the amplitude grows with time at resonance without drag], [The example “Resonance without drag,” Problem 9.3]),
)

#nextsec([Section 10: The Sharpness of Resonance])[
  As $gamma$ became smaller, the resonance peak became higher and narrower. In the next section, we use the complex representation to calculate the average work that the driving force does on the object. We then look at the range of angular frequencies in which this average is at least half of its maximum, and show that the width of this range is exactly $gamma$. The sharpness of the peak is described by a number called the Q factor. We will see that the Q factor also tells us how many periods it takes for the energy to be lost in the damped oscillation of Section 8.
]
