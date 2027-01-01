#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 3.1
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 4.2
  let hh = 0.66
  let P = (R * calc.cos(hh * 1rad), R * calc.sin(hh * 1rad))
  let Tt = (R, R * calc.tan(hh * 1rad))
  line((0, 0), ..range(31).map(i => { let a = hh * i / 30; (R * calc.cos(a * 1rad), R * calc.sin(a * 1rad)) }), close: true, fill: c.blue-l, stroke: none)
  line((0, 0), (R, 0), Tt, close: true, stroke: (paint: c.orange, thickness: 0.9pt))
  line((0, 0), (R, 0), P, close: true, stroke: (paint: c.green, thickness: 0.9pt))
  line(..range(41).map(i => { let a = 0.95 * i / 40; (R * calc.cos(a * 1rad), R * calc.sin(a * 1rad)) }), stroke: (paint: c.ink, thickness: 0.9pt))
  line((-0.3, 0), (R + 0.6, 0), stroke: (paint: c.sub, thickness: 0.5pt))
  line(P, (P.at(0), 0), stroke: (paint: c.green, thickness: 0.6pt, dash: "dashed"))
  content((-0.03, -0.08), anchor: "north-east", lab[O])
  content((R + 0.03, -0.08), anchor: "north-west", lab[A])
  content((P.at(0) + 0.05, P.at(1) + 0.12), anchor: "south", lab[P])
  content((Tt.at(0) + 0.08, Tt.at(1)), anchor: "west", lab[T])
  content((P.at(0) - 0.08, P.at(1) / 2), anchor: "east", lab(size: 8pt, fill: c.green)[$sin h$])
  content((R + 0.08, Tt.at(1) / 2), anchor: "west", lab(size: 8pt, fill: c.orange)[$tan h$])
  content((0.75, 0.22), lab(size: 8pt)[$h$])
  content((R * 0.55, R * 0.12), lab(size: 8pt, fill: c.blue)[sector])
  content((R / 2, -0.15), anchor: "north", lab(size: 8pt)[1])
})

