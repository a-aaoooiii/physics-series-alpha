#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 2.1: the area under the graph of 1/t is ln x
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.3, 1.1)
  let f(t) = 1 / t
  let x1 = 3.0
  line((1 * sx, 0), ..range(41).map(i => { let t = 1 + (x1 - 1) * i / 40; (t * sx, f(t) * sy) }), (x1 * sx, 0), close: true, fill: c.blue-l, stroke: none)
  let x0 = 0.5
  line((x0 * sx, 0), ..range(21).map(i => { let t = x0 + (1 - x0) * i / 20; (t * sx, f(t) * sy) }), (1 * sx, 0), close: true, fill: c.orange-l, stroke: none)
  xy-axes(x1: 4.3, y1: 2.6, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (1, 2), xl: [$t$], yl: [$1 \/ t$])
  fplot(f, 0.4, 4.2, sx: sx, sy: sy, n: 120, stroke: (paint: c.ink, thickness: 1.2pt))
  content((1.9 * sx, 0.28 * sy), lab(size: 8pt, fill: c.blue)[area $ln 3$])
  content((1.55 * sx, 1.75 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[for $x = 0.5$: $ln 0.5 = -$(this area)])
  line((1.5 * sx, 1.75 * sy), (0.7 * sx, 0.9 * sy), stroke: (paint: c.orange, thickness: 0.5pt))
  for tq in (0.5, 1, 3) { line((tq * sx, 0), (tq * sx, f(tq) * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed")) }
})

// Figure 2.2: e^x and ln x are symmetric about the line y = x
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sc = 0.85
  xy-axes(x0: -2.4, x1: 4.2, y0: -2.4, y1: 4.2, sx: sc, sy: sc, xt: (-2, 1, 2, 3, 4), yt: (-2, 1, 2, 3, 4), xl: [$x$], yl: [$y$])
  line((-2.3 * sc, -2.3 * sc), (4.1 * sc, 4.1 * sc), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  fplot(x => calc.exp(x), -2.3, 1.4, sx: sc, sy: sc, stroke: (paint: c.red, thickness: 1.3pt))
  fplot(x => calc.ln(x), 0.1, 4.1, sx: sc, sy: sc, n: 120, stroke: (paint: c.blue, thickness: 1.3pt))
  content((1.42 * sc, calc.exp(1.42) * sc), anchor: "west", lab(fill: c.red)[$y = upright(e)^x$])
  content((4.1 * sc, calc.ln(4.1) * sc + 0.1), anchor: "south-west", lab(fill: c.blue)[$y = ln x$])
  content((3.6 * sc, 3.6 * sc + 0.1), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$y = x$])
  circle((0, 1 * sc), radius: 0.06, fill: c.red, stroke: none)
  circle((1 * sc, 0), radius: 0.06, fill: c.blue, stroke: none)
})

#opener(no: 2, title: [Exponential and Logarithmic Functions], subtitle: [A function that is its own derivative])

#goals(
  [Define the #strong[natural logarithm] by $ln x = integral_1^x dif t \/ t$, and derive $ln (a b) = ln a + ln b$ and $(ln x)' = 1 \/ x$],
  [Define the #strong[exponential function] as the inverse function of the natural logarithm, derive $(upright(e)^x)' = upright(e)^x$ and the law of exponents, and explain #strong[Euler's number] $upright(e)$],
  [Show that a quantity whose rate of change is proportional to the quantity itself must have the form $C upright(e)^(k t)$, and use this to calculate half-lives and similar values],
)

#prereq[Volume 1, Section 2 (the definition of the derivative); Volume 1, Section 3 (the product rule, the chain rule); Volume 1, Section 5 (definite integrals, part 2 of the fundamental theorem of calculus, and the fact that a function whose derivative is 0 is a constant); Volume 1, Section 6 (integration by substitution). We also use exponents, logarithms, and inverse functions from high school math, and the decay of nuclei and the half-life from high school physics. These are reviewed in the Background box below.]

#part[Context]

In Volume 1, there was one antiderivative that we could not build from polynomials or fractional powers: the antiderivative of $1 \/ t$. But in physics we often need to integrate $1 \/ t$. There are also many phenomena in which the rate of change is proportional to the quantity itself. One example is the number of radioactive nuclei, which decreases as the nuclei decay. Another is the temperature difference between hot tea and the room, which shrinks with time. The pressure of the air, which becomes lower as we go higher, is also an example.

These two topics are in fact connected by a single pair of functions. In this section we build the #strong[natural logarithm] from the integral of $1 \/ t$, and then we build the #strong[exponential function] as its inverse function. This reverses the order of a construction starting with the exponential function. The reason is that we can then derive every property with the derivatives and integrals of Volume 1. The only other thing we need is a small part of the laws of exponents from high school.

#recall(src: [Volume 1, Sections 3, 5, and 6; high school math and physics])[
  - Fundamental theorem of calculus (part 2): $(dif \/ upright(d) x) integral_a^x f(t) dif t = f(x)$.
  - The product rule is $(f g)' = f' g + f g'$. The chain rule is $(f(g(x)))' = f'(g(x)) dot g'(x)$.
  - If the derivative of a function is 0 everywhere on an interval, the function is constant on that interval (Volume 1, Section 5, Step 4).
  - Integration by substitution: if we set $t = g(s)$, then $dif t = g'(s) dif s$, and we also change the interval of integration to values of $s$.
  - Laws of exponents (high school): when $a > 0$, we have $a^m a^n = a^(m + n)$ and $(a^m)^n = a^(m n)$. The corresponding property of logarithms is $log_a (M N) = log_a M + log_a N$.
  - Inverse function (high school): suppose that solving $y = f(x)$ for $x$ gives $x = g(y)$. Exchange $x$ and $y$, and the function $y = g(x)$ is called the inverse function of $f$. Its graph is the original graph reflected in the line $y = x$.
  - Half-life (high school physics): the time it takes for the number of radioactive nuclei to become half of the initial number.
]

