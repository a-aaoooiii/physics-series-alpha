#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 7.1: e^{iθ} on the unit circle, and its conjugate e^{-iθ}
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.0
  let th = 50
  xy-axes(x0: -1.25, x1: 1.35, y0: -1.25, y1: 1.3, sx: R, sy: R, xt: (), yt: (), xl: [real axis], yl: [imaginary axis])
  circle((0, 0), radius: R, stroke: (paint: c.sub, thickness: 0.6pt))
  let P = (R * calc.cos(th * 1deg), R * calc.sin(th * 1deg))
  let Q = (R * calc.cos(th * 1deg), -R * calc.sin(th * 1deg))
  line((0, 0), P, stroke: (paint: c.blue, thickness: 1.2pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  line((0, 0), Q, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"), mark: (end: "stealth", fill: c.orange, scale: 0.45))
  line((P.at(0), 0), P, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((0, P.at(1)), P, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((P.at(0) + 0.08, P.at(1) + 0.05), anchor: "south-west", lab(fill: c.blue)[$upright(e)^(ii theta) = cos theta + ii sin theta$])
  content((Q.at(0) + 0.08, Q.at(1) - 0.05), anchor: "north-west", lab(fill: c.orange)[$upright(e)^(-ii theta)$])
  content((P.at(0), -0.12), anchor: "north-west", lab(size: 8pt)[$cos theta$])
  content((-0.12, P.at(1)), anchor: "east", lab(size: 8pt)[$sin theta$])
  content((P.at(0) / 2 - 0.08, P.at(1) / 2 + 0.08), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$1$])
  arc((0, 0), start: 0deg, stop: th * 1deg, radius: 0.7, anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt))
  content((0.8, 0.32), anchor: "west", lab(size: 8pt, fill: c.red)[$theta$])
})

// Figure 7.2: a point moving around a circle. Velocity along the tangent, acceleration toward the center
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.8
  let th = 35
  xy-axes(x0: -1.3, x1: 1.45, y0: -1.3, y1: 1.35, sx: R, sy: R, xt: (), yt: (), xl: [real axis], yl: [imaginary axis])
  circle((0, 0), radius: R, stroke: (paint: c.sub, thickness: 0.6pt))
  let (cs, sn) = (calc.cos(th * 1deg), calc.sin(th * 1deg))
  let P = (R * cs, R * sn)
  line((0, 0), P, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  arc((0, 0), start: 0deg, stop: th * 1deg, radius: 0.55, anchor: "origin", stroke: (paint: c.sub, thickness: 0.7pt))
  content((0.62, 0.17), anchor: "west", lab(size: 8pt)[$omega t$])
  let L1 = 1.1
  line(P, (P.at(0) - L1 * sn, P.at(1) + L1 * cs), stroke: (paint: c.green, thickness: 1.1pt), mark: (end: "stealth", fill: c.green, scale: 0.45))
  content((P.at(0) - L1 * sn - 0.05, P.at(1) + L1 * cs), anchor: "east", lab(size: 8pt, fill: c.green)[$ii omega z$])
  let L2 = 0.8
  line(P, (P.at(0) - L2 * cs, P.at(1) - L2 * sn), stroke: (paint: c.red, thickness: 1.1pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
  content((P.at(0) - L2 * cs, P.at(1) - L2 * sn + 0.1), anchor: "south-east", lab(size: 8pt, fill: c.red)[$-omega^2 z$])
  circle(P, radius: 0.07, fill: c.blue, stroke: none)
  content((P.at(0) + 0.12, P.at(1)), anchor: "west", lab(fill: c.blue)[$z = A upright(e)^(ii omega t)$])
  line(P, (P.at(0), 0), stroke: (paint: c.orange, thickness: 0.6pt, dash: "dashed"))
  circle((P.at(0), 0), radius: 0.06, fill: c.orange, stroke: none)
  content((P.at(0) - 0.05, -0.12), anchor: "north-east", lab(size: 8pt, fill: c.orange)[$A cos omega t$])
})

// Figure 7.3: graphs of the hyperbolic functions
#let fig73 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.1, 0.55)
  let ch(x) = (calc.exp(x) + calc.exp(-x)) / 2
  let sh(x) = (calc.exp(x) - calc.exp(-x)) / 2
  let tn(x) = sh(x) / ch(x)
  xy-axes(x0: -2.3, x1: 2.4, y0: -4.0, y1: 4.2, sx: sx, sy: sy, xt: (-2, -1, 1, 2), yt: (-3, -1, 3), xl: [$x$], yl: [$y$])
  content((0.1, 1 * sy - 0.06), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$1$])
  line((0, 1 * sy), (2.3 * sx, 1 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((-2.3 * sx, -1 * sy), (-0.45, -1 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  fplot(ch, -2.05, 2.05, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  fplot(sh, -2.1, 2.1, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  fplot(tn, -2.3, 2.3, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 1.3pt, dash: "dash-dotted"))
  content((-1.6 * sx - 0.22, ch(-1.6) * sy), anchor: "east", lab(fill: c.blue)[$cosh x$])
  content((-1.5 * sx - 0.26, sh(-1.5) * sy), anchor: "east", lab(fill: c.orange)[$sinh x$])
  content((-2.3 * sx - 0.08, tn(-2.3) * sy), anchor: "east", lab(fill: c.green)[$tanh x$])
})

#opener(no: 7, title: [Euler's Formula], subtitle: [For real $theta$, $upright(e)^(ii theta) = cos theta + ii sin theta$]) // encheck-ok: State Euler's identity explicitly.

#goals(
  [Derive #strong[Euler's formula], $upright(e)^(ii theta) = cos theta + ii sin theta$, from the series of the exponential and trigonometric functions, and read it on the unit circle in the complex plane],
  [Define the #strong[complex exponential function] $upright(e)^z$, check the law of exponents and $(upright(e)^(lambda t))' = lambda upright(e)^(lambda t)$, and use them in calculations with rotations and oscillations],
  [Define the #strong[hyperbolic functions] with exponential functions, and derive their properties while comparing them with trigonometric functions],
)

#prereq[Volume 1, Section 3 (product rule, quotient rule, chain rule). From this volume: Section 2 (exponential function, law of exponents), Section 3 (derivatives of trigonometric functions), Section 4 (common expansions), Section 5 (convergence of a series, agreement with the Taylor series), and Section 6 (polar form, multiplication and the argument). The main points are reviewed in the Background box below.]

#part[Context]

When we differentiate the exponential function $upright(e)^(k t)$ from Section 2, its form does not change. It is only multiplied by $k$. When we differentiate the trigonometric functions from Section 3 twice, we get the original function back, multiplied by $-1$. In physics we write oscillations with trigonometric functions, and we write quantities that grow or decay with exponential functions. The two kinds of functions look completely different.

But compare their series from Section 5. Take every other term of the series for $upright(e)^x$, and make the signs alternate. The two series that you get in this way are $cos x$ and $sin x$. What makes the signs alternate is the number $ii$ from Section 6. In this section we put $ii theta$ into the exponential function and show that the result is $cos theta + ii sin theta$ (Euler's formula). In Section 6 we saw that “multiplication adds the arguments.” This turns out to be the law of exponents. Calculations with oscillations and rotations become calculations with exponential functions.

#recall(src: [Sections 4–6])[
  - Common expansions: the following three series hold for every real number $x$. (In Section 4 we found the expansions, and in Section 5 we checked that they agree with the original functions.)
    $ upright(e)^x = sum_(k=0)^infinity x^k / k!, quad cos x = sum_(m=0)^infinity (-1)^m x^(2 m) / (2 m)!, quad sin x = sum_(m=0)^infinity (-1)^m x^(2 m + 1) / (2 m + 1)!. $
  - Powers of $ii$: we have $ii^2 = -1$, $ii^3 = -ii$, and $ii^4 = 1$. After that, the same four values repeat.
]

#part[Euler's formula]

#step(1, [Put $ii theta$ into the series for the exponential function])[
  For a real number $x$, we have $upright(e)^x = sum x^k \/ k!$. We replace $x$ in this series by $ii theta$, where $theta$ is a real number. The terms are now complex numbers. But if we look at the real part and the imaginary part of the partial sums separately, we can treat them in the same way as series of real numbers. So we say that a series of complex terms converges when the real part and the imaginary part of its partial sums both converge. We define its sum as “the sum of the real parts $+ ii times$ the sum of the imaginary parts.”

  The powers of $ii$ repeat every four terms, so we separate the terms with even $k$ from the terms with odd $k$. For $k = 2 m$ and $k = 2 m + 1$, the powers of $ii theta$ are
  $ (ii theta)^(2 m) = (ii^2)^m theta^(2 m) = (-1)^m theta^(2 m), quad (ii theta)^(2 m + 1) = ii (ii^2)^m theta^(2 m + 1) = ii (-1)^m theta^(2 m + 1). $
  So a term with even $k$ is a real number, and a term with odd $k$ is $ii$ times a real number. Therefore the real part of a partial sum is the series for $cos theta$, added up to some term. In the same way, the imaginary part is the series for $sin theta$, added up to some term. For example, if we add the terms up to $k = 2 n + 1$, we get
  $ sum_(k=0)^(2 n + 1) (ii theta)^k / k! = sum_(m=0)^n (-1)^m theta^(2 m) / (2 m)! + ii sum_(m=0)^n (-1)^m theta^(2 m + 1) / (2 m + 1)!. $
  Wherever we stop the partial sum, its real part and its imaginary part are these two series, each added up to some term. As we saw in Section 5, the first series converges to $cos theta$, and the second converges to $sin theta$.
]

#theorem(title: [Euler's formula])[
  For every real number $theta$, the series $sum_(k=0)^infinity (ii theta)^k \/ k!$ converges. If we write its sum as $upright(e)^(ii theta)$, then
  $ upright(e)^(ii theta) = cos theta + ii sin theta. $
  This is called #strong[Euler's formula].
]

#readeq[
  - #strong[Meaning]: The number $upright(e)^(ii theta)$ is a point on the unit circle in the complex plane (the circle of radius 1 centered at the origin). It is the point reached by turning through the angle $theta$ from the real axis (Figure 7.1).
  - #strong[Sign]: If $theta > 0$, we turn counterclockwise. If $theta < 0$, we turn clockwise. Replacing $theta$ by $-theta$ gives $upright(e)^(-ii theta) = cos theta - ii sin theta$, which is the complex conjugate of $upright(e)^(ii theta)$.
  - #strong[Units]: The angle $theta$ is in radians, so it is a number without units. Whatever goes into an exponent must be a number without units.
  - #strong[Check]: At $theta = 0$ we get $upright(e)^0 = 1$. When $theta$ is small, the series on the left-hand side is about $1 + ii theta$. On the right-hand side, $cos theta approx 1$ and $sin theta approx theta$, so the two sides agree.
]

#zu([7.1], fig71, [The number $upright(e)^(ii theta)$ on the unit circle. Its real part is $cos theta$, its imaginary part is $sin theta$, and its distance from the origin is always 1. The conjugate $upright(e)^(-ii theta)$ is its mirror image in the real axis.])

Putting in $theta = pi$ gives $upright(e)^(ii pi) = cos pi + ii sin pi = -1$. The three numbers $upright(e)$, $pi$, and $ii$ come from different places, and yet the single equation $upright(e)^(ii pi) + 1 = 0$ connects them.

#step(2, [To multiply, add the exponents])[
  In Step 3 of Section 6, we used the addition formulas to check that
  $ (cos alpha + ii sin alpha)(cos beta + ii sin beta) = cos (alpha + beta) + ii sin (alpha + beta). $
  Rewritten with Euler's formula, this equation becomes
  $ upright(e)^(ii alpha) upright(e)^(ii beta) = upright(e)^(ii (alpha + beta)). $
  It has the same form as the law of exponents for real numbers, $upright(e)^a upright(e)^b = upright(e)^(a + b)$. So the rule that “multiplication adds the arguments” is the law of exponents.
]

Now we can write the polar form more briefly: $z = r (cos theta + ii sin theta) = r upright(e)^(ii theta)$. The product of $z = r upright(e)^(ii alpha)$ and $w = s upright(e)^(ii beta)$ is $z w = r s upright(e)^(ii (alpha + beta))$, and De Moivre's theorem becomes $(upright(e)^(ii theta))^n = upright(e)^(ii n theta)$. (For a positive integer $n$, this is Step 2 repeated. For a negative integer $n$, we use $upright(e)^(ii theta) upright(e)^(-ii theta) = upright(e)^0 = 1$.)

By adding and subtracting $upright(e)^(ii theta)$ and $upright(e)^(-ii theta)$, we can write the trigonometric functions in terms of exponential functions:
$ cos theta = (upright(e)^(ii theta) + upright(e)^(-ii theta)) / 2, quad sin theta = (upright(e)^(ii theta) - upright(e)^(-ii theta)) / (2 ii). $

#example(title: [The triple-angle formula])[
  Start from $upright(e)^(3 ii theta) = (upright(e)^(ii theta))^3$. Let $c = cos theta$ and $s = sin theta$, and expand the right-hand side.
  $ (c + ii s)^3 = c^3 + 3 c^2 (ii s) + 3 c (ii s)^2 + (ii s)^3 = (c^3 - 3 c s^2) + ii (3 c^2 s - s^3). $
  The left-hand side is $cos 3 theta + ii sin 3 theta$. Comparing the real parts, we get
  $ cos 3 theta = c^3 - 3 c s^2 = c^3 - 3 c (1 - c^2) = 4 cos^3 theta - 3 cos theta $
  (we used $s^2 = 1 - c^2$). This is much shorter than using the addition formulas twice.
]

#part[The complex exponential function]

#definition(title: [Definition: Complex exponential function])[
  For a complex number $z = x + ii y$ ($x$ and $y$ are real numbers), we define
  $ upright(e)^z = upright(e)^x upright(e)^(ii y) = upright(e)^x (cos y + ii sin y), $
  and we call this function the #strong[complex exponential function]. If $y = 0$, it is the exponential function $upright(e)^x$ of a real number. If $x = 0$, it is $upright(e)^(ii y)$ from Euler's formula.
]