// Figure 3.2
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.85, 1.2)
  let PI = calc.pi
  xy-axes(x0: 0, x1: 7.0, y0: -1.3, y1: 1.4, sx: sx, sy: sy, xt: (), yt: (-1, 1), xl: [$x$], yl: [$y$])
  for (v, t, an, dx) in ((PI / 2, [$pi \/ 2$], "north-east", -0.04), (PI, [$pi$], "north-east", -0.04), (3 * PI / 2, [$3 pi \/ 2$], "north-west", 0.04), (2 * PI, [$2 pi$], "north-west", 0.04)) {
    line((v * sx, -0.06), (v * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((v * sx + dx, -0.1), anchor: an, lab(size: 8pt, fill: c.sub)[#t])
  }
  fplot(x => calc.sin(x * 1rad), 0, 2 * PI, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  fplot(x => calc.cos(x * 1rad), 0, 2 * PI, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  for (x0, m) in ((0, 1), (PI / 2, 0), (PI, -1)) {
    let y0 = calc.sin(x0 * 1rad)
    line(((x0 - 0.8) * sx, (y0 - 0.8 * m) * sy), ((x0 + 0.8) * sx, (y0 + 0.8 * m) * sy), stroke: (paint: c.red, thickness: 1.1pt, dash: "dotted"))
  }
  content((2 * PI * sx + 0.08, 0.32), anchor: "west", lab(size: 8pt, fill: c.blue)[$sin x$])
  content((2 * PI * sx + 0.05, 1 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$cos x$])
})

#opener(no: 3, title: [Derivatives of Trigonometric Functions], subtitle: [Rates of change for quantities that repeat])

#goals(
  [Show from a figure that $sin h \/ h -> 1$ as $h -> 0$, when the angle $h$ is measured in radians],
  [Derive the #strong[derivatives of trigonometric functions] $(sin x)' = cos x$ and $(cos x)' = - sin x$, and calculate the velocity and the acceleration of the shadow of a point that moves around a circle],
  [Define the #strong[inverse trigonometric functions] $arcsin x$ and $arctan x$, find their derivatives, and use them to calculate integrals and the time that a motion takes],
)

#prereq[Section 2 (the derivative of an inverse function); Volume 1, Sections 2–5 (derivatives, the product, quotient, and chain rules, acceleration and second derivatives, definite integrals and the fundamental theorem); Volume 1, Sections 9 and 10 (the speed of an object attached to a spring, turning points). We also use trigonometric functions from high school math (reviewed in the Background box below).]

#part[Context]

An object that oscillates on a spring, a pendulum, a turning wheel, waves of sound and light: physics is full of things that repeat the same change again and again. The functions that describe repeating changes are the trigonometric functions. Once we know their rates of change (their derivatives), we can calculate the velocity and the acceleration of an oscillating object.

In this section we derive the derivatives of $sin x$ and $cos x$ by comparing the areas of three figures in the unit circle. Then we build the inverse functions of the trigonometric functions. With them, we can calculate something that we could not find in Volume 1: the time that an object attached to a spring takes to reach a given position.

#recall(src: [high school math; Section 2; Volume 1, Section 5])[
  - Radian measure: in a circle of radius 1, the central angle that cuts off an arc of length $theta$ is $theta$ rad (radians). So $2 pi "rad" = 360 degree$.
  - Start on the positive $x$-axis and turn counterclockwise through the angle $theta$ along the unit circle. The point you reach has the coordinates $(cos theta, sin theta)$. We also have $tan theta = sin theta \/ cos theta$ and $sin^2 theta + cos^2 theta = 1$.
  - Addition formulas: these are the two equations
    $ sin (a + b) = sin a cos b + cos a sin b, quad cos (a + b) = cos a cos b - sin a sin b. $
    Setting $a = b = h \/ 2$ in the second one also gives $1 - cos h = 2 sin^2 (h \/ 2)$.
  - Derivative of an inverse function (Section 2): we found the derivative of $y = upright(e)^x$ by differentiating both sides of $ln y = x$ with respect to $x$.
  - Fundamental theorem (Volume 1, Section 5): if $F' = f$, then $integral_a^b f(x) dif x = F(b) - F(a)$. We write all the antiderivatives together as $integral f(x) dif x = F(x) + C$.
]

#part[The limit of $sin h \/ h$]

#step(1, [Compare three areas])[
  Let $0 < h < pi \/ 2$. On the unit circle, take the point A $= (1, 0)$ and the point P at the angle $h$. Let T be the point where the tangent line at A meets the straight line OP (Figure 3.1). Comparing the areas of three figures gives
  $ underbrace(1 / 2 sin h, "triangle OAP") <= underbrace(1 / 2 h, "sector OAP") <= underbrace(1 / 2 tan h, "triangle OAT"). $
  The area of the sector is $h \/ 2$, because it is the area of the circle, $pi$, multiplied by the fraction of the full angle, $h \/ (2 pi)$. Divide every part by $(1 \/ 2) sin h$, which is a positive number:
  $ 1 <= h / (sin h) <= 1 / (cos h). $
  Every part is positive, so taking reciprocals reverses the inequality signs:
  $ cos h <= (sin h) / h <= 1. $
  As $h -> 0$, we have $cos h -> 1$. The ratio $sin h \/ h$ is between $cos h$ and 1, so it also approaches 1. The same is true for $h < 0$, because $sin (-h) \/ (-h) = sin h \/ h$.
]

#zu([3.1], fig31, [The unit circle with triangle OAP (green), sector OAP (blue), and triangle OAT (orange). The areas increase in this order: $(1 \/ 2) sin h <= (1 \/ 2) h <= (1 \/ 2) tan h$.])

#theorem(title: [Two limits])[
  When angles are measured in radians,
  $ lim_(h -> 0) (sin h) / h = 1, quad lim_(h -> 0) (1 - cos h) / h = 0. $
]

For the second limit, we use the half-angle form $1 - cos h = 2 sin^2 (h \/ 2)$ from the Background box. It gives $(1 - cos h) \/ h = 2 sin^2 (h \/ 2) \/ h = sin (h \/ 2) dot (sin (h \/ 2)) \/ (h \/ 2)$, which approaches $0 times 1 = 0$ as $h -> 0$. The first limit says that for a small angle, the length of the perpendicular, $sin h$, and the length of the arc, $h$, are almost the same in Figure 3.1.

#part[The derivatives of $sin x$ and $cos x$]

#step(2, [Use the addition formulas])[
  The addition formula gives $sin (x + h) = sin x cos h + cos x sin h$, so
  $ (sin (x + h) - sin x) / h = cos x (sin h) / h - sin x (1 - cos h) / h. $
  As $h -> 0$, the two limits show that this approaches $cos x dot 1 - sin x dot 0 = cos x$. In the same way, $cos (x + h) = cos x cos h - sin x sin h$ gives
  $ (cos (x + h) - cos x) / h = - sin x (sin h) / h - cos x (1 - cos h) / h -> - sin x. $
]

#theorem(title: [Derivatives of trigonometric functions])[
  When $x$ is measured in radians,
  $ (sin x)' = cos x, quad (cos x)' = - sin x, quad (tan x)' = 1 / (cos^2 x). $
  Together, we call these the formulas for the derivatives of trigonometric functions.
]

