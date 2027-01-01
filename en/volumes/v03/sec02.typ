#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 2.1
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.13, 0.045)
  xy-axes(x0: 0, x1: 42, y0: 0, y1: 88, sx: sx, sy: sy, xt: (10, 20, 30, 40), yt: (20, 35, 50, 80), xl: [$t$ (min)], yl: [$T$ (°C)])
  line((0, 20 * sy), (42 * sx, 20 * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  fplot(tt => 20 + 60 * calc.pow(0.5, tt / 10), 0, 42, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 1.3pt))
  for (tt, TT) in ((0, 80), (10, 50), (20, 35)) {
    circle((tt * sx, TT * sy), radius: 0.06, fill: c.red, stroke: none)
    line((tt * sx, 20 * sy), (tt * sx, TT * sy), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dotted"))
  }
  content((42 * sx, 20 * sy - 0.1), anchor: "north-east", lab(size: 8pt, fill: c.sub)[room temperature $T_s$])
  content((0.8 * sx, 46 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[diff. 60])
  content((11 * sx, 28 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[diff. 30])
  content((21 * sx, 25.2 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[diff. 15])
})

// Figure 2.2
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (W, H, h) = (2.2, 2.6, 1.8)
  rect((0, 0), (W, h), fill: c.blue-l, stroke: none)
  line((0, H), (0, 0), (W, 0), (W, H), stroke: (paint: c.ink, thickness: 1.0pt))
  line((0, h), (W, h), stroke: (paint: c.blue, thickness: 0.9pt))
  rect((W - 0.62, -0.03), (W - 0.48, 0.03), fill: white, stroke: none)
  line((W - 0.55, 0), (W - 0.55, -0.85), stroke: (paint: c.blue, thickness: 1.0pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  content((W - 0.43, -0.5), anchor: "west", lab(size: 8pt, fill: c.blue)[$sqrt(2 g h)$])
  content((W - 0.67, -0.5), anchor: "east", lab(size: 8pt)[hole area $a$])
  line((-0.25, 0), (-0.25, h), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((-0.32, h / 2), anchor: "east", lab(size: 8pt)[$h$])
  content((W / 2, h + 0.12), anchor: "south", lab(size: 8pt, w: 2.05cm)[cross-sectional area $A$])
  let ox = 4.4
  let (sx, sy) = (2.4, 1.8)
  group({
    translate((ox, 0))
    xy-axes(x0: 0, x1: 1.15, y0: 0, y1: 1.1, sx: sx, sy: sy, xt: (), yt: (), xl: [$t$], yl: [$h$])
    fplot(tt => calc.pow(1 - tt, 2), 0, 1, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
    line((sx, 0), (1.15 * sx, 0), stroke: (paint: c.blue, thickness: 1.3pt))
    content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$h_0$])
    line((-0.06, sy), (0.06, sy), stroke: (paint: c.sub, thickness: 0.5pt))
    content((sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$tau$])
    line((sx, -0.06), (sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
  })
})

#opener(no: 2, title: [Separation of Variables], subtitle: [Separate the variables, and integrate both sides])

#goals(
  [Solve equations of the form $dif y \/ upright(d) t = f(t) g(y)$ by #strong[separation of variables], and use integration by substitution to explain why the method is correct],
  [Find the general solution and the solution that fits the initial conditions, without missing the constant solutions for which $g(y) = 0$],
  [Use separation of variables to find the temperature of a cooling object, the depth of water that flows out of a tank, and the time from the equation of energy conservation],
)

#prereq[Section 1 (differential equations, general solutions and particular solutions); Volume 1, Section 6 (integration by substitution); Volume 1, Section 10 (conservation of mechanical energy); Volume 2, Section 2 (the natural logarithm, the exponential function); Volume 2, Section 3 (integrals with inverse trigonometric functions). These are reviewed in the Background box below.]

#part[Context]

In Section 1 we guessed the form of the solution and checked it by substitution. But for most equations we cannot guess the solution, so we need a method that builds the solution.

In many first-order differential equations, the rate of change is a function of time only, multiplied by a function of the unknown quantity only. The number of decaying nuclei, $N' = -lambda N$, was an example. A cup of tea cools at a rate that is nearly proportional to the temperature difference between the tea and the room. When water flows out of a hole in the bottom of a tank, the water surface goes down at a speed proportional to the square root of the depth. In this section we solve such equations by separating the variables and integrating both sides.

#recall(src: [Volume 1, Sections 6 and 10; Volume 2, Sections 2 and 3; Section 1])[
  - Integration by substitution (Volume 1, Section 6): $integral_a^b f(g(t)) g'(t) dif t = integral_(g(a))^(g(b)) f(u) dif u$. For antiderivatives, $integral f(g(t)) g'(t) dif t$ is what we get by putting $u = g(t)$ into $integral f(u) dif u$.
  - Natural logarithm and exponential function (Volume 2, Section 2): $integral (1 \/ y) dif y = ln |y| + C$ ($y != 0$). The functions $ln$ and $exp$ are inverse functions of each other, so $upright(e)^(ln a) = a$ ($a > 0$).
  - Inverse trigonometric functions (Volume 2, Section 3): for $a > 0$, $integral dif x \/ sqrt(a^2 - x^2) = arcsin (x \/ a) + C$ ($|x| < a$). Also, $integral dif x \/ (1 + x^2) = arctan x + C$.
  - Conservation of mechanical energy (Volume 1, Section 10): suppose that an object moves along a straight line under a force that depends only on position. Then the sum of its kinetic energy and its potential energy $U(x)$, $(1 \/ 2) m v^2 + U(x)$, is constant.
  - General solution (Section 1): a solution that contains constants. By choosing the constants, we can make it satisfy any initial conditions.
]

#part[The method of separation of variables]

#step(1, [Test the method on an example we know])[
  We test the method on $dif N \/ upright(d) t = -lambda N$, because we already know the answer. Let $N(t)$ be a solution, and first consider an interval in which $N(t) != 0$. Dividing both sides by $N$ gives
  $ 1 / N (dif N) / (dif t) = -lambda. $
  The left-hand side is the product of a function of $N$ only, $1 \/ N$, and the derivative of $N$. The right-hand side is a function of $t$ only. Now integrate both sides with respect to $t$. By substitution with $u = N(t)$, the left-hand side becomes
  $ integral 1 / N (dif N) / (dif t) dif t = integral (dif u) / u = ln |N|, $
  so $ln |N| = -lambda t + C$, where $C$ is a constant. Taking the exponential of both sides gives $|N| = upright(e)^C upright(e)^(-lambda t)$, so $N = plus.minus upright(e)^C upright(e)^(-lambda t)$.
]

When we divided, we left out $N = 0$. This function is also a solution, because it satisfies $N' = 0 = -lambda dot 0$. The factor $plus.minus upright(e)^C$ can be any number except 0. So, together with $N = 0$, we can write all the solutions as $N = D upright(e)^(-lambda t)$, where $D$ is any constant. This agrees with the result in Section 2 of Volume 2.

#definition(title: [Definition: Separation of variables])[
  Consider a differential equation of the form $dif y \/ upright(d) t = f(t) g(y)$. Where $g(y) != 0$, we rewrite the equation as
  $ 1 / g(y) (dif y) / (dif t) = f(t) $
  and integrate both sides with respect to $t$. Then we find $y$ from
  $ integral (dif y) / g(y) = integral f(t) dif t + C. $
  This method is called #strong[separation of variables]. The integral on the left-hand side is an integral over $y$, which we obtained by substitution. If there is a value $y_0$ with $g(y_0) = 0$, the constant function $y = y_0$ is also a solution, so we add it separately.
]

#stuck[
  #qa(
    [In $dif y \/ g(y) = f(t) dif t$, what justifies separating $dif y$ and $dif t$ and integrating both sides?],
    [That way of writing is a short form of the calculation in Step 1. What we really do is integrate both sides with respect to $t$, and then use substitution to change the left-hand side into an integral over $y$. If we substitute $u = y(t)$, we get
      $ integral 1 / g(y(t)) (dif y) / (dif t) dif t = integral (dif u) / g(u), $
      where $(dif y \/ upright(d) t) dif t$ on the left-hand side is replaced by $dif u$. The apparent cancellation of $dif t$ in $dif y \/ upright(d) t$ represents integration by substitution.],
  )
]

