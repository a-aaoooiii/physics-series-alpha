#import "/en/template/physics.typ": *

#cover(
  vol: "Volume 3", title: "Solving the Equation of Motion", subtitle: "Differential Equations and Oscillations with One Degree of Freedom", part: "Part 1: Motion and Change",
  outcomes: (
    [Separation of variables, integrating factors, and characteristic equations],
    [Complex representation of damped and forced oscillations, resonance, and the Q factor],
    [Stability of equilibrium and the simple harmonic approximation at a potential minimum with positive curvature],
  ),
  info: (
    [11 sections],
    [Prerequisites: Volumes 1 and 2],
    [December 2026, First edition],
  ),
)

#chapter(kind: "front", title: [Volume Overview])
#part[Overview]

For a spring or a body subject to drag, the force depends on position or velocity. Direct integration in time as in Volume 1 generally fails. The #strong[differential equation] relates an unknown function to its derivatives (Section 1). Separation of variables (Section 2) and integrating factors (Section 4) apply to first-order equations, including motion in air or water (Section 3). Amplitude, angular frequency, and phase specify simple harmonic motion (Section 5). An exponential trial solution reduces a second-order linear homogeneous equation with constant coefficients to a quadratic equation (Section 6). The convention $upright(e)^(-ii omega t)$ (Section 7) applies to damped and forced oscillations. The Q factor measures the sharpness of resonance (Sections 8–10). Near a potential minimum with positive curvature, small oscillations are approximately harmonic (Section 11).

#part[Sections]
#sec-table(
  (1, [What Is a Differential Equation?], [General and particular solutions for position- or velocity-dependent forces]),
  (2, [Separation of Variables], [Integration of separated equations for cooling tea and draining water]),
  (3, [Motion with Drag], [Terminal velocity for drag forces proportional to speed or speed squared]),
  (4, [First-Order Linear Differential Equations], [Integrating factors and the response lag for a time-dependent force]),
  (5, [Simple Harmonic Motion], [Amplitude, angular frequency, and phase in $a cos (omega t - phi)$]),
  (6, [Second-Order Linear Differential Equations], [General solutions by the principle of superposition and the characteristic equation]),
  (7, [Solving Oscillations with Complex Numbers], [Differentiation by multiplication in $op("Re") [A upright(e)^(-ii omega t)]$]),
  (8, [Damped Oscillations], [Damped oscillation, critical damping, and overdamping as functions of drag]),
)
#sec-table(
  (9, [Forced Oscillations and Resonance], [Amplitude, phase lag, and resonance under periodic forcing]),
  (10, [The Sharpness of Resonance], [Resonance width $gamma$ and Q factor from average power]),
  (11, [Small Oscillations about an Equilibrium Point], [Stability and the harmonic approximation near a minimum]),
)

#part[Prerequisites]
The prerequisites include calculus and the equation of motion from Volume 1, approximation and complex numbers from Volume 2, and the following high school topics.

#vol-table(
  ([Volume 1], [Derivatives and rules for differentiation, definite integrals, the fundamental theorem of calculus, integration by substitution and by parts, the equation of motion, initial conditions, work, energy, potential energy, and energy conservation]),
  ([Volume 2], [Linear approximation, exponential and logarithmic functions, derivatives of trigonometric functions, inverse trigonometric functions, Taylor expansion, complex numbers, polar form, Euler's formula, hyperbolic functions, the small-angle approximation, and dimensions]),
  ([High school math], [Complex roots of quadratic equations, relations between roots and coefficients, partial fractions, addition formulas, and combining sinusoids]),
  ([High school physics], [Masses on springs, pendulums, amplitude, period, frequency, power, buoyancy, and air resistance]),
)

#pagebreak(weak: true)
#part[Related volumes]
#vol-table(
  ([Volumes 4, 6, and 7], [Drag in three dimensions, orbits, stability of circular orbits, and the physical pendulum]),
  ([Volumes 9–11], [Complex representation of coupled oscillations, linear response, sinusoidal waves, and interference]),
  ([Volumes 13 and 14], [Stability and small oscillations in several variables and in phase space]),
  ([Volumes 20 and 23], [Time averages in oscillating circuits and in the intensity and absorption of electromagnetic waves]),
  ([Volume 25], [Complex oscillations as rotations in the complex plane]),
  ([Volume 28], [Radiation intensity from a charge and radiation damping]),
  ([Volumes 32–36], [Separation of variables, resonance width, and drag in heat transfer and statistical physics]),
  ([Volumes 39 and 44], [Characteristic equations for waves in a well and resonance widths in scattering]),
  ([Volumes 53–63], [Electrical conduction, spectral line widths, dynamical systems, and numerical calculations]),
)

#chapter(kind: "front", title: [Prerequisite Problems], lead: [Volumes 1 and 2 and high school mathematics and physics.])
#test-note[Solutions precede Section 1 in the Solutions book.]

#exercise([1], kind: [Prerequisite Problem])[
  Differentiate with respect to $t$. Treat $omega$ and $phi$ as constants.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) $upright(e)^(-2 t) sin 3 t$ #h(1em) (2) $ln (1 + t^2)$ #h(1em) (3) $cos (omega t - phi)$, twice],
    [(4) $sinh 3 t$],
  )
]

#exercise([2], kind: [Prerequisite Problem])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Evaluate $integral_0^T upright(e)^(-k t) dif t$ for $k > 0$ and $T > 0$.],
    [(2) Evaluate $integral_0^1 dif x \/ (1 + 2 x)$.],
    [(3) Evaluate $integral_0^1 t upright(e)^t dif t$ by integration by parts.],
  )
]

#exercise([3], kind: [Prerequisite Problem])[
  Let $ii$ denote the imaginary unit.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Express $1 - sqrt(3) ii$ as $r upright(e)^(ii theta)$ with $r > 0$ and $-pi < theta <= pi$.],
    [(2) Evaluate $upright(e)^(ii pi \/ 2)$ and $upright(e)^(-ii pi)$ in the form $x + ii y$.],
    [(3) Solve the quadratic equation $lambda^2 + 2 lambda + 10 = 0$.],
    [(4) Express $cos t + sqrt(3) sin t$ as $a cos (t - phi)$ with $a > 0$ and $-pi < phi <= pi$.],
  )
]

#pagebreak(weak: true)
#exercise([4], kind: [Prerequisite Problem])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Expand $upright(e)^x$ and $cos x$ about $x = 0$ through second order.],
    [(2) Estimate $1 \/ sqrt(1.04)$ by linear approximation.],
    [(3) For small $theta$ in radians, replace $sin theta$ by $theta$. Estimate the largest magnitude of $theta$ in radians for a relative error of at most 1%.],
  )
]

#exercise([5], kind: [Prerequisite Problem])[
  A spring of constant $k$ is attached to a mass $m$ that moves along a line on a frictionless floor. Set $x = 0$ at the natural length of the spring.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Write the equation of motion.],
    [(2) From the potential energy $U(x) = k x^2 \/ 2$, calculate the force using $F = -upright(d) U \/ upright(d) x$. Compare with (1).],
    [(3) Release the mass from rest at $x = A$ with positive amplitude. Find its speed at $x = 0$ by conservation of mechanical energy.],
  )
]