From this definition, $|upright(e)^z| = upright(e)^x$ and $arg upright(e)^z = y$. The law of exponents also holds. Let $w = u + ii v$. By the law of exponents for real numbers and Step 2,
$ upright(e)^z upright(e)^w = upright(e)^x upright(e)^u upright(e)^(ii y) upright(e)^(ii v) = upright(e)^(x + u) upright(e)^(ii (y + v)) = upright(e)^(z + w). $

#step(3, [Differentiate with respect to time])[
  Consider a function of a real time $t$ whose values are complex numbers, $f(t) = g(t) + ii h(t)$, where the values of $g$ and $h$ are real. We define its derivative by differentiating the real part and the imaginary part separately: $f'(t) = g'(t) + ii h'(t)$. Let $lambda = a + ii b$ ($a$ and $b$ are real numbers), and differentiate
  $ upright(e)^(lambda t) = upright(e)^(a t) cos b t + ii upright(e)^(a t) sin b t. $
  From the product rule and the results of Section 3,
  $ (upright(e)^(lambda t))' = (a upright(e)^(a t) cos b t - b upright(e)^(a t) sin b t) + ii (a upright(e)^(a t) sin b t + b upright(e)^(a t) cos b t). $
  On the other hand, expanding $lambda upright(e)^(lambda t)$ gives
  $ (a + ii b) upright(e)^(a t) (cos b t + ii sin b t) = upright(e)^(a t) ((a cos b t - b sin b t) + ii (a sin b t + b cos b t)), $
  which is the same expression.
]

