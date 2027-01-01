#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 4.1
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.0, 0.85)
  xy-axes(x0: 0, x1: 4.6, y0: 0, y1: 4.2, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (), xl: [$t \/ tau$], yl: [$v$])
  fplot(tt => tt, 0, 4.4, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  fplot(tt => tt - 1, 1, 4.6, sx: sx, sy: sy, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"))
  fplot(tt => tt - 1 + calc.exp(-tt), 0, 4.6, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  content((4.4 * sx + 0.05, 4.4 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$a tau t$])
  content((4.6 * sx + 0.05, 3.6 * sy - 0.12), anchor: "west", lab(size: 8pt, fill: c.blue)[$v(t)$])
  content((4.6 * sx + 0.05, 3.6 * sy - 0.5), anchor: "west", lab(size: 8pt, fill: c.sub)[$a tau (t - tau)$])
  line((2 * sx, 2 * sy), (3 * sx, 2 * sy), stroke: (paint: c.red, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.35))
  content((2.5 * sx, 2 * sy - 0.06), anchor: "north", lab(size: 8pt, fill: c.red)[$tau$])
})

// Figure 4.2
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.62, 2.2)
  xy-axes(x0: 0, x1: 5.2, y0: 0, y1: 1.1, sx: sx, sy: sy, xt: (1, 2, 3, 4, 5), yt: (1,), xl: [$omega tau$], yl: [amplitude (in units of $a_0 tau$)])
  fplot(w => 1 / calc.sqrt(1 + w * w), 0, 5.2, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  let ox = 4.6
  group({
    translate((ox, 0))
    let sy2 = 2.2 / 90
    xy-axes(x0: 0, x1: 5.2, y0: 0, y1: 98, sx: sx, sy: sy2, xt: (1, 2, 3, 4, 5), yt: (45, 90), xl: [$omega tau$], yl: [lag angle (degrees)])
    line((0, 90 * sy2), (5.2 * sx, 90 * sy2), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    fplot(w => calc.atan(w) / 1deg, 0, 5.2, sx: sx, sy: sy2, stroke: (paint: c.red, thickness: 1.3pt))
  })
})


#opener(no: 4, title: [First-Order Linear Differential Equations], subtitle: [Multiply both sides by one function, and turn the left-hand side into the derivative of a product])

#goals(
  [Recognize a #strong[first-order linear differential equation], that is, an equation of the form $dif y \/ upright(d) t + p(t) y = q(t)$],
  [Multiply by an #strong[integrating factor] to turn the left-hand side into the derivative of a product, and find the general solution and the solution that satisfies an initial condition],
  [Explain why the general solution is the sum of “the solutions of the equation with the right-hand side set to 0” and “one solution,” and use this fact for motion under a force that changes with time],
)

#prereq[Section 1 (general solution, particular solution); Section 2 (separation of variables); Section 3 (drag force, terminal velocity and time scale); Volume 1, Section 3 (product rule); Volume 1, Section 5 (fundamental theorem of calculus); Volume 1, Section 6 (integration by parts); Volume 2, Section 2 (exponential function); Volume 2, Section 3 (derivatives of trigonometric functions, inverse trigonometric functions); Volume 2, Section 7 (writing two oscillations as one $cos$). These are reviewed in the Background box below and in the text.]

#part[Context]

In Section 3 we studied an object that falls with a drag force proportional to the speed. We solved its equation, $dif v \/ upright(d) t + v \/ tau = g$, by separation of variables. This worked because the right-hand side was constant, so we could collect everything into an expression in $v$ only.

However, if the pushing force changes with time, the equation becomes $dif v \/ upright(d) t + v \/ tau = F(t) \/ m$. A function of time now appears on the right-hand side. The equation does not have the product form $f(t) g(v)$, so we cannot use separation of variables. In this section we multiply both sides of such an equation by a well-chosen function. The left-hand side then becomes the derivative of a product, and we can integrate the equation directly. We also learn how the solutions are built. The same structure appears again later, when we study oscillations with second-order equations.

#recall(src: [Section 3; Volume 1, Sections 3, 5, and 6; Volume 2, Section 2])[
  - Product rule (Volume 1, Section 3): $(f g)' = f' g + f g'$.
  - Derivative of an exponential function (Volume 2, Section 2): by the chain rule, $(upright(e)^(P(t)))' = P'(t) upright(e)^(P(t))$.
  - Fundamental theorem of calculus (Volume 1, Section 5): $integral_(t_0)^t F'(s) dif s = F(t) - F(t_0)$.
  - Integration by parts (Volume 1, Section 6): $integral F' G dif t = F G - integral F G' dif t$.
  - Section 3: when an object falls with a drag force proportional to the speed, its velocity satisfies the following equation, where $tau = m \/ b$. If $v(0) = 0$, the solution is $v = g tau (1 - upright(e)^(-t \/ tau))$.
    $ (dif v) / (dif t) + v / tau = g. $
]

