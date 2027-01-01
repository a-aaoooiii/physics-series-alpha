#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 1.1: the graph of √x and its tangent line at x = 4
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.75, 1.35)
  xy-axes(x1: 9.4, y1: 3.4, sx: sx, sy: sy, xt: (2, 4, 6, 8), yt: (1, 2, 3), xl: [$x$], yl: [$y$])
  curve(y => (y * y * sx, y * sy), 0, calc.sqrt(9.2), n: 120, stroke: (paint: c.blue, thickness: 1.3pt))
  line((0.4 * sx, (2 + (0.4 - 4) / 4) * sy), (9.2 * sx, (2 + (9.2 - 4) / 4) * sy), stroke: (paint: c.red, thickness: 1.0pt))
  circle((4 * sx, 2 * sy), radius: 0.07, fill: c.ink, stroke: none)
  content((4 * sx + 0.1, 2 * sy - 0.12), anchor: "north-west", lab(size: 8pt)[$(4, 2)$])
  content((9.2 * sx + 0.05, (2 + 5.2 / 4) * sy), anchor: "west", lab(size: 8pt, fill: c.red)[tangent line $y = 2 + (x - 4) \/ 4$])
  content((9.2 * sx + 0.05, calc.sqrt(9.2) * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$y = sqrt(x)$])
  line((8 * sx, calc.sqrt(8) * sy), (8 * sx, 3 * sy), stroke: (paint: c.orange, thickness: 1.0pt))
  content((8 * sx + 0.1, calc.sqrt(8) * sy - 0.12), anchor: "north-west", lab(size: 8pt, fill: c.orange)[error ($x = 8$)])
})

#opener(no: 1, title: [Linear Approximation], subtitle: [Replace a graph with its tangent line])

#goals(
  [Use the #strong[linear approximation], which replaces a function near a point with $f(a) + f'(a) h$, and explain its meaning with the tangent line],
  [Estimate an upper bound on the error of the linear approximation from the size of the second derivative],
  [Use $(1 + x)^r approx 1 + r x$ to calculate small changes in physical quantities and how measurement errors propagate],
)

#prereq[Volume 1, Section 2 (derivatives, the slope of the tangent line); Volume 1, Section 3 (the chain rule, the derivative of $t^r$); Volume 1, Section 4 (second derivatives); Volume 1, Section 5 (the fundamental theorem of calculus). We also use the equation of a tangent line from high school math, and universal gravitation and the period of a pendulum from high school physics. These are reviewed in the Background box below and in the text.]

#part[Context]

Near the ground, a falling object has an acceleration of about $9.8 space "m/s"^2$. On a high mountain, or at the height of an airplane, we are farther from the center of the Earth, so this acceleration is slightly smaller. By the law of universal gravitation from high school physics, the Earth pulls an object with a force that depends on the distance from the center of the Earth. The force is inversely proportional to the square of this distance. (Here we treat the mass of the Earth as if it were all gathered at the center.) Let $R$ be the radius of the Earth, and let $g_0$ be the value on the ground. Then the value at height $h$ is $g_0 R^2 \/ (R + h)^2$. But what we want to know is this: how much does the value change at a height of 10 km, and at what rate does it change with height?

In physics, we often need to know only how a quantity changes very close to one point. The tool for this is the #strong[linear approximation], which replaces the graph of a function with its tangent line at that point. A complicated expression becomes a short one that uses only addition and multiplication, so we can quickly see how the quantity changes. This whole volume starts from here.

#recall(src: [Volume 1, Sections 2–5; high school math])[
  - Derivative: $f'(a) = lim_(h -> 0) (f(a + h) - f(a)) \/ h$ is the slope of the tangent line to the graph of $y = f(x)$ at the point $(a, f(a))$. The equation of the tangent line is $y = f(a) + f'(a)(x - a)$ (high school math).
  - Second derivative: differentiate $f'$ once more, and write the result as $f''$. In an interval where $f'' > 0$, the graph is concave up (it bends upward). In an interval where $f'' < 0$, it is concave down (it bends downward).
  - Derivative of a power: for a rational number $r$, $(x^r)' = r x^(r-1)$ ($x > 0$). The chain rule also gives $((1 + x)^r)' = r (1 + x)^(r-1)$ in the same way.
  - Fundamental theorem of calculus: $integral_a^b F'(s) dif s = F(b) - F(a)$.
]

