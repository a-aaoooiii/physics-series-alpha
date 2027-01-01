#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 3.1: the product rule as the area of a rectangle
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (F, G, dF, dG) = (3.2, 2.0, 1.05, 0.55)
  rect((0, 0), (F, G), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
  rect((F, 0), (F + dF, G), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.8pt))
  rect((0, G), (F, G + dG), fill: c.green-l, stroke: (paint: c.green, thickness: 0.8pt))
  rect((F, G), (F + dF, G + dG), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt))
  content((F / 2, G / 2), lab(fill: c.blue)[$f g$])
  content((F + dF / 2, G / 2), lab(fill: c.orange)[$Delta f dot g$])
  content((F / 2, G + dG / 2), lab(fill: c.green)[$f dot Delta g$])
  content((F + dF + 0.12, G + dG / 2), anchor: "west", lab(size: 8pt, fill: c.sub)[$Delta f dot Delta g$ (very small)])
  content((F / 2, -0.12), anchor: "north", lab(fill: c.sub)[$f$])
  content((F + dF / 2, -0.12), anchor: "north", lab(fill: c.sub)[$Delta f$])
  content((-0.12, G / 2), anchor: "east", lab(fill: c.sub)[$g$])
  content((-0.12, G + dG / 2), anchor: "east", lab(fill: c.sub)[$Delta g$])
})

// Figure 3.2: a car on a road and an observer away from the road
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.08
  line((-0.6, 0), (4.6, 0), stroke: (paint: c.sub, thickness: 1.6pt))
  content((4.65, 0), anchor: "west", lab(fill: c.sub)[road])
  let O = (0, -30 * s)
  let C = (40 * s, 0)
  circle(O, radius: 0.08, fill: c.orange, stroke: none)
  content((O.at(0) - 0.15, O.at(1)), anchor: "east", lab(fill: c.orange)[observer])
  line(O, (0, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((0.08, O.at(1) / 2), anchor: "west", lab[$a$])
  rect((C.at(0) - 0.3, 0.06), (C.at(0) + 0.3, 0.36), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt), radius: 2pt)
  arr((C.at(0) + 0.4, 0.21), (C.at(0) + 1.1, 0.21), color: c.blue)
  content((C.at(0) + 1.15, 0.21), anchor: "west", lab(fill: c.blue)[$v$])
  line(O, C, stroke: (paint: c.red, thickness: 1pt))
  content(((O.at(0) + C.at(0)) / 2 + 0.12, (O.at(1) + C.at(1)) / 2 - 0.08), anchor: "north-west", lab(fill: c.red)[$L(t)$])
  line((0, 0.5), (C.at(0), 0.5), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((C.at(0) / 2, 0.58), anchor: "south", lab[$v t$])
  content((-0.08, 0.1), anchor: "south-east", lab(size: 8pt, fill: c.sub)[position at $t = 0$])
})

#opener(no: 3, title: [Rules for Differentiation], subtitle: [Products, quotients, and functions inside functions])

#goals(
  [Derive the #strong[product rule] and the #strong[quotient rule] from the definition, and use them],
  [Explain the #strong[chain rule] as “multiplying rates of change,” and use it],
  [Differentiate $sqrt(t)$ from the definition. Combine the result with the three rules to differentiate expressions with square roots, and to find how fast a distance changes],
)

#prereq[Section 2 (limits, derivatives, the derivative of $t^n$, and the rules for sums and constant multiples). Two topics from high school math, extended exponents and limits of functions, are reviewed in the Background box below.]

#part[Context]

Section 2 gives the derivatives of polynomials. But polynomials are not the only functions in physics. Suppose that a person stands at a distance $a$ from a road, and a car drives along the road at a constant speed $v$. The distance between them has the form of a square root, such as $sqrt(a^2 + v^2 t^2)$. The position of an object may also be written as a fraction, such as $t \/ (1 + t^2)$. It would be a lot of work to go back to the definition every time we differentiate a function like these.

So in this section we study three forms: a product, a quotient, and a function inside another function. For each form, we derive a rule from the definition. The rule builds the derivative of the whole function from parts whose derivatives we already know. At the end of the section, we also find the derivative of $sqrt(t)$ from the definition. With the three rules, the results of Section 2, and the derivative of $sqrt(t)$, you can differentiate most expressions that contain square roots and fractions, without going back to the definition.

#recall(src: [Section 2 and high school math])[
  - Derivative: $f'(t) = lim_(h -> 0) (f(t + h) - f(t)) \/ h$. It is also written $dif f \/ upright(d) t$.
  - Powers of $t$: for every positive integer $n$, $(t^n)' = n t^(n-1)$. The derivative of a constant is 0.
  - Sums and constant multiples: $(a f + b g)' = a f' + b g'$ ($a$ and $b$ are constants).
  - Exponents: for $t > 0$, $t^(-n) = 1 \/ t^n$, $t^(1 \/ 2) = sqrt(t)$, and $t^(p \/ q) = (t^(1 \/ q))^p$. The law of exponents $t^a t^b = t^(a + b)$ also holds for rational exponents.
  - Limits of products and quotients: if $A -> a$ and $B -> b$, then $A B -> a b$. If $b != 0$, then $A \/ B -> a \/ b$.
]