#theorem(title: [Derivative of the complex exponential function])[
  For a complex constant $lambda$,
  $ (dif) / (dif t) upright(e)^(lambda t) = lambda upright(e)^(lambda t). $
]

#readeq[
  - #strong[Meaning]: To differentiate $upright(e)^(lambda t)$, multiply it by $lambda$. Even when $lambda$ is a complex number, the form is the same as for a real number.
  - #strong[Sign]: If the real part $a$ of $lambda = a + ii b$ is negative, $|upright(e)^(lambda t)| = upright(e)^(a t)$ gets smaller with time. The imaginary part $b$ determines how fast the argument $b t$ advances.
  - #strong[Units]: If $t$ is in s, the unit of $lambda$ is 1/s, so that the exponent $lambda t$ is a number without units.
  - #strong[Check]: If $lambda$ is real, this is $(upright(e)^(k t))' = k upright(e)^(k t)$ from Section 2. If $lambda = ii omega$, then
    $ (cos omega t + ii sin omega t)' = - omega sin omega t + ii omega cos omega t = ii omega (cos omega t + ii sin omega t), $
    which is indeed the original function multiplied by $ii omega$.
]

#example(title: [A point moving around a circle])[
  Let $A > 0$ and $omega > 0$ be constants, and consider the point $z(t) = A upright(e)^(ii omega t)$ in the complex plane. Since $|z| = A$ and the argument is $omega t$, the point moves counterclockwise around a circle of radius $A$, and it turns through the angle $omega$ every second. The real part of $dif z \/ upright(d) t$ is the rate at which the horizontal position of the point changes. The imaginary part is the rate at which the vertical position changes. Differentiating, we get
  $ (dif z) / (dif t) = ii omega z, quad (dif^2 z) / (dif t^2) = (ii omega)^2 z = - omega^2 z. $
  Multiplying by $ii$ means rotating by $90 degree$. So $dif z \/ upright(d) t$ is perpendicular to the line from the origin to the point. It points along the tangent to the circle, and its magnitude is $A omega$. The second derivative $dif^2 z \/ upright(d) t^2$ points in the direction of $-z$, that is, toward the center of the circle, and its magnitude is $A omega^2$ (Figure 7.2).

  The real part of $z$ is $x(t) = A cos omega t$. This is “the shadow of a point that moves around a circle,” which we saw in Section 3. If we differentiate it twice, we get $x'' = - omega^2 x$. This has the same form as the equation of motion of an object under a spring force, $m x'' = -k x$, when $omega^2 = k \/ m$.
]

