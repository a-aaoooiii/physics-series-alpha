#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 6.1: the complex plane. z = x + iy, absolute value r, argument theta, conjugate of z
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sc = 1.0
  let (x0, y0) = (3.0, 2.0)
  xy-axes(x0: -0.6, x1: 4.2, y0: -2.6, y1: 2.8, sx: sc, sy: sc, xt: (), yt: (), xl: [real axis], yl: [imaginary axis])
  line((0, 0), (x0, y0), stroke: (paint: c.blue, thickness: 1.2pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  line((0, 0), (x0, -y0), stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"), mark: (end: "stealth", fill: c.orange, scale: 0.45))
  line((x0, -0.06), (x0, y0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((-0.06, y0), (x0, y0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((x0 + 0.1, y0), anchor: "west", lab(fill: c.blue)[$z = x + ii y$])
  content((x0 + 0.1, -y0), anchor: "west", lab(fill: c.orange)[$overline(z) = x - ii y$])
  content((x0, -0.12), anchor: "north-west", lab(size: 8pt)[$x$])
  content((-0.12, y0), anchor: "east", lab(size: 8pt)[$y$])
  content((x0 / 2 - 0.15, y0 / 2 + 0.12), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$r = |z|$])
  arc((0, 0), start: 0deg, stop: calc.atan2(x0, y0), radius: 0.9, anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt))
  content((1.05, 0.28), anchor: "west", lab(size: 8pt, fill: c.red)[$theta$])
})

// Figure 6.2: multiplication multiplies the absolute values and adds the arguments
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sc = 1.15
  xy-axes(x0: -1.9, x1: 2.6, y0: -0.3, y1: 3.2, sx: sc, sy: sc, xt: (), yt: (), xl: [real axis], yl: [imaginary axis])
  let pol(r, a) = (r * calc.cos(a * 1deg) * sc, r * calc.sin(a * 1deg) * sc)
  let (rz, az, rw, aw) = (1.6, 25.0, 1.3, 70.0)
  line((0, 0), pol(rz, az), stroke: (paint: c.blue, thickness: 1.1pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  line((0, 0), pol(rw, aw), stroke: (paint: c.green, thickness: 1.1pt, dash: "dashed"), mark: (end: "stealth", fill: c.green, scale: 0.45))
  line((0, 0), pol(rz * rw, az + aw), stroke: (paint: c.red, thickness: 1.6pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  content(pol(rz, az), anchor: "west", lab(fill: c.blue)[ $z$ ($1.6$, $25 degree$)])
  content(pol(rw, aw), anchor: "south-west", lab(fill: c.green)[ $w$ ($1.3$, $70 degree$)])
  content(pol(rz * rw, az + aw), anchor: "south-east", lab(fill: c.red)[$z w$ ($2.08$, $95 degree$) ])
})

#opener(no: 6, title: [Complex Numbers and the Complex Plane], subtitle: [Scaling and rotation by complex multiplication])

#goals(
  [Calculate with #strong[complex numbers] (the four operations, conjugates, and absolute values), and draw them as points or arrows in a plane],
  [Write complex numbers in #strong[polar form], and show from the addition formulas that to multiply them, we multiply the absolute values and add the arguments],
  [Find $n$th powers and $n$th roots with De Moivre's theorem, and express rotations of the plane as multiplication by complex numbers],
)

#prereq[Section 3 (trigonometric functions and the addition formulas) and high school math (complex numbers and the complex plane, reviewed in the Background box below).]

#part[Context]

Rotations and oscillations appear everywhere in physics. In Section 3 we saw that when a point moves around a circle, its shadow oscillates. To calculate a rotation, we usually split the position into the coordinates $x$ and $y$, and use the addition formulas for trigonometric functions many times. But there is another way. If we use “complex numbers,” which contain a number $ii$ with $ii^2 = -1$, a rotation of the plane becomes a single multiplication.

Complex numbers represent points or vectors in the plane. Multiplication combines scaling and rotation. Applications include oscillations and rotations in alternating-current circuits, waves, and quantum mechanics.

#recall(src: [high school math and Section 3])[
  - Imaginary unit: we write $ii$ for a number with $ii^2 = -1$. (In this book the imaginary unit is an upright $ii$, so that you can tell it from the ordinary letter $i$.)
  - Complex number: $z = x + ii y$ ($x$ and $y$ are real numbers). We call $x$ the real part and $y$ the imaginary part. We calculate in the same way as with ordinary algebraic expressions, except that we use $ii^2 = -1$.
  - The two addition formulas:
    $ cos (a + b) = cos a cos b - sin a sin b, quad sin (a + b) = sin a cos b + cos a sin b. $
]

#part[Complex numbers and the complex plane]

#definition(title: [Definition: Complex numbers and the complex plane])[
  A number that can be written as $z = x + ii y$ with real numbers $x$ and $y$ is called a #strong[complex number]. We also write $op("Re") z$ for $x$ and $op("Im") z$ for $y$. We can represent the complex number $z = x + ii y$ by the point $(x, y)$ in a plane, or by the arrow from the origin to that point. This plane is called the complex plane. Its horizontal axis is called the real axis, and its vertical axis is called the imaginary axis. You may have met this plane in high school math.
]

#step(1, [Add, multiply, and divide])[
  Let $z = x + ii y$ and $w = u + ii v$. The sum is $z + w = (x + u) + ii (y + v)$. This is the same as adding two arrows (with a parallelogram). To multiply, expand the product as an algebraic expression, and use $ii^2 = -1$:
  $ z w = x u + ii x v + ii y u + ii^2 y v = (x u - y v) + ii (x v + y u). $
  To divide, we use the conjugate, which we define next.
]

#definition(title: [Definition: Conjugate and absolute value])[
  For $z = x + ii y$, the number $overline(z) = x - ii y$ is called the complex conjugate of $z$. In the complex plane, it is the reflection of $z$ across the real axis. The number $|z| = sqrt(x^2 + y^2)$ is called the absolute value of $z$. It is the distance from the origin to the point $z$.
]

Multiplying $z$ by its conjugate $overline(z)$ gives
$ z overline(z) = (x + ii y)(x - ii y) = x^2 - ii^2 y^2 = x^2 + y^2 = |z|^2. $
With this result, we can turn the denominator of a quotient into a real number:
$ z / w = (z overline(w)) / (w overline(w)) = (z overline(w)) / (|w|^2) quad (w != 0). $

#example(title: [Division])[
  To calculate $(1 + 2 ii) \/ (3 - 4 ii)$, multiply the numerator and the denominator by $3 + 4 ii$:
  $ (1 + 2 ii) / (3 - 4 ii) = ((1 + 2 ii)(3 + 4 ii)) / (3^2 + 4^2) = (3 + 4 ii + 6 ii + 8 ii^2) / 25 = (-5 + 10 ii) / 25 = - 1 / 5 + 2 / 5 ii. $
]

#zu([6.1], fig61, [The complex plane. The number $z = x + ii y$ is the point $(x, y)$. Its distance from the origin is the absolute value $r = |z|$, and its angle measured from the real axis is the argument $theta$. The conjugate $overline(z)$ is the reflection of $z$ across the real axis.])

#part[Polar form]

#step(2, [Use a distance and an angle])[
  Describe the point $z = x + ii y$ by its distance from the origin, $r = |z|$, and by the angle $theta$ measured from the positive direction of the real axis (Figure 6.1). Then $x = r cos theta$ and $y = r sin theta$, so
  $ z = r (cos theta + ii sin theta). $
]

#definition(title: [Definition: Polar form and argument])[
  The expression $z = r (cos theta + ii sin theta)$ ($r = |z|$) is called the #strong[polar form] of $z$. The angle $theta$ is called the argument of $z$, and it is written $arg z$. If $z != 0$, the argument is determined, except that we may add any integer multiple of $2 pi$. (If $z = 0$, then $r = 0$ and every $theta$ gives the same point, so the argument is not defined.) The argument chosen in the range $-pi < theta <= pi$ is called the #strong[principal value of the argument], and it is written $op("Arg") z$.
]