#part[The product rule and the quotient rule]

#step(1, [Split the change in the product])[
  We want the derivative of the product $f(t) g(t)$ of two functions. While the time goes from $t$ to $t + h$, the changes in $f$ and $g$ are
  $ Delta f = f(t + h) - f(t), quad Delta g = g(t + h) - g(t). $
  For short, we write $f$ and $g$ for the values at time $t$. Then $f(t + h) = f + Delta f$ and $g(t + h) = g + Delta g$. The change in the product is
  $ (f + Delta f)(g + Delta g) - f g = Delta f dot g + f dot Delta g + Delta f dot Delta g. $
  In Figure 3.1, $f$ and $g$ are the two sides of a rectangle. The area that is added splits into three thin rectangles.
]

#zu([3.1], fig31, [The area of a rectangle with width $f$ and height $g$ is the product $f g$. When the sides grow by $Delta f$ and $Delta g$, the area grows by three parts. The part at the top right, $Delta f dot Delta g$, is a product of two small quantities, so it is much smaller than the other two parts.])

#step(2, [Divide by $h$ and take the limit])[
  Dividing the change in the product by $h$ gives
  $ (Delta f dot g + f dot Delta g + Delta f dot Delta g) / h = (Delta f) / h dot g + f dot (Delta g) / h + (Delta f) / h dot Delta g. $
  Assume that $f$ and $g$ are differentiable at $t$. Then, as $h -> 0$, we have $Delta f \/ h -> f'$ and $Delta g \/ h -> g'$. The factor $Delta g$ in the last term approaches 0. To see why, write $Delta g = (Delta g \/ h) dot h$. Here $Delta g \/ h$ approaches $g'$ and $h$ approaches 0, so their product approaches $g' dot 0 = 0$. Therefore the whole last term approaches $f' dot 0 = 0$. The other two terms give the following rule, which is called the #strong[product rule].
]

#theorem(title: [Product rule])[
  If $f$ and $g$ are differentiable at $t$, then
  $ (f g)' = f' g + f g'. $
]

#readeq[
  - #strong[Meaning]: The rate of change of a product is a sum of two parts: the part from the change in $f$ alone, and the part from the change in $g$ alone. The part from both changing together (the top right of Figure 3.1) no longer matters as $h -> 0$.
  - #strong[Sign]: Suppose that $f$ and $g$ are positive. If both increase ($f' > 0$ and $g' > 0$), the product also increases. If one increases and the other decreases, the sign depends on which of the two terms is larger in magnitude.
  - #strong[Units]: Both $f'g$ and $f g'$ have the unit “unit of $f$ $times$ unit of $g$ $div$ unit of time,” so the units agree.
  - #strong[Check]: If we set $f = g = t$, the rule gives $(t dot t)' = 1 dot t + t dot 1 = 2 t$. This agrees with $(t^2)' = 2 t$ from Section 2.
]

#misread[
  “The derivative of a product is the product of the derivatives, $f' g'$.” Consider $f = g = t$. Then $f' g' = 1 dot 1 = 1$, but the correct answer is $(t^2)' = 2 t$.
]

Next, we turn to the derivative of a quotient.