#zu([7.2], fig72, [The point $z = A upright(e)^(ii omega t)$ moves around a circle of radius $A$. The first derivative $dif z \/ upright(d) t = ii omega z$ (green) points along the tangent. The second derivative $dif^2 z \/ upright(d) t^2 = - omega^2 z$ (red) points toward the center. The shadow on the real axis (orange) is $A cos omega t$.])

#example(title: [Adding two oscillations with the same $omega$])[
  We write $x(t) = 3 cos omega t + 4 sin omega t$ as a single cosine. Take the formulas that write $cos theta$ and $sin theta$ in terms of exponential functions, and set $theta = omega t$. With $4 \/ (2 ii) = -2 ii$, we get
  $ x(t) &= 3 dot (upright(e)^(ii omega t) + upright(e)^(-ii omega t)) / 2 + 4 dot (upright(e)^(ii omega t) - upright(e)^(-ii omega t)) / (2 ii) \
    &= ((3 - 4 ii) upright(e)^(ii omega t) + (3 + 4 ii) upright(e)^(-ii omega t)) / 2. $
  In polar form, $3 + 4 ii$ is $5 upright(e)^(ii phi)$, where $cos phi = 3 \/ 5$ and $sin phi = 4 \/ 5$. Its conjugate $3 - 4 ii$ is $5 upright(e)^(-ii phi)$, so
  $ x(t) = 5 dot (upright(e)^(ii (omega t - phi)) + upright(e)^(-ii (omega t - phi))) / 2 = 5 cos (omega t - phi). $
  Here $phi = arctan (4 \/ 3) approx 0.927$ (about $53 degree$). The sum of the two oscillations is one oscillation, and its amplitude is $sqrt(3^2 + 4^2) = 5$.
]

