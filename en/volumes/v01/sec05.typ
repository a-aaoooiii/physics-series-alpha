#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
#let Vt(t) = 4 - 2 * t

// Figure 5.1
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.0, 0.62)
  let n = 4
  let dt = 2 / n
  for k in range(n) {
    let t0 = k * dt
    rect((t0 * sx, 0), ((t0 + dt) * sx, Vt(t0) * sy), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.7pt))
    content(((t0 + dt / 2) * sx, Vt(t0) * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.orange)[$#str(Vt(t0))$])
  }
  xy-axes(x1: 2.3, y1: 4.8, sx: sx, sy: sy, xt: (0.5, 1, 1.5, 2), yt: (1, 2, 3, 4), xl: [$t$ (s)], yl: [$v$ (m/s)])
  fplot(Vt, 0, 2.15, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  content((1.25 * sx, 2.6 * sy), anchor: "south-west", lab(fill: c.blue)[$v = 4 - 2 t$])
})

// Figure 5.2
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.1, 0.5)
  line((0, 0), (0, 4 * sy), (2 * sx, 0), close: true, fill: c.blue-l, stroke: none)
  line((2 * sx, 0), (4 * sx, -4 * sy), (4 * sx, 0), close: true, fill: c.orange-l, stroke: none)
  xy-axes(x1: 4.4, y0: -4.5, y1: 4.6, sx: sx, sy: sy, xt: (1, 3, 4), yt: (-4, -2, 2, 4), xl: [$t$ (s)], yl: [$v$ (m/s)])
  fplot(Vt, 0, 4.2, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  content((0.6 * sx, 1.1 * sy), lab(fill: c.blue)[$+4$])
  content((3.4 * sx, -1.1 * sy), lab(fill: c.orange)[$-4$])
  content((2 * sx, 0.12), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$2$])
})

#opener(no: 5, title: [Integrals], subtitle: [Recover the total change from the rate of change])

#goals(
  [Find the displacement from the velocity as the limit of a sum of thin rectangles (the #strong[definite integral]), and read it as the signed area on a $v$-$t$ graph],
  [Derive the #strong[fundamental theorem of calculus], and calculate definite integrals with an #strong[antiderivative]],
  [Find the velocity and the position from the acceleration and the #strong[initial conditions]],
)

#prereq[Section 1 (displacement, distance traveled), Section 2 (derivative, velocity), and Section 4 (acceleration). Two topics from high school math, sums of sequences and the mean value theorem, are reviewed in the Background box below.]

#part[Context]

So far we have differentiated the position to find the velocity, and differentiated the velocity to find the acceleration. In physics, however, the opposite problem is much more common. As the equation of motion $m a = F$ from high school physics shows, what the force tells us first is the acceleration. We have not predicted the motion until we have found the velocity from the acceleration, and then the position from the velocity. The odometer of a car, which shows how far the car has traveled, is an everyday example. It counts how many times the wheels have turned, and adds up the distances covered in many short time intervals. This is the same as adding up, moment by moment, the speed that the speedometer shows.

In this section we build the integral, a tool that recovers the total change from the rate of change. The integral starts from a simple idea: divide something into small pieces and add them up. From there we arrive at the #strong[fundamental theorem of calculus], which shows that integration is exactly the reverse of differentiation.

#recall(src: [high school math])[
  - Sum notation: $sum_(k=0)^(n-1) a_k$ means $a_0 + a_1 + dots.c + a_(n-1)$. The formulas for sums are
    $ sum_(k=0)^(n-1) k = (n (n - 1)) / 2, quad sum_(k=0)^(n-1) k^2 = ((n - 1) n (2 n - 1)) / 6. $
    These are the high school formulas $sum_(k=1)^m k = m (m + 1) \/ 2$ and $sum_(k=1)^m k^2 = m (m + 1)(2 m + 1) \/ 6$ with $m$ replaced by $n - 1$ (the term with $k = 0$ is 0, so including it does not change the sum).
  - Mean value theorem (high school calculus): if $x(t)$ is differentiable on the interval $t_1 <= t <= t_2$, then there is a time $c$ between $t_1$ and $t_2$ for which $x(t_2) - x(t_1) = x'(c)(t_2 - t_1)$. In terms of motion, there is always some time at which the instantaneous velocity is equal to the average velocity. For example, if a car on a highway travels 60 km in one hour, its speedometer must have shown exactly 60 km/h at least once on the way.
]

#part[Finding the displacement from the velocity]

#step(1, [When the velocity is constant, find an area])[
  If the velocity has a constant value $v$, the displacement during the time $Delta t$ is $v Delta t$. On a $v$-$t$ graph, this is the area of a rectangle with height $v$ and width $Delta t$. If $v$ is negative, the displacement is also negative, so we count a rectangle below the horizontal axis as a “negative area.”
]

#step(2, [Divide the time into small intervals, and add])[
  When the velocity changes, we divide the time into small intervals. Take the cart, with velocity $v = 4 - 2 t$, and consider its displacement from $t = 0$ to 2 s. Divide these 2 s into $n$ equal intervals. The width of each interval is $Delta t = 2 \/ n$, and the dividing times are $t_k = k Delta t$ ($k = 0, 1, dots, n$). During a short time the velocity hardly changes. So we can use the velocity at the start of each interval, and the displacement from $t_k$ to $t_(k+1)$ is about $v(t_k) Delta t$. The total displacement is about
  $ sum_(k=0)^(n-1) v(t_k) Delta t, $
  which is the sum of the areas of the rectangles in Figure 5.1.

  For $n = 4$ ($Delta t = 0.5$~s), the sum is $(4 + 3 + 2 + 1) times 0.5 = 5$~m.

  For a general $n$, we have $v(t_k) = 4 - 2 k Delta t = 4 - 4 k \/ n$. The factor $2 \/ n$ does not depend on $k$, so we can take it outside the sum. The sum has $n$ terms, from $k = 0$ to $n - 1$. The constant 4, added $n$ times, gives $4 n$. Adding the terms $4 k \/ n$ gives $(4 \/ n) dot n (n - 1) \/ 2$, by the formula for sums. Together,
  $ sum_(k=0)^(n-1) (4 - (4 k) / n) 2 / n = 2 / n (4 n - 4 / n dot (n (n - 1)) / 2) = 2 / n (2 n + 2) = 4 + 4 / n. $
  The value is 5 for $n = 4$, 4.04 for $n = 100$, and 4.0004 for $n = 10000$. The larger $n$ is, the closer the value is to 4, and the limit as $n -> infinity$ is 4. This agrees exactly with the displacement that we find from the position of the cart, $x = 4 t - t^2$, which is $x(2) - x(0) = 4$~m.
]

