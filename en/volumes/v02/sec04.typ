#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 4.1
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.05, 1.15)
  let PI = calc.pi
  xy-axes(x0: -3.4, x1: 3.5, y0: -1.8, y1: 1.8, sx: sx, sy: sy, xt: (-2, -1, 1, 2), yt: (-1, 1), xl: [$x$], yl: [$y$])
  let clip(y) = calc.max(-1.75, calc.min(1.75, y))
  let p1(x) = x
  let p3(x) = x - x * x * x / 6
  let p5(x) = x - x * x * x / 6 + x * x * x * x * x / 120
  fplot(x => clip(p1(x)), -1.75, 1.75, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 1.1pt, dash: "dotted"))
  fplot(x => clip(p3(x)), -3.0, 3.0, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  fplot(x => clip(p5(x)), -3.3, 3.3, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 0.9pt, dash: "dash-dotted"))
  fplot(x => calc.sin(x * 1rad), -3.3, 3.3, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.4pt))
  content((1.75 * sx + 0.05, 1.75 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[degree 1: $x$])
  content((3.0 * sx + 0.05, p3(3.0) * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[degree 3])
  content((3.3 * sx + 0.05, p5(3.3) * sy), anchor: "west", lab(size: 8pt, fill: c.red)[degree 5])
  content((3.3 * sx + 0.05, calc.sin(3.3 * 1rad) * sy - 0.1), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$sin x$])
})

#opener(no: 4, title: [Taylor Expansion], subtitle: [Approximate a function by a polynomial with matching derivatives])

#goals(
  [Build a #strong[Taylor expansion]: a polynomial whose derivatives at one point match those of the function up to a high order],
  [Derive the formula for the error of a Taylor expansion (the remainder) by repeated integration by parts, and find an upper bound on the error],
  [Expand $upright(e)^x$, $sin x$, $cos x$, $ln (1 + x)$, and $(1 + x)^r$ to second order or higher, and use the expansions, for example for motion near a valley of the potential energy],
)

#prereq[Section 1 (the linear approximation and its error), Section 2 (derivatives of exponential and logarithmic functions), and Section 3 (derivatives of trigonometric functions); Volume 1, Section 5 (the fundamental theorem of calculus); Volume 1, Section 6 (integration by parts, choosing the constant in an antiderivative); Volume 1, Section 10 (potential energy). We also use gravitation from high school physics (reviewed in the Background box below).]

#part[Context]

The linear approximation of Section 1 replaces the graph of a function with its tangent line. But sometimes the tangent line is not enough. For example, take the lowest point of a potential energy $U(x)$ (the bottom of a valley), as in Section 10 of Volume 1. There $U'(x) = 0$, so the linear approximation says that “near the valley, $U$ does not change at all.” In fact, near the valley $U$ increases like a parabola, and this increase produces the force that pulls an object back to the bottom of the valley.

In this section we replace the tangent line (a polynomial of degree 1) with polynomials of degree 2, degree 3, and higher, and build a more precise way to approximate a function. This is the #strong[Taylor expansion]. Very close to a given point, we can approximate a smooth function by a polynomial. This idea is the starting point for every kind of approximation in physics.

#recall(src: [Section 1; Volume 1, Sections 5, 6, and 10; high school math and physics])[
  - Linear approximation: $f(a + h) approx f(a) + f'(a) h$, with an error of at most $(M \/ 2) h^2$ (where $|f''| <= M$).
  - Fundamental theorem: if $f'$ is a function that varies smoothly, then $f(x) - f(a) = integral_a^x f'(s) dif s$.
  - Integration by parts: $integral_a^b F' G dif s = [F G]_a^b - integral_a^b F G' dif s$. In Section 6 of Volume 1, we chose the constant in $F$ so that $F$ is 0 at one end ($F = s - t$).
  - Notation: we write $f^((n))$ for the $n$th derivative of $f$, the function that we get after differentiating $n$ times ($f^((0)) = f$, $f^((1)) = f'$, $f^((2)) = f''$). Also, $n! = 1 times 2 times dots.c times n$ (and $0! = 1$).
  - Potential energy: for a force $F$ that depends only on position, $F = -upright(d) U \/ upright(d) x$. At the bottom of a valley of $U$, $F = 0$.
  - Gravitation (high school physics): let $M_upright(E)$ be the mass of the Earth. An object of mass $m$ at a distance $r$ from the center of the Earth has the gravitational potential energy $-G M_upright(E) m \/ r$. Here $G$ is the gravitational constant, and the reference position is infinitely far away. If $R$ is the radius of the Earth, the acceleration due to gravity at the ground is $g = G M_upright(E) \/ R^2$.
]

