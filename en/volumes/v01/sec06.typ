#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 6.1
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.5, 0.15)
  let smooth(t) = 20 * calc.pow(1 - t / 10, 2)
  line((0, 0), (0, 20 * sy), ..range(51).map(i => (i / 5 * sx, smooth(i / 5) * sy)), (10 * sx, 0), close: true, fill: c.blue-l, stroke: none)
  xy-axes(x1: 10.8, y1: 21.5, sx: sx, sy: sy, xt: (5, 10), yt: (10, 20), xl: [$t$ (s)], yl: [$v$ (m/s)])
  line((0, 20 * sy), (10 * sx, 0), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  fplot(smooth, 0, 10, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  content((5.2 * sx, 10.5 * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[constant acceleration (area 100 m)])
  content((0.4 * sx, 2.2 * sy), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$v_0 (1 - t \/ T)^2$\ (area $200 \/ 3$~m)])
})

// Figure 6.2
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.1, 0.55)
  let A(s) = 2 - 0.35 * s + 0.08 * s * s
  xy-axes(x1: 5.6, y1: 2.9, sx: sx, sy: sy, xt: (), yt: (), xl: [time], yl: [$a$])
  fplot(A, 0, 5.2, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 1.3pt))
  let s0 = 1.6
  let ds = 0.25
  rect((s0 * sx, 0), ((s0 + ds) * sx, A(s0) * sy), fill: c.green-l, stroke: (paint: c.green, thickness: 0.7pt))
  content(((s0 + ds / 2) * sx, -0.12), anchor: "north", lab(size: 8pt)[$s$])
  line((5.0 * sx, -0.06), (5.0 * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
  content((5.0 * sx, -0.12), anchor: "north", lab(size: 8pt)[$t$])
  content((-0.08, -0.12), anchor: "north-east", lab(size: 8pt)[$0$])
  line(((s0 + ds) * sx, -0.75), (5.0 * sx, -0.75), stroke: (paint: c.orange, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.4))
  content((((s0 + ds) + 5.0) / 2 * sx, -0.82), anchor: "north", lab(size: 8pt, fill: c.orange)[remaining time $t - s$])
  content((5.2 * sx + 0.08, A(5.2) * sy), anchor: "west", lab(size: 8pt, fill: c.green)[$a(s)$])
  content((0.12, 0.12), anchor: "south-west", lab(size: 8pt, fill: c.green)[velocity gain\ $a(s) dif s$])
  line((1.5, 0.3), (s0 * sx + 0.12, 0.3), stroke: (paint: c.green, thickness: 0.6pt), mark: (end: "stealth", fill: c.green, scale: 0.35))
})

#opener(no: 6, title: [Techniques of Integration], subtitle: [Use the rules of differentiation in reverse to find antiderivatives])

#goals(
  [Read the chain rule backward to find an antiderivative by #strong[integration by substitution], and change the interval of integration as well when the integral is definite],
  [Read the product rule backward to calculate a definite integral by #strong[integration by parts]],
  [Use integration by parts to derive the formula that gives the position from the acceleration with a single integral, and explain its meaning],
)

#prereq[Section 3 (the chain rule, the product rule), Section 4 (acceleration), and Section 5 (definite integrals, the fundamental theorem of calculus, antiderivatives, initial conditions) (reviewed in the Background box below).]

#part[Context]

In Section 5 we found antiderivatives by reading the results of differentiation backward. But for functions such as $t sqrt(1 + t^2)$ and $t (1 + t)^5$, looking at the table for $t^n$ does not give us an antiderivative.

Differentiation has rules for products, quotients, and composite functions. For integration, there are techniques that use two of these three rules in reverse. (The quotient rule does not need a technique of its own, because in Section 3 we derived it from the product rule.) This section covers #strong[integration by substitution], which is the chain rule in reverse, and #strong[integration by parts], which is the product rule in reverse. At the end of the section, we use integration by parts to find the position from the acceleration with a single integral.

#recall(src: [Sections 3–5])[
  - Chain rule: $(F(g(t)))' = F'(g(t)) dot g'(t)$.
  - Product rule: $(F G)' = F' G + F G'$.
  - Fundamental theorem of calculus: if $F' = f$, then the equation $integral_a^b f(t) dif t = F(b) - F(a) = [F(t)]_a^b$ holds. We write all the antiderivatives together as $integral f(t) dif t = F(t) + C$.
  - Acceleration and initial conditions: the acceleration is $a = upright(d) v \/ upright(d) t$. To find the velocity and the position from the acceleration, we needed two initial conditions, the velocity and the position at some time.
]