#part[The natural logarithm]

#definition(title: [Definition: Natural logarithm])[
  For $x > 0$, the function
  $ ln x = integral_1^x 1 / t dif t $
  is called the #strong[natural logarithm]. If $x > 1$, it is the area under the graph of $1 \/ t$ from $t = 1$ to $x$ (Figure 2.1).
]

#zu([2.1], fig21, [The area under the graph of $1 \/ t$ from $t = 1$ to $t = x$ is $ln x$. For $x = 3$, it is the region on the right, from $t = 1$ to 3. For $x < 1$, the integral runs in the opposite direction. So $ln x$ is the area of the region on the left, from $t = x$ to 1, with a negative sign (the figure shows $x = 0.5$).])

From the definition, we can see the following.

- At $x = 1$, we have $ln 1 = integral_1^1 (1 \/ t) dif t = 0$.
- By the fundamental theorem (part 2), $(ln x)' = 1 \/ x$. This derivative is always positive, so $ln x$ is a function that keeps increasing.
- For $0 < x < 1$, we have $ln x = - integral_x^1 (1 \/ t) dif t < 0$.

#step(1, [A product becomes a sum])[
  Let $a, b > 0$, and consider $ln (a b)$. We split the interval of integration at $a$:
  $ ln (a b) = integral_1^a 1 / t dif t + integral_a^(a b) 1 / t dif t. $
  In the second integral, substitute $t = a s$. Then $dif t = a dif s$. When $t = a$, we have $s = 1$. When $t = a b$, we have $s = b$. So
  $ integral_a^(a b) 1 / t dif t = integral_1^b 1 / (a s) a dif s = integral_1^b 1 / s dif s = ln b. $
  Therefore $ln (a b) = ln a + ln b$.
]

#theorem(title: [Properties of the natural logarithm])[
  For $a, b > 0$ and a rational number $r$,
  $ ln (a b) = ln a + ln b, quad ln (1 / b) = - ln b, quad ln (a^r) = r ln a. $
]

The second property follows from $ln b + ln (1 \/ b) = ln 1 = 0$. For the third property, first let $n$ be a positive integer. Using the product property repeatedly, we get $ln (a^n) = n ln a$. For a negative integer, we combine this with the second property. For $r = p \/ q$, we have $q ln (a^(p \/ q)) = ln ((a^(p \/ q))^q) = ln (a^p) = p ln a$, and so $ln (a^(p \/ q)) = (p \/ q) ln a$.

The value of $ln 2$ is a positive number (the area from $t = 1$ to 2 in Figure 2.1, about 0.693). So $ln (2^n) = n ln 2$ becomes as large as we like when we make $n$ large, and $ln (2^(-n)) = -n ln 2$ becomes as large as we like in the negative direction. The function $ln x$ is differentiable, so its graph is connected, with no breaks. It also keeps increasing. So, as $x$ increases from 0, $ln x$ takes every real value exactly once.

#part[Euler's number and the exponential function]