#part[Replacing a graph with its tangent line]

#step(1, [Read the definition of the derivative in another way])[
  The definition of the derivative says that when $h$ is close to 0, $(f(a + h) - f(a)) \/ h$ is close to $f'(a)$. Multiply both sides by $h$. Then $f(a + h) - f(a)$ is close to $f'(a) h$, that is,
  $ f(a + h) approx f(a) + f'(a) h. $
  The right-hand side is what we get when we put $x = a + h$ into the equation of the tangent line at the point $a$. On the graph, we have replaced the curve near the point $a$ with its tangent line (Figure 1.1).
]

#definition(title: [Definition: Linear approximation])[
  When $h$ is small, the approximation
  $ f(a + h) approx f(a) + f'(a) h $
  is called the #strong[linear approximation] of $f$ about the point $a$. (The right-hand side is a polynomial of degree 1 in $h$, so this is an approximation to first order in $h$.) As $h$ approaches 0, the error $f(a + h) - f(a) - f'(a) h$ approaches 0 faster than $h$ does. (Even after we divide the error by $h$, it still approaches 0.)
]

The statement that the error “approaches 0 faster than $h$ does” is the definition of the derivative itself. Divide the error by $h$, and you get $(f(a + h) - f(a)) \/ h - f'(a)$, which approaches 0 as $h -> 0$. In other words, when we halve $h$, the term $f'(a) h$ is halved, but the error shrinks even faster than that.

#zu([1.1], fig11, [The curve $y = sqrt(x)$ and its tangent line at the point $(4, 2)$. Near $x = 4$, the curve and the tangent line almost overlap. The error grows as we move away from $x = 4$. The vertical line between the curve and the tangent line shows the error at $x = 8$.])

#readeq[
  - #strong[Meaning]: When we move away from $a$ by a small shift $h$, we estimate the change in $f$ as “slope $times$ shift.”
  - #strong[Sign]: If $f'(a) > 0$, we estimate that $f$ increases when $h > 0$ and decreases when $h < 0$.
  - #strong[Units]: The unit of $f'(a)$ is the unit of $f$ $div$ the unit of $x$, so $f'(a) h$ has the same unit as $f$.
  - #strong[Check]: If $f(x) = p x + q$ (a polynomial of degree 1), then $f(a + h) = f(a) + p h$, and the approximation becomes an equality. The reason is that the graph of such a function is already a straight line.
]

#example(title: [Approximating a square root])[
  We find $sqrt(4.1)$. Take $f(x) = sqrt(x)$, $a = 4$, and $h = 0.1$. Then $f(4) = 2$, and $f'(x) = 1 \/ (2 sqrt(x))$ gives $f'(4) = 1 \/ 4$, so
  $ sqrt(4.1) approx 2 + 1 / 4 times 0.1 = 2.025. $
  The true value is $2.024845 dots$, so the size of the error is about 0.00015.
]

#part[Approximating powers of $(1 + x)$]

#step(2, [The form that we use most often])[
  In physics, we often use the linear approximation of $f(x) = (1 + x)^r$ about $x = 0$. We have $f(0) = 1$, and $f'(x) = r (1 + x)^(r-1)$ gives $f'(0) = r$. So, when $|x|$ is small,
  $ (1 + x)^r approx 1 + r x, $
  where $r$ is a rational number. The table shows some examples.
]

