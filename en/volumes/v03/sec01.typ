#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 1.1
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.35, 0.95)
  xy-axes(x0: 0, x1: 3.2, y0: -2.2, y1: 2.2, sx: sx, sy: sy, xt: (1, 2, 3), yt: (-2, -1, 1, 2), xl: [$t$], yl: [$y$])
  for i in range(7) {
    for j in range(9) {
      let t = 0.25 + i * 0.5
      let y = -2 + j * 0.5
      let (dx, dy) = (sx, -y * sy)
      let n = calc.sqrt(dx * dx + dy * dy)
      let (ux, uy) = (0.16 * dx / n, 0.16 * dy / n)
      line((t * sx - ux, y * sy - uy), (t * sx + ux, y * sy + uy), stroke: (paint: c.sub, thickness: 0.6pt))
    }
  }
  for (C, col, d) in ((2, c.blue, none), (1, c.orange, "dashed"), (-1.5, c.green, "dotted")) {
    fplot(t => C * calc.exp(-t), 0, 3.2, sx: sx, sy: sy, stroke: (paint: col, thickness: 1.3pt, dash: d))
    circle((0, C * sy), radius: 0.06, fill: col, stroke: none)
  }
  for k in (1, 2, 3) {
    content((k * sx, -0.14), anchor: "north", box(fill: white, inset: 0.6pt, lab(size: 8pt, fill: c.sub)[$#k$]))
  }
  let wl(body, col) = box(fill: white, inset: 1.2pt, lab(size: 8pt, fill: col, body))
  content((0.5 * sx, 2 * calc.exp(-0.5) * sy + 0.12), anchor: "south-west", wl([$C = 2$], c.blue))
  content((0.12 * sx, 0.4 * sy), anchor: "north-west", wl([$C = 1$], c.orange))
  content((0.75 * sx, -1.5 * calc.exp(-0.75) * sy - 0.12), anchor: "north-west", wl([$C = -1.5$], c.green))
})

// Figure 1.2
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.25, 1.0)
  xy-axes(x0: 0, x1: 3.3, y0: -1.6, y1: 1.6, sx: sx, sy: sy, xt: (1, 2, 3), yt: (-1, 1), xl: [$t$], yl: [$x$])
  for (v0, col, d) in ((0, c.blue, none), (2, c.orange, "dashed"), (-2, c.green, "dotted")) {
    fplot(t => calc.cos(2 * t) + v0 / 2 * calc.sin(2 * t), 0, 3.3, sx: sx, sy: sy, n: 120, stroke: (paint: col, thickness: 1.3pt, dash: d))
  }
  circle((0, sy), radius: 0.07, fill: c.ink, stroke: none)
  content((3.3 * sx + 0.1, (calc.cos(6.6)) * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$v_0 = 0$])
  content((3.3 * sx + 0.1, (calc.cos(6.6) + calc.sin(6.6)) * sy + 0.12), anchor: "west", lab(size: 8pt, fill: c.orange)[$v_0 = 2$])
  content((3.3 * sx + 0.1, (calc.cos(6.6) - calc.sin(6.6)) * sy - 0.12), anchor: "west", lab(size: 8pt, fill: c.green)[$v_0 = -2$])
})

#opener(no: 1, title: [What Is a Differential Equation?], subtitle: [An equation for an unknown function and its derivatives])