#definition(title: [Definition: Euler's number and the exponential function])[
  The number $x$ for which $ln x = 1$ is called #strong[Euler's number] and is written $upright(e)$ ($upright(e) = 2.71828 dots$). Also, for each real number $y$, there is exactly one $x$ for which $ln x = y$. The function that gives this $x$ is written $exp y$ and is called the #strong[exponential function]. The exponential function is the inverse function of the natural logarithm.
]

If $r$ is a rational number, then $ln (upright(e)^r) = r ln upright(e) = r$, so $exp r = upright(e)^r$. In other words, for rational numbers, the exponential function defined here agrees with “$upright(e)$ to the power $r$” from high school. So, for every real number $y$, we also write $exp y$ as $upright(e)^y$. Its graph is the graph of $y = ln x$ reflected in the line $y = x$ (Figure 2.2).

#step(2, [The law of exponents and the derivative])[
  #strong[Law of exponents]: By the product property, the natural logarithm of $upright(e)^a upright(e)^b$ is $ln (upright(e)^a) + ln (upright(e)^b) = a + b$. There is only one number whose natural logarithm is $a + b$, and that number is $upright(e)^(a + b)$. So $upright(e)^a upright(e)^b = upright(e)^(a + b)$.

  #strong[Derivative]: Set $y = upright(e)^x$. Then $ln y = x$. Differentiate both sides with respect to $x$. By the chain rule, the left-hand side gives $(1 \/ y)(dif y \/ upright(d) x)$, and the right-hand side gives 1. So
  $ (dif y) / (dif x) = y quad "that is," quad (dif) / (dif x) upright(e)^x = upright(e)^x. $
  (Here we used the fact that $upright(e)^x$ is differentiable. The graph of $ln$ is smooth everywhere, and the slope of its tangent line, $1 \/ x$, is never 0. So, when we reflect this graph in the line $y = x$, the new graph also has a tangent line at every point, and this line is never vertical.)
]

#zu([2.2], fig22, [The graphs of $y = upright(e)^x$ and $y = ln x$ are symmetric about the line $y = x$ (dashed). The dots show the point $(0, 1)$, where $upright(e)^0 = 1$, and the point $(1, 0)$, where $ln 1 = 0$.])

#theorem(title: [Properties of the exponential function])[
  $ upright(e)^a upright(e)^b = upright(e)^(a + b), quad (dif) / (dif x) upright(e)^x = upright(e)^x, quad (dif) / (dif x) ln x = 1 / x. $
  For a number $a > 0$, we define $a$ to the power $x$ by $a^x = upright(e)^(x ln a)$. Then $(a^x)' = a^x ln a$.
]

If $x$ is a rational number, the properties of the natural logarithm give $ln (a^x) = x ln a$, so $upright(e)^(x ln a)$ agrees with the $a^x$ defined for rational exponents.

The last formula in the theorem follows from the chain rule. In the same way, for $x > 0$ and any real number $r$, we define $x^r = upright(e)^(r ln x)$. Then
$ (x^r)' = upright(e)^(r ln x) dot r / x = r x^(r - 1). $
So the formula that we derived in Volume 1 for a rational number $r$ also holds for an irrational number such as $r = sqrt(2)$. Also, for $x < 0$ we have $(ln (-x))' = (1 \/ (-x)) dot (-1) = 1 \/ x$. We can write the two cases together as $integral (1 \/ x) dif x = ln |x| + C$ ($x != 0$).

#misread[
  “Differentiating $upright(e)^x$ gives $x upright(e)^(x - 1)$.” The formula $n x^(n - 1)$ for the derivative of $x^n$ is for the case when the base is a variable and the exponent is a constant. In $upright(e)^x$, the base is a constant and the exponent is a variable, so it is a different kind of function. The correct result is $(upright(e)^x)' = upright(e)^x$.
]

#example(title: [Finding the numerical value of $upright(e)$])[
  The natural logarithm of $(1 + 1 \/ n)^n$ is $n ln (1 + 1 \/ n)$. If we set $h = 1 \/ n$, then
  $ n ln (1 + 1 / n) = (ln (1 + h) - ln 1) / h. $
  As $n -> infinity$ (so that $h -> 0$), this approaches the derivative of $ln$ at $x = 1$, which is $1 \/ 1 = 1$. The natural logarithm approaches 1, so $(1 + 1 \/ n)^n$ approaches $upright(e)$. In fact, for $n = 1, 10, 100, 1000$ the values are 2, 2.5937, 2.7048, and 2.7169. As $n$ grows, they get closer to $upright(e) = 2.71828 dots$ step by step.
]