#step(3, [The derivative of a reciprocal])[
  First, we find the derivative of $1 \/ g$ (assume that $g(t) != 0$). As we saw in Step 2, if $g$ is differentiable, then $Delta g -> 0$ as $h -> 0$. In other words, $g(t + h) -> g(t)$. Since $g(t) != 0$, the value $g(t + h)$ is also not 0 when $h$ is small enough. So we can write the difference over a common denominator:
  $ 1 / g(t + h) - 1 / g(t) = (g(t) - g(t + h)) / (g(t + h) g(t)) = - (Delta g) / (g(t + h) g(t)). $
  Dividing by $h$ gives
  $ (1 \/ g(t + h) - 1 \/ g(t)) / h = - (Delta g) / h dot 1 / (g(t + h) g(t)). $
  As $h -> 0$, we have $Delta g \/ h -> g'$ and $g(t + h) -> g(t)$, so the limit is $-g' \/ g^2$.
]

The quotient $f \/ g$ is the product of $f$ and $1 \/ g$, so the product rule gives
$ (f / g)' = f' dot 1 / g + f dot (- g' / g^2) = (f' g - f g') / g^2. $
This is called the #strong[quotient rule].

#theorem(title: [Quotient rule])[
  If $f$ and $g$ are differentiable, then wherever $g != 0$,
  $ (1 / g)' = - g' / g^2, quad (f / g)' = (f' g - f g') / g^2. $
]

#readeq[
  - #strong[Meaning]: Suppose that $f$ and $g$ are positive. The quotient increases when $f$ in the numerator increases, and it decreases when $g$ in the denominator increases. In the numerator of the rule, the terms $f' g$ and $- f g'$ describe these two effects.
  - #strong[Sign]: Suppose that $f$ and $g$ are positive. If $f$ increases ($f' > 0$) and $g$ decreases ($g' < 0$), both terms are positive, so the quotient increases.
  - #strong[Units]: The unit of $(f' g - f g') \/ g^2$ is “unit of $f$ $div$ unit of $g$ $div$ unit of time.” This agrees with the unit of $f \/ g$ differentiated with respect to time.
  - #strong[Check]: If $g = 1$ (a constant), then $g' = 0$, and we get back $(f \/ 1)' = f'$. If $f = g = t$, the rule gives $(1 dot t - t dot 1) \/ t^2 = 0$. This agrees with the derivative of the constant $t \/ t = 1$, which is 0.
]

For example, for $1 \/ t^n$ ($n$ is a positive integer, $t != 0$), the rule gives
$ (1 / t^n)' = - (n t^(n-1)) / t^(2 n) = - n t^(-n-1). $
If we write $1 \/ t^n = t^(-n)$, this result becomes $(t^(-n))' = (-n) t^(-n-1)$. So the formula from Section 2, $(t^n)' = n t^(n-1)$, also holds without any change when the exponent is a negative integer.

#example(title: [A motion that goes out and comes back])[
  An object moves along a straight line, and its position is $x(t) = t \/ (1 + t^2)$ ($t >= 0$, $x$ in m, $t$ in s). The quotient rule gives
  $ v = (1 dot (1 + t^2) - t dot 2 t) / (1 + t^2)^2 = (1 - t^2) / (1 + t^2)^2. $
  The denominator is always positive, so $v$ has the same sign as $1 - t^2$. For $0 <= t < 1$ we have $v > 0$, and for $t > 1$ we have $v < 0$. So the object turns around at $t = 1$~s, at $x(1) = 1 \/ 2$~m, and after that it goes back toward the origin. When $t$ is large, $x$ is about $t \/ t^2 = 1 \/ t$, so the object keeps approaching the origin slowly.
]

#part[The chain rule]

#step(4, [A function inside a function])[
  To calculate $(1 + t^2)^5$, we first calculate $u = 1 + t^2$, and then we raise this $u$ to the fifth power. In this way, we can put the value of one function $u = g(t)$ into another function $y = f(u)$. The result, $y = f(g(t))$, is called a #strong[composite function]. We will call $g$ the inner function and $f$ the outer function.

  We find the rate of change of a composite function. When $t$ increases by $h$, $u$ changes by $Delta u = g(t + h) - g(t)$. As a result, $y$ changes by $Delta y = f(u + Delta u) - f(u)$. If $Delta u != 0$, we can write
  $ (Delta y) / h = (Delta y) / (Delta u) dot (Delta u) / h. $
  As $h -> 0$, we have
  $ Delta u = (Delta u) / h dot h -> g'(t) dot 0 = 0, $
  for the same reason as for $Delta g$ in Step 2. Therefore $Delta y \/ Delta u -> f'(u)$ and $Delta u \/ h -> g'(t)$.
]

