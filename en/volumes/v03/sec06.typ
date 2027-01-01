#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 6.1
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.0, 1.35)
  xy-axes(x0: 0, x1: 5.2, y0: -1.1, y1: 2.1, sx: sx, sy: sy, xt: (), yt: (-1, 1, 2), xl: [$t$], yl: [$x$])
  for k in (1, 2, 3, 4, 5) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((k * sx, -0.34), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  fplot(tt => 2 * calc.exp(-tt), 0, 5.2, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  fplot(tt => -calc.exp(-2 * tt), 0, 5.2, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 0.9pt, dash: "dotted"))
  fplot(tt => 2 * calc.exp(-tt) - calc.exp(-2 * tt), 0, 5.2, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.4pt))
  content((0.86 * sx, 2 * calc.exp(-0.62) * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$2 upright(e)^(-t)$])
  content((0.32 * sx, -0.8 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[$-upright(e)^(-2 t)$])
  content((2.3 * sx, (2 * calc.exp(-2.3) - calc.exp(-4.6)) * sy + 0.16), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$x = 2 upright(e)^(-t) - upright(e)^(-2 t)$])
})

// Figure 6.2
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 3.0
  let th = 28deg
  let P = (L * calc.sin(th), L * calc.cos(th))
  line((-0.5, 0), (0.5, 0), stroke: (paint: c.sub, thickness: 1.2pt))
  for k in range(5) { line((-0.5 + k * 0.25, 0), (-0.5 + k * 0.25 - 0.16, -0.16), stroke: (paint: c.sub, thickness: 0.5pt)) }
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  line((0, 0), (0, L + 0.5), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, 0), P, stroke: (paint: c.ink, thickness: 1.4pt))
  content((P.at(0) / 2 + 0.1, P.at(1) / 2), anchor: "west", lab(size: 8pt)[$ell$])
  arc((0, 0), start: 90deg, stop: 90deg - th, radius: 1.1, anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt))
  content((1.3 * calc.sin(th / 2), 1.3 * calc.cos(th / 2)), anchor: "south", lab(size: 8pt, fill: c.red)[$theta$])
  circle(P, radius: 0.15, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  let G = 1.6
  line(P, (P.at(0), P.at(1) - G), stroke: (paint: c.red, thickness: 1.0pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
  content((P.at(0) + 0.08, P.at(1) - G), anchor: "west", lab(size: 8pt, fill: c.red)[$m g$])
  let F = G * calc.sin(th)
  let Q = (P.at(0) + F * calc.cos(th), P.at(1) - F * calc.sin(th))
  line(P, Q, stroke: (paint: c.green, thickness: 1.3pt), mark: (end: "stealth", fill: c.green, scale: 0.45))
  content((Q.at(0) + 0.05, Q.at(1) + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.green)[$m g sin theta$])
})

#opener(no: 6, title: [Second-Order Linear Differential Equations], subtitle: [Put in an exponential function, and get a quadratic equation])

#goals(
  [Explain that $x'' + a x' + b x = 0$ ($a$ and $b$ are constants) is a #strong[linear homogeneous equation], and that a sum of solutions is also a solution (the #strong[principle of superposition])],
  [Put in $upright(e)^(lambda t)$ to get the #strong[characteristic equation], and find the general solution when there are two real solutions and when there is a repeated solution],
  [Split the equation into two first-order equations to show that the general solution gives every solution. Read motions in which the displacement grows, such as the motion of an inverted pendulum],
)

#prereq[Section 1 (general solution), Section 3 (drag force, time scale), Section 4 (integrating factor), and Section 5 (simple harmonic motion); Volume 2, Section 2 (exponential function); Volume 2, Section 7 (hyperbolic functions); Volume 2, Section 8 (small-angle approximation). From high school math: the relations between the solutions and the coefficients of a quadratic equation (reviewed in the Background box below).]

#part[Context]

Suppose that an object is attached to a spring, and that a drag force proportional to the speed (Section 3) also acts on it. We write the drag force as $-m gamma v$, where $gamma$ is a positive constant. The equation of motion is
$ m x'' = -k x - m gamma x'. $
Divide both sides by $m$, and set $omega_0 = sqrt(k \/ m)$. We get
$ x'' + gamma x' + omega_0^2 x = 0. $
This is the equation of simple harmonic motion from Section 5 with one more term, which contains the velocity $x'$. What happens if we put in $cos omega t$? The term with $x'$ gives $sin omega t$, but the other terms give only $cos omega t$. Nothing cancels the $sin omega t$, so $cos omega t$ is no longer a solution.

Here is another example. Attach a bob to the end of a light rod, and stand the rod straight up with the bob at the top. If you tilt the rod a little, the bob falls farther and farther to the side. Let $theta$ be the tilt angle, measured from the direction straight up. The equation for this motion is $theta'' = (g \/ ell) theta$. Its sign is opposite to the sign in the equation of simple harmonic motion. The characteristic equation applies to both signs.

#recall(src: [Sections 1, 3, 4, and 5; Volume 2, Sections 2, 7, and 8; high school math])[
  - General solution (Section 1): for a second-order equation, this is a solution that contains two constants and can be matched to any initial conditions $x(0)$ and $x'(0)$.
  - First-order linear equations (Section 4): multiply $y' + p y = q$ by the integrating factor $mu = upright(e)^(integral p dif t)$. The equation becomes $(mu y)' = mu q$, and we can solve it by integration. Every solution of $y' - lambda y = 0$ ($lambda$ is a constant) has the form $C upright(e)^(lambda t)$.
  - Simple harmonic motion (Section 5): the solution of $x'' = -omega^2 x$ is $a cos (omega t - phi)$. The object moves back and forth forever with the same amplitude.
  - Small-angle approximation (Volume 2, Section 8): when $theta$ is small, $sin theta approx theta$.
  - Exponential function (Volume 2, Section 2): $(upright(e)^(lambda t))' = lambda upright(e)^(lambda t)$. The value of $upright(e)^(lambda t)$ is always positive, and it is never 0.
  - Hyperbolic functions (Volume 2, Section 7): $cosh x = (upright(e)^x + upright(e)^(-x)) \/ 2$ and $sinh x = (upright(e)^x - upright(e)^(-x)) \/ 2$.
  - Solutions and coefficients of a quadratic equation (high school math): let $lambda_1$ and $lambda_2$ be the two solutions of $lambda^2 + a lambda + b = 0$. Then $lambda^2 + a lambda + b = (lambda - lambda_1)(lambda - lambda_2)$, so $lambda_1 + lambda_2 = -a$ and $lambda_1 lambda_2 = b$.
]

#part[Linear equations and superposition]

#definition(title: [Definition: Linear homogeneous equation])[
  Let $a$ and $b$ be constants or functions of time. An equation of the form
  $ (dif^2 x) / (dif t^2) + a (dif x) / (dif t) + b x = 0 $
  is called a second-order #strong[linear homogeneous equation]. The word “linear” means that $x$, $x'$, and $x''$ appear only in terms of the first degree. The word “homogeneous” means that there is no term without $x$ (no function of time alone on the right-hand side). In this section we solve the case in which $a$ and $b$ are constants. The equation of the spring with drag in “Context” is the case $a = gamma$ and $b = omega_0^2$ for that system.
]

