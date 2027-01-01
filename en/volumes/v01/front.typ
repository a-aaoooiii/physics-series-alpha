#import "/en/template/physics.typ": *

#cover(
  vol: "Volume 1", title: "Calculus and One-Dimensional Motion", subtitle: "Derivatives, Integrals, and Motion in One Dimension", part: "Part 1: Motion and Change",
  outcomes: (
    [Position, velocity, and acceleration from derivatives and integrals],
    [Equations of motion, initial conditions, and motion under a specified force],
    [Work, conservation of mechanical energy, and allowed motion in energy diagrams],
  ),
  info: (
    [10 sections],
    [Prerequisites: High school math and physics],
    [December 2026, First edition],
  ),
)

#chapter(kind: "front", title: [Volume Overview])

#part[Overview]

The #strong[derivative] measures a rate of change. The #strong[integral] accumulates changes. Successive derivatives of position give velocity and acceleration. Integration with initial conditions recovers position (Sections 1–6). The laws of motion relate force to acceleration (Sections 7 and 8). Integration over position gives the work–energy theorem and, for forces depending only on position, conservation of mechanical energy (Sections 9 and 10).

#part[Sections]

#sec-table(
  (1, [Position and Time], [Choose an origin and a direction, and write a motion as a function $x(t)$. Displacement and distance traveled]),
  (2, [Velocity and Derivatives], [Go from average velocity to instantaneous velocity by taking a limit, and define the derivative]),
  (3, [Rules for Differentiation], [Derive the product, quotient, and chain rules from the definition]),
  (4, [Acceleration and Second Derivatives], [The rate of change of velocity, and how to tell whether an object is speeding up or slowing down]),
  (5, [Integrals], [The limit of a sum of thin rectangles, the fundamental theorem of calculus, and initial conditions]),
  (6, [Techniques of Integration], [Integration by substitution and by parts. A formula that goes from acceleration to position in one step]),
  (7, [The Laws of Motion], [The law of inertia, the equation of motion, and the law of action and reaction, in one dimension]),
  (8, [Integrating the Equation of Motion], [Predict the motion under a constant force and under a force that depends on time]),
  (9, [Work and Kinetic Energy], [Multiply the equation of motion by the velocity, and integrate over position]),
  (10, [Potential Energy and Energy Conservation], [Energy that depends only on position, the conservation law, energy diagrams, and turning points]),
)

#part[Prerequisites]

Derivatives and integrals are defined in this volume. The following high school topics are prerequisites.

#vol-table(
  ([High school math], [Functions and graphs, completing the square, expanding expressions, extended exponents (negative and rational), limits of functions, formulas for sums of sequences, and the mean value theorem]),
  ([High school physics], [Speed, the formulas for motion with constant acceleration, force and the laws of motion, gravity, the spring force, gravitational potential energy, and the conservation of mechanical energy]),
)


#part[Related volumes]
#[
#set text(size: 9.5pt)
#set par(leading: 0.65em)

#vol-table(
  ([Volume 2], [Uses the chain rule to differentiate exponential and trigonometric functions, and builds the techniques of approximation]),
  ([Volume 3], [Treats the equation of motion as a differential equation, and solves it with initial conditions and the techniques of integration]),
  ([Volume 4], [Extends velocity, acceleration, work, and energy conservation to the plane and to space]),
  ([Volume 5], [Derives the conservation of momentum, and reads collisions and rotation in terms of kinetic energy. Builds multiple integrals]),
  ([Volumes 6 and 7], [Read planetary orbits from their turning points, and ask for which observers the law of inertia holds]),
  ([Volumes 10 and 11], [Study the Fourier transform with integration by parts, and build the energy of a wave from kinetic energy]),
  ([Volume 12], [Derives the equation of motion from the principle of least action, using definite integrals and integration by parts]),
  ([Volume 32], [Uses work in the first law of thermodynamics (the law that counts the energy going in and out)]),
  ([Volume 43], [Uses turning points in an approximation method of quantum mechanics (the WKB approximation)]),
)]

#chapter(kind: "front", title: [Prerequisite Problems], lead: [High school math and physics.])
#test-note[Solutions precede Section 1 in the Solutions book.]

#exercise([1], kind: [Prerequisite Problem])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Complete the square in $x^2 - 6 x + 5$. Find the value of $x$ that makes this expression smallest, and find the smallest value.],
    [(2) Expand $(a + b)^3$.],
  )
]

#exercise([2], kind: [Prerequisite Problem])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Write $sum_(k=1)^n k$ and $sum_(k=1)^n k^2$ as formulas in $n$.],
    [(2) Find $1 + 3 + 5 + dots.c + 19$ (the sum of the odd numbers from 1 to 19).],
  )
]

#exercise([3], kind: [Prerequisite Problem])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the slope of the straight line through the two points $(1, 3)$ and $(4, 9)$.],
    [(2) Let $f(x) = x^2 - 2 x$. Expand $f(a + h) - f(a)$, and write it in terms of $a$ and $h$.],
  )
]

#exercise([4], kind: [Prerequisite Problem])[
  An object at rest starts to move in a straight line with a constant acceleration of $2 space "m/s"^2$. Find its speed after 3 s and the distance it has traveled by then.
]

#exercise([5], kind: [Prerequisite Problem])[
  An object of mass 2 kg is on a smooth, frictionless floor. A force of 10 N to the right and a force of 4 N to the left act on it at the same time. Find the magnitude and direction of its acceleration.
]

#exercise([6], kind: [Prerequisite Problem])[
  A ball is released from rest at a height of 5 m. Ignore air resistance and take $g = 9.8 space "m/s"^2$. Use the conservation of mechanical energy (from high school physics) to find the speed of the ball just before it reaches the ground.
]
