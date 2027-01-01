#import "/en/template/physics.typ": *

#chapter(kind: "back", title: [End-of-Volume Problems])
#test-note[Solutions appear at the end of the Solutions book.]

#exercise([1], kind: [End-of-Volume Problem])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Write the linear approximation of $f(x) = 1 \/ x$ about $x = 2$, and use it to find an approximate value of $1 \/ 2.1$. Then find an upper bound on the error, using the largest value of $|f''(x)|$ in the interval $2 <= x <= 2.1$.],
    [(2) Divide the error of the linear approximation, $f(a + h) - f(a) - f'(a) h$, by $h$. Explain why the result approaches 0 as $h -> 0$, using the definition of the derivative.],
    [(3) We measure the period $T$ of a pendulum and the length $ell$ of its string, and find the acceleration due to gravity from $g = 4 pi^2 ell \/ T^2$. The measured value of $ell$ was 1.005 times the true value, and the measured value of $T$ was 0.998 times the true value. By about what percentage does the resulting value of $g$ differ from the true value?],
  )
]

#exercise([2], kind: [End-of-Volume Problem])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Start from the definition of the natural logarithm, $ln x = integral_1^x dif t \/ t$. Derive $ln (a b) = ln a + ln b$ for $a, b > 0$.],
    [(2) The exponential function $y = upright(e)^x$ is the inverse function of the natural logarithm. Use this fact to derive the law of exponents $upright(e)^a upright(e)^b = upright(e)^(a + b)$ and the derivative $(upright(e)^x)' = upright(e)^x$.],
    [(3) Explain why $n ln (1 + 1 \/ n)$ approaches 1 as $n -> infinity$, using the derivative of $ln x$ at $x = 1$. Then derive $(1 + 1 \/ n)^n -> upright(e)$ from this result.],
    [(4) The number $N(t)$ of radioactive nuclei of a certain kind decreases according to $dif N \/ upright(d) t = -lambda N$ ($lambda > 0$ is a constant). Show that the only possible form of this function is $N(t) = N(0) upright(e)^(-lambda t)$. After 12 days, the number has become $1 \/ 8$ of its initial value. Find the half-life and $lambda$ (take $ln 2 = 0.693$).],
  )
]

#exercise([3], kind: [End-of-Volume Problem])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) In a circle of radius 1, take a sector with central angle $h$ ($0 < h < pi \/ 2$, in radians). One triangle lies inside the sector, and another triangle contains it. Compare the three areas to show that $sin h < h < tan h$. From this result, derive $(sin h) \/ h -> 1$ (as $h -> 0$).],
    [(2) Derive $(sin x)' = cos x$, using an addition formula and the two limits $(sin h) \/ h -> 1$ and $(1 - cos h) \/ h -> 0$.],
    [(3) Find the derivative of $y = arctan x$, using the idea of differentiating an inverse function. Then find $integral_0^1 dif x \/ (1 + x^2)$.],
    [(4) An object of mass $m$ is attached to a spring with spring constant $k$. When it is released from rest at $x = A$, its speed at the position $x$ is $omega sqrt(A^2 - x^2)$, where $omega = sqrt(k \/ m)$. Suppose that the object is moving in the positive direction. Use integrals to find the time it takes to go from $x = 0$ to $A \/ 2$, and the time it takes to go from $A \/ 2$ to $A$. Also explain why the two times are different.],
  )
]

#exercise([4], kind: [End-of-Volume Problem])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) For the polynomial $p(x) = sum_(j=0)^n c_j (x - a)^j$, show that $p^((k))(a) = k! c_k$ ($0 <= k <= n$). Then derive the coefficients $c_k = f^((k))(a) \/ k!$ from the condition $p^((k))(a) = f^((k))(a)$.],
    [(2) Let $R_2 = f(x) - f(a) - f'(a)(x - a) - f''(a)(x - a)^2 \/ 2$. Use the fundamental theorem of calculus, and then integration by parts twice, to show that $R_2 = integral_a^x (x - s)^2 \/ 2 dot f'''(s) dif s$.],
    [(3) Expand $ln (1 + x)$ about $x = 0$ to second order, and find an approximate value of $ln 1.1$. Also find an upper bound on the error, using the formula for the remainder in Taylor's theorem.],
    [(4) An object moves along a straight line, and its potential energy is $U(x) = 1 \/ x^2 - 2 \/ x$ ($x > 0$, $U$ in J, $x$ in m). Find the position $a$ where $U$ is smallest, and expand $U$ about $x = a$ to second order. Show that the force near $x = a$ has the same form as a spring force, and find the value that corresponds to the spring constant.],
  )
]