#zu([5.1], fig51, [The graph of $v = 4 - 2 t$ and rectangles of width 0.5 s (the numbers above them are their heights). The sum of the areas of the rectangles is 5 m, a little more than the true displacement of 4 m (the area of the triangle). The thinner the rectangles, the closer the sum is to the area of the triangle.])

#definition(title: [Definition: Definite integral])[
  Divide the interval $a <= t <= b$ into $n$ equal parts, and set $Delta t = (b - a) \/ n$ and $t_k = a + k Delta t$. The limit of the sum,
  $ integral_a^b f(t) dif t = lim_(n -> infinity) sum_(k=0)^(n-1) f(t_k) Delta t, $
  is called the #strong[definite integral] of $f$ from $a$ to $b$. We call $f$ the integrand, and the interval $a <= t <= b$ the interval of integration.
]

The symbol $integral$ is a stretched letter S, the first letter of “sum,” and $dif t$ is what remains of the width $Delta t$. The definite integral is the signed area between the graph of $f$ and the horizontal axis (positive above the axis, negative below it). In the definition, we take the height of each rectangle at $t_k$, the left end of its interval of width $Delta t$. We could also take the height at the right end or in the middle. If $f$ is a function that varies smoothly, the limit is the same. Here “varies smoothly” means that the graph has no jumps or breaks, and that the differences between the values of $f$ within one interval become as small as we like when we make the interval narrow enough. Whichever point we use, the height of a rectangle changes by no more than these differences in $f$. So, as the intervals become narrower, the difference between the sums approaches 0.

The definite integral keeps the properties of sums. For constants $p$ and $q$,
$ integral_a^b (p f + q g) dif t = p integral_a^b f dif t + q integral_a^b g dif t. $
Also, when we join two intervals,
$ integral_a^b f dif t + integral_b^c f dif t = integral_a^c f dif t. $
In other words, when intervals are joined, their areas add up. We want this equation to hold whatever the order of $a$, $b$, and $c$. To make this true, we define $integral_a^a f dif t = 0$ and $integral_b^a f dif t = - integral_a^b f dif t$.

#part[The fundamental theorem of calculus]

In Step 2, the limit of the sum of rectangles agreed exactly with the difference of the positions, $x(2) - x(0)$. This is not a coincidence.

