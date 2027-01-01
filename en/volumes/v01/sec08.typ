#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 8.1
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.25
  let X(t) = 19.6 * t - 4.9 * t * t
  let V(t) = 19.6 - 9.8 * t
  group({
    translate((0, 3.3))
    xy-axes(x1: 4.4, y0: 0, y1: 21, sx: sx, sy: 0.1, xt: (1, 2, 3, 4), yt: (10, 19.6), xl: [$t$ (s)], yl: [$x$ (m)])
    fplot(X, 0, 4, sx: sx, sy: 0.1, stroke: (paint: c.blue, thickness: 1.3pt))
    line((2 * sx, 0), (2 * sx, 19.6 * 0.1), stroke: (paint: c.sub, thickness: 0.45pt, dash: "dotted"))
    content((2 * sx + 0.1, 19.6 * 0.1 + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.blue)[highest point ($t = 2$~s, 19.6 m)])
  })
  group({
    translate((0, 1.25))
    xy-axes(x1: 4.4, y0: -21, y1: 21, sx: sx, sy: 0.05, xt: (), yt: (-19.6, 19.6), xl: [$t$ (s)], yl: [$v$ (m/s)])
    fplot(V, 0, 4, sx: sx, sy: 0.05, stroke: (paint: c.orange, thickness: 1.3pt))
    line((2 * sx, 0), (2 * sx, 21 * 0.05), stroke: (paint: c.sub, thickness: 0.45pt, dash: "dotted"))
    content((3.0 * sx, 0.12), anchor: "south-west", lab(size: 8pt, fill: c.orange)[slope $-9.8 space "m/s"^2$])
  })
})

// Figure 8.2
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.4
  group({
    translate((0, 0))
    xy-axes(x1: 1.9, y0: 0, y1: 1300, sx: sx, sy: 0.0016, xt: (0.5, 1, 1.5), yt: (1200,), xl: [$t$ ($10^(-2)$~s)], yl: [$F$ (N)])
    line((0, 0), (0, 1200 * 0.0016), (1 * sx, 0), close: true, fill: c.red-l, stroke: none)
    line((0, 1200 * 0.0016), (1 * sx, 0), (1.8 * sx, 0), stroke: (paint: c.red, thickness: 1.3pt))
    line((0, 0), (0, 1200 * 0.0016), stroke: (paint: c.red, thickness: 1.3pt))
    content((0.95, 0.3), lab(size: 8pt, fill: c.red)[area $F_0 T \/ 2$])
  })
  group({
    translate((7.0, 0))
    let V(u) = if u <= 1 { 30 * (u - u * u / 2) } else { 15 }
    xy-axes(x1: 1.9, y0: 0, y1: 17, sx: sx, sy: 0.12, xt: (0.5, 1, 1.5), yt: (15,), xl: [$t$ ($10^(-2)$~s)], yl: [$v$ (m/s)])
    fplot(V, 0, 1.8, sx: sx, sy: 0.12, stroke: (paint: c.orange, thickness: 1.3pt))
  })
})

#opener(no: 8, title: [Integrating the Equation of Motion], subtitle: [Predict the motion from the force and the initial conditions])

#goals(
  [Derive the #strong[motion under a constant force] by integrating the equation of motion, and solve problems such as a ball thrown straight up or a car braking to a stop],
  [Eliminate time from the velocity and the position to derive $v^2 - v_0^2 = 2 a (x - x_0)$, and use this formula],
  [Integrate the equation of motion under a #strong[time-dependent force] to find the velocity and the position, and explain that the integral of the force over time determines the change in velocity],
)

#prereq[Section 5 (definite integrals, initial conditions), Section 6 (the formula that goes from acceleration to position in one step), Section 7 (the equation of motion).]

#part[Context]

We now have the equation of motion, $m a = F$, and from Section 5 we have a way to find the velocity and the position from the acceleration and the initial conditions. We put the two together. Suppose that we know the force on an object as a function of time, and that we also know its initial position and velocity. Then we can calculate the whole motion that follows. This is what it means in physics to predict a motion.

Integrating the equation of motion for a constant force gives the constant-acceleration formulas. The same method applies to a specified time-dependent force.

#recall(src: [Sections 5–7])[
  - Equation of motion: $m a = F$ ($F$ is the net force).
  - Initial conditions and integration: $v(t) = v(0) + integral_0^t a(s) dif s$ and $x(t) = x(0) + integral_0^t v(s) dif s$.
  - From acceleration to position in one step: when $x(0) = x_0$ and $v(0) = v_0$,
    $ x(t) = x_0 + v_0 t + integral_0^t (t - s) a(s) dif s. $
]

#part[Motion under a constant force]