#theorem(title: [Principle of superposition])[
  If $x_1(t)$ and $x_2(t)$ are solutions of a linear homogeneous equation, then $C_1 x_1 + C_2 x_2$ is also a solution for any constants $C_1$ and $C_2$. This is called the #strong[principle of superposition].
]

To see the reason, put this sum into the equation. Let $x = C_1 x_1 + C_2 x_2$. Its derivatives are
$ x' = C_1 x'_1 + C_2 x'_2, quad x'' = C_1 x''_1 + C_2 x''_2. $
Therefore
$ x'' + a x' + b x = C_1 (x''_1 + a x'_1 + b x_1) + C_2 (x''_2 + a x'_2 + b x_2) = C_1 dot 0 + C_2 dot 0 = 0. $
The solution for the spring in Section 1, $A cos omega t + B sin omega t$, is a superposition of $cos omega t$ and $sin omega t$.

#misread[
  “If we multiply two solutions together, the product is also a solution.” The principle of superposition is only about multiplying solutions by constants and adding them. For example, $upright(e)^(2 t)$ and $upright(e)^(-2 t)$ are both solutions of $x'' - 4 x = 0$. But their product, $upright(e)^(2 t) upright(e)^(-2 t) = 1$, is a constant, and it gives $x'' - 4 x = 0 - 4 = -4$. So the product is not a solution. In the same way, a solution plus a constant (such as $upright(e)^(2 t) + 1$) is not a solution either.
]

#part[The characteristic equation]