#goals(
  [Explain why the equation of motion becomes a #strong[differential equation] when the force depends on position or velocity],
  [Check that a function is a solution by substituting it into the equation, and determine the constants in the #strong[general solution] from the initial conditions to find a #strong[particular solution]],
  [Explain why the initial position and the initial velocity determine one and only one motion when the equation of motion is second-order],
)

#prereq[Volume 1, Section 3 (the chain rule); Volume 1, Section 5 (initial conditions, and the fact that a function whose derivative is 0 is a constant); Volume 1, Sections 7 and 8 (the equation of motion, and motion when the force is a function of time); Volume 1, Section 10 (conservation of mechanical energy); Volume 2, Section 1 (linear approximation); Volume 2, Section 2 (the fact that a quantity whose rate of change is proportional to itself has the form $C upright(e)^(k t)$); Volume 2, Section 3 (derivatives of trigonometric functions). These are reviewed in the Background box below and in the text.]

#part[Context]

In Section 8 of Volume 1 we could predict the motion when the force was given as a function of time, $F(t)$. We integrated $a = F(t) \/ m$ twice with respect to time. But many of the forces around us are determined not by the time but by the position or the velocity of the object. The force of a spring depends on its stretch $x$ (the force is $-k x$), and air resistance depends on the speed.

For a spring, the equation of motion is $m a = -k x$. Suppose we try to integrate the acceleration with respect to time. The $x$ on the right-hand side is the unknown function $x(t)$ itself, which is what we want to find, so we cannot carry out the integration. The equation of motion has become an equation that relates the unknown function $x(t)$ and its derivatives. Solving the equation determines possible motions. Initial conditions select a particular solution.

#recall(src: [Volume 1, Sections 5, 7, 8, and 10; Volume 2, Sections 2 and 3])[
  - Equation of motion (Volume 1, Section 7): when the net force on an object of mass $m$ is $F$, we have $m a = F$. For motion along a straight line, the acceleration is $a = upright(d)^2 x \/ upright(d) t^2$.
  - Initial condition (Volume 1, Section 5): a condition, such as the position or the velocity at some time, that we give in order to fix a constant that integration does not determine.
  - Exponential function (Volume 2, Section 2): every function $N(t)$ that satisfies $dif N \/ upright(d) t = -lambda N$ ($lambda$ is a constant) has the form $N(0) upright(e)^(-lambda t)$. The reason was that the derivative of $N upright(e)^(lambda t)$ is 0, so $N upright(e)^(lambda t)$ is constant.
  - Derivatives of trigonometric functions (Volume 2, Section 3): when $omega$ is a constant, the chain rule gives $(sin omega t)' = omega cos omega t$ and $(cos omega t)' = -omega sin omega t$.
  - Conservation of mechanical energy (Volume 1, Section 10): if the only force that acts on a moving object is the force of a spring with spring constant $k$, then $(1 \/ 2) m v^2 + (1 \/ 2) k x^2$ is constant.
]

#part[Differential equations and their solutions]

#step(1, [An equation of motion that we cannot integrate])[
  On a frictionless floor, an object of mass $m$ is attached to a spring with spring constant $k$. We take the position where the spring has its natural length as the origin. Then the equation of motion is
  $ m (dif^2 x) / (dif t^2) = -k x. $
  We integrate both sides with respect to time, as in Section 8 of Volume 1. The left-hand side becomes $m (dif x \/ upright(d) t)$. But on the right-hand side, we cannot calculate $-integral k x(t) dif t$, because we do not know $x(t)$. So we change our approach: we look for a function $x(t)$ that satisfies this equation.
]

#definition(title: [Definition: Differential equation])[
  An equation that relates an unknown function and its derivatives is called a #strong[differential equation]. If the highest derivative in the equation is the $n$th derivative, we call it an $n$th-order differential equation. A function that satisfies the equation for every $t$ in some range is called a solution of the differential equation. Finding solutions is called solving the differential equation.
]

For example, $dif N \/ upright(d) t = -lambda N$ is a first-order differential equation, and the equation of motion of a spring is a second-order differential equation. An equation of motion contains the acceleration, which is a second derivative, so it is usually a second-order differential equation.

#step(2, [Substitute a function to check that it is a solution])[
  To check whether a function is a solution, we substitute it into the equation. Divide both sides of the equation of motion of the spring by $m$, and set $omega = sqrt(k \/ m)$. Since $k \/ m = omega^2$, we get
  $ (dif^2 x) / (dif t^2) = -omega^2 x. $
  Now differentiate $x(t) = cos omega t$. We get $x' = -omega sin omega t$ and $x'' = -omega^2 cos omega t$, so $x'' = -omega^2 x$ holds for every $t$. Therefore $cos omega t$ is a solution. In the same way, $(sin omega t)'' = -omega^2 sin omega t$, so $sin omega t$ is also a solution.

  On the other hand, $x(t) = cos 2 omega t$ gives $x'' = -4 omega^2 cos 2 omega t = -4 omega^2 x$, so it is not a solution. Differentiating it twice multiplies it by $-4 omega^2$, which does not match the $-omega^2$ in the equation.
]