#part[When the rate of change is proportional to the quantity]

#step(3, [Show that only $C upright(e)^(k t)$ is possible])[
  Suppose that a quantity $y(t)$ satisfies
  $ (dif y) / (dif t) = k y quad (k "is a constant") $
  at every time. Differentiate $y(t) upright(e)^(-k t)$ with the product rule and the chain rule:
  $ (dif) / (dif t) (y upright(e)^(-k t)) = (dif y) / (dif t) upright(e)^(-k t) - k y upright(e)^(-k t) = (k y - k y) upright(e)^(-k t) = 0. $
  A function whose derivative is 0 everywhere is a constant, so $y upright(e)^(-k t) = y(0) upright(e)^0 = y(0)$, that is,
  $ y(t) = y(0) upright(e)^(k t). $
  In the other direction, you can check by differentiating that a function of this form satisfies the original relation. The $C$ in $C upright(e)^(k t)$, in the title of this step, is the value at $t = 0$, which is $y(0)$.
]

Let $y(0) > 0$. If $k > 0$, then $y$ keeps increasing with time (exponential growth). If $k < 0$, then $y$ approaches 0 (exponential decay).

#readeq[
  - #strong[Meaning]: Whenever a time of $1 \/ abs(k)$ passes, $y$ is multiplied by $upright(e) approx 2.72$ (if $k > 0$) or by $1 \/ upright(e) approx 0.37$ (if $k < 0$). The quantity always grows or shrinks by the same factor in the same length of time.
  - #strong[Sign]: The sign of $y$ always stays the same as the sign of $y(0)$. If $y(0) < 0$ and $k > 0$, then $y$ grows in the negative direction.
  - #strong[Units]: The exponent $k t$ must be a number without a unit. So the unit of $k$ is “1/time,” and the unit of $y$ is the same as that of $y(0)$.
  - #strong[Check]: If $k = 0$, then $y = y(0)$, a quantity that does not change. When $t$ is small, the linear approximation from Section 1, $upright(e)^(k t) approx 1 + k t$, gives $y approx y(0) + k y(0) t$. Here the initial rate of change is $k y(0)$, which agrees with the original relation $dif y \/ upright(d) t = k y$.
]

#example(title: [The decay of radioactive nuclei and the half-life])[
  Each radioactive nucleus has a fixed chance of decaying in each unit of time. So the rate at which the remaining number $N$ decreases is proportional to $N$, and $dif N \/ upright(d) t = - lambda N$. Here $lambda > 0$ is a constant that depends on the kind of nucleus, and it is called the decay constant. From Step 3,
  $ N(t) = N_0 upright(e)^(- lambda t), $
  where $N_0$ is the number at $t = 0$. The time until the number becomes half, $T_(1 \/ 2)$, is the half-life. From $upright(e)^(- lambda T_(1 \/ 2)) = 1 \/ 2$ we get $- lambda T_(1 \/ 2) = ln (1 \/ 2) = - ln 2$, that is,
  $ T_(1 \/ 2) = (ln 2) / lambda approx 0.693 / lambda. $
  Using $a^x = upright(e)^(x ln a)$ and $ln (1 \/ 2) = - ln 2$, we have
  $ (1 / 2)^(t \/ T_(1 \/ 2)) = upright(e)^((t \/ T_(1 \/ 2)) ln (1 \/ 2)) = upright(e)^(-(ln 2 \/ T_(1 \/ 2)) t) = upright(e)^(- lambda t). $
  So we can also write $N(t) = N_0 (1 \/ 2)^(t \/ T_(1 \/ 2))$, which is the half-life formula from high school. For example, carbon-14 has a half-life of 5730 years. After 11,460 years, a fraction $(1 \/ 2)^2 = 1 \/ 4$ of it remains.
]

#stuck[
  #qa(
    [In high school, we first built exponential functions such as $2^x$, and then we built the logarithm as the inverse function. Why did we define the logarithm by an integral in this section?],
    [In the high school method, we build $2^x$ for rational $x$ and then “connect the points smoothly.” This also fixes $2^x$ for irrational $x$. But it takes a lot of work to show that connecting the points in this way really determines a function, and that the function is differentiable. If we define $ln$ by an integral, the derivative $(ln x)' = 1 \/ x$ comes directly from the fundamental theorem, and a single substitution gives the product property. We also checked that, for rational numbers, the result agrees with the $upright(e)^r$ of high school. So the two methods build the same function.],
  )
]