#step(3, [See how the sum “collapses” to a difference of positions])[
  Divide the interval $a <= t <= b$ into $n$ equal parts, with the dividing times $t_0 = a, t_1, dots, t_n = b$. The difference of the positions splits into a sum of the differences over the small intervals:
  $ x(b) - x(a) = (x(t_1) - x(t_0)) + (x(t_2) - x(t_1)) + dots.c + (x(t_n) - x(t_(n-1))). $
  On the right-hand side, the terms in between, $x(t_1), x(t_2), dots$, cancel. Only $x(t_n) - x(t_0) = x(b) - x(a)$ remains, which is the same as the left-hand side. By the mean value theorem, the difference in each pair of parentheses is exactly $v(c_k) Delta t$, where $v(c_k)$ is the velocity at some time $c_k$ within that interval. Therefore, for every $n$,
  $ x(b) - x(a) = sum_(k=0)^(n-1) v(c_k) Delta t. $
  The right-hand side is a sum of rectangles whose heights are taken at the points $c_k$ within the intervals. So, as $n -> infinity$, it approaches the definite integral $integral_a^b v dif t$. The left-hand side does not depend on $n$, so the two are equal.
]

#theorem(title: [The fundamental theorem of calculus (part 1)])[
  If $F'(t) = f(t)$ everywhere on the interval $a <= t <= b$, and $f$ is a function that varies smoothly, then
  $ integral_a^b f(t) dif t = F(b) - F(a). $
  For velocity, this says $integral_a^b v dif t = x(b) - x(a)$ (the displacement).
]

We also write the right-hand side as $[F(t)]_a^b = F(b) - F(a)$. A function $F$ whose derivative is $f$ is called an #strong[antiderivative] of $f$. The theorem says that a definite integral is the difference between the values of an antiderivative at the two ends. So we can calculate an area without adding up rectangles: it is enough to find an antiderivative.

#readeq[
  - #strong[Meaning]: Add up the rate of change $f = F'$ from $a$ to $b$, and you get the total change in $F$, which is $F(b) - F(a)$.
  - #strong[Sign]: In an interval where $f > 0$, $F$ increases and the integral is positive. In an interval where $f < 0$, the integral is negative and $F$ decreases.
  - #strong[Units]: The unit is the unit of $f$ times the unit of $t$. When we integrate a velocity (m/s) over time (s), we get m, the unit of displacement.
  - #strong[Check]: If the velocity has a constant value $v_0$, then $v_0 t$ is an antiderivative, and $integral_a^b v_0 dif t = v_0 (b - a)$. This agrees with the area of the rectangle in Step 1 (the constant velocity times the time).
]

There is also a relation in the opposite direction. Consider $G(t) = integral_a^t f(s) dif s$, an integral whose right end can move. The difference $G(t + h) - G(t) = integral_t^(t + h) f(s) dif s$ is the area of a thin strip of width $h$. Divide it by $h$, and you get the average height of $f$ within the strip. As $h -> 0$, the strip shrinks to the time $t$, so the average height approaches $f(t)$, and $G'(t) = f(t)$. (We used $s$ for the variable of integration to keep it apart from the right end $t$. The value of a definite integral is the same whatever letter we use.)

#theorem(title: [The fundamental theorem of calculus (part 2)])[
  If $f$ is a function that varies smoothly, then
  $ (dif) / (dif t) integral_a^t f(s) dif s = f(t). $
  In other words, a definite integral whose right end moves is an antiderivative of $f$.
]

#part[Antiderivatives and initial conditions]

We find antiderivatives by reading the results of Sections 2 and 3 backward. Since $(t^(n + 1))' = (n + 1) t^n$, an antiderivative of $t^n$ is $t^(n + 1) \/ (n + 1)$ if $n != -1$. (Here $n$ is an integer, or a fraction such as $1 \/ 2$ or $3 \/ 2$, which we checked in Section 3. In the “Related topics” box in Section 3, we showed that the formula also holds for general fractions.) The table shows some examples.

#table(columns: 6, align: center, inset: (x: 8pt, y: 5pt), stroke: 0.5pt + c.sub,
  [$f(t)$], [$1$], [$t$], [$t^2$], [$sqrt(t)$], [$1 \/ t^2$],
  [antiderivative $F(t)$], [$t$], [$t^2 \/ 2$], [$t^3 \/ 3$], [$2 t^(3 \/ 2) \/ 3$], [$-1 \/ t$],
)

You can check each one by differentiating the lower row (the antiderivative), which gives back the upper row. The only exception is $n = -1$, that is, $1 \/ t$. This formula does not give its antiderivative, because the denominator would be 0.