#step(3, [Multiply in polar form])[
  Let $z = r (cos alpha + ii sin alpha)$ and $w = s (cos beta + ii sin beta)$. Multiplying them gives
  $ z w = r s ((cos alpha cos beta - sin alpha sin beta) + ii (sin alpha cos beta + cos alpha sin beta)). $
  The expressions in the inner parentheses are exactly the ones in the addition formulas, so
  $ z w = r s (cos (alpha + beta) + ii sin (alpha + beta)). $
]

#theorem(title: [The meaning of multiplication and division])[
  For complex numbers $z$ and $w$,
  $ |z w| = |z| |w|, quad arg (z w) = arg z + arg w, quad abs(z / w) = (|z|) / (|w|), quad arg (z / w) = arg z - arg w. $
  The formulas for division hold when $w != 0$. The formulas for the argument hold when $z$ and $w$ are not 0, and their two sides may differ by an integer multiple of $2 pi$.
]

We get the formulas for division by applying the formulas for multiplication to $z = (z \/ w) dot w$. Multiplying $z$ by $w$ does two things to the arrow of $z$. The arrow becomes $|w|$ times as long (it shrinks if $|w| < 1$), and it turns through the angle $arg w$ (Figure 6.2).

#zu([6.2], fig62, [Multiply $z$ (absolute value 1.6, argument $25 degree$) by $w$ (absolute value 1.3, argument $70 degree$). The absolute value of $z w$ is $1.6 times 1.3 = 2.08$, and its argument is $25 degree + 70 degree = 95 degree$. The parentheses in the figure show (absolute value, argument).])