#theorem(title: [Chain rule])[
  Let $y = f(u)$ and $u = g(t)$. If $g$ is differentiable at $t$, and $f$ is differentiable at the corresponding $u = g(t)$, then
  $ (dif y) / (dif t) = (dif y) / (dif u) dot (dif u) / (dif t), quad "that is," quad (f(g(t)))' = f'(g(t)) dot g'(t). $
  This is called the #strong[chain rule].
]

#readeq[
  - #strong[Meaning]: The rule multiplies rates of change. If $u$ changes three times as fast as $t$, and $y$ changes twice as fast as $u$, then $y$ changes $2 times 3 = 6$ times as fast as $t$.
  - #strong[Sign]: The sign is the product of the signs of the two rates. Suppose that $y$ decreases when $u$ increases ($dif y \/ upright(d) u < 0$). Then, at the times when $u$ is increasing, $y$ is decreasing.
  - #strong[Units]: (unit of $y$ $div$ unit of $u$) $times$ (unit of $u$ $div$ unit of $t$) $=$ unit of $y$ $div$ unit of $t$. This agrees with the left-hand side.
  - #strong[Check]: Take $(1 + t^2)^2$. We compare the result of the rule (left) with the result of expanding first and then differentiating (right):
    $ 2 (1 + t^2) dot 2 t = 4 t + 4 t^3, quad (1 + 2 t^2 + t^4)' = 4 t + 4 t^3. $
    The two results agree.
]

If we “cancel” $dif u$ in $dif y \/ upright(d) u dot dif u \/ upright(d) t$, as we would in a fraction, we get $dif y \/ upright(d) t$. In Section 2 we said that $dif x \/ upright(d) t$ is not a fraction, but that in some situations we can calculate with it much as we do with a fraction. The chain rule is one of those situations.

#stuck[
  #qa(
    [In Step 4 we assumed that $Delta u != 0$ and divided by $Delta u$. But sometimes, however small we make $h$, there are still values of $h$ that give $Delta u = 0$ (for example, when the inner function is constant). What happens then?],
    [We can include this case if we rewrite the derivation in a form that does not divide by $Delta u$. Let $k$ be a small change in $u$, and define
    $ epsilon(k) = (f(u + k) - f(u)) / k - f'(u) quad (k != 0), quad epsilon(0) = 0. $
    From the definition of $f'(u)$, we have $epsilon(k) -> 0$ as $k -> 0$. Then $f(u + k) - f(u) = (f'(u) + epsilon(k)) k$ holds, and it also holds for $k = 0$. Put in $k = Delta u$ and divide by $h$:
    $ (Delta y) / h = (f'(u) + epsilon(Delta u)) (Delta u) / h. $
    This equation contains no division by $Delta u$. As $h$ approaches 0, $Delta u$ also approaches 0, so $epsilon(Delta u)$ approaches 0. At the same time, $Delta u \/ h$ approaches $g'(t)$. So we get the same rule, $f'(u) g'(t)$.],
  )
]

#example(title: [Using the chain rule])[
  (1) $y = (1 + t^2)^5$: Let $u = 1 + t^2$ and $y = u^5$. Then $dif y \/ upright(d) u = 5 u^4$ and $dif u \/ upright(d) t = 2 t$, so
  $ (dif y) / (dif t) = 5 (1 + t^2)^4 dot 2 t = 10 t (1 + t^2)^4. $

  (2) $y = 1 \/ (1 + t^2)$: With the same $u$, we have $y = u^(-1)$ and $dif y \/ upright(d) u = -u^(-2)$, so
  $ (dif y) / (dif t) = - 1 / (1 + t^2)^2 dot 2 t = - (2 t) / (1 + t^2)^2. $
  The quotient rule, in the form $(1 \/ g)' = -g' \/ g^2$, gives the same answer.

  (3) Even if we do not know what function the velocity $v(t)$ is, we can write the derivative of $v^2$. Let $u = v(t)$ and $y = u^2$. Then
  $ (dif) / (dif t) (v^2) = 2 v (dif v) / (dif t). $
  The strength of the chain rule is that we can use it even when we do not know the inner function.
]

