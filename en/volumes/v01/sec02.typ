#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
#let X(t) = 4 * t - t * t

// Figure 2.1: average velocity is the slope of the line through two points
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.05, 0.72)
  xy-axes(x1: 4.4, y1: 4.6, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (1, 2, 3, 4), xl: [$t$ (s)], yl: [$x$ (m)])
  fplot(X, 0, 4, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  line((0, 0), (2 * sx, 4 * sy), stroke: (paint: c.orange, thickness: 1pt))
  line((2 * sx, 4 * sy), (4 * sx, 0), stroke: (paint: c.green, thickness: 1pt))
  for (t, x) in ((0, 0), (2, 4), (4, 0)) { circle((t * sx, x * sy), radius: 0.06, fill: c.ink, stroke: none) }
  content((0.8 * sx, 0.9 * sy), anchor: "west", lab(fill: c.orange)[slope $2$])
  content((3.2 * sx, 0.9 * sy), anchor: "east", lab(fill: c.green)[slope $-2$])
})

// Figure 2.2: as h shrinks, the line through P approaches the tangent line
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.35, 0.5)
  let te = 3.4
  xy-axes(x1: te, y1: 8.2, sx: sx, sy: sy, xt: (1, 2, 3), yt: (2, 4, 6, 8), xl: [$t$ (s)], yl: [$x$ (m)])
  fplot(X, 0, 3.3, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  let P = (1 * sx, 3 * sy)
  for (h, m) in ((2, 0), (1, 1), (0.5, 1.5)) {
    line(P, (te * sx, (3 + m * (te - 1)) * sy), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
    circle(((1 + h) * sx, X(1 + h) * sy), radius: 0.055, fill: c.ink, stroke: none)
    content((te * sx + 0.08, (3 + m * (te - 1)) * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$h = #h$: slope $#m$])
  }
  line((0.35 * sx, (3 + 2 * (0.35 - 1)) * sy), (te * sx, (3 + 2 * (te - 1)) * sy), stroke: (paint: c.red, thickness: 1.1pt))
  content((te * sx + 0.08, (3 + 2 * (te - 1)) * sy), anchor: "west", lab(size: 8pt, fill: c.red)[tangent line: slope $2$])
  circle(P, radius: 0.07, fill: c.red, stroke: none)
  content((1 * sx + 0.05, 3 * sy - 0.12), anchor: "north-west", lab(fill: c.red)[P])
})

#opener(no: 2, title: [Velocity and Derivatives], subtitle: [Measure a rate of change by shrinking the time interval])

#goals(
  [Find the average velocity from the displacement and the time, and read it as the slope of the line through two points on an $x$-$t$ graph],
  [Define the instantaneous #strong[velocity] as the limit when the time interval goes to 0, and derive the #strong[derivative] of $t^n$],
  [Read the direction of motion from the sign of the velocity, and find when and where an object turns around from the time at which the velocity changes sign],
)

#prereq[Section 1 (position as a function of time, displacement, distance traveled). Two topics from high school math, the slope of a straight line and expanding expressions, are reviewed in the Background box below.]

#part[Context]

Average speed $=$ distance traveled $div$ time taken. This equals the instantaneous speed throughout the interval for constant speed. When a driver brakes, the speed of the car changes every second, and in fact at every instant. Even so, the speedometer shows a single number for the speed at each instant. How can we calculate this “speed at an instant” from the position function $x(t)$?

The answer is the #strong[derivative], which we build in this section. A derivative measures the rate at which one quantity changes when another quantity changes. It applies to every rate of change in physics: not only velocity, but also acceleration, electric current, how fast a temperature rises, and so on. In this section we build the derivative from the beginning, until we can calculate the velocity of any motion described by a polynomial.

#recall(src: [high school math])[
  - Slope of a straight line: the line through two points $(t_1, x_1)$ and $(t_2, x_2)$ has slope $(x_2 - x_1) \/ (t_2 - t_1)$. The slope is positive if the line goes up to the right, and negative if it goes down to the right.
  - Expanding expressions: $(a + b)^2 = a^2 + 2 a b + b^2$ and $(a + b)^3 = a^3 + 3 a^2 b + 3 a b^2 + b^3$.
  - Canceling: if $h != 0$, you may divide the numerator and the denominator by $h$, as in $(2 h - h^2) \/ h = 2 - h$. If $h = 0$, you cannot do this, because it would mean dividing by 0.
]

#part[Average velocity and instantaneous velocity]

#step(1, [Divide the displacement by the time])[
  We use the cart from Section 1 again: $x(t) = 4 t - t^2$ ($x$ in m, $t$ in s). In the 2 s from $t = 0$ to $t = 2$~s, the cart moved 4 m up the incline. Spread evenly over the time, this is $4 \/ 2 = 2$~m/s. The displacement divided by the time taken, as here, is called the average velocity.
]