#step(1, [Put in an exponential function])[
  When we differentiate the exponential function $upright(e)^(lambda t)$, it is only multiplied by $lambda$. Substitute $x = upright(e)^(lambda t)$ into the equation. Since $x' = lambda upright(e)^(lambda t)$ and $x'' = lambda^2 upright(e)^(lambda t)$,
  $ x'' + a x' + b x = (lambda^2 + a lambda + b) upright(e)^(lambda t). $
  The factor $upright(e)^(lambda t)$ is never 0. So $upright(e)^(lambda t)$ is a solution when $lambda^2 + a lambda + b = 0$, and only then. The differential equation has turned into a quadratic equation for $lambda$.
]

#definition(title: [Definition: Characteristic equation])[
  For a linear homogeneous equation $x'' + a x' + b x = 0$ in which $a$ and $b$ are constants, the quadratic equation
  $ lambda^2 + a lambda + b = 0 $
  is called the #strong[characteristic equation].
]

Suppose that the characteristic equation has two different real solutions, $lambda_1$ and $lambda_2$ ($a^2 > 4 b$). Then $upright(e)^(lambda_1 t)$ and $upright(e)^(lambda_2 t)$ are solutions of the differential equation. By the principle of superposition,
$ x(t) = C_1 upright(e)^(lambda_1 t) + C_2 upright(e)^(lambda_2 t) $
is also a solution. The initial conditions $x(0) = x_0$ and $x'(0) = v_0$ give the system of equations
$ C_1 + C_2 = x_0, quad lambda_1 C_1 + lambda_2 C_2 = v_0. $
Multiply the first equation by $lambda_2$, and subtract the result from the second equation. This gives $(lambda_1 - lambda_2) C_1 = v_0 - lambda_2 x_0$. Since $lambda_1 != lambda_2$, we can divide both sides by $lambda_1 - lambda_2$ and find $C_1$. Then $C_2 = x_0 - C_1$ is also determined. So for any $x_0$ and $v_0$, there is exactly one pair of constants $C_1$ and $C_2$.

#step(2, [Find another solution when there is a repeated solution])[
  When $a^2 = 4 b$, the two solutions of the characteristic equation are equal. The characteristic equation then has only the repeated solution $lambda_1 = -a \/ 2$ (many books call it a repeated root), and we find only one exponential function, $upright(e)^(lambda_1 t)$. To find the other solutions, we set $x = u(t) upright(e)^(lambda_1 t)$ and look for $u$. The product rule gives
  $ x' = (u' + lambda_1 u) upright(e)^(lambda_1 t), quad x'' = (u'' + 2 lambda_1 u' + lambda_1^2 u) upright(e)^(lambda_1 t), $
  so
  $ x'' + a x' + b x = (u'' + (2 lambda_1 + a) u' + (lambda_1^2 + a lambda_1 + b) u) upright(e)^(lambda_1 t) = u'' upright(e)^(lambda_1 t) $
  (because $2 lambda_1 + a = 0$ and $lambda_1^2 + a lambda_1 + b = 0$). This must be 0, so $u'' = 0$. Then $u = C_1 + C_2 t$, and
  $ x(t) = (C_1 + C_2 t) upright(e)^(lambda_1 t). $
  Since $x(0) = C_1$ and $x'(0) = C_2 + lambda_1 C_1$, we can match this solution to any initial conditions.
]

When the solutions of the characteristic equation are not real ($a^2 < 4 b$), the $lambda$ in $upright(e)^(lambda t)$ is not a real number. The equation of simple harmonic motion, $x'' + omega^2 x = 0$, is an example. (Its characteristic equation is $lambda^2 + omega^2 = 0$.) In this section we leave this case open, and we first complete the case in which there are real solutions.

#part[Every solution has this form]

#step(3, [Split the equation into two first-order equations])[
  Let $lambda_1$ and $lambda_2$ be the solutions of the characteristic equation (for a repeated solution, the two are equal). Then $a = -(lambda_1 + lambda_2)$ and $b = lambda_1 lambda_2$. The left-hand side of the characteristic equation splits into a product of two factors, $(lambda - lambda_1)(lambda - lambda_2)$. Our aim is to split the second-order equation into two first-order equations in the same way.

  If $x = upright(e)^(lambda t)$, then $x' - lambda_2 x = (lambda - lambda_2) upright(e)^(lambda t)$, and one of the two factors appears. So let $x(t)$ be any solution, and set $y = x' - lambda_2 x$. Differentiating $y$, we get
  $ y' - lambda_1 y = x'' - lambda_2 x' - lambda_1 x' + lambda_1 lambda_2 x = x'' + a x' + b x = 0, $
  so $y$ must have the form $C upright(e)^(lambda_1 t)$ (Section 4). Then $x$ satisfies the first-order linear equation $x' - lambda_2 x = C upright(e)^(lambda_1 t)$. Multiplying by the integrating factor $upright(e)^(-lambda_2 t)$, we get
  $ (upright(e)^(-lambda_2 t) x)' = C upright(e)^((lambda_1 - lambda_2) t). $
  If $lambda_1 != lambda_2$, we integrate and get $upright(e)^(-lambda_2 t) x = C upright(e)^((lambda_1 - lambda_2) t) \/ (lambda_1 - lambda_2) + D$. So $x$ is a superposition of $upright(e)^(lambda_1 t)$ and $upright(e)^(lambda_2 t)$. If $lambda_1 = lambda_2$, the right-hand side is the constant $C$, and $x = (C t + D) upright(e)^(lambda_1 t)$.
]