#part[The integrating factor]

#step(1, [Find the function to multiply by, in an example that we know])[
  The left-hand side, $v' + v \/ tau$, looks similar to the product rule, $(mu v)' = mu v' + mu' v$. If we multiply both sides by a function $mu(t)$, the left-hand side becomes $mu v' + (mu \/ tau) v$. So if we choose $mu$ with $mu' = mu \/ tau$, the left-hand side is exactly $(mu v)'$. One function that satisfies $mu' = mu \/ tau$ is $upright(e)^(t \/ tau)$. So we multiply both sides of $dif v \/ upright(d) t + v \/ tau = g$ by $upright(e)^(t \/ tau)$:
  $ upright(e)^(t \/ tau) (dif v) / (dif t) + 1 / tau upright(e)^(t \/ tau) v = g upright(e)^(t \/ tau). $
  The left-hand side is exactly what the product rule gives: $(upright(e)^(t \/ tau) v)' = upright(e)^(t \/ tau) v' + (1 \/ tau) upright(e)^(t \/ tau) v$. So we can integrate both sides and get
  $ upright(e)^(t \/ tau) v = g tau upright(e)^(t \/ tau) + C. $
  From $v(0) = 0$ we have $C = -g tau$, so $v = g tau (1 - upright(e)^(-t \/ tau))$. This agrees with the result of Section 3.
]

#definition(title: [Definition: First-order linear differential equation])[
  Let $p(t)$ and $q(t)$ be given functions. A differential equation of the form
  $ (dif y) / (dif t) + p(t) y = q(t) $
  is called a #strong[first-order linear differential equation]. “Linear” means that the unknown function $y$ and its derivative appear only to the first power. They are not squared, and they are not multiplied by each other.
]

#step(2, [The general case])[
  In Step 1 we multiplied by $upright(e)^(t \/ tau)$. Its exponent, $t \/ tau$, is an antiderivative of $p = 1 \/ tau$. In general, let $P(t)$ be one antiderivative of $p(t)$ (so $P' = p$), and set $mu(t) = upright(e)^(P(t))$. Then $mu' = p mu$. When we multiply both sides of the equation by $mu$, the left-hand side becomes the derivative of a product:
  $ mu y' + p mu y = mu y' + mu' y = (mu y)'. $
  Therefore $(mu y)' = mu q$. Integrating both sides gives $mu y = integral mu q dif t + C$. So every solution can be written in the form
  $ y(t) = upright(e)^(-P(t)) (integral upright(e)^(P(t)) q(t) dif t + C) $
  because we can start this calculation from any solution $y$. The formula contains one constant $C$, and we can satisfy any initial condition by choosing $C$. Therefore this is the general solution, as we defined it in Section 1.
]