#readeq[
  - #strong[Meaning]: Multiplication by a complex number is a “scaling and rotation” of the plane. (If $|w| < 1$, the scaling makes the arrow shorter.) Multiplication by a number $w$ with $|w| = 1$ is only a rotation.
  - #strong[Sign]: The argument is positive in the counterclockwise direction. The argument of $overline(w)$ is $-arg w$, so multiplication by $overline(w)$ turns the arrow clockwise.
  - #strong[Units]: When we represent a physical quantity by a complex number, the real part and the imaginary part have the same unit. A number $w$ with $|w| = 1$ has no unit, so multiplying by it does not change the unit.
  - #strong[Check]: Since $ii = cos (pi \/ 2) + ii sin (pi \/ 2)$, multiplication by $ii$ is a rotation through $90 degree$. Multiplying twice gives a rotation through $180 degree$, which agrees with $ii^2 = -1$.
]

#example(title: [Rotation in the plane])[
  Rotate the point $(x, y)$ about the origin through the angle $theta$. Where does the point go? Multiply $z = x + ii y$ by $cos theta + ii sin theta$:
  $ (x + ii y)(cos theta + ii sin theta) = (x cos theta - y sin theta) + ii (x sin theta + y cos theta). $
  So the rotated point is $(x cos theta - y sin theta, x sin theta + y cos theta)$. We could also find these rotation formulas by using the addition formulas and calculating each coordinate separately. Here, one multiplication gave us both coordinates.
]

#part[De Moivre's theorem and $n$th roots]

Take a number $z$ whose absolute value is 1, and multiply $n$ copies of it together to get $z^n$. If we use Step 3 repeatedly, we find that the argument of $z^n$ is $n$ times the argument of $z$.

#theorem(title: [De Moivre's theorem])[
  For every integer $n$,
  $ (cos theta + ii sin theta)^n = cos n theta + ii sin n theta. $
]

For negative $n$, we use the following equation, which comes from the formulas for division:
$ (cos theta + ii sin theta)^(-1) = cos theta - ii sin theta = cos (-theta) + ii sin (-theta). $

#example(title: [The $n$th roots of $1$])[
  We find the complex numbers $z$ that satisfy $z^n = 1$. Write $z$ in polar form, $z = r (cos theta + ii sin theta)$. Then De Moivre's theorem gives
  $ z^n = r^n (cos n theta + ii sin n theta). $
  This is equal to $1 = 1 dot (cos 0 + ii sin 0)$. So $r^n = 1$, which gives $r = 1$, and the argument satisfies $n theta = 2 pi k$ ($k$ is an integer). When $k$ increases by $n$, the argument $2 pi k \/ n$ increases by $2 pi$, and we come back to the same point. So there are only $n$ different points, the ones for $k = 0, 1, dots, n - 1$:
  $ z_k = cos (2 pi k) / n + ii sin (2 pi k) / n quad (k = 0, 1, dots, n - 1). $
  In the complex plane, these points are the vertices of a regular polygon with $n$ sides inscribed in the unit circle. For $n = 3$, they are $1$ and $-1 \/ 2 plus.minus (sqrt(3) \/ 2) ii$.
]

#misread[
  “$sqrt(-4) sqrt(-9) = sqrt((-4)(-9)) = sqrt(36) = 6$.” If we take $sqrt(-4) = 2 ii$ and $sqrt(-9) = 3 ii$, the product is $6 ii^2 = -6$. The rule $sqrt(a) sqrt(b) = sqrt(a b)$ does not hold when $a$ and $b$ are both negative. (It does hold when only one of them is negative.) The principal square root of a negative real number is $ii$ times the square root of its absolute value.
]