#part[A polynomial with matching derivatives]

#step(1, [Determine the coefficients])[
  We look for a polynomial of degree $n$ that approximates $f(x)$ near the point $a$, in the form
  $ p(x) = c_0 + c_1 (x - a) + c_2 (x - a)^2 + dots.c + c_n (x - a)^n. $
  We determine the coefficients so that at $x = a$ the value and all the derivatives, from the first to the $n$th, agree with those of $f$. Take the $k$th derivative of $p$, and put in $x = a$. What happens to the term with $(x - a)^j$? If $j < k$, differentiation makes the term disappear. If $j > k$, a factor of $(x - a)$ remains, so the term is 0. Only the term with $j = k$ is left. The $k$th derivative of $(x - a)^k$ is $k!$, so $p^((k))(a) = k! c_k$. This must equal $f^((k))(a)$, so
  $ c_k = (f^((k))(a)) / k!. $
]

#definition(title: [Definition: Taylor expansion])[
  We call
  $ f(x) approx f(a) + f'(a)(x - a) + (f''(a)) / 2! (x - a)^2 + dots.c + (f^((n))(a)) / n! (x - a)^n $
  the #strong[Taylor expansion] of $f$ about the point $a$, up to order $n$. The polynomial on the right-hand side is called the #strong[Taylor polynomial] of degree $n$. For $n = 1$, it is the linear approximation of Section 1.
]

#part[The formula for the error]