#part[Hyperbolic functions]

Take the formulas that write the trigonometric functions in terms of exponential functions, and remove $ii$. The result is another set of functions that we often use in physics.

#definition(title: [Definition: Hyperbolic functions])[
  For a real number $x$, we define
  $ cosh x = (upright(e)^x + upright(e)^(-x)) / 2, quad sinh x = (upright(e)^x - upright(e)^(-x)) / 2, quad tanh x = (sinh x) / (cosh x). $
  Together, these are called the #strong[hyperbolic functions]. We read $cosh$ as “hyperbolic cosine,” $sinh$ as “hyperbolic sine,” and $tanh$ as “hyperbolic tangent.”
]

#step(4, [Compare them with trigonometric functions])[
  The definitions give the following properties.
  - Since $(upright(e)^x + upright(e)^(-x))^2 = upright(e)^(2 x) + 2 + upright(e)^(-2 x)$ and $(upright(e)^x - upright(e)^(-x))^2 = upright(e)^(2 x) - 2 + upright(e)^(-2 x)$, we get
    $ cosh^2 x - sinh^2 x = 4 / 4 = 1. $
    This differs from $cos^2 x + sin^2 x = 1$ for the trigonometric functions in only one sign. If we write $u$ in place of $x$, the point $(X, Y) = (cosh u, sinh u)$ is on the hyperbola $X^2 - Y^2 = 1$ in the plane. This is where the name comes from.
  - The derivatives are $(cosh x)' = (upright(e)^x - upright(e)^(-x)) \/ 2 = sinh x$ and $(sinh x)' = (upright(e)^x + upright(e)^(-x)) \/ 2 = cosh x$. Here no minus sign appears, unlike in the derivatives of the trigonometric functions.
  - To get the series, take the series for $upright(e)^x$ and keep only the terms with even powers of $x$, or only the terms with odd powers:
    $ cosh x = 1 + x^2 / 2! + x^4 / 4! + dots.c, quad sinh x = x + x^3 / 3! + x^5 / 5! + dots.c. $
    These are the series for $cos x$ and $sin x$ without the alternating signs.
]