In the table, use $sqrt(t)$ and $2 t^(3 \/ 2) \/ 3$ for $t >= 0$, and use $1 \/ t^2$ and $-1 \/ t$ for $t != 0$. We can use the fundamental theorem only when $F' = f$ holds everywhere on the interval of integration. For example, you must not calculate $integral_(-1)^1 1 \/ t^2 dif t$ as $[-1 \/ t]_(-1)^1$ (the interval contains $t = 0$, where these expressions are not defined).

#example(title: [The displacement and the distance traveled of the cart])[
  An antiderivative of the cart's velocity $v = 4 - 2 t$ is $4 t - t^2$. The displacement from $t = 0$ to 2 s is
  $ integral_0^2 (4 - 2 t) dif t = [4 t - t^2]_0^2 = (8 - 4) - 0 = 4 "m", $
  which agrees with the limit in Step 2. From $t = 0$ to 4 s, the displacement is $[4 t - t^2]_0^4 = 0$~m. The area above the horizontal axis, $+4$, and the area below it, $-4$, cancel (Figure 5.2). The distance traveled is the integral of the speed $|v|$. The reason is that, in an interval where $v$ does not change sign, the integral of $|v|$ is equal to the absolute value of the displacement in that interval. For $0 <= t <= 2$ we have $v >= 0$, so $integral_0^2 |v| dif t = integral_0^2 v dif t = x(2) - x(0)$. For $2 <= t <= 4$ we have $v <= 0$, so $integral_2^4 |v| dif t = -integral_2^4 v dif t = -(x(4) - x(2))$. We did the same thing in Section 1: we split the motion at the time when the cart turns around, and added the absolute values of the displacements. So we split at $t = 2$~s, where the sign changes:
  $ integral_0^2 (4 - 2 t) dif t + integral_2^4 (2 t - 4) dif t = 4 + 4 = 8 "m". $
  This agrees with the value that we found in Section 1.
]

#zu([5.2], fig52, [The signed area for $v = 4 - 2 t$ from $t = 0$ to 4 s. The upper triangle is $+4$ and the lower triangle is $-4$, so the total displacement is 0. The distance traveled is the sum of the sizes of the two areas, 8 m.])

#step(4, [Antiderivatives differ only by a constant])[
  Both $t^2$ and $t^2 + 5$ have the derivative $2 t$. So we are free to add a constant to an antiderivative. There is no other freedom. To see this, suppose that $F' = G'$. Then $(F - G)' = 0$. If the derivative of a function is 0 everywhere on an interval (a range of times without gaps), then the function is constant on that interval. The reason is the mean value theorem: for any two times in the interval,
  $ (F - G)(t_2) - (F - G)(t_1) = 0 dot (t_2 - t_1) = 0. $
  So we write all the antiderivatives of $f$ together as $integral f(t) dif t = F(t) + C$ ($C$ is a constant), and we call this the indefinite integral of $f$.
]

Even if we know the velocity $v(t)$, we cannot fully determine the position $x(t)$: an unknown constant remains. In other words, a record of the velocity alone does not tell us where the motion started. If we know the position at some time $t_0$, the fundamental theorem gives
$ x(t) = x(t_0) + integral_(t_0)^t v(s) dif s, $
and this determines the position at every time. In the same way, if we know the acceleration, and the velocity at some time $t_0$, then
$ v(t) = v(t_0) + integral_(t_0)^t a(s) dif s $
determines the velocity at every time.

#definition(title: [Definition: Initial condition])[
  An #strong[initial condition] is a condition that we give in order to fix a constant that integration does not determine. Examples are the position $x(t_0)$ and the velocity $v(t_0)$ at some time $t_0$ (often $t = 0$).
]

#example(title: [Building a motion from its acceleration])[
  In Section 4, the motion given by a cubic polynomial had the acceleration $a(t) = 6 t - 12$. We build this motion again from the initial conditions $v(0) = 9$~m/s and $x(0) = 0$~m.
  $ v(t) = 9 + integral_0^t (6 s - 12) dif s = 9 + [3 s^2 - 12 s]_0^t = 3 t^2 - 12 t + 9, $
  $ x(t) = 0 + integral_0^t (3 s^2 - 12 s + 9) dif s = [s^3 - 6 s^2 + 9 s]_0^t = t^3 - 6 t^2 + 9 t. $
  From the acceleration and two initial conditions, we have recovered the original motion, $x = t^3 - 6 t^2 + 9 t$. With different initial conditions, the same acceleration gives a different motion.
]

#misread[
  “If we know the velocity, we know the position.” What the velocity gives us is the displacement, that is, a difference of positions. To determine the position itself, we need an initial condition. When we integrate twice, from the acceleration to the position, we need two initial conditions: one for the velocity and one for the position.
]