#step(2, [Repeat integration by parts])[
  The fundamental theorem gives $f(x) = f(a) + integral_a^x f'(s) dif s$. In this integral, set $G = f'(s)$ and $F' = 1$. For $F$, choose $F = -(x - s)$, which is 0 at $s = x$. Then integration by parts gives
  $ integral_a^x f'(s) dif s &= [-(x - s) f'(s)]_(s = a)^(s = x) + integral_a^x (x - s) f''(s) dif s \
    &= f'(a)(x - a) + integral_a^x (x - s) f''(s) dif s. $
  In the first line, the boundary term is
  $ [-(x - s) f'(s)]_(s = a)^(s = x) = 0 - (-(x - a) f'(a)) = f'(a)(x - a), $
  because $F$ is 0 at $s = x$. The sign in front of the integral is plus, because the minus sign from integration by parts and the minus sign in $F$ cancel. Next, in the last integral, set $G = f''(s)$, $F' = x - s$, and $F = -(x - s)^2 \/ 2$, and integrate by parts once more:
  $ integral_a^x (x - s) f''(s) dif s = (f''(a)) / 2 (x - a)^2 + integral_a^x (x - s)^2 / 2 f'''(s) dif s. $
  In general, the $k$th time we integrate by parts, we set $G = f^((k))(s)$ and $F' = (x - s)^(k - 1) \/ (k - 1)!$, and we choose $F = -(x - s)^k \/ k!$, which is 0 at $s = x$. In the boundary term, only the value at $s = a$ remains, which is $-f^((k))(a) (x - a)^k \/ k!$. So
  $ integral_a^x (x - s)^(k - 1) / (k - 1)! f^((k))(s) dif s = (f^((k))(a)) / k! (x - a)^k + integral_a^x (x - s)^k / k! f^((k + 1))(s) dif s. $
  Repeat this for $k = 1, 2, dots, n$. Each time, one more term of the Taylor polynomial comes out, and at the end one integral remains.
]

#theorem(title: [Taylor's theorem (with the remainder written as an integral)])[
  Suppose that $f^((n + 1))$, the function that we get by differentiating $f$ a total of $n + 1$ times, varies smoothly between $a$ and $x$. Then
  $ f(x) = sum_(k=0)^n (f^((k))(a)) / k! (x - a)^k + R_n, quad R_n = integral_a^x (x - s)^n / n! f^((n + 1))(s) dif s. $
  This is called #strong[Taylor's theorem], and $R_n$ is called the #strong[remainder]. If $|f^((n + 1))| <= M$ between $a$ and $x$, then
  $ |R_n| <= M / (n + 1)! |x - a|^(n + 1). $
]

For $x > a$, the upper bound on the error comes from
$ |R_n| <= M / n! integral_a^x (x - s)^n dif s = M / n! dot (x - a)^(n + 1) / (n + 1). $
For $x < a$, we reverse the direction of integration, and we get the same form:
$ |R_n| <= M / n! integral_x^a (s - x)^n dif s = M / n! dot (a - x)^(n + 1) / (n + 1). $
Setting $n = 1$ gives $(M \/ 2) h^2$ from Section 1 again. When $|x - a|$ is small, each time we go up by one order, the error is multiplied by roughly one more factor of $|x - a|$, so it becomes smaller.

#readeq[
  - #strong[Meaning]: The term of order $k$ adds the information from the $k$th derivative at $a$, with a size set by $(x - a)^k$. Near $a$, the higher the order of a term, the smaller the term.
  - #strong[Sign]: The sign of each term is determined by the sign of $f^((k))(a)$ and the sign of $(x - a)^k$ (for odd $k$, this is the sign of $x - a$).
  - #strong[Units]: The unit of $f^((k))(a)$ is “the unit of $f$ $div$ the $k$th power of the unit of $x$,” so every term has the same unit as $f$.
  - #strong[Check]: If $f$ is a polynomial of degree $n$, then $f^((n + 1)) = 0$, so $R_n = 0$. The Taylor expansion is $f$ itself.
]

#part[Expansions of various functions]

We expand some functions about $a = 0$. For each function, we calculate the derivatives one after another and put in $x = 0$. For example, $upright(e)^x$ stays $upright(e)^x$ no matter how many times we differentiate it, and at $x = 0$ its value is always 1, so $c_k = 1 \/ k!$. The derivatives of $sin x$ go through $cos x, - sin x, - cos x, sin x, dots$ again and again. At $x = 0$, the values $1, 0, -1, 0, dots$ repeat in the same way.

#theorem(title: [Common expansions (about $x = 0$)])[
  $ upright(e)^x &approx 1 + x + x^2 / 2! + x^3 / 3! + dots.c + x^n / n! \
    sin x &approx x - x^3 / 3! + x^5 / 5! - dots.c, quad cos x approx 1 - x^2 / 2! + x^4 / 4! - dots.c \
    ln (1 + x) &approx x - x^2 / 2 + x^3 / 3 - dots.c \
    (1 + x)^r &approx 1 + r x + (r (r - 1)) / 2! x^2 + (r (r - 1)(r - 2)) / 3! x^3 + dots.c. $
]

Where do the coefficients of $ln (1 + x)$ come from? Differentiating once gives $(1 + x)^(-1)$, and differentiating this $k$ more times gives
$ (-1)^k k! (1 + x)^(-k-1). $
At $x = 0$ this is $(-1)^k k!$, so the coefficient of $x^(k + 1)$ is
$ ((-1)^k k!) / (k + 1)! = (-1)^k / (k + 1). $
For $k = 0, 1, 2$ this gives $1, -1 \/ 2, 1 \/ 3$, which agrees with the coefficients in the expansion above. The coefficients of $(1 + x)^r$ come from the fact that differentiating $k$ times gives
$ r (r - 1) dots.c (r - k + 1)(1 + x)^(r - k). $
If $r$ is a positive integer, the coefficients become 0 from some point on, and we get back the binomial theorem from high school math.

#zu([4.1], fig41, [The graph of $sin x$ (solid blue line) and its Taylor polynomials about $x = 0$ of degree 1 (dotted line), degree 3 (dashed line), and degree 5 (dash-dotted line). The higher the degree, the wider the range in which the polynomial overlaps $sin x$.])

#example(title: [Checking with numbers])[
  Expand $f(x) = upright(e)^x$ about $a = 0$ to second order, and put in $x = 0.1$:
  $ upright(e)^(0.1) approx 1 + 0.1 + 0.01 / 2 = 1.105. $
  To find an upper bound on the error, we need to know how large $|f'''(s)| = upright(e)^s$ is for $0 <= s <= 0.1$. We have $upright(e)^s <= upright(e)^(0.1)$. Since $1.2^(10) = 6.19 dots$ is greater than $upright(e)$, we also have $upright(e)^(0.1) < 1.2$. So we set $M = 1.2$, and get
  $ |R_2| <= 1.2 / 3! times 0.1^3 = 0.0002. $
  The true value is $1.105171 dots$, so the error is 0.00017. The upper bound 0.0002 is only a little larger than the true error, so it is a good estimate.
]