#table(columns: 4, align: center, inset: (x: 8pt, y: 5pt), stroke: 0.5pt + c.sub,
  [expression], [approximation], [true value at $x = 0.1$ \ (approximation)], [true value at $x = 0.01$ \ (approximation)],
  [$sqrt(1 + x)$], [$1 + x \/ 2$], [$1.04881$ (1.05)], [$1.004988$ (1.005)],
  [$1 \/ (1 + x)$], [$1 - x$], [$0.90909$ (0.9)], [$0.990099$ (0.99)],
  [$1 \/ (1 + x)^2$], [$1 - 2 x$], [$0.82645$ (0.8)], [$0.980296$ (0.98)],
)

The table shows that when $x$ becomes $1 \/ 10$ as large, the error becomes about $1 \/ 100$ as large. For $1 \/ (1 + x)$, for example, it goes from 0.009 to 0.0001. This happens because the size of the error is roughly that of $x^2$. We check the reason in Step 3 below.

#example(title: [The acceleration due to gravity high above the ground])[
  The gravitational force is inversely proportional to the square of the distance. So, with the value on the ground $g_0$ and the radius of the Earth $R$, we can write the acceleration due to gravity at height $h$ as
  $ g(h) = g_0 R^2 / (R + h)^2 = g_0 (1 + h / R)^(-2). $
  When $h$ is much smaller than $R$, we set $x = h \/ R$ and $r = -2$ and get
  $ g(h) approx g_0 (1 - (2 h) / R). $
  Take $R = 6.4 times 10^6$~m for the radius of the Earth and $h = 10$~km ($1.0 times 10^4$~m) for the height of an airplane. Then $2 h \/ R approx 0.0031$, so the acceleration due to gravity is only about 0.3% smaller than on the ground. The approximate formula also tells us how it changes with height: it decreases in proportion to the height, at the rate $2 g_0 \/ R$.
]

#part[Estimating the error of the approximation]

#step(3, [Write the error as an integral])[
  How accurate is the linear approximation? Let $E(h) = f(a + h) - f(a) - f'(a) h$ be the error. (We assume that $h > 0$. For $h < 0$, we can reason in the same way.) By the fundamental theorem, $f(a + h) - f(a) = integral_a^(a + h) f'(s) dif s$. Also, $f'(a) h = integral_a^(a + h) f'(a) dif s$. So
  $ E(h) = integral_a^(a + h) (f'(s) - f'(a)) dif s. $
  Using the fundamental theorem once more, we have $f'(s) - f'(a) = integral_a^s f''(u) dif u$.

  Suppose that $|f''(u)| <= M$ on the interval $a <= u <= a + h$, that is, $-M <= f''(u) <= M$. A definite integral is the limit of a sum of the areas of thin rectangles. Suppose that the height of every rectangle is between $-M$ and $M$. Then the sum is between two areas: that of a rectangle of height $-M$ and that of a rectangle of height $M$. The limit is also between these two areas. Now $f'(s) - f'(a)$ is an integral over an interval of width $s - a$, so it satisfies
  $ -M (s - a) <= f'(s) - f'(a) <= M (s - a). $
  Integrate this with respect to $s$ from $a$ to $a + h$. For the same reason,
  $ -integral_a^(a + h) M (s - a) dif s <= E(h) <= integral_a^(a + h) M (s - a) dif s, quad integral_a^(a + h) M (s - a) dif s = M / 2 h^2, $
  so we get $|E(h)| <= (M \/ 2) h^2$.
]

#theorem(title: [Error of the linear approximation])[
  Suppose that $f''$ is a function that varies smoothly, and that $|f''(x)| <= M$ on the interval $a <= x <= a + h$ (or $a + h <= x <= a$ if $h < 0$). Then
  $ |f(a + h) - f(a) - f'(a) h| <= M / 2 h^2. $
]

The theorem gives an upper bound on the error, and this bound is proportional to $h^2$. When $h$ becomes $1 \/ 10$ as large, the upper bound becomes $1 \/ 100$ as large. The bound is also larger for a function whose second derivative has a large size $|f''|$, that is, a function whose graph bends strongly. For such a function, the error also tends to be larger. A tangent line does not bend, so the more strongly the curve bends, the sooner it moves away from the tangent line.