#definition(title: [Definition: Integrating factor])[
  For a first-order linear differential equation $y' + p(t) y = q(t)$, the function $mu(t) = upright(e)^(integral p dif t)$ is called an #strong[integrating factor]. When we multiply both sides by $mu(t)$, the left-hand side becomes the derivative $(mu y)'$ of a product.
]

#stuck[
  #qa(
    [The integral $integral p dif t$ in the integrating factor comes with a constant. Does the choice affect the solution?],
    [Any constant works. If you change the constant by $K$, then $mu$ is multiplied by $upright(e)^K$. This only multiplies both sides of $(mu y)' = mu q$ by the same number, so the $y$ that you get does not change. We usually take the constant to be 0, to keep the calculation short.],
  )
]

#part[How the general solution is built]

We read the general solution from Step 2 as a sum of two parts:
$ y(t) = C upright(e)^(-P(t)) + y_p (t), quad y_p (t) = upright(e)^(-P(t)) integral upright(e)^(P(t)) q(t) dif t. $
The first part, $C upright(e)^(-P)$, is the solution of $y' + p y = 0$, the equation with the right-hand side set to 0. (If we set $q = 0$, then $y_p = 0$.) The second part, $y_p$, is one of the solutions of the original equation. It is the particular solution (Section 1) that we get from the general solution by setting $C$ to 0. The subscript $p$ is the first letter of “particular,” and it is different from the coefficient $p(t)$.

#step(3, [The difference between two solutions solves the equation with the right-hand side set to 0])[
  Suppose that $y_1$ and $y_2$ are both solutions of $y' + p y = q$. Subtract the equation for $y_2$ from the equation for $y_1$. Then the difference $z = y_1 - y_2$ satisfies
  $ z' + p z = (y'_1 + p y_1) - (y'_2 + p y_2) = q - q = 0. $
  The two terms $q$ on the right-hand side cancel because $y$ appears in the equation only to the first power, that is, because the equation is linear. The only solutions of $z' + p z = 0$ are $C upright(e)^(-P)$ (we can find them by separation of variables). So every solution of the original equation is the sum of “one solution $y_p$” and “$C upright(e)^(-P)$.”
]

This structure means that we may find the one solution by any method. If we guess a function and it turns out to be a solution, we only need to add $C upright(e)^(-P)$ to get the general solution.

#readeq[
  - #strong[Meaning]: The general solution is the sum of two parts. One part is the general solution of the equation with the right-hand side set to 0, and the other is one solution of the original equation. The constant that we determine from the initial condition is only in the first of these parts.
  - #strong[Sign]: For motion with drag, $p = 1 \/ tau > 0$, so $C upright(e)^(-t \/ tau)$ dies out as time passes. After a long time only $y_p$ remains, and $y_p$ does not depend on the initial condition.
  - #strong[Units]: The terms $p y$ and $y'$ have the same unit, so the unit of $p$ is 1/s (when we measure time in s). Then $P = integral p dif t$ is a number without units, and we can put it into an exponential function.
  - #strong[Check]: If $p$ is the constant $1 \/ tau$ and $q$ is the constant $g$, then $y_p = g tau$ (the terminal velocity), and the general solution is $g tau + C upright(e)^(-t \/ tau)$. This agrees with Step 1.
]

#part[Pushing with a force that changes with time]

#example(title: [Pushing harder and harder])[
  An object moves horizontally with a drag force proportional to the speed. Starting at $t = 0$, we push this object with a force that grows in proportion to time, $F = m a t$. Here $a$ is a positive constant with unit m/s³. It is not the acceleration, but the amount by which $F \/ m$ increases per second. The initial condition is $v(0) = 0$. The equation is $v' + v \/ tau = a t$, and the integrating factor is $upright(e)^(t \/ tau)$, so $(upright(e)^(t \/ tau) v)' = a t upright(e)^(t \/ tau)$. We integrate the right-hand side by parts:
  $ integral a t upright(e)^(t \/ tau) dif t = a tau t upright(e)^(t \/ tau) - integral a tau upright(e)^(t \/ tau) dif t = a tau (t - tau) upright(e)^(t \/ tau) + C. $
  So $v = a tau (t - tau) + C upright(e)^(-t \/ tau)$. From $v(0) = 0$ we have $C = a tau^2$, and
  $ v(t) = a tau (t - tau + tau upright(e)^(-t \/ tau)). $
]