#part[How we use it in physics]

#example(title: [Near a valley of the potential energy])[
  Suppose that a potential energy $U(x)$ is smallest at $x = a$ (the bottom of a valley). Then $U'(a) = 0$. Expanding to second order gives
  $ U(x) approx U(a) + 1 / 2 U''(a)(x - a)^2. $
  The force is $F = -upright(d) U \/ upright(d) x approx - U''(a)(x - a)$. If $U''(a) > 0$, this has the same form as the force of a spring with spring constant $k = U''(a)$. (If $U''(a) = 0$, as for $U = x^4$ at $x = 0$, the second-order term is also 0, and the force does not have the form of a spring force.) The spring approximation requires positive curvature.

  For example, take $U(x) = x^4 - 2 x^2$ from the End-of-Volume Problems of Volume 1 ($U$ in J, $x$ in m). Here
  $ U'(x) = 4 x^3 - 4 x, quad U''(x) = 12 x^2 - 4, $
  so $U'(1) = 0$ and $U''(1) = 8$. Near $x = 1$, the force on the object is the same as the force of a spring with spring constant 8 N/m.
]

#example(title: [Gravitational potential energy and $m g h$])[
  Let the Earth have mass $M_upright(E)$ and radius $R$. An object of mass $m$ at a distance $r$ from the center of the Earth has the potential energy $-G M_upright(E) m \/ r$, as in the Background box. We expand its value at a height $h$ above the ground ($r = R + h$) to second order in $h$. In the expansion of $(1 + x)^r$, set $r = -1$ and $x = h \/ R$:
  $ (1 + h / R)^(-1) approx 1 - h / R + (h / R)^2. $
  Using this, we get
  $ - (G M_upright(E) m) / (R + h) = - (G M_upright(E) m) / R (1 + h / R)^(-1) approx - (G M_upright(E) m) / R + (G M_upright(E) m) / R^2 h - (G M_upright(E) m) / R^3 h^2. $
  The acceleration due to gravity at the ground is $g = G M_upright(E) \/ R^2$, so the second term is $m g h$ and the third term is $- m g h^2 \/ R$. You may have met $m g h$ in high school physics as the gravitational potential energy near the ground. This $m g h$ is the first-order term of our Taylor expansion. The constant term $-G M_upright(E) m \/ R$ disappears if we take the ground as the reference position. (As we saw in Section 10 of Volume 1, changing the reference position does not change the force or the motion.) The second-order term $-m g h^2 \/ R$ is a negative correction, and its magnitude is $h \/ R$ times that of the first-order term.
]

#misread[
  “If we go to a high enough order, a Taylor expansion becomes accurate for any $x$.” Whether the error $R_n$ becomes small depends on the function and on $x$. For example, take the expansion of $ln (1 + x)$ about $x = 0$, and put in $x = 2$. The terms of $x - x^2 \/ 2 + x^3 \/ 3 - dots.c$ become larger and larger, and the sum does not approach $ln 3$ even if we go to higher order. For each function, we need to find the range of $x$ in which we can use its Taylor expansion.
]