#readeq[
  - #strong[Meaning]: The function $cosh x$ is the average of $upright(e)^x$ and $upright(e)^(-x)$, and $sinh x$ is half of their difference. When $x$ is large, both approach $upright(e)^x \/ 2$.
  - #strong[Sign]: We have $cosh (-x) = cosh x$ and $sinh (-x) = -sinh x$. The value of $cosh x$ is always positive, and the sign of $sinh x$ is the same as the sign of $x$.
  - #strong[Units]: Since $x$ goes into the exponent of an exponential function, it is a number without units.
  - #strong[Check]: At $x = 0$ we have $cosh 0 = 1$ and $sinh 0 = 0$, which satisfy $cosh^2 x - sinh^2 x = 1$.
]

#zu([7.3], fig73, [Graphs of $cosh x$ (solid blue line), $sinh x$ (dashed orange line), and $tanh x$ (dash-dotted green line). The graph of $cosh x$ is symmetric about the $y$-axis, and $cosh x >= 1$. The function $sinh x$ keeps increasing. The value of $tanh x$ is between $-1$ and $1$. It approaches 1 as $x -> infinity$ and $-1$ as $x -> -infinity$.])

If we extend these functions to complex numbers, the close relation between the two kinds of functions becomes even clearer. In the formulas that write the trigonometric functions in terms of exponential functions, the right-hand side has a meaning even when $theta$ is a complex number. So, for a complex number $z$, we define
$ cos z = (upright(e)^(ii z) + upright(e)^(-ii z)) / 2, quad sin z = (upright(e)^(ii z) - upright(e)^(-ii z)) / (2 ii). $
(If $z$ is real, these are the original $cos$ and $sin$.) Now put in $z = ii x$ ($x$ is a real number). Since $ii z = -x$,
$ cos (ii x) = (upright(e)^(-x) + upright(e)^x) / 2 = cosh x, quad sin (ii x) = (upright(e)^(-x) - upright(e)^x) / (2 ii) = ii sinh x. $
(In the second equation we used $1 \/ ii = -ii$.) When we put an imaginary number into a trigonometric function, we get a hyperbolic function.