#step(1, [Integrate twice])[
  When a constant net force $F$ acts on an object of mass $m$, the acceleration $a = F \/ m$ is also constant. With the initial conditions $x(0) = x_0$ and $v(0) = v_0$, integration gives
  $ v(t) = v_0 + integral_0^t a dif s = v_0 + a t, $
  $ x(t) = x_0 + integral_0^t (v_0 + a s) dif s = x_0 + v_0 t + 1 / 2 a t^2. $
  These are the formulas for motion with constant acceleration. Here we obtained them by integrating the equation of motion twice.
]

#step(2, [Eliminate the time])[
  Sometimes the time does not matter, and we only want to know where the object is when its speed reaches a certain value. If $a != 0$, the velocity formula gives $t = (v - v_0) \/ a$. Put this into the position formula:
  $ x - x_0 = v_0 (v - v_0) / a + a / 2 ((v - v_0) / a)^2 = (2 v_0 (v - v_0) + (v - v_0)^2) / (2 a) = (v^2 - v_0^2) / (2 a). $
  For the last equality, we expanded the numerator: $2 v_0 v - 2 v_0^2 + v^2 - 2 v_0 v + v_0^2 = v^2 - v_0^2$.
]

#theorem(title: [Motion under a constant force])[
  Under a constant net force $F$, the acceleration $a = F \/ m$ is constant. With the initial conditions $x(0) = x_0$ and $v(0) = v_0$,
  $ v = v_0 + a t, quad x = x_0 + v_0 t + 1 / 2 a t^2, quad v^2 - v_0^2 = 2 a (x - x_0). $
  We call these the formulas for #strong[motion under a constant force].
]

#readeq[
  - #strong[Meaning]: The third formula says that the change in the square of the speed, $v^2 - v_0^2$, is twice the product of the acceleration and the displacement $x - x_0$.
  - #strong[Sign]: If $a$ and $x - x_0$ have the same sign, $v^2$ increases (the object gets faster). If their signs are opposite, $v^2$ decreases.
  - #strong[Units]: The unit of $v^2$ is $"m"^2"/s"^2$, and the unit of $a (x - x_0)$ is $"m/s"^2 times "m" = "m"^2"/s"^2$, so the two sides match.
  - #strong[Check]: If $a = 0$, the velocity stays at $v_0$, and both sides of the third formula are 0. The position formula becomes $x = x_0 + v_0 t$, the formula for motion at constant velocity.
]

#example(title: [A ball thrown straight up])[
  We throw a ball straight up from the ground at $v_0 = 19.6$~m/s. We ignore air resistance, take vertically upward as the positive direction, and put the origin at the point where the ball is thrown. The only force on the ball is gravity, $-m g$, so $a = -g = -9.8 space "m/s"^2$. Therefore
  $ v = 19.6 - 9.8 t, quad x = 19.6 t - 4.9 t^2 $
  (here $v$ is a number measured in m/s, $x$ in m, and $t$ in s). At the highest point $v = 0$, so $t = 19.6 \/ 9.8 = 2$~s. The height at that time is
  $ x(2) = 19.6 times 2 - 4.9 times 2^2 = 39.2 - 19.6 = 19.6 "m". $
  We check this height with the formula without time, $v^2 - v_0^2 = 2 a (x - x_0)$. Putting in $v = 0$, $v_0 = 19.6$, $a = -9.8$, and $x_0 = 0$ gives
  $ 0 - 19.6^2 = 2 times (-9.8) times x, $
  and again we get $x = 19.6$~m.

  The ball is on the ground when $x = 0$, that is, when $t (19.6 - 4.9 t) = 0$. One solution, $t = 0$, is the instant of the throw. The other solution, $t = 4$~s, is the time when the ball returns. Its velocity then is $v(4) = 19.6 - 39.2 = -19.6$~m/s. The ball comes back at the same speed at which it was thrown, but in the opposite direction (Figure 8.1).
]

#zu([8.1], fig81, [The position (top) and the velocity (bottom) of a ball thrown straight up. The velocity keeps decreasing with a constant slope of $-9.8 space "m/s"^2$ and becomes 0 at $t = 2$~s (the highest point). The position graph is a parabola that is concave down.])

#misread[
  “At the highest point, the force on the ball is 0.” Even at the highest point, gravity $-m g$ keeps acting, and the acceleration is still $-9.8 space "m/s"^2$. Only the velocity is 0. This is exactly why the ball does not stay there but starts to fall (in the same way as the cart that turned around in Section 4).
]

#part[Time-dependent forces]