#part[Integration by substitution]

#step(1, [Read the chain rule backward])[
  Let $F$ be an antiderivative of $f$, so that $F' = f$. Then the chain rule gives
  $ (dif) / (dif t) F(g(t)) = f(g(t)) dot g'(t). $
  Read backward, this equation says that $F(g(t))$ is an antiderivative of $f(g(t)) dot g'(t)$. So look at the integrand. If it contains some function $g(t)$ and is also multiplied by the derivative $g'(t)$ of that function, treat $g(t)$ as a single letter $u$, and look for an antiderivative of $f(u)$.
]

#theorem(title: [Integration by substitution])[
  Suppose that $g(t)$ is differentiable, that $g'(t)$ also varies smoothly, and that $f$ is a function that varies smoothly over the range of values taken by $g(t)$. Set $u = g(t)$. Then
  $ integral f(g(t)) g'(t) dif t = integral f(u) dif u $
  (after calculating the right-hand side, change $u$ back to $g(t)$). For a definite integral, we also replace the interval of integration by the corresponding values of $u$:
  $ integral_a^b f(g(t)) g'(t) dif t = integral_(g(a))^(g(b)) f(u) dif u. $
  This is called #strong[integration by substitution].
]

We can check the formula for the definite integral with the fundamental theorem. On the left-hand side, $F(g(t))$ is an antiderivative of the integrand, so the integral is the difference of its values at the two ends, $F(g(b)) - F(g(a))$. On the right-hand side, $F$ is an antiderivative of $f$, so the integral is the difference of the values of $F$ at the two ends $g(a)$ and $g(b)$. The two sides are therefore equal.

In a calculation, we treat $dif u \/ upright(d) t = g'(t)$ like a fraction and write it as $dif u = g'(t) dif t$. Then we replace $g'(t) dif t$ in the integral by $dif u$.

#example(title: [Using integration by substitution])[
  (1) $integral 2 t (1 + t^2)^5 dif t$: Set $u = 1 + t^2$. Then $dif u = 2 t dif t$, so
  $ integral 2 t (1 + t^2)^5 dif t = integral u^5 dif u = u^6 / 6 + C = (1 + t^2)^6 / 6 + C. $
  To check, differentiate the result. We get $(1 \/ 6) dot 6 (1 + t^2)^5 dot 2 t = 2 t (1 + t^2)^5$, which is the original function.

  (2) $integral_0^1 t sqrt(1 + t^2) dif t$: Set $u = 1 + t^2$. Then $dif u = 2 t dif t$, that is, $t dif t = (1 \/ 2) dif u$. At $t = 0$ we have $u = 1$, and at $t = 1$ we have $u = 2$, so
  $ integral_0^1 t sqrt(1 + t^2) dif t = 1 / 2 integral_1^2 sqrt(u) dif u = 1 / 2 [2 / 3 u^(3 \/ 2)]_1^2 = (2 sqrt(2) - 1) / 3. $
  Here we used $2^(3 \/ 2) = (sqrt(2))^3 = 2 sqrt(2)$, which gives $1 \/ 2 dot 2 \/ 3 dot (2 sqrt(2) - 1) = (2 sqrt(2) - 1) \/ 3$.

  (3) $integral (3 t - 1)^4 dif t$: Set $u = 3 t - 1$. Then $dif u = 3 dif t$, that is, $dif t = (1 \/ 3) dif u$, so
  $ integral (3 t - 1)^4 dif t = 1 / 3 integral u^4 dif u = u^5 / 15 + C = (3 t - 1)^5 / 15 + C. $
  Whenever the inner function is a linear expression $p t + q$, the calculation takes this form: we divide by $p$, the coefficient of $t$ in the inner function.
]