#misread[
  Division by $g(y)$ excludes constant solutions for which $g(y) = 0$. For example, separation of variables turns $dif y \/ upright(d) t = y^2$ into
  $ -1 / y = t + C, quad "that is," quad y = -1 / (t + C), $
  but $y = 0$ is also a solution. No value of $C$ makes $y = -1 \/ (t + C)$ satisfy the initial condition $y(0) = 0$. The constant solution $y = 0$ satisfies this condition.
]

#part[The temperature of a cooling object]

Hot tea or coffee cools faster when the temperature difference from the room is larger. As long as the temperature difference is not too large, the following is a good approximation: the temperature $T$ falls at a rate proportional to $T - T_s$, the difference from the room temperature $T_s$. If the constant of proportionality is $k > 0$, then
$ (dif T) / (dif t) = -k (T - T_s). $
When $T > T_s$, the right-hand side is negative, and the temperature falls.

#step(2, [Solve the equation by separation of variables])[
  For $T != T_s$, divide both sides by $T - T_s$ and integrate with respect to $t$. By substitution, the integral on the left-hand side is
  $ integral (dif T) / (T - T_s) = ln |T - T_s|, $
  so $ln |T - T_s| = -k t + C$. As in Step 1, take the exponential of both sides, and include the constant solution $T = T_s$. The result is $T - T_s = D upright(e)^(-k t)$, where $D$ is a constant. If $T = T_0$ at $t = 0$, then $D = T_0 - T_s$, so
  $ T(t) = T_s + (T_0 - T_s) upright(e)^(-k t). $
]