#readeq[
  - #strong[Meaning]: A solution of the equation of motion of a spring is a function that returns to its original form, multiplied by $-omega^2$, when we differentiate it twice. The functions $cos omega t$ and $sin omega t$ have this property.
  - #strong[Sign]: Because of $-omega^2 x$ on the right-hand side, the acceleration is negative when $x > 0$ and positive when $x < 0$. It always points back toward the origin, in the same direction as the spring force $-k x$.
  - #strong[Units]: The unit of $k$ is N/m and the unit of $m$ is kg, so the unit of $k \/ m$ is $"N" \/ ("m" dot "kg") = 1 \/ "s"^2$. Here we used $1 "N" = 1 "kg" dot "m/s"^2$. The unit of $omega$ is rad/s (rad is a number without a unit, so rad/s is the same as 1/s). Then $omega t$ is a number without a unit, and we can put it into a trigonometric function.
  - #strong[Check]: When $omega t$ increases by $2 pi$, $cos omega t$ returns to the same value, so one complete round trip takes the time $2 pi sqrt(m \/ k)$. This agrees with the period of an object attached to a spring that we found in Section 3 of Volume 2.
]

#zu([1.1], fig11, [The slope given by $dif y \/ upright(d) t = -y$ at each point (short gray lines), and the graphs of the solutions $y = C upright(e)^(-t)$ for $C = 2$, $1$, and $-1.5$. The graph of every solution follows the slope lines at the points that it passes through. When we choose the initial value $y(0) = C$ (a point on the vertical axis), exactly one curve is determined.])

A first-order differential equation $dif y \/ upright(d) t = f(t, y)$ gives a slope at each point $(t, y)$ of the plane. It is the slope that the graph of a solution has when it passes through that point. Figure 1.1 shows these slopes as short lines for $f(t, y) = -y$. The graph of a solution is a curve that follows these slopes at every point. There is not only one such curve: there is one curve for each starting point.

#part[General solutions and particular solutions]

#step(3, [There is more than one solution])[
  Consider motion under a constant force, $x'' = -g$ (motion under gravity only, with upward as positive). Integrating once gives $x' = -g t + C_1$, and integrating once more gives
  $ x(t) = - 1 / 2 g t^2 + C_1 t + C_2, $
  where $C_1$ and $C_2$ are constants. In Section 5 of Volume 1 we saw that two functions with the same derivative differ only by a constant. So every solution of $x'' = -g$ can be written in this form. The differential equation is second-order, so we integrated twice, and two constants came in. By changing the values of the constants, we can describe every such motion, whatever the height and the speed at which the object is thrown.
]

#definition(title: [Definition: General solution and particular solution])[
  Consider a solution of an $n$th-order differential equation that contains $n$ constants. Suppose that, by choosing the values of the constants, we can make it satisfy any initial conditions. Then we call it the #strong[general solution]. When we put definite values into the constants of the general solution, we get one solution, which is called a #strong[particular solution].
]

#step(4, [Determine the constants from the initial conditions])[
  Take the general solution of $x'' = -g$, and let the position and the velocity at the start ($t = 0$) be $x_0$ and $v_0$. Setting $t = 0$ in the general solution and in its derivative gives $x(0) = C_2$ and $x'(0) = C_1$. So $C_2 = x_0$ and $C_1 = v_0$, and
  $ x(t) = x_0 + v_0 t - 1 / 2 g t^2. $
  In Section 8 of Volume 1 we derived this formula by integrating the equation of motion. Here the same formula has appeared as a particular solution: the general solution with the initial conditions put in. The general solution of a second-order differential equation has two constants, so we also need two initial conditions, the position and the velocity.
]

#example(title: [The general solution of the decay equation])[
  As we saw in Section 2 of Volume 2, every solution of $dif N \/ upright(d) t = -lambda N$ has the form $N(t) = C upright(e)^(-lambda t)$, where $C$ is a constant. The differential equation is first-order, and there is one constant. The initial condition $N(0) = N_0$ gives $C = N_0$, and we get the particular solution $N(t) = N_0 upright(e)^(-lambda t)$. Because the equation is first-order, one initial condition is enough.
]