#definition(title: [Definition: Average velocity])[
  The #strong[average velocity] from time $t_1$ to time $t_2$ is the displacement $Delta x = x(t_2) - x(t_1)$ divided by the time taken, $Delta t = t_2 - t_1$:
  $ macron(v) = (Delta x) / (Delta t) = (x(t_2) - x(t_1)) / (t_2 - t_1). $
  We read $macron(v)$ as “$v$ bar.”
]

#readeq[
  - #strong[Meaning]: If the object moved at this constant velocity during the whole interval, it would have the same displacement.
  - #strong[Sign]: The sign is the same as the sign of the displacement. A positive value means that, overall, the object moved in the positive direction.
  - #strong[Units]: We divide m by s, so the unit is m/s (meters per second).
  - #strong[Check]: Take $x = 2 + 3 t$, a motion at a constant speed of 3 m/s. Then $Delta x = 3 Delta t$, so $macron(v) = 3$~m/s for every interval. This agrees with the speed of the object.
]

For the cart, the average velocity from $t = 2$~s to $t = 4$~s is $(0 - 4) \/ (4 - 2) = -2$~m/s, and the average velocity over the whole time from $t = 0$ to $t = 4$~s is $(0 - 0) \/ 4 = 0$~m/s. The cart was moving the whole time, and yet its average velocity over the whole time is 0. The reason is that the average velocity, like the displacement, depends only on the first and last positions.

The formula for the average velocity is exactly the formula for the slope of a straight line from high school math. In other words, the average velocity is the slope of the line through the two points $(t_1, x(t_1))$ and $(t_2, x(t_2))$ on the $x$-$t$ graph (Figure 2.1).

#zu([2.1], fig21, [The graph of $x = 4 t - t^2$. The average velocity from $t = 0$ to 2 s is 2 m/s, the slope of the line through the two points. From $t = 2$~s to 4 s it is $-2$~m/s.])

#step(2, [Shrink the time interval])[
  How fast is the cart going up the incline at the instant $t = 1$~s? To find out, we calculate the average velocity over a short time $h$, from $t = 1$ to $t = 1 + h$, and then make $h$ smaller and smaller.

  First, write the displacement in terms of $h$. Since $x(1) = 4 - 1 = 3$ and
  $ x(1 + h) = 4 (1 + h) - (1 + h)^2 = 4 + 4 h - (1 + 2 h + h^2) = 3 + 2 h - h^2, $
  the displacement is $x(1 + h) - x(1) = 2 h - h^2$. Divide this by the time $h$. When $h != 0$,
  $ (x(1 + h) - x(1)) / h = (2 h - h^2) / h = 2 - h. $
  The table shows the value for several choices of $h$. (When $h$ is negative, multiply the numerator and the denominator by $-1$. This gives $(x(1) - x(1 + h)) \/ (1 - (1 + h))$, so the value is the average velocity from $t = 1 + h$ to $t = 1$.)

  #table(columns: 8, align: center, inset: (x: 6pt, y: 5pt), stroke: 0.5pt + c.sub,
    [$h$ (s)], [1], [0.5], [0.1], [0.01], [0.001], [$-0.1$], [$-0.01$],
    [average velocity (m/s)], [1], [1.5], [1.9], [1.99], [1.999], [2.1], [2.01],
  )

  Whether $h$ shrinks from the positive side or from the negative side, the average velocity gets closer and closer to 2 m/s. We call this value, 2 m/s, the velocity of the cart at time $t = 1$~s.
]

Note that we must not set $h$ exactly equal to 0. If we put $h = 0$ directly into the first expression, the numerator and the denominator both become 0, and $0 \/ 0$ has no meaning. What we did was different. We kept $h$ not equal to 0 while we simplified the expression to $2 - h$. Only then did we ask which value the expression approaches as $h$ gets closer and closer to 0. The value that it approaches is called the #strong[limit], and we write
$ lim_(h -> 0) (2 - h) = 2. $
We read $lim$ as “the limit.” The $h -> 0$ below it means “as $h$ approaches 0.”