#stuck[
  #qa(
    [In Step 2, the sum of the rectangles was larger than the true displacement ($4 + 4 \/ n$). When $n$ is finite, where does the extra part come from?],
    [The cart slows down as it moves forward ($v$ is decreasing), but we used the velocity at the start of each interval. So we overestimated the displacement a little in every interval. In Figure 5.1, the extra part in one interval is the small triangle where the rectangle extends above the straight line. Its area is $(1 \/ 2) dot Delta t dot 2 Delta t = Delta t^2$. There are $n$ such triangles, so the total is $n Delta t^2 = n dot 4 \/ n^2 = 4 \/ n$, which agrees with the extra part. If we halve the width, each triangle becomes one fourth as large, but there are twice as many of them, so the extra part is halved.],
  )
]

#summary[A definite integral is the limit of a sum of rectangles. If $F' = f$, then $integral_a^b f dif t = F(b) - F(a)$. Antiderivatives differ only by a constant, so we need initial conditions to determine a motion.]

#part[Problems]

#exercise([5.1])[
  An object has the velocity $v = 3 t^2$ ($v$ in m/s, $t$ in s). Consider its displacement from $t = 0$ to 1 s.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Divide the interval into $n$ equal parts, and take the sum of the rectangles that use the velocity at the left end of each part. Write this sum as an expression in $n$ with the formulas for sums.],
    [(2) Find the limit as $n -> infinity$, and check that it agrees with the displacement found from $x = t^3$.],
    [(3) For $n = 2$, write $x(1) - x(0) = (x(1 \/ 2) - x(0)) + (x(1) - x(1 \/ 2))$. For each pair of parentheses, find the time $c$ within the corresponding interval for which the difference can be written as $v(c) dot 1 \/ 2$. Then check that the areas of these two rectangles add up to exactly 1.],
  )
]

#exercise([5.2])[
  Calculate the following definite integrals.
  #grid(columns: (1fr, 1fr, 1fr), row-gutter: 6pt,
    [(1) $integral_1^2 (3 t^2 - 2 t) dif t$],
    [(2) $integral_0^4 sqrt(t) dif t$],
    [(3) $integral_1^3 t^(-2) dif t$],
  )
]

#exercise([5.3])[
  A car starts from rest at time $t = 0$ and moves with the acceleration $a(t) = 2 - t$ ($0 <= t <= 4$, $a$ in m/s², $t$ in s). Take the starting point as the origin.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Write the initial conditions, and find the velocity $v(t)$ and the position $x(t)$.],
    [(2) Find the time at which the speed is largest and the velocity at that time. Then find the time at which the car comes to rest again and its position at that time.],
  )
]

#exercise([5.4])[
  An object has the velocity $v = t^2 - 4 t + 3$ ($0 <= t <= 3$, $v$ in m/s, $t$ in s). Find its displacement and the distance traveled from $t = 0$ to 3 s.
]

#deepdive[
  In the table of antiderivatives, $1 \/ t$ was the only case that we could not handle. The antiderivative of $1 \/ t$ is a new function that cannot be written with polynomials or fractional powers. It is called the natural logarithm. From the fundamental theorem of calculus (part 2), we know that for $t > 0$ the integral $integral_1^t (1 \/ s) dif s$ is one such antiderivative. So we can even use this integral itself to define the natural logarithm. We study it in Section 2 of Volume 2, “Exponential and Logarithmic Functions.”
]

#part[Topics and references]

#clear-check(
  ([Find a displacement as the limit of a sum of thin rectangles, and explain a definite integral as a signed area], [Steps 1 and 2, Figure 5.1, the definition of the definite integral, Problem 5.1]),
  ([Derive the fundamental theorem of calculus from the idea that the sum collapses to a difference of positions], [Step 3, the fundamental theorem (part 1) and (part 2), Problem 5.1(3)]),
  ([Calculate definite integrals with antiderivatives, and find the displacement and the distance traveled without confusing them], [The table of antiderivatives and the paragraphs after it, the example “The displacement and the distance traveled of the cart,” Problems 5.2 and 5.4]),
  ([Find the velocity and the position from the acceleration and the initial conditions], [Step 4, the definition of initial condition, the example “Building a motion from its acceleration,” Problem 5.3]),
)

#nextsec([Section 6: Techniques of Integration])[
  We found antiderivatives by reading the results of differentiation backward. But for expressions such as $t sqrt(1 + t^2)$ and $t (1 + t)^5$, reading the table backward is not enough. The next section derives two techniques for finding antiderivatives, which use the chain rule and the product rule in reverse.
]