For the equation of motion of a spring, $cos omega t$ and $sin omega t$ were both solutions. Multiply them by constants $A$ and $B$, and add them:
$ x(t) = A cos omega t + B sin omega t. $
Differentiating this function twice gives
$ x'' = -omega^2 (A cos omega t + B sin omega t) = -omega^2 x, $
so this function is also a solution. Now put in the initial conditions $x(0) = x_0$ and $x'(0) = v_0$. Since $x(0) = A$ and $x'(0) = omega B$, the constants are
$ A = x_0, quad B = v_0 / omega. $
For any $x_0$ and $v_0$, we can find the values of $A$ and $B$ that match them.

#zu([1.2], fig12, [Three solutions of the equation of motion of a spring, $x'' = -4 x$ ($omega = 2$). They are $x = cos 2 t + (v_0 \/ 2) sin 2 t$, with the same initial position $x(0) = 1$ and different initial velocities $v_0$. The position alone does not determine the motion.])

Figure 1.2 shows that even when the initial position is the same, a different initial velocity gives a different motion. With a second-order equation of motion, we must fix both the position and the velocity. Only then is the motion determined.

#misread[
  “If we find one solution, we have solved the differential equation.” The function $cos omega t$ is a solution of the equation of motion of a spring, but it describes only one special motion, in which the object is released from rest at $x = 1$ when $t = 0$. To describe a motion that starts with a push, or a motion that starts from a different position, we need the general solution, which contains constants. In physics, what we want to know is the particular solution that fits the initial conditions.
]

#part[The initial conditions determine one and only one motion]

Does the equation of motion of a spring have any other solutions, besides $A cos omega t + B sin omega t$, that satisfy the initial conditions? If it did, different motions could follow from the same initial conditions, and we could not predict the motion.

#step(5, [Two solutions with the same initial conditions are equal])[
  Suppose that $x_1(t)$ and $x_2(t)$ are both solutions of $x'' = -omega^2 x$, and that they have the same position and the same velocity at $t = 0$. Let $y = x_1 - x_2$ be the difference. Subtracting one equation from the other, we find that $y$ satisfies
  $ y'' = x''_1 - x''_2 = -omega^2 x_1 + omega^2 x_2 = -omega^2 y, $
  and that $y(0) = 0$ and $y'(0) = 0$. Now build the quantity $E(t) = y'^2 + omega^2 y^2$, which is modeled on the mechanical energy, and differentiate it with respect to time. By the chain rule,
  $ E' = 2 y' y'' + 2 omega^2 y y' = 2 y' (y'' + omega^2 y) = 0, $
  so $E$ is constant, and $E(t) = E(0) = 0$. The two terms satisfy $y'^2 >= 0$ and $omega^2 y^2 >= 0$, and their sum is 0. So both terms are 0, and $y = 0$ for every $t$. In other words, $x_1 = x_2$.
]

#theorem(title: [General solution of the equation of motion of a spring])[
  Let $omega$ be a positive constant. Every solution of $dif^2 x \/ upright(d) t^2 = -omega^2 x$ has the form
  $ x(t) = A cos omega t + B sin omega t, $
  where $A$ and $B$ are constants. When $x(0) = x_0$ and $x'(0) = v_0$, we have $A = x_0$ and $B = v_0 \/ omega$.
]

Why can the theorem say “every solution”? Take any solution, and let $x_0$ and $v_0$ be its position and velocity at $t = 0$. Then $A cos omega t + B sin omega t$ with $A = x_0$ and $B = v_0 \/ omega$ is a solution with the same initial conditions. By Step 5, the two solutions are equal.

Step 5 was a proof for the equation of motion of a spring. A more general statement is also true. If the force $F$ in the equation of motion $m x'' = F$ depends smoothly on position and velocity, then the position and the velocity at one time determine one and only one motion. We can picture how this happens by using the linear approximation (Section 1 of Volume 2). Once we know the position $x$ and the velocity $v$ at some time, the force determines the acceleration $a$. After a short time $Delta t$, the position is approximately $x + v Delta t$, and the velocity is approximately $v + a Delta t$. When we repeat this, the motion is determined little by little. The smaller we make $Delta t$, the more accurate the approximation becomes.

#stuck[
  #qa(
    [Why does the general solution of a second-order differential equation contain exactly two constants?],
    [Think of the equation of motion. We can choose two things freely, the initial position and the initial velocity, and these two determine the motion. With only one constant, we could not match all initial conditions. On the other hand, once the position and the velocity are fixed, Step 5 tells us that there is only one solution. So even if there were more constants, they would not give any new solutions. The number is the same as for $x'' = -g$, where integrating twice brought in two constants.],
  )
]