As time passes, the $upright(e)^(-t \/ tau)$ term dies out, and $v approx a tau (t - tau)$. Now imagine that the velocity could change at once, so that the pushing force and the drag force always balanced. (This means setting the $v'$ term in the equation to 0.) Then the velocity would be $F \/ b = a tau t$. The actual velocity follows this one with a delay of exactly $tau$ (Figure 4.1). The delay appears because the object has mass, and it takes time to change its velocity.

#zu([4.1], fig41, [The velocity $v(t)$ when we push with a force that grows in proportion to time (blue). It follows $a tau t$ (orange dashed line), the velocity at which the pushing force and the drag force balance, with a delay of $tau$. After a while it coincides with $a tau (t - tau)$ (gray dotted line).])

#example(title: [Pushing with a periodic force])[
  An object feels a drag force proportional to the speed, and we push it with a force that changes periodically, $F = m a_0 cos omega t$ ($a_0$ and $omega$ are positive constants). The equation is
  $ (dif v) / (dif t) + v / tau = a_0 cos omega t. $
  To find one solution, we guess that it has the form $v_p = A cos omega t + B sin omega t$. Substituting this into the equation gives
  $ (-A omega + B \/ tau) sin omega t + (B omega + A \/ tau) cos omega t = a_0 cos omega t. $
  For this to hold at every $t$, the coefficients of $sin$ on the two sides must be equal, and so must the coefficients of $cos$. (Put in $t = 0$ to compare the coefficients of $cos$, and $omega t = pi \/ 2$ to compare the coefficients of $sin$.) Therefore $-A omega + B \/ tau = 0$ and $B omega + A \/ tau = a_0$. The first equation gives $B = A omega tau$. We put this into the second equation and solve:
  $ A = (a_0 tau) / (1 + omega^2 tau^2), quad B = (a_0 omega tau^2) / (1 + omega^2 tau^2). $
  The general solution is $v_p$ plus $C upright(e)^(-t \/ tau)$, and as time passes only $v_p$ remains. We can write $v_p$ as a single $cos$, as we did in the example “Adding two oscillations with the same $omega$” in Section 7 of Volume 2. Take the angle $phi$ that satisfies $cos phi = A \/ sqrt(A^2 + B^2)$ and $sin phi = B \/ sqrt(A^2 + B^2)$. By the addition formula,
  $ A cos omega t + B sin omega t = sqrt(A^2 + B^2) (cos omega t cos phi + sin omega t sin phi) = sqrt(A^2 + B^2) cos (omega t - phi). $
  Here $A^2 + B^2 = a_0^2 tau^2 \/ (1 + omega^2 tau^2)$, so
  $ v_p = (a_0 tau) / sqrt(1 + omega^2 tau^2) cos (omega t - phi), quad tan phi = B / A = omega tau. $
  The amplitude is $a_0 tau \/ sqrt(1 + omega^2 tau^2)$. The angle $phi = arctan omega tau$ is the lag angle: it tells us how far the velocity lags behind the pushing force. (Since $A > 0$ and $B > 0$, $phi$ is between $0$ and $90 degree$.)
]

When $omega tau$ is small (we push slowly), the amplitude is almost $a_0 tau$, and there is almost no lag. When $omega tau$ is large (we push fast), the object cannot keep up with the changes in the force. The amplitude becomes small, and the lag angle approaches $90 degree$ (Figure 4.2).