#misread[
  For the derivative $((3 t - 1)^4)'$ the factor $4 (3 t - 1)^3$ accounts only for the outer derivative. The chain rule gives
  $ ((3 t - 1)^4)' = 4 (3 t - 1)^3 dot 3 = 12 (3 t - 1)^3. $
  The factor 3 is the derivative of the inner function.
]

#part[The derivative of a square root, and combining the rules]

#step(5, [The derivative of $sqrt(t)$])[
  We differentiate $sqrt(t)$ ($t > 0$) directly from the definition. In the fraction $(sqrt(t + h) - sqrt(t)) \/ h$ from the definition, the numerator is a difference of square roots, so we cannot cancel $h$ yet. We therefore multiply the numerator and the denominator by $sqrt(t + h) + sqrt(t)$. The numerator then becomes $(sqrt(t + h))^2 - (sqrt(t))^2 = h$:
  $ (sqrt(t + h) - sqrt(t)) / h = ((sqrt(t + h) - sqrt(t))(sqrt(t + h) + sqrt(t))) / (h (sqrt(t + h) + sqrt(t))) = h / (h (sqrt(t + h) + sqrt(t))) = 1 / (sqrt(t + h) + sqrt(t)). $
  As $h -> 0$, the denominator of the last fraction approaches $2 sqrt(t)$, so
  $ (dif) / (dif t) sqrt(t) = 1 / (2 sqrt(t)). $
  If we write $sqrt(t) = t^(1 \/ 2)$, the right-hand side is $(1 \/ 2) t^(-1 \/ 2)$. So here, too, the derivative has the form $(t^r)' = r t^(r - 1)$.
]

We can combine this result with the product rule. For example, for $t^(3 \/ 2) = t dot t^(1 \/ 2)$ we get
$ (t^(3 \/ 2))' = 1 dot t^(1 \/ 2) + t dot 1 / 2 t^(-1 \/ 2) = 3 / 2 t^(1 \/ 2), $
which again has the form $r t^(r-1)$.

#example(title: [How fast a car moves away])[
  An observer stands at a distance of $a = 30$~m from a straight road. A car moves along the road at a constant speed of $v = 20$~m/s. At time $t = 0$, it passes the point on the road closest to the observer (Figure 3.2). At time $t$ the car has moved a distance $v t$ along the road. By the Pythagorean theorem, the distance between the observer and the car is
  $ L(t) = sqrt(a^2 + v^2 t^2). $
  Let $u = a^2 + v^2 t^2$. Then $dif u \/ upright(d) t = 2 v^2 t$, so the chain rule and Step 5 give
  $ (dif L) / (dif t) = 1 / (2 sqrt(u)) dot 2 v^2 t = (v^2 t) / sqrt(a^2 + v^2 t^2). $
  At $t = 2$~s,
  $ (dif L) / (dif t) = (400 times 2) / sqrt(900 + 1600) = 800 / 50 = 16 "m/s". $
  The car is moving at 20 m/s, but the speed at which it moves away from the observer is smaller, 16 m/s. To see why, write the equation above as $dif L \/ upright(d) t = v dot (v t) \/ L$. In the right triangle of Figure 3.2, $(v t) \/ L$ is “side along the road $div$ hypotenuse,” which is a number smaller than 1. At $t = 2$~s this ratio is $40 \/ 50$. So the car moves away at $40 \/ 50$ of its own speed, which is $20 times 40 \/ 50 = 16$~m/s. The more the direction of the car's motion differs from the direction from the observer to the car, the smaller this ratio is. When $t$ is large, $sqrt(a^2 + v^2 t^2)$ is about $v t$, so the speed at which the car moves away approaches $v = 20$~m/s.
]

#zu([3.2], fig32, [An observer standing at a distance $a$ from the road, and a car moving at speed $v$. The car passes the point closest to the observer at $t = 0$, and at time $t$ it is a distance $v t$ beyond that point. The distance between the observer and the car is $L = sqrt(a^2 + v^2 t^2)$. The figure is drawn to scale for the values in the example, $a = 30$~m and $t = 2$~s ($v t = 40$~m).])