#exercise([5], kind: [End-of-Volume Problem])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) For the geometric series $sum_(k=0)^infinity r^k$, find the partial sum $S_n = 1 + r + dots.c + r^n$ ($r != 1$). Show that the sum of the series is $1 \/ (1 - r)$ if $|r| < 1$. Also explain why the series does not converge when $|r| >= 1$.],
    [(2) The terms $1 \/ k$ approach 0, and yet the series $sum_(k=1)^infinity 1 \/ k$ diverges. Explain why.],
    [(3) Consider a series with positive terms, and suppose that $a_(k + 1) \/ a_k$ approaches a value $L$ smaller than 1. Explain why the series converges, by comparing it with a geometric series. Then find the radius of convergence of each of the following power series.\ (a)~$sum_(k=1)^infinity x^k \/ k$ #h(1em) (b)~$sum_(k=0)^infinity x^k \/ k!$ #h(1em) (c)~$sum_(k=0)^infinity 2^k x^k$],
    [(4) Consider the Taylor series of $upright(e)^x$. Show that $sum_(k=0)^infinity 1 \/ k! = upright(e)$ by showing that the remainder approaches 0 (you may use $upright(e) < 3$). Up to what order must we add the terms to make the upper bound on the remainder smaller than 0.0005?],
  )
]

#exercise([6], kind: [End-of-Volume Problem])[
  Let $z = 1 + sqrt(3) ii$ and $w = 1 - ii$.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find $z w$, $z \/ w$, $overline(z)$, and $|z|$. Then draw $z$, $w$, and $overline(z)$ in the complex plane.],
    [(2) Write $z$ and $w$ in polar form (use the principal value of the argument). Then use the addition formulas to show the following: when we multiply two complex numbers in polar form, the absolute values are multiplied and the arguments are added. Find the absolute value and the argument of $z w$ in this way, and check that the absolute value agrees with that of $z w$ from (1).],
    [(3) Find $z^6$. Then find all the numbers $u$ that satisfy $u^4 = -16$, and write each of them in the form $x + ii y$.],
    [(4) We rotate the point $(sqrt(3), 1)$ counterclockwise by $120 degree$ about the origin. Find the coordinates of the resulting point by multiplying complex numbers.],
  )
]

#exercise([7], kind: [End-of-Volume Problem])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Put $x = ii theta$ into the series of $upright(e)^x$, $sum_(k=0)^infinity x^k \/ k!$. Use the fact that the powers of $ii$ repeat $ii, -1, -ii, 1$ to derive Euler's formula (you may assume that the series converges). Which point of the complex plane does $upright(e)^(ii theta)$ represent?],
    [(2) Use $cos theta = (upright(e)^(ii theta) + upright(e)^(-ii theta)) \/ 2$ to write $cos^3 theta$ in terms of $cos 3 theta$ and $cos theta$.],
    [(3) Show that $x(t) = upright(e)^(-t) cos 2 t$ satisfies $x'' + 2 x' + 5 x = 0$, using the derivatives of $z(t) = upright(e)^((-1 + 2 ii) t)$.],
    [(4) From the definitions of the hyperbolic functions, show that $cosh^2 x - sinh^2 x = 1$ and $(cosh x)' = sinh x$. Then find the real number $x$ that satisfies $sinh x = 3 \/ 4$.],
  )
]