#step(3, [When the force is a function of time])[
  Suppose that the force changes with time and that we know its form, $F(t)$. Such a force is called a #strong[time-dependent force]. The procedure is the same as before. Integrate the acceleration $a(t) = F(t) \/ m$, and the velocity and the position are
  $ v(t) = v_0 + 1 / m integral_0^t F(s) dif s, quad x(t) = x_0 + v_0 t + 1 / m integral_0^t (t - s) F(s) dif s. $
  The second formula is the one we derived in Section 6 with integration by parts. Here we have put in $a = F \/ m$.
]

Write the velocity formula at $t = t_2$ and at $t = t_1$, and subtract. Then $v_0$ cancels. In Section 5 we saw that when we join two intervals, the integrals over them add up. So $integral_0^(t_2) F dif t - integral_0^(t_1) F dif t = integral_(t_1)^(t_2) F dif t$, and the change in velocity during a time interval is
$ v(t_2) - v(t_1) = 1 / m integral_(t_1)^(t_2) F(t) dif t. $
In other words, the change in velocity is determined by the integral of the force over time, which is the signed area under the $F$-$t$ graph. No matter how the force varies, if the area is the same, the change in velocity is the same.

#readeq[
  - #strong[Meaning]: The force added up over time (the area under the $F$-$t$ graph) determines the change in velocity. Both the size of the force and the length of time for which it acts matter.
  - #strong[Sign]: While $F > 0$, the force increases the velocity. While $F < 0$, the force decreases it. We add the areas with their signs.
  - #strong[Units]: The unit of $integral F dif t$ is N $times$ s, which we write as N·s. Since $1 "N" = 1 "kg" dot "m/s"^2$, dividing N·s by kg gives m/s. This matches the unit of the velocity on the left-hand side.
  - #strong[Check]: If $F$ is constant, the integral is $F (t_2 - t_1)$. Divide this by $m$, and the change in velocity is $a (t_2 - t_1)$, the same as in $v = v_0 + a t$ from Step 1.
]

#example(title: [Pulling harder and harder])[
  A box of mass $m$ is at rest on a frictionless floor. Starting at $t = 0$, we pull the box with a growing force that is proportional to the time, $F(t) = b t$ ($b$ is a positive constant). With the origin at the initial position of the box, the initial conditions are $x(0) = 0$ and $v(0) = 0$. Therefore
  $ v(t) = 1 / m integral_0^t b s dif s = (b t^2) / (2 m), quad x(t) = 1 / m integral_0^t (t - s) b s dif s = b / m [(t s^2) / 2 - s^3 / 3]_0^t = (b t^3) / (6 m). $
  We check this by differentiating. We get $dif x \/ upright(d) t = b t^2 \/ (2 m) = v$ and $dif v \/ upright(d) t = b t \/ m = F \/ m$. So the result satisfies the equation of motion, and it also satisfies the initial conditions $x(0) = v(0) = 0$.
]

#example(title: [Kicking a ball])[
  A ball of mass $m = 0.4$~kg is at rest, and we kick it straight ahead. We ignore air resistance and the friction with the ground, and assume that the only horizontal force on the ball is the push of the foot. At the instant of the kick, $t = 0$, this force is $F_0 = 1200$~N. From then on it decreases linearly with time. After a time $T = 0.01$~s it reaches 0, and the foot leaves the ball:
  $ F(t) = F_0 (1 - t / T) quad (0 <= t <= T), quad F(t) = 0 quad (t > T). $
  Put the origin at the initial position of the ball, so that the initial conditions are $x(0) = 0$ and $v(0) = 0$. Until the foot leaves the ball ($0 <= t <= T$), the formula in Step 3 gives the velocity
  $ v(t) = 1 / m integral_0^t F_0 (1 - s / T) dif s = F_0 / m [s - s^2 / (2 T)]_0^t = F_0 / m (t - t^2 / (2 T)). $
  Integrate this velocity once more to get the position:
  $ x(t) = integral_0^t F_0 / m (s - s^2 / (2 T)) dif s = F_0 / m [s^2 / 2 - s^3 / (6 T)]_0^t = F_0 / m (t^2 / 2 - t^3 / (6 T)). $
  The foot leaves the ball at $t = T$. There $T^2 \/ 2 - T^3 \/ (6 T) = T^2 \/ 2 - T^2 \/ 6 = T^2 \/ 3$, so
  $ v(T) = (F_0 T) / (2 m) = (1200 times 0.01) / (2 times 0.4) = 15 "m/s", quad x(T) = (F_0 T^2) / (3 m) = (1200 times 0.0001) / 1.2 = 0.1 "m". $
  After the foot leaves, the force is 0. By the law of inertia, the ball keeps moving at 15 m/s (Figure 8.2). The velocity $v(T)$ is the area of the triangle in the $F$-$t$ graph, $F_0 T \/ 2 = 6$~N·s, divided by $m$.
]