#readeq[
  - #strong[Meaning]: The difference from room temperature, $T - T_s$, decreases exponentially. The time it takes for the difference to become half is always the same, $ln 2 \/ k$. (The calculation is the same as for the half-life in Section 2 of Volume 2.)
  - #strong[Sign]: If $T_0 > T_s$, $T$ approaches room temperature from above. If $T_0 < T_s$ (a cold drink), $T$ approaches it from below. The formula is the same in both cases.
  - #strong[Units]: Since $k t$ is a number without a unit, the unit of $k$ is 1/s (or 1/min).
  - #strong[Check]: At $t = 0$ we have $T = T_0$, and as $t -> infinity$ we have $T -> T_s$. If $T_0 = T_s$, the temperature stays at $T_s$ and never changes.
]

#example(title: [The time it takes coffee to cool])[
  In a room at 20 °C, a cup of coffee at 80 °C cooled to 50 °C in 10 min. How many minutes after the start does the coffee reach 35 °C? The difference from room temperature was 60 °C at the start and 30 °C after 10 min, so it became half in 10 min. At 35 °C the difference is 15 °C, which is $1 \/ 4 = (1 \/ 2)^2$ of the difference at the start. So the difference must become half twice, and this takes 20 min from the start (Figure 2.1). We check this with the formula. From $upright(e)^(-10 k) = 1 \/ 2$ we get $k = ln 2 \/ 10$ (in 1/min), and from $60 upright(e)^(-k t) = 15$ we get $t = ln 4 \/ k = 20$~min.
]

#zu([2.1], fig21, [The temperature of coffee cooling in a room at 20 °C (red). The difference from room temperature (“diff.,” blue dotted lines) becomes half every 10 min. The line for the difference at the start, 60, overlaps the vertical axis. The temperature approaches room temperature (gray dashed line) but never reaches it.])

#part[Water flowing out, and energy conservation]