#zu([4.2], fig42, [Left: the amplitude of the velocity when we push with a periodic force, with $a_0 tau$ taken as 1. Right: the lag angle, measured from the pushing force. The faster we push, the smaller the amplitude becomes, and the lag angle approaches $90 degree$.])

#misread[
  A trial solution verified by substitution is sufficient. By Step 3, adding $C upright(e)^(-P)$ gives the general solution. The integrating factor gives the same $v_p$ after two integrations by parts.
]

#summary[Multiply $y' + p y = q$ by the integrating factor $mu = upright(e)^(integral p dif t)$ to get $(mu y)' = mu q$, and integrate. The general solution is the sum of $C \/ mu$, which solves the equation with the right-hand side set to 0, and one solution.]

#part[Problems]

#exercise([4.1])[
  Rewrite each differential equation in the form $y' + p(t) y = q(t)$, and state $p(t)$ and $q(t)$. Then solve the equation with the given initial condition.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) $y' + 2 y = 4$, $y(0) = 0$ #h(2em) (2) $y' + y = t$, $y(0) = 0$],
    [(3) $t y' + y = t^2$ ($t > 0$), $y(1) = 1$],
  )
]

#exercise([4.2])[
  Let $y_1 = upright(e)^t \/ 4$ and $y_2 = upright(e)^t \/ 4 + 5 upright(e)^(-3 t)$.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Check that both are solutions of $y' + 3 y = upright(e)^t$.],
    [(2) Check that the difference $y_2 - y_1$ is a solution of $y' + 3 y = 0$. Then write the general solution of $y' + 3 y = upright(e)^t$.],
  )
]

#exercise([4.3])[
  In the example “Pushing harder and harder,” let $tau = 10$~s and $a = 0.050 space "m/s"^3$.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the speed at $t = 30$~s.],
    [(2) If the pushing force and the drag force balanced, the velocity would be $a tau t$. Find the difference between this velocity and the speed in (1) at $t = 30$~s, and explain the difference by reading Figure 4.1.],
  )
]

#exercise([4.4])[
  In the example “Pushing with a periodic force,” find the amplitude and the lag angle when $omega tau = 1$. The amplitude when $omega tau = 10$ is how many times the amplitude for a slow push ($omega tau$ close to 0)?
]

#deepdive[
  “The general solution is the sum of one solution and the general solution of the equation with the right-hand side set to 0.” This structure follows from only one fact: the equation is linear. In Section 9, “Forced Oscillations and Resonance,” we push an oscillating object with a periodic force, and the same structure appears for a second-order equation. Another result also follows from linearity: if we add solutions of the equation with the right-hand side set to 0, the sum is also a solution. This is the principle of superposition in Section 6, “Second-Order Linear Differential Equations.”
]

#part[Topics and references]

#clear-check(
  ([Recognize a first-order linear differential equation, and find its integrating factor], [The definition of a first-order linear differential equation, Steps 1 and 2, the definition of an integrating factor, Notes, Problem 4.1]),
  ([Find the general solution with an integrating factor, and determine the constant from the initial condition], [Step 2, the example “Pushing harder and harder,” Problems 4.1 and 4.3]),
  ([Explain why the general solution is the sum of “the solutions of the equation with the right-hand side set to 0” and “one solution”], [Step 3, Reading the equation, Common misconception, Problem 4.2]),
  ([Read the delay and the amplitude for motion under a force that changes with time], [Figures 4.1 and 4.2, the example “Pushing with a periodic force,” Problems 4.3 and 4.4]),
)

#nextsec([Section 5: Simple Harmonic Motion])[
  So far, we have worked with first-order equations for the velocity. In the next section we return to motion under a force that depends on position, such as the force of a spring. This means that we return to second-order equations for the position. In Section 1 we found the general solution for the motion of an object on a spring. We will read this motion again in terms of its amplitude, angular frequency, and phase, and we will use the result for pendulums and for objects that hang from a spring.
]