In both cases, every solution can be written in the form that we found above. Each of the two forms contains two constants, and we can match it to any initial conditions. So each form is the general solution for its case.

#readeq[
  - #strong[Meaning]: Each solution $lambda$ of the characteristic equation gives an exponential function $upright(e)^(lambda t)$. The solution of $x'' + a x' + b x = 0$ is a superposition of these exponential functions. (For a repeated solution, we also add $t upright(e)^(lambda t)$.)
  - #strong[Sign]: A term with $lambda < 0$ decays with time, and a term with $lambda > 0$ grows. If both values of $lambda$ are negative, then $x -> 0$ for any initial conditions.
  - #strong[Units]: Since $lambda t$ is a number without units, the unit of $lambda$ is 1/s. The unit of $a$ is also 1/s, and the unit of $b$ is 1/s².
  - #strong[Check]: If $a = 0$ and $b = -kappa^2$ ($kappa > 0$), then $lambda = plus.minus kappa$, and the general solution is
    $ x = C_1 upright(e)^(kappa t) + C_2 upright(e)^(-kappa t). $
    With $C_1 = C_2 = 1 \/ 2$, this is $cosh kappa t$. Indeed, $(cosh kappa t)'' = kappa^2 cosh kappa t$.
]

#part[Examples: a motion that returns, and a motion that falls over]

#example(title: [Returning without oscillating])[
  We solve the following equation with the initial conditions $x(0) = 1$ and $x'(0) = 0$.
  $ x'' + 3 x' + 2 x = 0. $
  The characteristic equation is
  $ lambda^2 + 3 lambda + 2 = (lambda + 1)(lambda + 2) = 0, $
  so $lambda = -1$ or $-2$. The general solution is $x = C_1 upright(e)^(-t) + C_2 upright(e)^(-2 t)$. The initial conditions give
  $ C_1 + C_2 = 1, quad -C_1 - 2 C_2 = 0, $
  so $C_1 = 2$ and $C_2 = -1$, and
  $ x(t) = 2 upright(e)^(-t) - upright(e)^(-2 t). $
  The value of $x$ approaches 0, and it never crosses 0 (Figure 6.1).
]

#zu([6.1], fig61, [The solution of $x'' + 3 x' + 2 x = 0$ with $x(0) = 1$ and $x'(0) = 0$ (solid blue line). It is the superposition of $2 upright(e)^(-t)$ (dashed orange line) and $-upright(e)^(-2 t)$ (dotted green line). It approaches 0 without oscillating.])

#example(title: [The inverted pendulum])[
  A bob is attached to the end of a light rod of length $ell$, and the rod stands with the bob directly above the pivot. Let $theta$ be the tilt angle, measured from the direction straight up. The component of gravity along the circle, $m g sin theta$, acts in the direction in which $theta$ increases (Figure 6.2). The position along the circle is $ell theta$, so $m ell theta'' = m g sin theta$. When the tilt angle is small, the small-angle approximation gives
  $ theta'' = g / ell theta. $
  Set $kappa = sqrt(g \/ ell)$. The characteristic equation $lambda^2 - kappa^2 = 0$ has the solutions $lambda = plus.minus kappa$, so the general solution is
  $ theta = C_1 upright(e)^(kappa t) + C_2 upright(e)^(-kappa t). $
  Suppose that we release the rod from rest at the tilt angle $theta_0$. Then $C_1 + C_2 = theta_0$ and $kappa (C_1 - C_2) = 0$, so $C_1 = C_2 = theta_0 \/ 2$, and
  $ theta(t) = theta_0 cosh kappa t. $
  The tilt angle grows slowly at first. But from about the time when $kappa t$ becomes greater than 2, we have $cosh kappa t approx upright(e)^(kappa t) \/ 2$. The tilt angle then becomes about $upright(e)$ times as large in every time interval of length $1 \/ kappa$, which is the time scale of this motion. However small the tilt angle is at the start, the rod falls over.
]

