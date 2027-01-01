#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 10.1: average power of the driving force (P_max is set to 1), Q = 5. The width at half maximum is exactly gamma
#let pw(w, g) = (g * g * w * w) / (calc.pow(1 - w * w, 2) + g * g * w * w)
#let fig101 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (3.4, 2.4)
  let g = 0.2
  xy-axes(x0: 0, x1: 1.8, y0: 0, y1: 1.15, sx: sx, sy: sy, xt: (0.5, 1, 1.5), yt: (0.5, 1), xl: [$omega \/ omega_0$], yl: [$chevron.l P chevron.r \/ P_"max"$])
  fplot(w => pw(w, g), 0.001, 1.8, sx: sx, sy: sy, n: 260, stroke: (paint: c.red, thickness: 1.3pt))
  let wp = g / 2 + calc.sqrt(g * g / 4 + 1)
  let wm = -g / 2 + calc.sqrt(g * g / 4 + 1)
  line((wm * sx, 0.5 * sy), (wp * sx, 0.5 * sy), stroke: (paint: c.blue, thickness: 0.9pt), mark: (start: "stealth", end: "stealth", fill: c.blue, scale: 0.35))
  line((0, 0.5 * sy), (wm * sx, 0.5 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((wp * sx + 0.1, 0.5 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[width $Delta omega = gamma$])
  content((1.1 * sx, 0.95 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[$Q = omega_0 \/ gamma = 5$])
})

#opener(no: 10, title: [The Sharpness of Resonance], subtitle: [The width of the peak and the Q factor])

#goals(
  [Find the time average of the product of two oscillating quantities with the #strong[time average in the complex representation], $(1 \/ 2) op("Re") [A overline(B)]$],
  [Find the average work that the driving force does on a forced oscillation, and show that it is largest at $omega = omega_0$ and that its width at half the maximum height (the #strong[resonance width]) is $gamma$],
  [Explain the #strong[Q factor] $omega_0 \/ gamma$ in two ways: as the sharpness of resonance, and through how fast a damped oscillation loses its energy],
)

#prereq[Section 7 (the complex representation, and the warning about products of oscillations), Section 8 (how the energy of a damped oscillation decreases), and Section 9 (the complex amplitude of a forced oscillation). From earlier volumes: Volume 1, Section 9 (work, $W = integral F v dif t$), and Volume 2, Section 6 (the complex conjugate). From high school physics: power. (All of these are reviewed in the Background box below.)]

#part[Context]

In Figure 9.1 of Section 9, the resonance peak was higher and narrower when the drag was weaker. A tuning fork keeps ringing for a long time after you strike it, and it resonates strongly only with a sound of exactly the same pitch. The springs of a car behave differently. They stop shaking soon, and they do not resonate much with shaking at any frequency. A radio can pick out one station because the resonance of its electric circuit is sharp.

What number can we use to describe how sharp a resonance peak is? In this section, we calculate how much work the driving force does on average during one period. We then plot this average against $omega$, and show that the width of the peak is exactly $gamma$. (For the amplitude peak in Figure 9.1, the width at half the maximum height is not $gamma$. It is about 1.7 times $gamma$ when $gamma$ is small.) To do this, we first prepare a quick way to calculate the average of the product of two oscillating quantities with the complex representation.

#recall(src: [Sections 7, 8, and 9; Volume 1, Section 9; Volume 2, Section 6; high school physics])[
  - Complex representation (Section 7): we write an oscillation as $op("Re") [A upright(e)^(-ii omega t)]$, and to differentiate, we multiply by $-ii omega$. The product of two oscillations is not the real part of the product of their complex representations.
  - Complex conjugate (Volume 2, Section 6): the complex conjugate of $z = x + ii y$ is $overline(z) = x - ii y$. We have $z overline(z) = |z|^2$, and $z + overline(z) = 2 x$, so $op("Re") z = (z + overline(z)) \/ 2$. The conjugate has the same absolute value as $z$, and its argument has the opposite sign. So, thinking of multiplication in polar form, we get $overline(z w) = overline(z) thin overline(w)$ and $overline(upright(e)^(-ii omega t)) = upright(e)^(ii omega t)$.
  - Energy of a damped oscillation (Section 8): when the drag is weak, the energy, averaged over a period, decreases as $upright(e)^(-gamma t)$. The energy that the drag force takes away per second is $b v^2$.
  - Forced oscillation (Section 9): for $x'' + gamma x' + omega_0^2 x = f_0 cos omega t$ ($f_0 = F_0 \/ m$, which is not a frequency), the complex amplitude of the forced oscillation is $A = f_0 \/ (omega_0^2 - omega^2 - ii gamma omega)$.
  - Power (high school physics; Volume 1, Section 9): the work that a force does on an object per second is called the power (unit: W = J/s). From $W = integral F v dif t$ in Section 9 of Volume 1, the power of a force $F$ is $F v$.
]

#part[The time average of a product of oscillations]

#step(1, [Calculate the product, and take the average])[
  Consider two oscillations with the same angular frequency, $x = op("Re") [A upright(e)^(-ii omega t)]$ and $y = op("Re") [B upright(e)^(-ii omega t)]$ (here $A$ and $B$ are the complex amplitudes). Using $op("Re") z = (z + overline(z)) \/ 2$, we get
  $ x y = 1 / 4 (A upright(e)^(-ii omega t) + overline(A) upright(e)^(ii omega t)) (B upright(e)^(-ii omega t) + overline(B) upright(e)^(ii omega t)) = 1 / 4 (A B upright(e)^(-2 ii omega t) + overline(A) thin overline(B) upright(e)^(2 ii omega t) + A overline(B) + overline(A) B). $
  Now take the average over one period, $T = 2 pi \/ omega$. The function $upright(e)^(plus.minus 2 ii omega t) = cos 2 omega t plus.minus ii sin 2 omega t$ oscillates exactly twice in one period, so its average is 0. The two terms that do not depend on time remain. Since $overline(A) B = overline(A overline(B))$,
  $ chevron.l x y chevron.r = 1 / 4 (A overline(B) + overline(A overline(B))) = 1 / 2 op("Re") [A overline(B)]. $
  The symbol $chevron.l thin chevron.r$ stands for the average over one period (the time average).
]

#definition(title: [Definition: Time average in the complex representation])[
  Let $x = op("Re") [A upright(e)^(-ii omega t)]$ and $y = op("Re") [B upright(e)^(-ii omega t)]$ be two quantities that oscillate at the same angular frequency $omega$. We can find the average of their product over one period from the complex amplitudes:
  $ chevron.l x y chevron.r = 1 / T integral_0^T x y dif t = 1 / 2 op("Re") [A overline(B)]. $
  This is called the #strong[time average in the complex representation].
]

#readeq[
  - #strong[Meaning]: The average of the product is half the product of the two amplitudes, $|A| |B|$, multiplied by the $cos$ of the phase difference. If $A = |A| upright(e)^(ii alpha)$ and $B = |B| upright(e)^(ii beta)$, it is $(1 \/ 2) |A| |B| cos (alpha - beta)$.
  - #strong[Sign]: If the phases are equal ($alpha = beta$), the average is positive and has its largest value. If they differ by $pi \/ 2$, the average is 0. If they differ by $pi$, the average is negative.
  - #strong[Units]: The unit is the product of the units of $x$ and $y$.
  - #strong[Check]: For $y = x$, we get $chevron.l x^2 chevron.r = |A|^2 \/ 2$. This agrees with the average of $cos^2$, which is $1 \/ 2$ (Section 5).
]

#part[The work done by the driving force, and the resonance width]

#step(2, [Find the average power])[
  The driving force $F = op("Re") [F_0 upright(e)^(-ii omega t)]$ acts on the forced oscillation $x = op("Re") [A upright(e)^(-ii omega t)]$ with power $F v$. The complex amplitude of the velocity is $-ii omega A$, so the time average is
  $ chevron.l P chevron.r = 1 / 2 op("Re") [F_0 overline((-ii omega A))] = 1 / 2 F_0 omega op("Re") [ii overline(A)] = 1 / 2 F_0 omega op("Im") A $
  (here we used $overline(-ii) = ii$ and $op("Re") [ii overline(A)] = op("Im") A$). From Section 9, the imaginary part of $A$ is $f_0 gamma omega \/ ((omega_0^2 - omega^2)^2 + gamma^2 omega^2)$. Put this in, and use $F_0 f_0 = F_0^2 \/ m$:
  $ chevron.l P chevron.r = F_0^2 / (2 m) (gamma omega^2) / ((omega_0^2 - omega^2)^2 + gamma^2 omega^2). $
]