#exercise([8], kind: [End-of-Volume Problem])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Expand $sin x$, $upright(e)^x$, and $(1 + x)^r$ about $x = 0$ to second order. Find the coefficients from the derivatives.],
    [(2) A pendulum is a bob of mass $m$ at the end of a string of length $ell$. Let $theta$ be the angle of the string from the vertical (in radians). Then the equation of motion is $m ell theta'' = -m g sin theta$. Use the small-angle approximation to turn it into the equation of simple harmonic motion, and write the period in terms of $ell$ and $g$. Then find the length of the string for which the period is 2.0 s ($g = 9.8 space "m/s"^2$).],
    [(3) For the pendulum in (2), we replace $m g sin theta$ with $m g theta$. About how large is the error, as a percentage, when the angle $theta$ is 0.3 rad? Estimate it using the next term of the expansion.],
    [(4) Assume that the period $T$ of the pendulum in (2) depends only on $m$, $ell$, and $g$. Find the form of $T$ by dimensional analysis (you may leave a dimensionless number $C$ in the formula). Then suppose that someone wrote $T = 2 pi sqrt(g \/ ell)$. Show that this formula is wrong by checking its dimensions.],
    [(5) A tennis ball (radius 3.3 cm, mass 58 g) was hit at a speed of 50 m/s. Take the magnitude of the air resistance as $rho r^2 v^2$ ($rho approx 1.2 space "kg/m"^3$), and compare its order of magnitude with that of the gravitational force. Can we ignore air resistance in the motion of this ball?],
  )
]

#chapter(kind: "back", title: [Symbols and Terms])