#example(title: [The time it takes a tank to empty])[
  A tank with cross-sectional area $A$ has a small hole of area $a$ in the bottom (Figure 2.2). When the depth of the water is $h$, the water leaves the hole at the speed $v = sqrt(2 g h)$. To see why, look at the water as a whole. The result is the same as if a thin layer at the surface (mass $Delta m$) had disappeared and the same mass of water had come out of the hole. Suppose that the potential energy of the layer due to the height $h$, $Delta m g h$, becomes the kinetic energy of the water that leaves, $(1 \/ 2) Delta m v^2$ (conservation of mechanical energy). Then $v = sqrt(2 g h)$. This is an approximation for a hole that is much smaller than the tank, so that the water surface goes down slowly. It also ignores the stickiness (viscosity) of the water.

  In a short time $Delta t$, the volume of water that leaves the hole is $a sqrt(2 g h) Delta t$. The water surface goes down by that amount, so $A Delta h = -a sqrt(2 g h) Delta t$. Letting $Delta t -> 0$, we get
  $ (dif h) / (dif t) = -c sqrt(h), quad c = a / A sqrt(2 g). $
  For $h > 0$, divide by $sqrt(h)$ and integrate with respect to $t$. Since $integral h^(-1 \/ 2) dif h = 2 sqrt(h)$,
  $ 2 sqrt(h) = -c t + 2 sqrt(h_0), $
  where we determined the constant from $h = h_0$ at $t = 0$. The tank is empty when $sqrt(h) = sqrt(h_0) - c t \/ 2$ becomes 0, which is at the time
  $ tau = (2 sqrt(h_0)) / c = A / a sqrt((2 h_0) / g). $
  After that, the constant solution $h = 0$ continues.
]

#zu([2.2], fig22, [Left: water flows out at the speed $sqrt(2 g h)$ through a hole of area $a$ in the bottom of a tank with cross-sectional area $A$. Right: the depth $h$ of the water falls in such a way that $sqrt(h)$ decreases at a constant rate. The depth becomes 0 at the time $tau$ and stays at 0 after that.])

In this example, $sqrt(h)$ on the right-hand side is not smooth at $h = 0$, because its graph becomes vertical there. As a result, when we look at a tank that is already empty, we cannot tell when it became empty. If we follow time backward, there is more than one solution. We mentioned this possibility in the box “Related topics” in Section 1, and here it happens in an everyday situation.

#step(3, [Find the time from energy conservation])[
  For an object that moves along a straight line under a force that depends only on position, $(1 \/ 2) m v^2 + U(x) = E$ (constant). Since $v = upright(d) x \/ upright(d) t$, in an interval where the object moves in the positive direction we have
  $ (dif x) / (dif t) = sqrt(2 / m (E - U(x))). $
  The right-hand side is a function of $x$ only, so we can use separation of variables here too, with $f(t) = 1$. Divide both sides by the right-hand side, and integrate with respect to $t$. The time to go from the position $x_1$ to the position $x_2$ is
  $ t_2 - t_1 = integral_(x_1)^(x_2) (dif x) / sqrt(2 (E - U(x)) \/ m). $
  For the spring force, let the turning points be $x = plus.minus A$ ($A > 0$; this $A$ is not the cross-sectional area of the tank). Then $U = k x^2 \/ 2$ and $E = k A^2 \/ 2$, so $sqrt(2 (E - U) \/ m) = omega sqrt(A^2 - x^2)$, where $omega = sqrt(k \/ m)$. This gives the same $arcsin$ integral as in Section 3 of Volume 2.
]

#example(title: [The time to fall, from energy conservation])[
  An object is released from rest at the height $h$. Let $x$ be its height above the ground. The potential energy is $U = m g x$ and the mechanical energy is $E = m g h$, so the speed is $sqrt(2 g (h - x))$. The object moves downward (in the direction of decreasing $x$), so the time it takes to fall to the height $x$ is
  $ t = integral_x^h (dif s) / sqrt(2 g (h - s)) = [- sqrt((2 (h - s)) / g)]_x^h = sqrt((2 (h - x)) / g). $
  Here we wrote $s$ for the variable of integration. We also used the fact that differentiating $sqrt(2 (h - s) \/ g)$ with respect to $s$ gives $-1 \/ sqrt(2 g (h - s))$. The object reaches the ground, $x = 0$, at $t = sqrt(2 h \/ g)$. This agrees with the result of solving $x = h - g t^2 \/ 2$.
]