#readeq[
  - #strong[Meaning]: The error of the linear approximation is never larger than a size set by two things. One is $M$, which tells us how strongly the graph bends. The other is the square of the shift $h$.
  - #strong[Sign]: This is an upper bound, so we write it with an absolute value. If $f'' > 0$ on the interval (concave up), the curve is above the tangent line, and the error is positive.
  - #strong[Units]: The unit of $f''$ is the unit of $f$ $div$ (the unit of $x$)², so $M h^2$ has the same unit as $f$.
  - #strong[Check]: If $f(x) = x^2$, then $f'' = 2$, so $M = 2$. The error is $(a + h)^2 - a^2 - 2 a h = h^2$, which is exactly equal to the upper bound $(M \/ 2) h^2 = h^2$.
]

#example(title: [The error in approximating a square root])[
  In the example of $sqrt(4.1)$, we have $f''(x) = -1 \/ (4 x^(3 \/ 2))$. The larger $x$ is, the smaller $|f''|$ is. So, on the interval $4 <= x <= 4.1$, the largest value of $|f''|$ is at $x = 4$, and $M = 1 \/ (4 times 8) = 1 \/ 32$. Therefore
  $ |"error"| <= 1 / 64 times 0.1^2 approx 0.000156. $
  The size of the actual error is 0.000154. This is indeed smaller than the upper bound, and it is also quite close to the upper bound.
]

#misread[
  “At a point where $f'(a) = 0$, $f$ does not change when we move a little away from $a$.” The linear approximation estimates the change as 0, but if $f''(a) != 0$, there is in fact a change whose size is roughly that of $h^2$. For example, $f(x) = x^2$ has $f'(0) = 0$ at $x = 0$, but $f(h) = h^2$. To estimate the change near such a point, we need an approximation that includes the $h^2$ term.
]

#part[Small changes and how errors propagate]

#step(4, [Look at relative changes])[
  When $x$ changes by $Delta x$, let $Delta y$ be the change in $y = f(x)$. By the linear approximation, $Delta y approx f'(x) Delta x$. In physics, we often describe the size of a change as a fraction of the original value. This is called the relative change. If $y = C x^r$ ($C$ and $r$ are constants), then $f'(x) = C r x^(r-1)$, so
  $ (Delta y) / y approx (C r x^(r-1) Delta x) / (C x^r) = r (Delta x) / x. $
  When $x$ changes by 1%, $y$ changes by about $r$%.
]

#example(title: [How measurement errors propagate])[
  We find the volume of a sphere, $V = (4 \/ 3) pi a^3$, from a measurement of its radius $a$. This is Step 4 with $x = a$ and the power 3. So, if the radius has an error of 1%, the volume has an error of about $3 times 1 = 3$%.

  Next, take the period of a pendulum from high school physics, $T = 2 pi sqrt(ell \/ g)$. Here $T$ is proportional to $ell^(1 \/ 2)$. So, even if we measure the length of the string $ell$ wrongly and get a value 2% too long, the calculated period changes by only about $(1 \/ 2) times 2 = 1$%. In the other direction, suppose that we measure the period and find $g = 4 pi^2 ell \/ T^2$. Now $g$ is proportional to $T^(-2)$, so an error of 1% in the period becomes an error of 2% in $g$. We need to measure the period carefully, by timing many swings.
]

#stuck[
  #qa(
    [We say “when $h$ is small.” How small must $h$ be before we can use the linear approximation?],
    [There is no fixed number. The answer depends on how accurate the result needs to be. By the theorem that we showed in Step 3, the error is at most $(M \/ 2) h^2$. For example, suppose that you want the error to be at most 1% of the change itself, $f'(a) h$. Then you need $(M \/ 2) h^2 <= 0.01 |f'(a) h|$, that is, $|h| <= 0.02 |f'(a)| \/ M$. For $(1 + x)^r$, we have $|f''| approx |r (r - 1)|$ near $x = 0$, so the error is about $(|r (r - 1)| \/ 2) x^2$. If $r$ is between $-2$ and $2$, then $|r (r - 1)| \/ 2$ is at most 3. So, when $|x|$ is 0.01, the approximate value and the true value differ by at most about 0.0003. To decide, compare the size of the error with the accuracy that you need.],
  )
]