#example(title: [The inverse function of $sinh$, and an application to integrals])[
  The derivative of $sinh u$ is $cosh u$, which is always positive. So $sinh u$ keeps increasing, and it has an inverse function. We solve $y = sinh u$ for $u$. Set $w = upright(e)^u$ ($> 0$). Then $y = (w - 1 \/ w) \/ 2$, which gives $w^2 - 2 y w - 1 = 0$. The product of the two solutions is $-1$, so one is positive and the other is negative. Since $w > 0$, we take the positive solution:
  $ upright(e)^u = y + sqrt(y^2 + 1), quad u = ln (y + sqrt(y^2 + 1)). $
  We write this function as $op("arsinh") y$. To differentiate it, we use two results of the chain rule, $(ln f)' = f' \/ f$ and $(sqrt(y^2 + 1))' = y \/ sqrt(y^2 + 1)$. They give the first fraction in the equation below. Over a common denominator, the numerator of this fraction is $(sqrt(y^2 + 1) + y) \/ sqrt(y^2 + 1)$. The sum in parentheses is the same as the denominator of the first fraction, so the two cancel, and we get
  $ (dif) / (dif y) ln (y + sqrt(y^2 + 1)) = (1 + y \/ sqrt(y^2 + 1)) / (y + sqrt(y^2 + 1)) = 1 / sqrt(y^2 + 1). $
  Therefore we can find integrals that we could not find in Volume 1, such as
  $ integral_0^1 (dif x) / sqrt(1 + x^2) = op("arsinh") 1 = ln (1 + sqrt(2)) approx 0.881. $
]

#misread[
  Interpreting $upright(e)^(ii theta)$ as “$upright(e)$ multiplied by itself $ii theta$ times” would require a nonnegative integer exponent. We defined $upright(e)^(ii theta)$ as the sum of the series $sum (ii theta)^k \/ k!$, so the question “how many times do we multiply?” does not apply to it. Even among real numbers, this question does not apply to $upright(e)^(sqrt(2))$. In Section 2 we defined the exponential function as the inverse function of the natural logarithm. The law of exponents still holds after we extend the definition, and that is why we may use the same symbol.
]

#stuck[
  #qa(
    [Why must $theta$ in Euler's formula be in radians, and not in degrees?],
    [Because the series for $cos theta$ and $sin theta$ that we used in Step 1 are expansions for angles in radians. As we saw in Section 3, $sin h \/ h -> 1$ is true only in radians. For an angle of $theta degree$, measured in degrees, $sin theta degree = sin (pi theta \/ 180)$. The formula then becomes $upright(e)^(ii pi theta \/ 180) = cos theta degree + ii sin theta degree$, with an extra factor $pi \/ 180$. What goes into an exponent is a number without units, and an angle in radians is exactly such a number.],
  )
]

#summary[Euler's formula is $upright(e)^(ii theta) = cos theta + ii sin theta$. The polar form becomes $r upright(e)^(ii theta)$, and to multiply, we add the exponents. We also have $(upright(e)^(lambda t))' = lambda upright(e)^(lambda t)$, and with $cosh x = (upright(e)^x + upright(e)^(-x)) \/ 2$ and so on, $cos (ii x) = cosh x$.]

#part[Problems]