#summary[The general solution of a differential equation contains as many constants as the order of the equation. For an equation of motion, the initial position and the initial velocity determine one and only one motion.]

#part[Problems]

#exercise([1.1])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) What is the order of each of the following differential equations? \ (a) $dif y \/ upright(d) t = t y$ #h(1em) (b) $dif^2 x \/ upright(d) t^2 + 4 x = 0$ #h(1em) (c) $dif^2 x \/ upright(d) t^2 = -(dif x \/ upright(d) t)^2$],
    [(2) Check by substitution that $x = upright(e)^(-2 t)$ and $x = upright(e)^t$ are both solutions of $x'' + x' - 2 x = 0$. Then show that $x = t^2$ is not a solution.],
    [(3) An object of mass $m$ is attached to a spring with spring constant $k$ and moves along a straight line. Two forces act on the object: the spring force, and a force $-b v$ that is proportional to the velocity $v$ ($b$ is a positive constant). Write the equation of motion as a differential equation for $x(t)$, and state its order. Then explain why we cannot find $x(t)$ only by integrating both sides with respect to time, as in Section 8 of Volume 1.],
  )
]

#exercise([1.2])[
  A ball is thrown straight up at a speed of 14.7 m/s from a height of 19.6 m above the ground. Take upward as positive and the ground as the origin, and ignore air resistance ($g = 9.8 space "m/s"^2$).
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) The general solution of $x'' = -g$ is $x = -g t^2 \/ 2 + C_1 t + C_2$. Determine the constants $C_1$ and $C_2$ from the initial conditions.],
    [(2) Find the time at which the ball reaches the ground.],
  )
]

#exercise([1.3])[
  An object of mass 0.50 kg is attached to a spring with spring constant 8.0 N/m and moves on a frictionless floor. At time $t = 0$, the object was at the position $x = 0.10$~m and was moving with a velocity of 0.40 m/s.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find $omega = sqrt(k \/ m)$, and determine $A$ and $B$ in $x(t) = A cos omega t + B sin omega t$.],
    [(2) Find the first time after $t = 0$ at which the object passes through the origin ($t > 0$).],
  )
]

#exercise([1.4])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) For the equation of motion of a spring, $x'' = -omega^2 x$, give two solutions that have the same $x(0)$ but different $x'(0)$. Use them to show that the position alone does not determine the motion.],
    [(2) Suppose that $y$ satisfies $y'' = -9 y$, $y(0) = 0$, and $y'(0) = 0$. Show that $y$ is 0 for every $t$ by differentiating $E = y'^2 + 9 y^2$.],
  )
]

#deepdive[
  If the force does not depend smoothly on position or velocity, there can be more than one solution even when the initial conditions are fixed. For example, $dif y \/ upright(d) t = 3 y^(2 \/ 3)$ has two solutions that satisfy $y(0) = 0$: both $y = 0$ and $y = t^3$. In this volume, no equation of motion contains a force of this kind. After Step 5, we pictured how to move forward in time little by little. Section 7 of Volume 63, “Numerical Methods for Ordinary Differential Equations,” turns this idea into a method for solving equations on a computer.
]

#part[Topics and references]

#clear-check(
  ([Explain why the equation of motion becomes a differential equation when the force depends on position or velocity], [Context, Step 1, the definition of a differential equation, Problem 1.1(1)(3)]),
  ([Substitute a function into a differential equation, and check whether it is a solution], [Step 2, Reading the equation, Problem 1.1(2)]),
  ([Determine the constants in a general solution from the initial conditions, and find the particular solution], [Steps 3 and 4, the definition of the general solution and a particular solution, the example “The general solution of the decay equation,” Problems 1.2 and 1.3]),
  ([Explain why the initial position and the initial velocity determine one and only one motion], [Figure 1.2, Step 5, the theorem “General solution of the equation of motion of a spring,” Problem 1.4]),
)

#nextsec([Section 2: Separation of Variables])[
  In this section we found solutions by guessing a function and substituting it to check. But for many equations, we cannot guess the form of the solution. In the next section we study first-order differential equations of the form $dif y \/ upright(d) t = f(t) g(y)$, where a function of $t$ is multiplied by a function of $y$. Separation reduces the calculation to two integrals.
]