The third formula comes from the quotient rule applied to $tan x = sin x \/ cos x$:
$ (tan x)' = (cos x dot cos x - sin x dot (- sin x)) / (cos^2 x) = (cos^2 x + sin^2 x) / (cos^2 x) = 1 / (cos^2 x) $
(at the end we used $sin^2 x + cos^2 x = 1$).

#zu([3.2], fig32, [The graph of $sin x$ (solid line) and some of its tangent lines (red dotted lines). The slope of the tangent line is 1 at $x = 0$, 0 at $x = pi \/ 2$, and $-1$ at $x = pi$. These slopes are exactly the values of $cos x$ (dashed line) at the same points.])

#readeq[
  - #strong[Meaning]: Where $sin x$ is increasing (for example, for $0 < x < pi \/ 2$), we have $cos x > 0$. At $x = pi \/ 2$, where $sin x$ is largest, $cos x = 0$. The slope of the graph of $sin x$ agrees with the value of $cos x$ (Figure 3.2).
  - #strong[Sign]: The minus sign in $(cos x)' = - sin x$ corresponds to the fact that $cos x$ decreases from 1 as $x$ increases a little from $x = 0$.
  - #strong[Units]: An angle in rad is “arc length $div$ radius,” which is a number without a unit. So $sin x$ and $cos x$ are both numbers without a unit.
  - #strong[Check]: At $x = 0$, the slope of the graph of $sin x$ is $cos 0 = 1$. The result of Step 1, $sin h \/ h -> 1$, says that the slope at the origin is 1, so the two results agree.
]

#misread[
  “The derivative of $sin$ is $cos$, even when we measure angles in degrees.” Let $f(theta) = sin (theta degree)$, where $theta$ is the number of degrees. Since $theta degree = pi theta \/ 180$~rad, the chain rule gives $f'(theta) = (pi \/ 180) cos (theta degree)$, which has an extra coefficient. The relation $sin h \/ h -> 1$ holds only because we use radian measure. For this reason, we always measure angles in radians when we differentiate.
]

#example(title: [The shadow of a point that moves around a circle])[
  A point moves around a circle of radius $A$ at constant speed. Let $omega$ (in rad/s) be the angle through which it turns per second, and suppose that at time $t$ the point is at the angle $omega t$. When light parallel to the $y$-axis shines on the point, its shadow on the $x$-axis is at the position $x(t) = A cos omega t$. The derivative of the inner function $omega t$ is $omega$, so the chain rule gives
  $ v = (dif x) / (dif t) = - A omega sin omega t, quad a = (dif v) / (dif t) = - A omega^2 cos omega t = - omega^2 x. $
  The acceleration of the shadow is always proportional to its position, and it always points toward the origin. A mass on a spring has the same property.
]