#misread[
  Under substitution the differential $dif t$ also changes. In (3), treating $integral u^4 dif t$ as if its antiderivative were $u^5 \/ 5$ gives $(3 t - 1)^5 \/ 5$, three times the result. Integration with respect to $u$ requires expressing $dif t$ in terms of $dif u$. Definite integrals also require the corresponding limits in $u$.
]

#example(title: [A car that stops smoothly])[
  A car traveling at speed $v_0$ brakes and comes to rest in a time $T$. Let $t = 0$ be the time when the driver starts to brake, and suppose that the velocity is
  $ v(t) = v_0 (1 - t / T)^2 quad (0 <= t <= T). $
  Then the acceleration is $a = upright(d) v \/ upright(d) t = -(2 v_0 \/ T)(1 - t \/ T)$, which becomes 0 at $t = T$, the instant when the car stops. The acceleration does not change suddenly to 0 at that instant, so the car stops without a jolt. On the other hand, the acceleration at $t = 0$, when the braking starts, is $-2 v_0 \/ T$. Its magnitude is twice as large as for a stop with constant acceleration in the same time ($-v_0 \/ T$).

  Consider the distance that the car travels before it stops. Set $u = 1 - t \/ T$. Then $dif u = -(1 \/ T) dif t$, that is, $dif t = -T dif u$. At $t = 0$ we have $u = 1$, and at $t = T$ we have $u = 0$, so
  $ integral_0^T v_0 (1 - t / T)^2 dif t = v_0 integral_1^0 u^2 (- T) dif u = v_0 T integral_0^1 u^2 dif u = (v_0 T) / 3. $
  At the second equals sign, we took the constant $-T$ out of the integral, and we used the rule that we fixed in Section 5,
  $ integral_b^a f dif u = -integral_a^b f dif u, $
  to exchange the lower and upper limits of the integral (the minus sign disappears there). For $v_0 = 20$~m/s and $T = 10$~s, the distance is $200 \/ 3 approx 67$~m. A car that stops with constant acceleration in the same time travels $v_0 T \/ 2 = 100$~m, so the smooth stop needs a shorter distance (Figure 6.1).
]

#zu([6.1], fig61, [The $v$-$t$ graph of a car with $v_0 = 20$~m/s and $T = 10$~s. The area under the solid line (a smooth stop) is $200 \/ 3$~m. The area of the triangle under the dashed line (a stop with constant acceleration) is 100 m.])

#part[Integration by parts]

#step(2, [Read the product rule backward])[
  Take the product rule, $(F G)' = F' G + F G'$, and integrate both sides from $a$ to $b$. By the fundamental theorem, the left-hand side becomes $[F G]_a^b$, so
  $ [F G]_a^b = integral_a^b F' G dif t + integral_a^b F G' dif t. $
  Move the second term on the right-hand side to the left-hand side, and you get the following formula.
]

#theorem(title: [Integration by parts])[
  If $F'(t)$ and $G'(t)$ vary smoothly, the integral of a product can be rewritten as
  $ integral_a^b F'(t) G(t) dif t = [F(t) G(t)]_a^b - integral_a^b F(t) G'(t) dif t. $
  This is called #strong[integration by parts]. For indefinite integrals, the same formula holds with $[F G]_a^b$ replaced by $F G$.
]

#readeq[
  - #strong[Meaning]: This formula exchanges the integral of the product $F' G$ for the integral of another product, $F G'$. In the new product, $F'$ has been integrated to give $F$, and $G$ has been differentiated to give $G'$. When $G$ is a function that becomes simpler when we differentiate it (such as $t$), the integral on the right-hand side is easier.
  - #strong[Sign]: Moving one term of the product rule to the other side gives the minus sign before the integral.
  - #strong[Units]: The integral of $F' G$ over $t$ has the same unit as $F G$ (the unit of $F'$ times the unit of $t$ is the unit of $F$).
  - #strong[Check]: If $G = 1$, then $G' = 0$, and the formula becomes $integral_a^b F' dif t = [F]_a^b$. This is the fundamental theorem itself.
]