#summary[We define $ln x = integral_1^x dif t \/ t$, and then $ln (a b) = ln a + ln b$. Its inverse function is $upright(e)^x$, with $(upright(e)^x)' = upright(e)^x$. Only $y = y(0) upright(e)^(k t)$ satisfies $dif y \/ upright(d) t = k y$.]

#part[Problems]

#exercise([2.1])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) In the integral that defines the natural logarithm, substitute $t = 1 \/ s$ and show that $ln (1 \/ b) = - ln b$ ($b > 0$). Then use this result and the product property to show that $ln (a \/ b) = ln a - ln b$ ($a > 0$).],
    [(2) Differentiate the following functions: $ln (1 + x^2)$, $upright(e)^(-x^2 \/ 2)$, $x upright(e)^(-x)$, $2^x$.],
    [(3) Calculate the following integrals: $integral_1^upright(e) (1 \/ x) dif x$, $integral_0^1 x upright(e)^(x^2) dif x$, $integral_0^1 1 \/ (2 x + 1) dif x$.],
  )
]

#exercise([2.2])[
  A certain kind of radioactive nucleus has a half-life of 8.0 days.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the decay constant $lambda$ in units of 1/day (use $ln 2 = 0.693$).],
    [(2) Find the approximate fraction that remains after 30 days (use $2^(-0.75) approx 0.595$).],
    [(3) Find the number of days until 1% of the initial number remains (use $ln 100 = 4.605$).],
  )
]

#exercise([2.3])[
  If we assume that the temperature of the air is the same at every height, the air pressure $p$ decreases with the height $h$ according to $dif p \/ upright(d) h = - p \/ H$ ($H approx 8.0$~km).
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Let $p_0$ be the pressure on the ground ($h = 0$). As in Step 3, differentiate $p(h) upright(e)^(h \/ H)$, and find $p(h)$.],
    [(2) Find the ratio of the pressure at the top of Mount Fuji ($h = 3.776$~km) to the pressure on the ground (use $upright(e)^(-0.472) approx 0.624$).],
    [(3) Find the height at which the pressure is half of the pressure on the ground.],
  )
]

#exercise([2.4])[
  Let $x$ be a constant, and consider $(1 + x \/ n)^n$.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Show that the natural logarithm $n ln (1 + x \/ n)$ approaches $x$ as $n -> infinity$ (for $x != 0$, set $h = x \/ n$).],
    [(2) From (1), what does $(1 + x \/ n)^n$ approach? Explain the result with the following situation. You put money (the principal) in a bank at an interest rate of 100% per year. The bank divides the year into $n$ equal parts, and at the end of each part it adds the interest for that part to the principal. After one year, you have $(1 + 1 \/ n)^n$ times the original principal.],
  )
]

#deepdive[
  An equation that relates an unknown function and its derivatives, such as $dif y \/ upright(d) t = k y$ in Step 3, is called a differential equation. In Step 3 we used the idea that “differentiating $y upright(e)^(-k t)$ gives 0,” and this even showed that there is only one solution. We begin to study how to solve various differential equations in Section 1 of Volume 3, “What Is a Differential Equation?” There is also a way to write $upright(e)^x$ as an infinite sum of powers of $x$. We study it in Sections 4 and 5 of this volume.
]

#part[Topics and references]

#clear-check(
  ([Define the natural logarithm by an integral, and derive its product property and its derivative], [The definition of the natural logarithm, Step 1, Figure 2.1, Problem 2.1(1)]),
  ([Define the exponential function as an inverse function, and derive the law of exponents and $(upright(e)^x)' = upright(e)^x$], [Euler's number and the exponential function, Step 2, Figure 2.2, Problem 2.1(2)(3)]),
  ([Explain that $upright(e)$ is the limit of $(1 + 1 \/ n)^n$], [The example “Finding the numerical value of $upright(e)$,” Problem 2.4]),
  ([Show that a quantity whose rate of change is proportional to the quantity itself must have the form $C upright(e)^(k t)$, and calculate half-lives and similar values], [Step 3, the example “The decay of radioactive nuclei and the half-life,” Problems 2.2 and 2.3]),
)

#nextsec([Section 3: Derivatives of Trigonometric Functions])[
  The exponential function describes changes that keep growing or keep shrinking. Trigonometric functions describe changes that repeat. In the next section we derive the derivatives of $sin x$ and $cos x$ by comparing the areas of three figures in the unit circle.
]