Where does the average work done by the driving force go? The drag force takes away the energy $b v^2$ per second ($b = m gamma$). To find its average, use the formula of Step 1 with both $x$ and $y$ equal to the velocity $v$, whose complex amplitude is $-ii omega A$:
$ b chevron.l v^2 chevron.r = b / 2 |-ii omega A|^2 = (m gamma) / 2 omega^2 |A|^2. $
Put in $|A|^2 = f_0^2 \/ ((omega_0^2 - omega^2)^2 + gamma^2 omega^2)$, and the result is exactly the same as $chevron.l P chevron.r$ above. While the forced oscillation continues, the energy that the driving force puts in and the energy that the drag force takes away are equal on average.

#readeq[
  - #strong[Meaning]: This is the average energy that the driving force puts in per second. It balances the energy that the drag force takes away.
  - #strong[Sign]: For every $omega$, $chevron.l P chevron.r > 0$. At some times within a period the work may be negative, but on average the driving force puts energy in.
  - #strong[Units]: The unit of $F_0^2 \/ (m gamma)$ is $"N"^2 \/ ("kg/s") = "N" dot "m/s" = "J/s" = "W"$.
  - #strong[Check]: At $omega = omega_0$, the amplitude of the velocity is $omega_0 |A| = F_0 \/ (m gamma)$, and the velocity is in phase with the force (Section 9). The average of $cos^2$ is $1 \/ 2$, so $chevron.l P chevron.r = F_0^2 \/ (2 m gamma)$. Setting $omega = omega_0$ in the formula above gives the same value.
]