#part[Inverse trigonometric functions]

#step(3, [Restrict the range of $x$ to build an inverse function])[
  As $x$ changes, $sin x$ takes the same value many times, so we cannot build an inverse function from it directly. So we restrict $x$ to $-pi \/ 2 <= x <= pi \/ 2$. In this range, $sin x$ keeps increasing from $-1$ to 1. Therefore, for each $y$ with $-1 <= y <= 1$, there is exactly one $x$ in this range with $sin x = y$. In the same way, for $-pi \/ 2 < x < pi \/ 2$, $tan x$ takes every real value exactly once.
]

#definition(title: [Definition: Inverse trigonometric functions])[
  For $-1 <= y <= 1$, we write $arcsin y$ for the $x$ that satisfies $sin x = y$ and $-pi \/ 2 <= x <= pi \/ 2$. For any real number $y$, we write $arctan y$ for the $x$ that satisfies $tan x = y$ and $-pi \/ 2 < x < pi \/ 2$. These functions are called the #strong[inverse trigonometric functions].
]

For example, $arcsin (1 \/ 2) = pi \/ 6$ and $arctan 1 = pi \/ 4$. We can find the inverse function of $cos$, written $arccos y$ (with $x$ restricted to $0 <= x <= pi$), from $arcsin$: $arccos y = pi \/ 2 - arcsin y$. To see why, let $theta = arcsin y$. Then $cos (pi \/ 2 - theta) = sin theta = y$, and $pi \/ 2 - theta$ is between 0 and $pi$.

#step(4, [Find the derivatives])[
  Let $y = arcsin x$ ($-1 < x < 1$). Then $sin y = x$. Differentiate both sides with respect to $x$. By the chain rule, the left-hand side becomes $cos y dot (dif y \/ upright(d) x)$, so
  $ (dif y) / (dif x) = 1 / (cos y). $
  Here $y$ is between $-pi \/ 2$ and $pi \/ 2$, where $cos y$ is positive, so
  $ cos y = sqrt(1 - sin^2 y) = sqrt(1 - x^2). $
  (In this calculation we used the fact that $arcsin x$ is differentiable. The reason is the same as for $upright(e)^x$ in Section 2. For $-pi \/ 2 < x < pi \/ 2$, the graph of $sin x$ is smooth, and the slope of its tangent line, $cos x$, is not 0. So, when we reflect this graph in the line $y = x$, the new graph also has a tangent line at each point. At $x = plus.minus 1$, we reflect a point where the slope is 0. The tangent line there becomes vertical, so $arcsin x$ is not differentiable at $x = plus.minus 1$.)

  For $y = arctan x$, differentiate both sides of $tan y = x$ with respect to $x$ to get $\(1 \/ cos^2 y\)(dif y \/ upright(d) x) = 1$. Therefore
  $ (dif y) / (dif x) = cos^2 y = 1 / (1 + tan^2 y) = 1 / (1 + x^2). $
  At the second equals sign, we used
  $ 1 + tan^2 y = 1 / (cos^2 y), $
  which we get by dividing both sides of $sin^2 y + cos^2 y = 1$ by $cos^2 y$.
]

#theorem(title: [Inverse trigonometric functions: derivatives and integrals])[
  $ (arcsin x)' = 1 / sqrt(1 - x^2) quad (-1 < x < 1), quad (arctan x)' = 1 / (1 + x^2). $
  Therefore, for $a > 0$,
  $ integral 1 / sqrt(a^2 - x^2) dif x = arcsin x / a + C quad (|x| < a), quad integral 1 / (a^2 + x^2) dif x = 1 / a arctan x / a + C. $
]