#zu([8.2], fig82, [Left: the force of the foot on the ball. It is 1200 N at $t = 0$ and falls to 0 at 0.01 s. Right: the velocity of the ball. It increases while the force acts, and it stays constant at 15 m/s after the foot leaves the ball. The area of the triangle on the left determines how much the velocity increases.])

#stuck[
  #qa(
    [In the example of kicking a ball, the velocity has one formula for $t <= T$ and a different one for $t > T$. Do they connect at $t = T$?],
    [Yes, they do. Put $t = T$ into the formula for $t <= T$:
    $ v(T) = F_0 / m (T - T / 2) = (F_0 T) / (2 m). $
    This is the same as the (constant) velocity for $t > T$. The force can have a “corner” (at $t = T$ the graph of $F$ bends). But the velocity is an integral of the force, so it never jumps. The same is true of the position. For $t > T$ it continues as $x(t) = x(T) + v(T)(t - T)$.],
  )
]

#summary[If the force is a function of time, integrating $a = F \/ m$ twice from the initial conditions gives the motion. The change in velocity is $(1 \/ m) integral_(t_1)^(t_2) F dif t$. For a constant force, $v^2 - v_0^2 = 2 a (x - x_0)$.]

#part[Problems]

#exercise([8.1])[
  You throw a ball straight up from the ground at 14.7 m/s. Ignore air resistance, and use $g = 9.8 space "m/s"^2$.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Take vertically upward as the positive direction, and put the origin at the point where you throw the ball. Derive the velocity $v(t)$ and the position $x(t)$ from the equation of motion.],
    [(2) Find the time at which the ball reaches the highest point, and find the height of that point. Check the height with the formula without time as well.],
    [(3) Find the time at which the ball returns to the ground, and its velocity at that time.],
  )
]

#exercise([8.2])[
  A cart of mass 2 kg is at rest on a frictionless floor. You push the cart with the force $F(t) = 6 t - 3 t^2$ ($F$ in N, $t$ in s) for $0 <= t <= 2$~s, and let go at $t = 2$~s. The origin is at the initial position of the cart.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the velocity and the position for $0 <= t <= 2$.],
    [(2) Find the velocity and the position at the instant when you let go. Then explain how the cart moves after that.],
    [(3) Calculate the integral of the force over time, $integral_0^2 F(t) dif t$, and check how it is related to the velocity in (2). Next, suppose that you push the same cart with a constant force of 4 N for only 1 s. Use the integral of the force to find the velocity after you let go.],
  )
]

#exercise([8.3])[
  A car of mass 1200 kg is moving at 25 m/s. When the driver brakes, a friction force of constant magnitude 7500 N slows the car down.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the acceleration, the time until the car stops, and the distance the car travels before it stops.],
    [(2) Suppose that the initial speed is twice as large, 50 m/s. By what factor does the distance traveled before the car stops increase? Explain with the formula without time.],
  )
]

#deepdive[
  The method of this section works when we know the force as a function of time alone. Some forces depend on the position, such as the spring force $F = -k x$ ($k$ is the spring constant). Others depend on the velocity, such as air resistance. In these cases $a$ contains $x(t)$ or $v(t)$, which we do not know yet, so integrating over time is not enough to solve the problem. We solve such equations of motion as differential equations. Examples appear in Section 3 of Volume 3, “Motion with Drag,” and Section 5 of Volume 3, “Simple Harmonic Motion.”
]

#part[Topics and references]

#clear-check(
  ([Derive the velocity and the position under a constant force by integrating the equation of motion], [Step 1, the example “A ball thrown straight up,” Problem 8.1]),
  ([Derive and use the formula without time, $v^2 - v_0^2 = 2 a (x - x_0)$], [Step 2, Problems 8.1(2) and 8.3]),
  ([Find the velocity and the position under a time-dependent force], [Step 3, the examples “Pulling harder and harder” and “Kicking a ball,” Problem 8.2]),
  ([Explain that the integral of the force over time determines the change in velocity], [The equation after Step 3 and Reading the equation, the example “Kicking a ball,” Figure 8.2, Problem 8.2(3)]),
)

#nextsec([Section 9: Work and Kinetic Energy])[
  Take the formula from Step 2, $v^2 - v_0^2 = 2 a (x - x_0)$, and multiply both sides by $m \/ 2$. Since $m a = F$, we get $(1 \/ 2) m v^2 - (1 \/ 2) m v_0^2 = F (x - x_0)$. This says that the change in $(1 \/ 2) m v^2$ equals the product of the force and the displacement $x - x_0$. In the next section we extend this relation to forces that are not constant. The result is the work–energy theorem.
]