#step(3, [Find the height and the width of the peak])[
  Divide the numerator and the denominator of $chevron.l P chevron.r$ by $gamma^2 omega^2$:
  $ chevron.l P chevron.r = P_"max" / (1 + ((omega_0^2 - omega^2) \/ (gamma omega))^2), quad P_"max" = F_0^2 / (2 m gamma). $
  The denominator has its smallest value, 1, at $omega = omega_0$. So the average power has its maximum, $P_"max"$, exactly at $omega = omega_0$. The average power is half of this, $P_"max" \/ 2$, when the denominator is 2, that is, when $(omega_0^2 - omega^2) \/ (gamma omega)$ is 1 or $-1$. Multiply both sides by $gamma omega$. The two cases give
  $ omega^2 + gamma omega - omega_0^2 = 0, quad omega^2 - gamma omega - omega_0^2 = 0. $
  Use the quadratic formula to find the positive solution of each equation, and move the factor $1 \/ 2$ in front of the square root into the square root. The solutions are
  $ omega_- = sqrt(omega_0^2 + gamma^2 / 4) - gamma / 2, quad omega_+ = sqrt(omega_0^2 + gamma^2 / 4) + gamma / 2, $
  and their difference is exactly $omega_+ - omega_- = gamma$.
]

#definition(title: [Definition: Resonance width])[
  Consider the range of angular frequencies in which the average power of the driving force is at least half of its maximum. The width $Delta omega$ of this range is called the #strong[resonance width]. For a forced oscillation with damping coefficient $gamma$, the resonance width is $Delta omega = gamma$.
]

#zu([10.1], fig101, [The average power of the driving force (the maximum is set to 1). It is largest at $omega = omega_0$. The range in which it is at least half of the maximum has a width of exactly $gamma$ (blue arrow). The figure shows the case $gamma = 0.2 omega_0$ ($Q = 5$).])

#part[The Q factor]

#definition(title: [Definition: Q factor])[
  We describe the sharpness of the resonance of a forced oscillation by the ratio of $omega_0$ to the resonance width. The number
  $ Q = omega_0 / (Delta omega) = omega_0 / gamma $
  is called the #strong[Q factor].
]

We can read the Q factor in two ways. The first is the sharpness of resonance. The resonance width is $1 \/ Q$ of $omega_0$, so the larger the Q factor, the narrower the peak. Also, as we saw in Section 9, the amplitude at $omega = omega_0$ is $omega_0 \/ gamma = Q$ times the amplitude for slow pushing.

The second is how slowly the oscillation decays after we stop pushing. As we saw in Section 8, when the drag is weak, the energy decreases as $upright(e)^(-gamma t)$. The fraction of the energy that is lost in one period, $T = 2 pi \/ omega_0$, is $1 - upright(e)^(-gamma T) approx gamma T = 2 pi \/ Q$. In other words,
$ Q approx 2 pi times ("stored energy") / ("energy lost in one period"). $
The energy falls to $1 \/ upright(e)$ of its value in the time $1 \/ gamma = Q \/ omega_0$, and the number of oscillations in this time is $Q \/ (2 pi)$. The sharper the resonance, the longer the oscillation keeps ringing.