#exercise([7.1])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Write $upright(e)^(ii pi \/ 3)$, $upright(e)^(-ii pi \/ 2)$, and $2 upright(e)^(3 ii pi \/ 4)$ in the form $x + ii y$.],
    [(2) Write $1 + ii$ and $-sqrt(3) + ii$ in the form $r upright(e)^(ii theta)$, where $theta$ is the principal value. Then find $(1 + ii)^10$.],
    [(3) Write the terms of the series $sum_(k=0)^infinity (-ii theta)^k \/ k!$ from $k = 0$ to 5. Check that, up to order 5, the real part agrees with the series for $cos theta$, and the imaginary part agrees with the series for $-sin theta$. From this result, explain why $upright(e)^(-ii theta) = cos theta - ii sin theta$.],
  )
]

#exercise([7.2])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Square $cos theta = (upright(e)^(ii theta) + upright(e)^(-ii theta)) \/ 2$, and derive $cos^2 theta = (1 + cos 2 theta) \/ 2$.],
    [(2) Derive $sin 3 theta = 3 sin theta - 4 sin^3 theta$ by the same method as in the example “The triple-angle formula.”],
  )
]

#exercise([7.3])[
  Let $z(t) = upright(e)^((-0.5 + 2 ii) t)$ ($t >= 0$, $t$ in s).
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find $|z(t)|$ and the argument of $z(t)$. Then explain how the point $z(t)$ moves in the complex plane.],
    [(2) The real part of $z(t)$ is $x(t) = upright(e)^(-0.5 t) cos 2 t$. Differentiate $z$ twice, and show that $x(t)$ satisfies $x'' + x' + 4.25 x = 0$.],
  )
]

#exercise([7.4])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Use the quotient rule to show that the derivative of $tanh x$ is $1 \/ cosh^2 x$. What value does $tanh x$ approach as $x -> infinity$?],
    [(2) Find $integral_0^(3 \/ 4) 1 \/ sqrt(1 + x^2) dif x$, using $op("arsinh")$ from the example.],
    [(3) For a complex number $z$, show that $cos^2 z + sin^2 z = 1$ from the definitions of $cos z$ and $sin z$. What do you get if you put $z = ii x$ into this equation?],
  )
]

#deepdive[
  In this section we defined the complex exponential function as $upright(e)^x (cos y + ii sin y)$. In fact, the series $sum z^k \/ k!$ converges for every complex number $z$, and its sum agrees with this definition. To show this, we multiply one series by another. We do so in Section 5 of Volume 25, “Power Series and Elementary Functions.” In Section 7 of Volume 3, “Solving Oscillations with Complex Numbers,” we make full use of Euler's formula as a tool for solving oscillations. There we also agree to use $upright(e)^(-ii omega t)$ when we write an oscillation as the real part of a complex number. Hyperbolic functions appear in the shape of a hanging chain, in Section 8 of Volume 12, “Constraints and Lagrange Multipliers.” They also appear in quantum mechanics, in Section 2 of Volume 39, “Quantum Tunneling.”
]

#part[Topics and references]

#clear-check(
  ([Derive Euler's formula from the series, and read it as a point on the unit circle], [Step 1, Euler's formula, Figure 7.1, Problems 7.1(1) and 7.1(3)]),
  ([Use the fact that multiplying means adding the exponents to find $n$th powers and to derive formulas for trigonometric functions], [Step 2, the example “The triple-angle formula,” Problems 7.1(2) and 7.2]),
  ([Check the derivative of the complex exponential function, and use it in calculations with rotations and oscillations], [Step 3, the derivative of the complex exponential function, the examples “A point moving around a circle” and “Adding two oscillations with the same $omega$,” Figure 7.2, Problem 7.3]),
  ([Define the hyperbolic functions, and derive their properties by comparing them with trigonometric functions], [Step 4, the example “The inverse function of $sinh$, and an application to integrals,” Figure 7.3, Problem 7.4]),
)

#nextsec([Section 8: Approximation and Estimation in Physics])[
  The small-angle approximation simplifies the equation of motion of a pendulum. Dimensional analysis constrains the form of the result, and an order-of-magnitude estimate gives its scale.
]