#summary[Product: $(f g)' = f' g + f g'$. Quotient: $(f \/ g)' = (f' g - f g') \/ g^2$. Composite function: differentiate the outside, then multiply by the derivative of the inside, $dif y \/ upright(d) t = (dif y \/ upright(d) u)(dif u \/ upright(d) t)$.]

#part[Problems]

#exercise([3.1])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Differentiate $x = (t^2 + 1)(t^3 - t)$ with the product rule. Then check that you get the same result when you expand first and then differentiate.],
    [(2) Differentiate $x = (t^2 - 1) \/ (t^2 + 1)$ with the quotient rule.],
  )
]

#exercise([3.2])[
  Differentiate the following functions with respect to $t$.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) $(2 - 5 t)^3$],
    [(2) $sqrt(1 + t^2)$],
    [(3) $1 \/ (1 + 2 t)^2$ ($t != -1 \/ 2$)],
    [(4) $t sqrt(1 + t)$ ($t > -1$)],
  )
]

#exercise([3.3])[
  Let $r(t)$ be the radius of a spherical balloon that is being inflated. Its volume is $V = (4 \/ 3) pi r^3$.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Write $dif V \/ upright(d) t$ in terms of $r$ and $dif r \/ upright(d) t$. Then explain the equation in words, as “multiplying rates of change.”],
    [(2) The radius is $r(t) = 2 + 0.5 t$ ($r$ in cm, $t$ in s). Find the rate at which the volume increases at $t = 2$~s.],
    [(3) In the result of (1), what quantity of the sphere does the factor $4 pi r^2$ represent? Explain how it is related to the way the volume increases.],
  )
]

#deepdive[
  We have checked $(t^r)' = r t^(r-1)$ for integers $r$ and for $r = 1 \/ 2$ and $3 \/ 2$. It also holds for any rational number $r = p \/ q$ ($q$ is a positive integer, $p$ is an integer, and $t > 0$). The function $y = t^(1 \/ q)$ satisfies $y^q = t$, so we differentiate both sides with respect to $t$. By the chain rule, the left-hand side becomes $q y^(q-1) dot dif y \/ upright(d) t$. The right-hand side becomes 1. Therefore
  $ (dif y) / (dif t) = 1 / (q y^(q-1)) = 1 / q t^(-(q-1) \/ q) = 1 / q t^(1 \/ q - 1). $
  (Here we used the fact that $t^(1 \/ q)$ is differentiable. We can check this from the definition, in the same way as for $sqrt(t)$ in Step 5.) Now apply the chain rule to $t^(p \/ q) = (t^(1 \/ q))^p$. The derivative is $p (t^(1 \/ q))^(p-1) dot (1 \/ q) t^(1 \/ q - 1) = (p \/ q) t^(p \/ q - 1)$. For an irrational number $r$, such as $sqrt(2)$, we explain the meaning of $t^r$ and find its derivative in Section 2 of Volume 2, “Exponential and Logarithmic Functions.”
]

#part[Topics and references]

#clear-check(
  ([Derive the product rule by splitting the change into three parts, and use it], [Steps 1 and 2, Figure 3.1, Problem 3.1(1)]),
  ([Derive the quotient rule from the derivative of a reciprocal, and explain why $(t^n)' = n t^(n-1)$ also holds for negative powers], [Step 3, the quotient rule, the example “A motion that goes out and comes back,” Problems 3.1(2) and 3.2(3)]),
  ([Explain the chain rule as “multiplying rates of change,” and include the derivative of the inner function], [Step 4, the chain rule, Reading the equation, Problems 3.2(1)–(3) and 3.3(1)]),
  ([Differentiate $sqrt(t)$ from the definition, and combine the rules to differentiate expressions with square roots], [Step 5, the example “How fast a car moves away,” Problem 3.2(4)]),
)

#nextsec([Section 4: Acceleration and Second Derivatives])[
  The velocity $v(t)$ is also a function of time, so we can differentiate it once more. In the next section we define the acceleration, which is the rate of change of the velocity. If you differentiate the position twice, you get the acceleration. From this relation, we will read whether an object is speeding up or slowing down.
]