#example(title: [The Q factor of a tuning fork])[
  Suppose that we strike a tuning fork of 440 Hz, and that the energy of its sound falls to $1 \/ upright(e)$ of its original value in 10 s. The energy decreases as $upright(e)^(-gamma t)$, so the damping coefficient is $gamma = 1 \/ (10 "s") = 0.10$~1/s. The angular frequency is $omega_0 = 2 pi times 440 approx 2.76 times 10^3$~rad/s, so
  $ Q = omega_0 / gamma approx (2.76 times 10^3) / 0.10 approx 2.8 times 10^4. $
  The resonance width is $gamma = 0.10$~rad/s. As a frequency, this is only $0.10 \/ (2 pi) approx 0.016$~Hz. This tuning fork hardly resonates with a sound whose frequency is only slightly different from 440 Hz.
]

#misread[
  “The larger the Q factor, the more strongly an object oscillates under a force of any frequency.” An object with a large Q factor oscillates with a large amplitude only very close to $omega_0$. If the angular frequency differs from $omega_0$ by many times the resonance width $omega_0 \/ Q$, the amplitude is much smaller than at resonance. Also, critical damping ($gamma = 2 omega_0$) corresponds to $Q = 1 \/ 2$. For $Q <= 1 \/ 2$, the object does not oscillate after we stop pushing. The Q factor is one number that tells us two things: how readily the object oscillates, and how strongly it selects one frequency.
]

#summary[The time average of a product is $(1 \/ 2) op("Re") [A overline(B)]$. The average power is largest at $omega = omega_0$, and the width of its peak is $gamma$. The sharpness of resonance is $Q = omega_0 \/ gamma$, and the fraction of energy lost in one period is $2 pi \/ Q$.]

#part[Problems]

#exercise([10.1])[
  Use the time average in the complex representation to find the following averages.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) $chevron.l cos^2 omega t chevron.r$ #h(2em) (2) $chevron.l cos omega t sin omega t chevron.r$ #h(2em) (3) $chevron.l cos omega t cos (omega t - phi) chevron.r$],
  )
]

#exercise([10.2])[
  An object of mass 0.20 kg makes a forced oscillation with $omega_0 = 10$~rad/s and $gamma = 2.0$~1/s. The amplitude of the driving force is $F_0 = 0.10$~N.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the maximum of the average power, $P_"max"$, and the Q factor.],
    [(2) Find the two angular frequencies at which the average power is $P_"max" \/ 2$, and check that their difference is $gamma$.],
  )
]

#exercise([10.3])[
  A pendulum swings with a small swing angle. While it swings back and forth 20 times, its amplitude becomes half as large. Assume that the drag is weak and that we can take the period to be $T = 2 pi \/ omega_0$.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the Q factor of this pendulum ($ln 2 approx 0.693$).],
    [(2) Now a periodic force drives this pendulum. What fraction of $omega_0$ is the resonance width? Also, when the force drives the pendulum exactly at $omega = omega_0$, what is the ratio of the amplitude to the amplitude for slow pushing?],
  )
]

#exercise([10.4])[
  Use $tan phi = gamma omega \/ (omega_0^2 - omega^2)$ to show that, at the angular frequencies where the average power is $P_"max" \/ 2$, the phase lag $phi$ of the displacement is $pi \/ 4$ or $3 pi \/ 4$.
]

#deepdive[
  The spectral lines of the light emitted by atoms are narrow, but they do have a width. This width is connected to the damping of the oscillation in the atom (its Q factor). We study this in Section 9 of Volume 55, “The Width of Spectral Lines.” We also use the time average in the complex representation from this section to calculate the average energy carried by an electromagnetic wave, in Section 4 of Volume 23, “Transport of Energy and Momentum.”
]

#part[Topics and references]

#clear-check(
  ([Find the time average of a product of oscillations with the complex representation], [Step 1, the definition of the time average in the complex representation, Reading the equation, Problem 10.1]),
  ([Find the average power of the driving force, and explain the energy balance], [Step 2 and the paragraph after it, Problem 10.2(1)]),
  ([Show that the resonance width is $gamma$], [Step 3, the definition of the resonance width, Figure 10.1, Problems 10.2(2) and 10.4]),
  ([Explain the Q factor in two ways: as the sharpness of resonance, and through how slowly the oscillation decays], [The definition of the Q factor and the paragraphs after it, the example “The Q factor of a tuning fork,” Common misconception, Problems 10.2(1) and 10.3]),
)

#nextsec([Section 11: Small Oscillations about an Equilibrium Point])[
  At an equilibrium with $U''(x_0) > 0$, Taylor expansion gives a restoring force proportional to displacement to first order. If $U''(x_0) = 0$, the linear term vanishes and the linear approximation is inconclusive. // encheck-ok: State the curvature criterion and its degenerate case.
]