On the graph, as $h$ shrinks, the straight line through the point P $= (1, 3)$ and the second point approaches the line that touches the graph at P, called the tangent line (Figure 2.2). The instantaneous velocity is the slope of the tangent line.

#zu([2.2], fig22, [The dashed lines pass through P ($t = 1$~s) and the points a time $h$ later (black dots). As $h$ shrinks through 2, 1, and 0.5, the slope changes through 0, 1, and 1.5, and approaches 2, the slope of the tangent line at P.])

We can do the same calculation at any time, not only at $t = 1$. So we define the velocity at a general time $t$ as follows.

#definition(title: [Definition: Velocity])[
  The #strong[velocity] $v(t)$ at time $t$ is the limit of the average velocity from $t$ to $t + h$ as $h$ approaches 0:
  $ v(t) = lim_(h -> 0) (x(t + h) - x(t)) / h. $
  This limit exists, and the velocity is defined, only when the average velocity approaches the same value whether $h$ approaches 0 from the positive side or from the negative side. The magnitude of the velocity, $|v|$, is called the #strong[speed].
]

#part[Derivatives]

The steps in the definition of velocity are not limited to a position function. We can try them with any function.

#definition(title: [Definition: Derivative])[
  For a function $f(t)$, suppose that the limit
  $ f'(t) = lim_(h -> 0) (f(t + h) - f(t)) / h $
  exists. We call this limit the #strong[derivative] of $f$, and we say that $f$ is differentiable at that $t$. Finding the derivative is called #strong[differentiation]: we differentiate $f$ with respect to $t$. The derivative is also written
  $ f'(t) = (dif f) / (dif t). $
  We read $dif f \/ upright(d) t$ as “d f d t.”
]

In this notation, the definition of velocity takes the short form
$ v = (dif x) / (dif t). $
In words: differentiate the position with respect to time, and you get the velocity.

#readeq[
  - #strong[Meaning]: This is the rate at which the position is changing, per second, at the instant $t$. On the $x$-$t$ graph, it is the slope of the tangent line at that time.
  - #strong[Sign]: If $v > 0$, the object is moving in the positive direction at that instant. If $v < 0$, it is moving in the negative direction.
  - #strong[Units]: The velocity is the limit of $Delta x \/ Delta t$, so its unit is m/s.
  - #strong[Check]: For $x = 2 + 3 t$, a motion at constant speed, $(x(t + h) - x(t)) \/ h = 3 h \/ h = 3$. The value is 3 for every $h$, so the limit is also $v = 3$~m/s.
]

#misread[
  The symbol $dif x \/ upright(d) t$ does not mean “a number $dif x$ divided by a number $dif t$.” It is one single symbol that stands for the limit of $Delta x \/ Delta t$. Still, its form reminds us that it came from $Delta x \/ Delta t$, and in some situations we can calculate with it much as we do with a fraction. Each time, we go back to the definition of the limit to check whether this is allowed.
]

#step(3, [Derivatives of powers of $t$])[
  We start with the simplest functions and calculate directly from the definition.

  - Constant, $f(t) = c$: since $(f(t + h) - f(t)) \/ h = (c - c) \/ h = 0$, we get $f' = 0$. A quantity that does not change has a rate of change of 0.
  - $f(t) = t$: since $((t + h) - t) \/ h = h \/ h = 1$, we get $f' = 1$.
  - $f(t) = t^2$: since $(t + h)^2 - t^2 = 2 t h + h^2$, for $h != 0$ we have
    $ ((t + h)^2 - t^2) / h = (2 t h + h^2) / h = 2 t + h, $
    and the limit as $h -> 0$ is $2 t$.
  - $f(t) = t^3$: since $(t + h)^3 - t^3 = 3 t^2 h + 3 t h^2 + h^3$, dividing by $h$ gives $3 t^2 + 3 t h + h^2$, and the limit is $3 t^2$.

  For a general positive integer $n$, we expand $(t + h)^n$ as a product of $n$ factors, $(t + h)(t + h) dots.c (t + h)$. Each term of the expansion comes from choosing either $t$ or $h$ from every factor and multiplying the choices.
  - If we choose $t$ from every factor, we get $t^n$, once.
  - If we choose $h$ from exactly one factor and $t$ from the other $n - 1$ factors, we get $t^(n-1) h$. There are $n$ ways to pick the factor that gives $h$, so these terms add up to $n t^(n-1) h$.
  - In all the other terms, $h$ was chosen from two or more factors, so each of them contains $h$ multiplied at least twice ($h^2$, $h^3$, and so on).

  Therefore
  $ (t + h)^n - t^n = n t^(n-1) h + (#[terms of second order or higher in] h). $
  Divide by $h$. The result is $n t^(n-1)$ plus terms that still contain at least one factor of $h$. As $h -> 0$, all the terms with a factor of $h$ approach 0.
]