#stuck[
  #qa(
    [What does it mean that the argument is determined, “except that we may add any integer multiple of $2 pi$”?],
    [The values of $cos$ and $sin$ repeat every $2 pi$, so $theta$ and $theta + 2 pi$ stand for the same point. For example, we can say that the argument of $ii$ is $pi \/ 2$, or $5 pi \/ 2$, or $-3 pi \/ 2$. When we want one definite value, we use the principal value $op("Arg") z$, chosen in the range $-pi < theta <= pi$. But note that $op("Arg") (z w) = op("Arg") z + op("Arg") w$ does not hold when the right-hand side falls outside this range. So, when we add principal values, we may have to add or subtract $2 pi$ to come back into the range.],
  )
]

#summary[Complex numbers are points in a plane, and $z overline(z) = |z|^2$ holds. To multiply in polar form $z = r (cos theta + ii sin theta)$, multiply the absolute values and add the arguments (scaling and rotation of the plane). An $n$th power has $n$ times the argument.]

#part[Problems]

#exercise([6.1])[
  Let $z = 2 + 3 ii$ and $w = 1 - ii$.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find $z + w$, $z w$, $overline(z)$, and $|z|$.],
    [(2) Find $z \/ w$ in the form $x + ii y$.],
    [(3) Draw $z$, $w$, and $z + w$ as arrows in the complex plane. Check that $z + w$ is a diagonal of the parallelogram formed by $z$ and $w$.],
  )
]

#exercise([6.2])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Write $1 + ii$, $-1 + sqrt(3) ii$, and $-2 ii$ in polar form (use the principal value of the argument).],
    [(2) Find the absolute value and the argument of $(1 + ii)(-1 + sqrt(3) ii)$ from the results of (1). Then expand the product, and check that you get the same absolute value.],
    [(3) Derive the formulas for division, $abs(z \/ w) = abs(z) \/ abs(w)$ and $arg (z \/ w) = arg z - arg w$. Apply the formulas for multiplication to $z = (z \/ w) dot w$ (assume that $w != 0$, and for the argument, also that $z != 0$).],
  )
]

#exercise([6.3])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Use De Moivre's theorem to find $(1 + ii)^8$.],
    [(2) Find all complex numbers $z$ that satisfy $z^3 = 8 ii$, in the form $x + ii y$.],
  )
]

#exercise([6.4])[
  Rotate the point $(3, 1)$ counterclockwise about the origin through each of the following angles. Find the coordinates of the rotated point by multiplying complex numbers. Then check that, for both points, the distance from the origin has not changed.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) $90 degree$ #h(2em) (2) $60 degree$],
  )
]

#deepdive[
  Complex arithmetic uses $ii^2 = -1$. Multiplication by a nonzero complex number scales and rotates the plane. In quantum mechanics the wave function, which describes a state, itself takes complex values (see Section 2 of Volume 38, “The Probability Interpretation”). We study functions of complex numbers in detail later: their derivatives in Section 3 of Volume 25, “Holomorphic Functions,” and their integrals in Section 6 of Volume 25, “Complex Integrals.”
]

#part[Topics and references]

#clear-check(
  ([Do the four operations with complex numbers, find conjugates and absolute values, and draw complex numbers in the complex plane], [Step 1, the definitions of complex numbers, the conjugate, and the absolute value, the example “Division,” Figure 6.1, Problem 6.1]),
  ([Rewrite complex numbers in polar form, and show that to multiply them, we multiply the absolute values and add the arguments], [Steps 2 and 3, the definition of polar form, Figure 6.2, Problem 6.2]),
  ([Find $n$th powers and $n$th roots with De Moivre's theorem], [De Moivre's theorem, the example “The $n$th roots of 1,” Problem 6.3]),
  ([Calculate rotations of the plane by multiplying complex numbers], [The example “Rotation in the plane,” Problem 6.4]),
)

#nextsec([Section 7: Euler's Formula])[
  When we multiplied two numbers of the form $cos theta + ii sin theta$ in polar form, their arguments were added. The exponential function has the same property: $upright(e)^(a) upright(e)^(b) = upright(e)^(a + b)$. In the next section we use Taylor series to show that the two are really the same thing: $upright(e)^(ii theta) = cos theta + ii sin theta$.
]