#example(title: [Using integration by parts])[
  We find $integral_0^1 t (1 + t)^5 dif t$. As $G$ we take $t$, which becomes simpler when we differentiate it. As $F'$ we take $(1 + t)^5$, which we know how to integrate. Then $F = (1 + t)^6 \/ 6$ and $G' = 1$, so
  $ integral_0^1 t (1 + t)^5 dif t &= [t (1 + t)^6 / 6]_0^1 - integral_0^1 (1 + t)^6 / 6 dif t \
    &= 64 / 6 - [(1 + t)^7 / 42]_0^1 = 32 / 3 - (128 - 1) / 42 = 448 / 42 - 127 / 42 = 321 / 42 = 107 / 14. $
  We can also calculate the same integral by substitution. Set $g(t) = 1 + t$. Then $g'(t) = 1$ and $t = g(t) - 1$, so we can write
  $ t (1 + t)^5 = (g(t) - 1) g(t)^5 dot g'(t). $
  This means that we can use the theorem on integration by substitution with $f(u) = (u - 1) u^5$. We rewrite $t$ as $u - 1$ in order to build this $f(u)$. Since $dif t = upright(d) u$, and $u$ goes from 1 to 2,
  $ integral_1^2 (u - 1) u^5 dif u = [u^7 / 7 - u^6 / 6]_1^2 = (128 / 7 - 64 / 6) - (1 / 7 - 1 / 6) = 127 / 7 - 63 / 6 = 107 / 14, $
  which is the same value.
]

#part[Finding the position from the acceleration in one integration]

#step(3, [Use integration by parts to combine two integrations into one])[
  In Section 5 we integrated twice: first from the acceleration to the velocity, and then from the velocity to the position. With integration by parts, we can combine these into a single integral. Fix the time $t$, and let $s$ ($0 <= s <= t$) be the variable of integration. With the initial conditions $x(0) = x_0$ and $v(0) = v_0$,
  $ x(t) - x_0 = integral_0^t v(s) dif s. $
  In this integral, set $G = v(s)$ and $F' = 1$. For $F$, both $s$ and $s - t$ would work. (Here $t$ is a fixed number, so differentiating $s - t$ with respect to $s$ also gives 1.) We choose $F = s - t$, because it is 0 at $s = t$. Since $G' = upright(d) v \/ upright(d) s = a(s)$, integration by parts gives
  $ integral_0^t v(s) dif s = [(s - t) v(s)]_(s = 0)^(s = t) - integral_0^t (s - t) a(s) dif s = t v_0 + integral_0^t (t - s) a(s) dif s $
  (the expression in the square brackets is 0 at $s = t$ and $-t v_0$ at $s = 0$).
]

#theorem(title: [The position from the acceleration])[
  Let $x_0$ be the position and $v_0$ the velocity at time 0. Then
  $ x(t) = x_0 + v_0 t + integral_0^t (t - s) a(s) dif s. $
]

#readeq[
  - #strong[Meaning]: During the very short time from $s$ to $s + dif s$, the acceleration changes the velocity by $a(s) dif s$. This change in velocity keeps having an effect during all of the remaining time $t - s$, so it shifts the position at time $t$ by $(t - s) a(s) dif s$. The integral is the sum of these shifts over all $s$ (Figure 6.2). The earlier an acceleration acts, the longer the remaining time, and so the larger its effect on the position.
  - #strong[Sign]: An acceleration with $a > 0$ shifts the later position in the positive direction (because $t - s >= 0$).
  - #strong[Units]: The factor $t - s$ is a time, so its unit is s. The unit of $a$ is m/s². The factor $dif s$ is also a time, with the unit s. So the unit of the product is m.
  - #strong[Check]: If $a$ is constant, the integral is
    $ integral_0^t (t - s) a dif s = a [t s - s^2 / 2]_0^t = 1 / 2 a t^2, $
    and we get back $x = x_0 + v_0 t + (1 \/ 2) a t^2$ from high school physics.
]

#zu([6.2], fig62, [During the very short time from $s$ to $s + dif s$, the acceleration changes the velocity by $a(s) dif s$ (the area of the thin rectangle). This change has an effect during the remaining time $t - s$, and it shifts the position at time $t$ by $(t - s) a(s) dif s$.])