From now on, $(dif \/ upright(d) t) t^n$ means “$t^n$ differentiated with respect to $t$,” that is, $(t^n)'$.

#theorem(title: [Derivative of a power of $t$])[
  For every positive integer $n$,
  $ (dif) / (dif t) t^n = n t^(n-1). $
  The derivative of a constant is 0.
]

#readeq[
  - #strong[Meaning]: This is the rate at which $t^n$ increases as $t$ increases.
  - #strong[Sign]: For $t > 0$ we have $n t^(n-1) > 0$, so $t^n$ keeps increasing.
  - #strong[Units]: If $t$ is in s, then $t^n$ is in $"s"^n$. The derivative is that unit divided once by s, which is $"s"^(n-1)$.
  - #strong[Check]: For $n = 1$ the formula gives $1 dot t^0 = 1$ (we read $t^0$ as 1, even at $t = 0$). For $n = 2$ it gives $2 t$, and for $n = 3$ it gives $3 t^2$. These agree with the direct calculations in Step 3.
]

#step(4, [Sums and constant multiples])[
  A function such as $x = 4 t - t^2$ is a sum of powers multiplied by constants. To differentiate it, we use the following property. For constants $a$ and $b$,
  $ (a f + b g)' = a f' + b g'. $
  We check this from the definition.
  $ ((a f(t + h) + b g(t + h)) - (a f(t) + b g(t))) / h = a (f(t + h) - f(t)) / h + b (g(t + h) - g(t)) / h. $
  As $h -> 0$, the two fractions on the right-hand side approach $f'(t)$ and $g'(t)$. Suppose that two quantities each approach a value. If we multiply the quantities by constants and add them, the sum approaches the same combination of the two values. So the limit of the left-hand side is $a f' + b g'$.
]

Now we can differentiate any polynomial. The velocity of the cart is
$ v = (dif) / (dif t) (4 t - t^2) = 4 dot 1 - 2 t = 4 - 2 t. $
Putting in $t = 1$ gives $v(1) = 2$~m/s, which agrees with the value that the table in Step 2 approaches.

#part[The sign of the velocity and the direction of motion]

The velocity of the cart, $v = 4 - 2 t$, is positive for $t < 2$ and negative for $t > 2$. The cart goes up the incline, in the positive direction, until $t = 2$~s, and after that it comes down in the negative direction. At the instant when it turns around, $t = 2$~s, we have $v = 0$. In Section 1 we found this time by completing the square. With the velocity, it is enough to solve $4 - 2 t = 0$ and to check that $v$ changes sign there. This method also works for functions for which we cannot complete the square. If $v = 0$ and the sign of $v$ is the same before and after, the object does not turn around. For example, $x = t^3$ has $v = 3 t^2$, which is 0 at $t = 0$. But $v > 0$ both before and after, so the object keeps moving in the positive direction.

#example(title: [A motion given by a cubic polynomial])[
  An object moves along a straight line, and its position is $x(t) = t^3 - 6 t^2 + 9 t$ ($0 <= t <= 4$, $x$ in m, $t$ in s). Its velocity is
  $ v(t) = 3 t^2 - 12 t + 9 = 3 (t^2 - 4 t + 3) = 3 (t - 1)(t - 3). $
  For $0 <= t < 1$, both $t - 1$ and $t - 3$ are negative, so $v > 0$. For $1 < t < 3$, only $t - 1$ is positive, so $v < 0$. For $3 < t <= 4$, both are positive, so $v > 0$. The object turns around twice, at $t = 1$~s and at $t = 3$~s.

  The positions at these two times are
  $ x(1) = 1 - 6 + 9 = 4, quad x(3) = 27 - 54 + 27 = 0 $
  (in m). The first and last positions are $x(0) = 0$ and $x(4) = 64 - 96 + 36 = 4$~m, so the displacement from $t = 0$ to 4 s is 4 m. To find the distance traveled, split the motion at the times when the object turns around: $|4 - 0| + |0 - 4| + |4 - 0| = 12$~m.
]

