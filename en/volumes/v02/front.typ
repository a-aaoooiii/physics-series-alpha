#import "/en/template/physics.typ": *

#cover(
  vol: "Volume 2", title: "Taylor Expansion and Approximation", subtitle: "Taylor Expansion, the Exponential Function, and Euler’s Formula", part: "Part 1: Motion and Change",
  outcomes: (
    [Taylor polynomials and error estimates],
    [Exponential and logarithmic functions, trigonometric derivatives, Euler's formula, oscillations, and rotations],
    [Small-angle approximation, dimensional analysis, and order-of-magnitude estimates],
  ),
  info: (
    [8 sections],
    [Prerequisite: Volume 1],
    [December 2026, First edition],
  ),
)

#chapter(kind: "front", title: [Volume Overview])

#part[Overview]

A #strong[Taylor expansion] approximates a function locally by a polynomial. Its linear part is the function value $+$ slope $times$ displacement $+ dots.c$ with higher terms omitted in Section 1. Sections 2 and 3 derive exponential, logarithmic, and trigonometric derivatives. Sections 4 and 5 treat higher orders, remainders, and convergence of series. For the imaginary argument $ii theta$, #strong[Euler's formula] relates the complex exponential to sine and cosine, representing oscillations and rotations (Sections 6 and 7). Section 8 covers the small-angle approximation, dimensional analysis, and order-of-magnitude estimates.

#part[Sections]

#sec-table(
  (1, [Linear Approximation], [Replace a graph with its tangent line, and estimate the size of the error and how errors propagate]),
  (2, [Exponential and Logarithmic Functions], [Define the natural logarithm by an integral, and build the exponential function as its inverse function]),
  (3, [Derivatives of Trigonometric Functions], [Derive the derivatives of the trigonometric functions from $sin h \/ h -> 1$, and build the inverse trigonometric functions]),
  (4, [Taylor Expansion], [Approximate a function by a polynomial with the same derivatives, and estimate the error with the formula for the remainder]),
  (5, [Series and Convergence], [Define the value of an endless sum as a limit, and study tests for convergence and the radius of convergence]),
  (6, [Complex Numbers and the Complex Plane], [Draw complex numbers as arrows in a plane, and read multiplication as rotation]),
  (7, [Euler's Formula], [Derive $upright(e)^(ii theta) = cos theta + ii sin theta$, and build the complex exponential function and the hyperbolic functions]),
  (8, [Approximation and Estimation in Physics], [Turn the equation of a pendulum into the equation of simple harmonic motion with the small-angle approximation, and get a rough idea of the answer from dimensions and orders of magnitude]),
)

#part[Prerequisites]

The prerequisites are calculus from Volume 1 and the following high school topics.

#vol-table(
  ([Volume 1], [Derivatives and the rules for differentiation (the product, quotient, and chain rules), second derivatives, definite integrals and the fundamental theorem of calculus, integration by substitution and by parts, the equation of motion, and work and energy]),
  ([High school math], [Exponents and logarithms, inverse functions, trigonometric functions (radian measure and the addition formulas), limits of sequences, and complex numbers and the complex plane]),
  ([High school physics], [Universal gravitation, the decay of radioactive nuclei, the pendulum and the mass on a spring, and simple harmonic motion]),
)

#part[Related volumes]
#[
#set text(size: 9.5pt)
#set par(leading: 0.65em)

#vol-table(
  ([Volume 3], [Solves the equation of motion, including the one for a pendulum, with exponential functions, trigonometric functions, and Euler's formula]),
  ([Volume 4], [Extends linear approximation to functions of several variables, and studies circular motion with the derivatives of trigonometric functions]),
  ([Volumes 8–10], [Work with vectors of complex numbers, and split waves into components with Euler's formula]),
  ([Volumes 11–13], [Derive the wave equation of a string and the equations of small oscillations with Taylor expansion and the small-angle approximation]),
  ([Volumes 15–18], [Build the divergence, the curl, and the multipole expansion from linear approximation and Taylor expansion]),
  ([Volume 25], [Starts complex analysis from the radius of convergence, the polar form, and the complex exponential function]),
  ([Volumes 30 and 50], [Find the rest energy in a Taylor expansion, and build natural units with dimensional analysis]),
  ([Volumes 34–45], [Use Taylor expansion, hyperbolic functions, and geometric series in statistics and quantum mechanics]),
  ([Volumes 59 and 63], [Study flows with dimensional analysis, and study the errors of numerical calculations with Taylor expansion]),
)]

#chapter(kind: "front", title: [Prerequisite Problems], lead: [Volume 1 and high school math and physics.])
#test-note[Solutions precede Section 1 in the Solutions book.]

#exercise([1], kind: [Prerequisite Problem])[
  Differentiate the following functions with respect to $t$.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) $\(t^2 + 1\)^5$ #h(2em) (2) $t \/ \(1 + t^2\)$ #h(2em) (3) $sqrt(1 + 2 t)$],
  )
]

#exercise([2], kind: [Prerequisite Problem])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find $integral_0^2 \(3 t^2 - 4 t + 1\) dif t$.],
    [(2) Find $integral_0^1 t sqrt(1 + t^2) dif t$ using integration by substitution.],
    [(3) Find $integral_0^1 t (1 - t)^4 dif t$ using integration by parts.],
  )
]

#exercise([3], kind: [Prerequisite Problem])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find $8^(2 \/ 3)$ and $4^(-3 \/ 2)$.],
    [(2) Find $log_2 24 - log_2 3$.],
    [(3) Write the number $x$ that satisfies $2^x = 10$ in terms of $log_(10) 2$.],
    [(4) Find $lim_(n -> infinity) (2 n + 1) \/ (n + 3)$ and $lim_(n -> infinity) (1 \/ 2)^n$.],
  )
]

#exercise([4], kind: [Prerequisite Problem])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Write $150 degree$ in radians, and find the values of $sin 150 degree$ and $cos 150 degree$.],
    [(2) Find the value of $cos 15 degree$ using an addition formula.],
    [(3) Let $0 < theta < pi \/ 2$ and $cos theta = 3 \/ 5$. Find $sin theta$ and $tan theta$.],
  )
]

#pagebreak(weak: true)
#exercise([5], kind: [Prerequisite Problem])[
  The number $ii$ is the imaginary unit, which satisfies $ii^2 = -1$.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Calculate $(2 + 3 ii)(1 - ii)$.],
    [(2) Write $(1 + ii) \/ (1 - ii)$ in the form $x + ii y$, where $x$ and $y$ are real numbers.],
    [(3) Solve the quadratic equation $x^2 + 2 x + 5 = 0$.],
  )
]

#exercise([6], kind: [Prerequisite Problem])[
  An object of mass 0.50 kg is on a smooth, frictionless floor. It is attached to a spring with spring constant 20 N/m and moves along a straight line.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Consider the position where the spring is stretched by 0.10 m from its natural length. Use the equation of motion to find the magnitude and direction of the acceleration of the object there.],
    [(2) Find the period of the oscillation of this object, using a formula from high school physics.],
  )
]