#stuck[
  #qa(
    [In Step 2, why did we choose $F = -(x - s)$ and $F = -(x - s)^2 \/ 2$?],
    [In both cases, $F' $ has the form that we need (1 or $x - s$), and $F$ is the antiderivative that is 0 at $s = x$. When we differentiate with respect to $s$, $-(x - s)$ gives 1, and $-(x - s)^2 \/ 2$ gives $x - s$ (here we treat $x$ as a constant). Since $F$ is 0 at $s = x$, the $s = x$ part of the boundary term disappears, and only the $s = a$ part remains. That part has exactly the form $f^((k))(a)(x - a)^k \/ k!$. We used the same idea in Section 6 of Volume 1, when we derived the formula that gives the position from the acceleration in one integration.],
  )
]

#summary[A Taylor expansion is a polynomial that matches the value and the first $n$ derivatives, with coefficients $f^((k))(a) \/ k!$. Its error is at most $M abs(x - a)^(n + 1) \/ (n + 1)!$. Positive curvature at a minimum gives a linear restoring force to first order.]

#part[Problems]

#exercise([4.1])[
  Expand the following functions about $x = 0$, up to the order given.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) $upright(e)^(-x)$ (to third order) #h(2em) (2) $sqrt(1 + x)$ (to second order)],
    [(3) $tan x$ (to third order) #h(2em) (4) $1 \/ (1 - x)$ (to third order)],
  )
]

#exercise([4.2])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Integrate $integral_a^x (x - s)^2 \/ 2 dot f'''(s) dif s$ by parts, and take out the third-order term $f'''(a) (x - a)^3 \/ 3!$. Also write what you chose for $F$, and what happens to the boundary term.],
    [(2) Find $cos 0.2$ with the Taylor expansion to second order. Then note that the third-order term of $cos x$ is 0. Use Taylor's theorem with $n = 3$ to find an upper bound on the error.],
  )
]

#exercise([4.3])[
  The potential energy $U(x) = -U_0 b^2 \/ \(b^2 + x^2\)$ has a valley of depth $U_0$ at the origin ($U_0$ and $b$ are positive constants).
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Expand $U(x)$ about $x = 0$ to second order.],
    [(2) Show that near the origin the force has the form $-k x$, and write $k$ in terms of $U_0$ and $b$.],
  )
]

#exercise([4.4])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Show that for $0 < x <= 1$ the error of the Taylor polynomial of degree $n$ of $upright(e)^x$ is smaller than $3 \/ (n + 1)!$ (you may use $upright(e) < 3$).],
    [(2) To find the value of $upright(e)$ with an error of at most $10^(-4)$, what should $n$ be? Find the value of the Taylor polynomial for that $n$.],
  )
]

#deepdive[
  When we let the degree of a Taylor polynomial grow without bound, we get what is called a Taylor series. The Taylor series of $upright(e)^x$, $sin x$, and $cos x$ equal the original functions for every $x$. But the Taylor series of $ln (1 + x)$ equals the original function only for $-1 < x <= 1$. Where does this difference come from? We look at this question in Section 5, “Series and Convergence.” We return to it in Section 5 of Volume 25, “Power Series and Elementary Functions,” where we extend the idea to complex numbers. Also, in Section 11 of Volume 3, “Small Oscillations about an Equilibrium Point,” we show that small oscillations about a minimum with positive curvature are approximately harmonic.
]

#part[Topics and references]

#clear-check(
  ([Derive the coefficients $f^((k))(a) \/ k!$ of a Taylor expansion from the condition that the derivatives match], [Step 1, the definition of the Taylor expansion, Problem 4.1(3)]),
  ([Derive the formula for the remainder by repeated integration by parts, and find an upper bound on the error], [Step 2, Taylor's theorem, the example “Checking with numbers,” Problems 4.2 and 4.4]),
  ([Expand common functions to second order or higher], [The common expansions, Figure 4.1, the example “Gravitational potential energy and $m g h$,” Problem 4.1]),
  ([Explain why the force near a valley of the potential energy has the form of a spring force], [The example “Near a valley of the potential energy,” Problem 4.3]),
)

#nextsec([Section 5: Series and Convergence])[
  A Taylor series is the infinite series of Taylor terms. The geometric series illustrates how convergence depends on the argument. Equality with the original function requires the remainder to tend to zero.
]