#zu([6.2], fig62, [The inverted pendulum. The tilt angle $theta$ is measured from the direction straight up. When $theta$ is positive, the component of gravity $m g$ (red) along the circle, $m g sin theta$ (green), points in the direction that makes $theta$ even larger.])

For a rod of length 1 m, $kappa approx 3.1$~1/s, and it takes only about 1.7 s for the tilt angle to become 100 times as large (Problem 6.4). This is why it is difficult to keep a rod standing on the palm of your hand.

#summary[If we put $upright(e)^(lambda t)$ into $x'' + a x' + b x = 0$, we get the characteristic equation $lambda^2 + a lambda + b = 0$. The general solution is $C_1 upright(e)^(lambda_1 t) + C_2 upright(e)^(lambda_2 t)$, or $(C_1 + C_2 t) upright(e)^(lambda_1 t)$ for a repeated solution.]

#part[Problems]

#exercise([6.1])[
  Find the general solution of each of the following equations.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) $x'' - 5 x' + 6 x = 0$],
    [(2) $x'' - 4 x = 0$ (Also write the solution in a form with hyperbolic functions.)],
    [(3) $x'' + 4 x' + 4 x = 0$ (Set $y = x' + 2 x$, and split the equation into two first-order equations. Then show that every solution has the form that you found.)],
  )
]

#exercise([6.2])[
  Solve $x'' + 5 x' + 4 x = 0$ with $x(0) = 0$ and $x'(0) = 3$. Then find the time at which $x$ is largest, and the value of $x$ at that time.
]

#exercise([6.3])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Check that $x_1 = upright(e)^(2 t)$ and $x_2 = upright(e)^(-2 t)$ are solutions of $x'' - 4 x = 0$. Then put $3 x_1 - x_2$ into the equation, and check that it is also a solution. Do not use the principle of superposition.],
    [(2) When the right-hand side of an equation is not 0, as in $x'' + x' - 2 x = 4$, a solution multiplied by 2 is not a solution. Check that $x = -2$ is a solution, and show that $x = -4$ is not a solution.],
  )
]

#exercise([6.4])[
  In the example “The inverted pendulum,” let the length of the rod be 0.98 m ($g = 9.8 space "m/s"^2$). The rod is released from rest at a tilt angle of $1.0 times 10^(-3)$~rad. Find the time that it takes for the tilt angle to reach 0.10 rad. You may use $cosh x approx upright(e)^x \/ 2$ (for large $x$) and $ln 200 = 5.30$.
]

#deepdive[
  In the next section, Section 7, “Solving Oscillations with Complex Numbers,” we study the case in which the solutions of the characteristic equation are not real (for example, $lambda^2 + omega^2 = 0$). There we use the exponential function of a complex number. The proof in Step 3, in which we split the equation into two first-order equations, also works when $lambda_1$ and $lambda_2$ are complex numbers. We do not need to change the proof if we use the derivative of the complex exponential function from Section 7 of Volume 2, “Euler's Formula.” If the coefficients $a$ and $b$ change with time (the variable), we cannot solve the equation by putting in an exponential function. Section 7 of Volume 26, “Legendre Polynomials,” shows how to solve such equations with series.
]

#part[Topics and references]

#clear-check(
  ([Explain what a linear homogeneous equation is, and explain the principle of superposition], [The definition of a linear homogeneous equation, the principle of superposition, Common misconception, Problem 6.3]),
  ([Write the characteristic equation, and find the general solution when it has two different real solutions], [Step 1, the definition of the characteristic equation, the example “Returning without oscillating,” Problems 6.1(1), 6.1(2), and 6.2]),
  ([Find the general solution when there is a repeated solution], [Step 2, Problem 6.1(3)]),
  ([Show that the general solution gives every solution, and read solutions that grow], [Step 3, Reading the equation, the example “The inverted pendulum,” Figure 6.2, Problems 6.1(3) and 6.4]),
)

#nextsec([Section 7: Solving Oscillations with Complex Numbers])[
  The characteristic equation of simple harmonic motion, $x'' + omega^2 x = 0$, is $lambda^2 + omega^2 = 0$, and it has no real solutions. But with the complex numbers and the complex exponential function from Sections 6 and 7 of Volume 2, we can set $lambda = plus.minus ii omega$ and use the same method. In the next section we make a convention for representing oscillations by complex numbers. With this convention, differentiation becomes multiplication.
]