#stuck[
  #qa(
    [In Step 3, why did we choose $F = s - t$ as the antiderivative, and not $F = s$? We are free to add any constant to an antiderivative. Can the answer change depending on which one we choose?],
    [No, the answer does not change. Integration by parts is correct for either choice. If we take $F = s$, the boundary term is $[s v(s)]_0^t = t v(t)$, and it contains $v(t)$, which we do not know yet. If we then put in $v(t) = v_0 + integral_0^t a(s) dif s$, we get $t v_0 + t integral_0^t a(s) dif s - integral_0^t s a(s) dif s$. Since $t$ is constant during the integration, we can move it inside the integral. Combining the two integrals gives the same formula, $x_0 + v_0 t + integral_0^t (t - s) a(s) dif s$. With $F = s - t$, the boundary term is 0 at the $s = t$ end from the start, so we save this extra work. You may use the freedom to choose the constant in an antiderivative to make a calculation easier.],
  )
]

#summary[Integration by substitution is the chain rule in reverse, and integration by parts is the product rule in reverse. Integration by parts gives the position with one integral: $x = x_0 + v_0 t + integral_0^t (t - s) a(s) dif s$.]

#part[Problems]

#exercise([6.1])[
  Calculate the following integrals by substitution.
  #grid(columns: (1fr,), row-gutter: 12pt,
    [(1) $integral (2 t + 1)^3 dif t$],
    [(2) $integral_0^2 t (1 + t^2)^(-2) dif t$],
    [(3) $integral_0^3 t sqrt(t + 1) dif t$ (set $u = t + 1$)],
  )
]

#exercise([6.2])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Calculate $integral_0^1 t (1 - t)^4 dif t$ using integration by parts.],
    [(2) Calculate the same definite integral with the substitution $u = 1 - t$, and check that the result agrees with (1).],
  )
]

#exercise([6.3])[
  Consider the car in Problem 5.3 of Section 5 ($x_0 = 0$, $v_0 = 0$, $a(s) = 2 - s$) and the formula from Step 3,
  $ x(t) = x_0 + v_0 t + integral_0^t (t - s) a(s) dif s. $
  Answer the following questions.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the position with this formula. Check that it agrees with $x(t) = t^2 - t^3 \/ 6$, which we found in Section 5 by integrating twice.],
    [(2) For this car, consider the acceleration during the 0.01 s that starts at time $s = 1$~s. By about how many meters does it shift the position at time $t = 4$~s? Use $(t - s) a(s) Delta s$. Then explain in words why we multiply by $(t - s)$.],
  )
]

#deepdive[
  The formula in Step 3 describes a motion with one integral. It uses the weight $t - s$, which tells us how much the acceleration at each time affects the later position. The idea is this: multiply each cause by a weight, add everything up, and you get the result. The same idea works for motions with a force that changes with position, such as the motion of an object attached to a spring. In that case, the cause is the force applied from outside, and the weight is not $t - s$ but another function, which describes the oscillation of the spring. This way of thinking is the starting point for the impulse response in Section 11 of Volume 10, “Linear Response,” and for the Green's function in Section 5 of Volume 27, “The Idea of a Green's Function.”
]

#pagebreak(weak: true)
#part[Topics and references]

#clear-check(
  ([Derive integration by substitution from the chain rule, and use $dif u = g'(t) dif t$ and the change of the interval of integration correctly], [Step 1, integration by substitution, the examples “Using integration by substitution” and “A car that stops smoothly,” the common misconception, Problem 6.1]),
  ([Derive integration by parts from the product rule, and choose which factor to take as $F'$], [Step 2, integration by parts, the example “Using integration by parts,” Problem 6.2]),
  ([Derive the formula that gives the position from the acceleration in one integration, and explain the meaning of the weight $t - s$], [Step 3, Figure 6.2, Problem 6.3]),
)

#nextsec([Section 7: The Laws of Motion])[
  Differentiation relates position to velocity and acceleration. Integration with initial conditions reverses these operations. The laws of motion relate acceleration to force in one dimension.
]