#misread[
  “At the instant when the velocity is 0, the object is at rest.” The cart has $v = 0$ at $t = 2$~s, but just before that it was going up, and just after that it is coming down. It is at rest only for that one instant and does not stay there. Even at the instant when the velocity is 0, the velocity itself is still changing, from positive to negative.
]

#stuck[
  #qa(
    [When we take the limit, it looks as if we put in $h = 0$ at the end anyway. Why are we not allowed to put in $h = 0$ from the start?],
    [If you put $h = 0$ into the first expression, $(x(t + h) - x(t)) \/ h$, you get $0 \/ 0$, which has no definite value. So, while $h != 0$, we divide the numerator and the denominator by $h$ and turn the expression into one that makes sense even at $h = 0$, such as $2 - h$. As $h$ approaches 0, this new expression approaches the value that it has at $h = 0$. So the final “substitution” only reads off the value that the expression approaches. The order matters: we can divide by $h$ only while $h != 0$.],
  )
]

#summary[The velocity $v = upright(d) x \/ upright(d) t$ is the limit of the average velocity as the time interval goes to 0, and it is the slope of the tangent line. Differentiate polynomials with $(t^n)' = n t^(n-1)$. An object turns around when $v$ changes sign.]

#part[Problems]

#exercise([2.1])[
  An object moves along a straight line, and its position is $x(t) = 2 t^2 - 8 t + 3$ ($x$ in m, $t$ in s).
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the average velocity from $t = 1$~s to $t = 3$~s. Which two points on the $x$-$t$ graph does the line with this slope pass through, and in what direction does the line run?],
    [(2) Simplify $(x(t + h) - x(t)) \/ h$ for $h != 0$, take the limit, and find the velocity $v(t)$ directly from the definition. Then check that the result agrees with what you get from the rules in Steps 3 and 4.],
    [(3) Find the time at which the object turns around and its position at that time. Then find the distance traveled from $t = 0$ to $t = 3$~s.],
  )
]

#exercise([2.2])[
  Answer the following questions ($a$, $b$, and $c$ are constants).
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Expand $(t + h)^4 = ((t + h)^2)^2$, and derive $(t^4)' = 4 t^3$ directly from the definition.],
    [(2) Expand $x = (2 t + 1)^2$, and then differentiate it with respect to $t$.],
    [(3) Differentiate $x = a t^3 + b t + c$ with respect to $t$.],
  )
]

#exercise([2.3])[
  The person in Problem 1.2 of Section 1 moved according to $x = 3 t$ for $0 <= t <= 2$ and $x = 6$ for $2 <= t <= 4$ ($x$ in m, $t$ in s).
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find $(x(2 + h) - x(2)) \/ h$ for $h > 0$ and for $h < 0$ (assume $|h| < 2$).],
    [(2) From the result of (1), what can you say about the velocity at time $t = 2$~s? Explain by comparing with how a real person comes to a stop.],
  )
]

#part[Topics and references]

#clear-check(
  ([Find the average velocity from the displacement and the time, and explain it as the slope of the line through two points on an $x$-$t$ graph], [Step 1, Figure 2.1, Problem 2.1(1)]),
  ([Calculate a velocity directly from the definition, using the limit as the time interval $h$ shrinks], [Step 2, the definition of velocity, Problems 2.1(2) and 2.3]),
  ([Derive the derivative of $t^n$ by expanding, and differentiate polynomials], [Steps 3 and 4, Problem 2.2]),
  ([Read the direction of motion from the sign of the velocity. From $v = 0$ and the change of sign, find when and where the object turns around, and the distance traveled], [The sign of the velocity and the direction of motion, the example “A motion given by a cubic polynomial,” Problem 2.1(3)]),
)

#nextsec([Section 3: Rules for Differentiation])[
  The power rule covers polynomials. Products, quotients, and composite functions such as $1 \/ (1 + t^2)$ and $sqrt(1 + t^2)$ require additional rules derived from the definition.
]