#glossary(
  ([linear approximation], [$f(a + h) approx f(a) + f'(a) h$. The approximation that replaces a graph with its tangent line at the point $a$], [Section 1]),
  ([error of the linear approximation], [If $|f''| <= M$ between $a$ and $a + h$, then $|f(a + h) - f(a) - f'(a) h| <= (M \/ 2) h^2$], [Section 1]),
  ([relative change $Delta y \/ y$], [The change divided by the original value. If $y = C x^r$, then $Delta y \/ y approx r Delta x \/ x$], [Section 1]),
  ([natural logarithm $ln x$], [$integral_1^x dif t \/ t$ ($x > 0$). $ln (a b) = ln a + ln b$, $(ln x)' = 1 \/ x$], [Section 2]),
  ([Euler's number $upright(e)$], [The number for which $ln x = 1$ ($2.71828 dots$). The limit of $(1 + 1 \/ n)^n$ as $n -> infinity$], [Section 2]),
  ([exponential function $upright(e)^x$ ($exp x$)], [The inverse function of the natural logarithm. $upright(e)^a upright(e)^b = upright(e)^(a + b)$, $(upright(e)^x)' = upright(e)^x$], [Section 2]),
  ([$a^x$ ($a > 0$)], [Defined as $upright(e)^(x ln a)$. $(a^x)' = a^x ln a$], [Section 2]),
  ([derivatives of trigonometric functions], [$(sin x)' = cos x$, $(cos x)' = -sin x$, $(tan x)' = 1 \/ cos^2 x$ ($x$ in radians)], [Section 3]),
  ([inverse trigonometric functions $arcsin$, $arctan$], [$arcsin y$: the value of $x$ that satisfies $sin x = y$ ($-pi \/ 2 <= x <= pi \/ 2$). $arctan y$: the value of $x$ that satisfies $tan x = y$ ($-pi \/ 2 < x < pi \/ 2$). $(arcsin x)' = 1 \/ sqrt(1 - x^2)$, $(arctan x)' = 1 \/ (1 + x^2)$], [Section 3]),
  ([$f^((n))$], [The function $f$ differentiated $n$ times ($f^((0)) = f$, $f^((2)) = f''$)], [Section 4]),
  ([Taylor expansion], [Approximating a function by $f(a) + f'(a)(x - a) + dots.c + f^((n))(a) (x - a)^n \/ n!$. This polynomial is the Taylor polynomial of degree $n$], [Section 4]),
  ([remainder $R_n$ (Taylor's theorem)], [$R_n = integral_a^x (x - s)^n f^((n + 1))(s) \/ n! dif s$. If $|f^((n + 1))| <= M$ between $a$ and $x$, then $|R_n| <= M |x - a|^(n + 1) \/ (n + 1)!$], [Section 4]),
  ([series, partial sum, convergence, divergence], [When the sum $S_n$ of the first $n + 1$ terms (the partial sum) approaches a certain value, the series converges, and we call that value its sum. If there is no such value, the series diverges], [Section 5]),
  ([geometric series], [$sum r^k = 1 \/ (1 - r)$ ($|r| < 1$). It diverges when $|r| >= 1$], [Section 5]),
  ([ratio test], [When $a_(k + 1) \/ a_k -> L$ in a series with positive terms, the series converges if $L < 1$ and diverges if $L > 1$], [Section 5]),
  ([power series, radius of convergence $R$], [A series of the form $sum c_k x^k$. The value $R$ for which the series converges when $|x| < R$ and diverges when $|x| > R$], [Section 5]),
  ([Taylor series], [The power series that we get by increasing the degree of the Taylor polynomial without bound. It equals the original function when the remainder approaches 0], [Section 5]),
  ([complex number $z = x + ii y$], [A number that can be written with two real numbers $x$ and $y$ and the number $ii$, where $ii^2 = -1$. Here $x$ is the real part $op("Re") z$, and $y$ is the imaginary part $op("Im") z$], [Section 6]),
  ([complex plane], [The plane in which the point $(x, y)$ represents $z = x + ii y$. The horizontal axis is the real axis, and the vertical axis is the imaginary axis], [Section 6]),
  ([complex conjugate $overline(z)$, absolute value $|z|$], [$overline(z) = x - ii y$ (the reflection of the point across the real axis). $|z| = sqrt(x^2 + y^2)$ (the distance from the origin)], [Section 6]),
  ([polar form, argument $arg z$], [$z = r (cos theta + ii sin theta)$ ($r = |z|$). The argument is $theta$, and its value in the range $-pi < theta <= pi$ is the principal value $op("Arg") z$], [Section 6]),
  ([De Moivre's theorem], [$(cos theta + ii sin theta)^n = cos n theta + ii sin n theta$ ($n$ is an integer)], [Section 6]),
  ([Euler's formula], [$upright(e)^(ii theta) = cos theta + ii sin theta$. The number $upright(e)^(ii theta)$ is the point with argument $theta$ on the unit circle], [Section 7]),
  ([complex exponential function $upright(e)^z$], [For $z = x + ii y$, $upright(e)^x (cos y + ii sin y)$. $(upright(e)^(lambda t))' = lambda upright(e)^(lambda t)$ ($lambda$ is a complex constant)], [Section 7]),
  ([hyperbolic functions $cosh$, $sinh$, $tanh$], [$cosh x = (upright(e)^x + upright(e)^(-x)) \/ 2$, $sinh x = (upright(e)^x - upright(e)^(-x)) \/ 2$, $tanh x = sinh x \/ cosh x$. $cosh^2 x - sinh^2 x = 1$], [Section 7]),
  ([$cos z$, $sin z$ (for complex $z$)], [$cos z = (upright(e)^(ii z) + upright(e)^(-ii z)) \/ 2$, $sin z = (upright(e)^(ii z) - upright(e)^(-ii z)) \/ (2 ii)$. $cos (ii x) = cosh x$], [Section 7]),
  ([$op("arsinh")$], [The inverse function of $sinh$. $op("arsinh") y = ln (y + sqrt(y^2 + 1))$, and its derivative is $1 \/ sqrt(1 + y^2)$], [Section 7]),
  ([#box[small-angle] approximation], [The approximation $sin theta approx theta$, $cos theta approx 1 - theta^2 \/ 2$, $tan theta approx theta$, used when the size of the angle $theta$ (in radians) is much smaller than 1], [Section 8]),
  ([dimension $[q]$], [It tells how a physical quantity $q$ is built from powers of length $"L"$, mass $"M"$, and time $"T"$. Example: $[F] = "M" "L" "T"^(-2)$], [Section 8]),
  ([dimensional analysis], [A method that uses the fact that the two sides of an equation have the same dimension. We use it to find the form of a relation between physical quantities, and to find mistakes in formulas], [Section 8]),
  ([order-of-magnitude estimate, $A tilde B$], [Combining rough values to decide which power of 10 a quantity is close to. $A tilde B$ means “$A$ and $B$ have the same order of magnitude”], [Section 8]),
)