We can check the integral formulas by differentiating the right-hand sides. For example, the chain rule gives
$ (dif) / (dif x) arctan x / a = 1 / (1 + x^2 \/ a^2) dot 1 / a = a / (a^2 + x^2). $
Multiply this by $1 \/ a$, and you get back the integrand, $1 \/ \(a^2 + x^2\)$. The antiderivative of $1 \/ \(1 + x^2\)$ is not in the tables that we have made so far, which contain fractional powers and logarithms. With the inverse trigonometric functions, we can now write it.

#readeq[
  - #strong[Meaning]: The slope of the graph of $arcsin x$ is 1 at $x = 0$, and it grows without bound as $x$ approaches $plus.minus 1$. The reason is that near these points we reflect the part of the graph of $sin$ where the slope, $cos y$, approaches 0. So the reflected graph becomes vertical.
  - #strong[Sign]: Both $1 \/ sqrt(1 - x^2)$ and $1 \/ \(1 + x^2\)$ are positive, so $arcsin x$ and $arctan x$ are functions that keep increasing.
  - #strong[Units]: Suppose that $a$ and $x$ have the same unit (for example, m). Then $arcsin (x \/ a)$ is a number without a unit, and $(1 \/ a) arctan (x \/ a)$ has the unit 1/m. Each of these agrees with the unit of the integrand multiplied by the unit of $dif x$.
  - #strong[Check]: Near the origin, the two limits give $sin y approx y$ and $tan y approx y$. So for the inverse functions we have $arcsin x approx x$ and $arctan x approx x$. This agrees with the fact that both slopes are 1 at $x = 0$.
]

#example(title: [The travel time of an object attached to a spring])[
  In Section 9 of Volume 1, we released an object of mass $m$, attached to a spring with spring constant $k$, from rest at $x = A$. With $omega = sqrt(k \/ m)$, its speed at the position $x$ is $omega sqrt(A^2 - x^2)$. From the time when the object passes $x = 0$ in the positive direction until it reaches $x = A$, the position $x$ keeps increasing with time. So we can turn the relation around and treat the time $t$ as a function of the position $x$. The derivative of this function is $dif t \/ upright(d) x = 1 \/ v$ (see “Notes” below). Let $t = 0$ be the time when the object passes $x = 0$. Then for $0 <= x < A$,
  $ t = integral_0^x 1 / (omega sqrt(A^2 - s^2)) dif s = 1 / omega arcsin x / A. $
  Solving this for $x$ gives $x = A sin omega t$. In this interval, the object moves exactly as the graph of the sine function shows.

  At $x = A$ we have $v = 0$, so we cannot use the integral above directly. But as $x$ approaches $A$, $t$ approaches $(1 \/ omega) arcsin 1 = pi \/ (2 omega)$. So the object reaches $x = A$ at the time $t = pi \/ (2 omega)$. The speed $omega sqrt(A^2 - x^2)$ depends only on $x^2$. Therefore the object also takes the same time, $pi \/ (2 omega)$, to go from $A$ to 0, from 0 to $-A$, and from $-A$ to 0. The time for one complete round trip (the period) is four times this time, $2 pi \/ omega = 2 pi sqrt(m \/ k)$. You may have met this formula for the period of an object attached to a spring in high school physics. Now we have derived it.
]

#stuck[
  #qa(
    [In the spring example, why may we treat the time $t$ as a function of the position $x$? The equation $dif t \/ upright(d) x = 1 \/ v$ looks as if we only turned a fraction upside down.],
    [In an interval where $x$ keeps increasing with time, each time gives exactly one position, and each position also gives exactly one time. So we can treat $t$ as a function of $x$. Differentiate both sides of $t(x(t)) = t$ with respect to $t$. The chain rule gives $(dif t \/ upright(d) x)(dif x \/ upright(d) t) = 1$, so $dif t \/ upright(d) x = 1 \/ v$. It looks like a fraction because the chain rule has that form. However, at a turning point, where $v = 0$, we cannot use $dif t \/ upright(d) x = 1 \/ v$. To find the time when the object reaches the turning point, take the formula for $t$ that holds before the turning point, and let $x$ approach the turning point. When the direction of motion reverses, treat that part of the motion as a separate interval.],
  )
]