#summary[Replace the curve with its tangent line: $f(a + h) approx f(a) + f'(a) h$, with an error of at most $(M \/ 2) h^2$. In particular, $(1 + x)^r approx 1 + r x$. If $y prop x^r$, the relative change is $Delta y \/ y approx r Delta x \/ x$.]

#part[Problems]

#exercise([1.1])[
  Use the linear approximation to find the approximate values of the following.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) $root(3, 8.24)$ (use $f(x) = x^(1 \/ 3)$ and $a = 8$). Then find an upper bound on the error with the theorem in Step 3.],
    [(2) $1 \/ 0.98$],
    [(3) Think of the graph of $y = x^(1 \/ 3)$. There, the approximate value 2.02 in (1) is the height of a certain straight line. Which line is it, and at which $x$ do we read its height? Write the equation of the line in your answer.],
  )
]

#exercise([1.2])[
  Use $(1 + x)^r approx 1 + r x$ to find the approximate values of the following.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) $sqrt(1.02)$],
    [(2) $1 \/ 1.03^3$],
    [(3) $1 \/ sqrt(1 - 0.06)$],
  )
]

#exercise([1.3])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) You drop a stone from rest from the top of a tower. The measured time until it reaches the ground is $t = 3.0$~s. Find the height of the tower from $h = (1 \/ 2) g t^2$ ($g = 9.8 space "m/s"^2$, ignore air resistance). Suppose that the measured time has an error of 0.1 s. About how large is the error in the height, in meters and as a percentage of the height?],
    [(2) When the speed of an object increases by 1%, by about what percentage does its kinetic energy increase?],
  )
]

#exercise([1.4])[
  Let $f(x) = 1 \/ (1 + x)$.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Use the theorem in Step 3 to show that, for $0 <= x <= 0.1$, the error of the linear approximation $1 - x$ is at most $x^2$.],
    [(2) Calculate the error $1 \/ (1 + x) - (1 - x)$ by writing it over a common denominator, and check the result of (1) directly.],
  )
]

#deepdive[
  In Step 3 we wrote the error as an integral, and this gave us an upper bound on the error. By repeating the same idea, we can include the $h^2$ term in the approximation and make the error as small as roughly $h^3$. This is the Taylor expansion of Section 4. We study the linear approximation of a function of two or more variables in Section 7 of Volume 4, “Total Differentials and the Chain Rule.” That approximation also gives us a way to combine the errors of several measurements. An example is the error in $g$ when both the length and the period have errors. We study this in Section 9 of Volume 34, “Propagation of Errors.”
]

#part[Topics and references]

#clear-check(
  ([Explain the linear approximation from the definition of the derivative and from the tangent line, and use it to estimate values], [Step 1, the definition of linear approximation, Figure 1.1, Problem 1.1]),
  ([Approximate formulas in physics with $(1 + x)^r approx 1 + r x$], [Step 2, the example “The acceleration due to gravity high above the ground,” Problem 1.2]),
  ([Estimate an upper bound on the error from the size of the second derivative], [Step 3, the theorem “Error of the linear approximation,” Problems 1.1(1) and 1.4]),
  ([Calculate how errors propagate with the relative change $Delta y \/ y approx r Delta x \/ x$], [Step 4, the example “How measurement errors propagate,” Problem 1.3]),
)

#nextsec([Section 2: Exponential and Logarithmic Functions])[
  In Volume 1 we found the formula $t^(n + 1) \/ (n + 1)$ for an antiderivative of $t^n$. We also saw that it fails in one case only: $n = -1$, that is, $1 \/ t$. In the next section we define the antiderivative of $1 \/ t$ as a new function, the natural logarithm, and we build the exponential function as its inverse. The exponential function describes quantities whose rate of change is proportional to the quantity itself.
]