#stuck[
  #qa(
    [At the point where the object is released from rest, the speed is 0. There, the constant function $x = h$ also satisfies $dif x \/ upright(d) t = -sqrt(2 g (h - x))$. Do we not need to add it, as a constant solution that we left out when we divided?],
    [The equation of energy conservation determines only the speed. It does not determine whether the object starts to move. If the object stayed at $x = h$, its acceleration would be 0. But gravity acts at that point too, so the equation of motion gives the acceleration $-g$. The constant solution does not satisfy the equation of motion, so we discard it. We need this check every time an object starts to move from a point where its speed is 0 (a turning point). There is one more thing to note: at that point the integrand grows without bound. But as in the example in Section 3 of Volume 2, we can first integrate to a point a little before the end, and then let that point approach the end. The time we get is finite.],
  )
]

#summary[To solve $dif y \/ upright(d) t = f(t) g(y)$, use $integral dif y \/ g(y) = integral f(t) dif t + C$. If $g(y_0) = 0$, add the constant solution $y = y_0$. At the end, determine the constant from the initial condition.]

#part[Problems]

#exercise([2.1])[
  Solve the following differential equations with the given initial conditions.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) $dif y \/ upright(d) t = t y$, with $y(0) = 2$. Write out the steps of the method: integrate both sides with respect to $t$, and use substitution ($u = y(t)$) to change the left-hand side into an integral over $y$.],
    [(2) $dif y \/ upright(d) t = -y^2$, with $y(0) = 1$. Also give the solution when $y(0) = 0$.],
    [(3) $dif y \/ upright(d) t = 1 + y^2$, with $y(0) = 0$. Also give the range of $t$ in which we can use the solution.],
  )
]

#exercise([2.2])[
  In a room at 20 °C, a bowl of soup at 90 °C cooled to 55 °C in 5 min. Assume that the temperature falls at a rate proportional to the difference from room temperature.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find $T(t)$ ($t$ in min).],
    [(2) How many minutes after the start does the soup reach 28.75 °C?],
  )
]

#exercise([2.3])[
  A tank with a cross-sectional area of 0.50 m² contains water to a depth of 0.80 m. The water flows out through a hole of area 1.0 cm² in the bottom ($g = 9.8 space "m/s"^2$).
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the time it takes the tank to empty.],
    [(2) Find the time it takes the depth to become half, 0.40 m. What fraction of the time in (1) is this? Explain why the first half and the second half take different times.],
  )
]

#exercise([2.4])[
  An object of mass $m$, attached to a spring with spring constant $k$, is released from rest at $x = A$. Use conservation of mechanical energy and separation of variables to find the time it takes the object to go from $x = A$ to $x = A \/ 2$ (the object moves in the direction of decreasing $x$).
]

#part[Topics and references]

#clear-check(
  ([Solve an equation by separation of variables, and use integration by substitution to explain why the method is correct], [Step 1, the definition of separation of variables, Notes, Problem 2.1(1)(3)]),
  ([Include the constant solutions that are left out when we divide], [The paragraph after Step 1, Common misconception, Problem 2.1(2)]),
  ([Find the temperature of a cooling object by separation of variables, and calculate the time], [Step 2, Reading the equation, the example “The time it takes coffee to cool,” Figure 2.1, Problem 2.2]),
  ([Find the time for water flowing out of a tank, and find the time from energy conservation], [The example “The time it takes a tank to empty,” Step 3, the example “The time to fall, from energy conservation,” Problems 2.3 and 2.4]),
)

#nextsec([Section 3: Motion with Drag])[
  Separation of variables also works for motion under a force that depends on velocity. If the velocity is $v$, the equation of motion $m (dif v \/ upright(d) t) = F(v)$ is a first-order differential equation for $v$, and we can solve it by separation of variables. In the next section we write the force on an object moving through air or water in this form, and find how the speed of a falling object changes.
]