#summary[In radian measure, $sin h \/ h -> 1$, so $(sin x)' = cos x$ and $(cos x)' = - sin x$. Also, $(arcsin x)' = 1 \/ sqrt(1 - x^2)$ and $(arctan x)' = 1 \/ \(1 + x^2\)$, which give the integrals of the right-hand sides.]

#part[Problems]

#exercise([3.1])[
  Differentiate the following functions ($omega$ and $b$ are constants).
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) $sin 3 x$ #h(2em) (2) $cos^2 x$ #h(2em) (3) $x sin x$ #h(2em) (4) $tan (x \/ 2)$],
    [(5) $sin (omega t + b)$, as a function of $t$],
  )
]

#exercise([3.2])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Now measure the angle in degrees, and let it be $theta$ degrees. In the same figure as Figure 3.1, write the area of sector OAP in terms of $theta$. Then compare the areas as in Step 1, and find the value that $sin (theta degree) \/ theta$ approaches as $theta -> 0$.],
    [(2) Derive $(cos x)' = - sin x$ using $cos x = sin (x + pi \/ 2)$ and the chain rule.],
    [(3) A point moves around a circle of radius 3 m, turning through 2 rad per second. The position of its shadow is $x(t) = 3 cos 2 t$ ($x$ in m, $t$ in s). Find the velocity and the acceleration of the shadow, and write the acceleration in terms of $x$.],
  )
]

#exercise([3.3])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the values of $arcsin (- 1 \/ 2)$, $arctan sqrt(3)$, and $arccos 0$.],
    [(2) Differentiate $arctan 2 x$ and $arcsin (x \/ 2)$ with respect to $x$.],
    [(3) Find $integral_0^(1 \/ 2) 1 \/ sqrt(1 - x^2) dif x$ and $integral_0^2 1 \/ (4 + x^2) dif x$.],
  )
]

#exercise([3.4])[
  An object of mass $m = 0.5$~kg is attached to a spring with spring constant $k = 50$~N/m. On a frictionless floor, it moves back and forth between $x = -0.1$~m and $x = 0.1$~m.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find $omega = sqrt(k \/ m)$ and the period of the motion.],
    [(2) Find the time that the object takes to go from $x = 0$ to $x = 0.05$~m, and the time that it takes to go from $x = 0.05$~m to $x = 0.1$~m. Which time is longer? Give a reason for your answer.],
  )
]

#deepdive[
  We have now seen two motions: the shadow of a point that moves around a circle, and an object attached to a spring. In both, the acceleration is proportional to the position and opposite in direction, and we could write both with sine and cosine functions. The equation of motion
  $ m (dif^2 x) / (dif t^2) = -k x $
  has no solutions of any other kind. We show this in Section 1 of Volume 3, “What Is a Differential Equation?” Then, in Section 5 of Volume 3, “Simple Harmonic Motion,” we study this motion as an oscillation.
]

#pagebreak(weak: true)
#part[Topics and references]

#clear-check(
  ([Show that $sin h \/ h -> 1$ by comparing three areas], [Step 1, Figure 3.1, the two limits, Problem 3.2(1)]),
  ([Derive the derivatives of $sin x$, $cos x$, and $tan x$, and use them], [Step 2, the derivatives of trigonometric functions, the example “The shadow of a point that moves around a circle,” Problems 3.1 and 3.2(2)(3)]),
  ([Define the inverse trigonometric functions, and find their derivatives], [Steps 3 and 4, the definition of the inverse trigonometric functions, Problem 3.3(1)(2)]),
  ([Calculate integrals with the inverse trigonometric functions, and find the travel time of an object attached to a spring], [The derivatives and integrals of the inverse trigonometric functions, the example “The travel time of an object attached to a spring,” Problems 3.3(3) and 3.4]),
)

#nextsec([Section 4: Taylor Expansion])[
  Repeated derivatives of exponential, logarithmic, and trigonometric functions determine polynomial approximations. Higher-order terms extend the linear approximation of Section 1. The remainder determines the error.
]
