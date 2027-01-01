#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 4.1: position, velocity, and acceleration for x = t³ − 6t² + 9t
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.45
  let X(t) = t * t * t - 6 * t * t + 9 * t
  let V(t) = 3 * t * t - 12 * t + 9
  let A(t) = 6 * t - 12
  group({
    translate((0, 6.2))
    xy-axes(x1: 4.2, y0: 0, y1: 4.6, sx: sx, sy: 0.38, yt: (2, 4), xl: [$t$], yl: [$x$ (m)])
    fplot(X, 0, 4, sx: sx, sy: 0.38, stroke: (paint: c.blue, thickness: 1.2pt))
  })
  group({
    translate((0, 3.45))
    xy-axes(x1: 4.2, y0: -3.5, y1: 9.3, sx: sx, sy: 0.17, yt: (-3, 3, 6, 9), xl: [$t$], yl: [$v$ (m/s)])
    fplot(V, 0, 4, sx: sx, sy: 0.17, stroke: (paint: c.orange, thickness: 1.2pt))
  })
  group({
    translate((0, 1.0))
    xy-axes(x1: 4.2, y0: -12.5, y1: 12.5, sx: sx, sy: 0.06, yt: (-12, 12), xl: [$t$ (s)], yl: [$a$ (m/s#super[2])])
    fplot(A, 0, 4, sx: sx, sy: 0.06, stroke: (paint: c.green, thickness: 1.2pt))
  })
  for k in (1, 2, 3) {
    line((k * sx, 0.1), (k * sx, 8.4), stroke: (paint: c.sub, thickness: 0.45pt, dash: "dotted"))
  }
  for (t0, t1, txt, col) in ((0, 1, [slowing down], c.red), (1, 2, [speeding up], c.blue), (2, 3, [slowing down], c.red), (3, 4, [speeding up], c.blue)) {
    content(((t0 + t1) / 2 * sx, 9.55), anchor: "north", lab(size: 8pt, fill: col, w: 1.35cm)[#txt])
  }
  for k in (0, 1, 2, 3, 4) { content((k * sx, -0.08), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$]) }
})

#opener(no: 4, title: [Acceleration and Second Derivatives], subtitle: [The rate of change of velocity: speeding up, slowing down])

#goals(
  [Differentiate the velocity to find the #strong[acceleration] (with the chain rule when the velocity is a function of position), and explain its unit and its meaning],
  [Calculate a #strong[second derivative] by differentiating the position twice, and connect it with the way an $x$-$t$ graph bends],
  [Decide from the signs of the velocity and the acceleration whether an object is speeding up or slowing down],
)

#prereq[Section 2 (velocity, the sign of the velocity) and Section 3 (the product rule, the chain rule, the derivative of $sqrt(t)$, and $(v^2)' = 2 v v'$) (reviewed in the Background box below).]

#part[Context]

When you throw a ball upward, it gradually slows down as it rises, stops for an instant, and then gradually speeds up as it falls. In this section we use a number to describe how quickly the velocity changes in such a motion. This number is the #strong[acceleration]. In Section 2 we found that differentiating the position with respect to time gives the velocity. Differentiate that velocity once more, and you get the acceleration.

The equation of motion $m a = F$ relates mass $m$, acceleration, and net force $F$. For a given mass, the net force determines the rate of change of velocity.

#recall(src: [Sections 2 and 3])[
  - Velocity: $v = upright(d) x \/ upright(d) t$. The object moves in the positive direction if $v > 0$, and in the negative direction if $v < 0$. The speed is $|v|$.
  - Rules from Section 3: $(f g)' = f' g + f g'$, $(1 \/ g)' = -g' \/ g^2$, and, for $t > 0$, $(sqrt(t))' = 1 \/ (2 sqrt(t))$.
  - Chain rule: when $y = f(u)$ and $u = g(t)$, we have $dif y \/ upright(d) t = (dif y \/ upright(d) u)(dif u \/ upright(d) t)$. In particular, $(dif \/ upright(d) t)(v^2) = 2 v (dif v \/ upright(d) t)$.
]

#part[Acceleration and the second derivative]

#step(1, [Divide the change in velocity by the time])[
  Suppose that a car starts from rest and reaches 20 m/s in 5 s. On average, its velocity increases by $20 \/ 5 = 4$~m/s in each second. Recall that the velocity is the rate of change of the position. In the same way, we now consider the rate of change of the velocity. The change in velocity from time $t_1$ to time $t_2$ is $Delta v = v(t_2) - v(t_1)$. Divide it by the time taken, $Delta t$, and you get the average acceleration, $Delta v \/ Delta t$. For the car, this is 4 m/s per second, that is, $4 space "m/s"^2$.
]

#definition(title: [Definition: Acceleration])[
  The #strong[acceleration] $a(t)$ at time $t$ is the derivative of the velocity:
  $ a = (dif v) / (dif t) = lim_(h -> 0) (v(t + h) - v(t)) / h. $
  Its unit is m/s² (meters per second squared).
]

#readeq[
  - #strong[Meaning]: This is the rate at which the velocity is changing, per second, at that instant.
  - #strong[Sign]: If $a > 0$, the velocity is increasing (its value is becoming more positive). If $a < 0$, the velocity is decreasing. An increasing velocity does not always mean an increasing speed (we look into this in Step 3 below).
  - #strong[Units]: We divide a velocity (m/s) by a time (s), so the unit is m/s².
  - #strong[Check]: If the velocity is constant, then $Delta v = 0$, so $a = 0$. An object that moves at constant velocity (neither its direction nor its speed changes) has an acceleration of 0.
]

#step(2, [Differentiate the position twice])[
  The velocity is the derivative of the position, and the acceleration is the derivative of that velocity. So the acceleration is “the derivative of the derivative of the position.” When we differentiate a derivative once more, the result is called the #strong[second derivative], and we write
  $ a = (dif) / (dif t) ((dif x) / (dif t)) = (dif^2 x) / (dif t^2). $
  The second derivative is also written $x''(t)$. When we differentiate only once, we get $x'(t)$. We call it the first derivative when we need to tell the two apart.
]

#misread[
  The denominator $dif t^2$ in $dif^2 x \/ upright(d) t^2$ does not mean “the derivative of $t^2$.” It is a fixed notation for “differentiated twice with respect to $t$,” in which $dif t^2$ stands for $(dif t)^2$. In the same way, the $dif^2 x$ in the numerator is not a square of $upright(d)$. It is a mark that means “$x$ differentiated twice.”
]

#example(title: [The acceleration of the cart])[
  The cart of Sections 1 and 2, $x = 4 t - t^2$, has the velocity $v = 4 - 2 t$. Differentiating once more gives
  $ a = (dif v) / (dif t) = -2 space "m/s"^2. $
  The acceleration is the same at all times, and it points down the incline (in the negative direction). At $t = 2$~s, when the cart turns around, $v = 0$, but the acceleration is still $-2 space "m/s"^2$. Even at the instant when the velocity is 0, the velocity keeps decreasing. So the cart does not stay there, and it starts to move down the incline.
]

#example(title: [Differentiating a formula from high school physics])[
  The position of an object moving with constant acceleration is
  $ x(t) = x_0 + v_0 t + 1 / 2 a t^2 $
  ($x_0$, $v_0$, and $a$ are constants). Differentiate it once. The constant $x_0$ becomes 0, the term $v_0 t$ becomes $v_0$, and the term $(1 \/ 2) a t^2$ becomes $(1 \/ 2) a dot 2 t = a t$, so
  $ v(t) = v_0 + a t. $
  This is the velocity formula from high school physics: it is the derivative of the position formula. Putting in $t = 0$ gives $v(0) = v_0$, so $v_0$ is the velocity at time 0 (the initial velocity). Differentiate once more. The constant $v_0$ disappears, and $a t$ becomes $a$:
  $ (dif^2 x) / (dif t^2) = a. $
  The constant $a$ in the formula is indeed the acceleration.
]

The acceleration $a = upright(d) v \/ upright(d) t$ is the slope of the tangent line on a $v$-$t$ graph. On an $x$-$t$ graph, we see the acceleration in a different way: as the change of the slope, that is, as the way the graph bends.

- In an interval where $a > 0$, the slope $v$ of the $x$-$t$ graph increases, so the graph bends upward as we move to the right (it is concave up).
- In an interval where $a < 0$, the slope decreases, so the graph bends downward (it is concave down).

The graph of the cart's position, $x = 4 t - t^2$ (Figure 1.2), is a parabola that is concave down everywhere. The reason is that the acceleration is always $-2 space "m/s"^2$.

#part[Speeding up and slowing down]

#step(3, [Differentiate the square of the speed])[
  An object is speeding up if its speed $|v|$ is increasing, and slowing down if $|v|$ is decreasing. The speed $|v|$ is the square root of $v^2$ that is 0 or positive. So when $v^2$ increases, $|v|$ also increases, and when $v^2$ decreases, $|v|$ also decreases. We therefore differentiate $v^2$. By the chain rule from Section 3,
  $ (dif) / (dif t) (v^2) = 2 v (dif v) / (dif t) = 2 v a. $
]

#theorem(title: [Conditions for speeding up and slowing down])[
  When the velocity and the acceleration have the same sign ($v a > 0$), the object is speeding up. When they have different signs ($v a < 0$), the object is slowing down.
]

#misread[
  “If the acceleration is negative, the object is slowing down.” Suppose that an object is moving in the negative direction ($v < 0$) and has a negative acceleration ($a < 0$). Then $v a > 0$, so the object moves faster and faster in the negative direction. The cart is an example: for $t > 2$~s it has $v < 0$ and $a < 0$, and it speeds up as it goes down the incline. The sign of the acceleration tells us whether the value of the velocity is increasing or decreasing. Whether the speed increases or decreases depends on the signs of $v$ and $a$ together.
]

#example(title: [The acceleration in a motion given by a cubic polynomial])[
  The motion in the example of Section 2, $x = t^3 - 6 t^2 + 9 t$ ($0 <= t <= 4$), has the velocity $v = 3 (t - 1)(t - 3)$. Differentiating once more gives
  $ a = (dif) / (dif t) (3 t^2 - 12 t + 9) = 6 t - 12 = 6 (t - 2). $
  The table lists the signs of $v$ and $a$ in each interval (Figure 4.1).

  #table(columns: 5, align: center, inset: (x: 8pt, y: 5pt), stroke: 0.5pt + c.sub,
    [interval (s)], [$0 < t < 1$], [$1 < t < 2$], [$2 < t < 3$], [$3 < t < 4$],
    [sign of $v$], [$+$], [$-$], [$-$], [$+$],
    [sign of $a$], [$-$], [$-$], [$+$], [$+$],
    [the object is], [slowing down], [speeding up], [slowing down], [speeding up],
  )

  The object first moves in the positive direction while slowing down, and it turns around at $t = 1$~s. Then it speeds up in the negative direction. From $t = 2$~s, it slows down while still moving in the negative direction, and it turns around again at $t = 3$~s. Finally, it speeds up in the positive direction.
]

#zu([4.1], fig41, [The position (top), velocity (middle), and acceleration (bottom) for $x = t^3 - 6 t^2 + 9 t$. The velocity is the slope of the position graph, and the acceleration is the slope of the velocity graph. The words at the top show the intervals of speeding up and slowing down, which follow from the signs of $v$ and $a$. The position graph is concave down for $t < 2$, where $a < 0$, and concave up for $t > 2$, where $a > 0$.])

#part[When the velocity depends on the position]

#step(4, [Differentiate through the position])[
  Sometimes we know the velocity not as a function of time but as a function of where the object is, $v = V(x)$. A braking car is one example. In this case, the velocity at time $t$ is $v(t) = V(x(t))$, a composite function with the outer function $V$ and the inner function $x(t)$. By the chain rule,
  $ a = (dif v) / (dif t) = (dif V) / (dif x) dot (dif x) / (dif t) = v (dif V) / (dif x), $
  so we can find the acceleration even if we do not know $x(t)$. Here $v$ has the same value as $V(x)$ at the current position $x$. So we can also write the acceleration as $a = V (dif V \/ upright(d) x)$, an expression in $x$ alone.
]

#readeq[
  - #strong[Meaning]: The factor $dif V \/ upright(d) x$ tells us how the velocity changes as the object moves forward. Multiply it by $v$, how fast the object moves forward, and you get the change in velocity per unit time, which is the acceleration.
  - #strong[Sign]: If the object moves in the positive direction ($v > 0$) and its velocity becomes smaller as it moves forward ($dif V \/ upright(d) x < 0$), then $a < 0$.
  - #strong[Units]: The unit of $v$ is m/s, and the unit of $dif V \/ upright(d) x$ is (m/s)/m $=$ 1/s, so the unit of $a$ is m/s².
  - #strong[Check]: If $V$ is constant, then $dif V \/ upright(d) x = 0$ and $a = 0$. If $V = sqrt(2 a_0 x)$ (where $a_0$ is a positive constant), then $a = sqrt(2 a_0 x) dot a_0 \/ sqrt(2 a_0 x) = a_0$. This agrees with $v^2 = 2 a_0 x$ from high school physics, which holds for a constant acceleration $a_0$.
]

#example(title: [A braking car])[
  A car was moving at 20 m/s when the driver braked. At a distance $x$ from the point where the braking started, the velocity was $V(x) = sqrt(400 - 8 x)$ ($0 <= x <= 50$, $V$ in m/s, $x$ in m). Set $u = 400 - 8 x$. Then $dif u \/ upright(d) x = -8$. By Step 5 of Section 3, the derivative of $sqrt(u)$ with respect to $u$ is $1 \/ (2 sqrt(u))$, so the chain rule gives
  $ (dif V) / (dif x) = 1 / (2 sqrt(400 - 8 x)) dot (-8) = - 8 / (2 sqrt(400 - 8 x)). $
  Therefore
  $ a = V (dif V) / (dif x) = sqrt(400 - 8 x) dot (- 8 / (2 sqrt(400 - 8 x))) = -4 space "m/s"^2. $
  The acceleration is constant, and it points opposite to the direction of motion. The car stops when $400 - 8 x = 0$, that is, at $x = 50$~m. If we square $V(x)$, we get
  $ V^2 = 400 - 8 x. $
  This is the same as the formula $v^2 - v_0^2 = 2 a x$ from high school physics with $v_0 = 20$ and $a = -4$.
]

#stuck[
  #qa(
    [At $x = 50$~m, where the car stops, $V = 0$. Does this mean that the formula $a = V (dif V \/ upright(d) x)$ from Step 4 gives $a = 0$ there?],
    [No. At $x = 50$~m the denominator $sqrt(400 - 8 x)$ becomes 0, so we cannot use the formula from Step 4 at that point. We look at the motion as a function of time instead. It is the formula $x = v_0 t + (1 \/ 2) a t^2$ from high school physics with $v_0 = 20$ and $a = -4$:
    $ x(t) = 20 t - 2 t^2 quad (0 <= t <= 5). $
    To check this, note that $dif x \/ upright(d) t = 20 - 4 t$. For $t <= 5$, this agrees with
    $ V(x(t)) = sqrt(400 - 160 t + 16 t^2) = sqrt((20 - 4 t)^2) = 20 - 4 t. $
    For $t < 5$~s, we have $a = -4 space "m/s"^2$. After the car stops, it does not move, so $a = 0$. At $t = 5$~s, the instant when the car stops, the acceleration jumps from $-4$ to 0, so it has no single value at that instant. In the same way, in Problem 2.3 of Section 2, the velocity had no single value at the instant when the graph had a corner.],
  )
]

#summary[The acceleration is the derivative of the velocity, that is, the second derivative of the position, $a = upright(d)^2 x \/ upright(d) t^2$. Its unit is m/s². An object speeds up if $v a > 0$ and slows down if $v a < 0$.]

#part[Problems]

#exercise([4.1])[
  An object moves along a straight line, and its position is $x(t) = 2 t^3 - 9 t^2 + 12 t$ ($0 <= t <= 3$, $x$ in m, $t$ in s).
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the velocity $v(t)$ and the acceleration $a(t)$. Then give the value of $a(0)$ with its unit, and explain in words what this value means.],
    [(2) Find the times at which the object turns around and its positions at those times.],
    [(3) Find the intervals in which the object is speeding up and the intervals in which it is slowing down.],
    [(4) In which interval is the $x$-$t$ graph concave down, and in which interval is it concave up? Also find the time at which the bending changes from one to the other, and the position at that time.],
  )
]

#exercise([4.2])[
  Each expression below gives the position as a function of time ($t >= 0$, $x$ in m, $t$ in s). Find the velocity and the acceleration.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) $x = t^4 - 2 t^2$],
    [(2) $x = 1 \/ (1 + t)$],
    [(3) $x = sqrt(1 + t^2)$. Also, what happens to the velocity as $t$ becomes larger and larger? What happens to the acceleration?],
  )
]

#exercise([4.3])[
  A car starts from rest. At a distance $x$ from its starting point, its velocity is $V(x) = 2 sqrt(x)$ ($V$ in m/s, $x$ in m).
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the acceleration by the method of Step 4 (for $x > 0$).],
    [(2) Show that $x(t) = t^2$ describes this motion by checking that $dif x \/ upright(d) t = V(x(t))$ (for $t > 0$). Then differentiate $x(t)$ twice, and check that the result agrees with your answer to (1).],
  )
]

#deepdive[
  We can keep differentiating the position. The derivative of the acceleration, $dif^3 x \/ upright(d) t^3$, is called the jerk. The magnitude of the acceleration is not the only thing that makes a ride in an elevator or a train uncomfortable. It also matters how suddenly the acceleration changes, that is, how large the jerk is. For this reason, designers keep the jerk small as well. However, the laws of motion (Section 7 of this volume, “The Laws of Motion”) contain derivatives only up to the acceleration. The jerk does not appear in them. So, if the force on an object is a smooth function of position, velocity, and time, the position and the velocity at one time determine all of the later motion. In Section 8 of this volume, “Integrating the Equation of Motion,” we check this in two cases: when the force is constant, and when it depends only on time.
]

#part[Topics and references]

#clear-check(
  ([Differentiate the velocity to find the acceleration, and say what the unit m/s² means], [Step 1, the definition of acceleration, the example “The acceleration of the cart,” Problem 4.1(1)]),
  ([Differentiate the position twice to find the acceleration, and connect it with the way an $x$-$t$ graph bends], [Step 2, Figure 4.1, Problems 4.1(4) and 4.2]),
  ([Decide from the signs of $v$ and $a$ in which intervals an object speeds up and in which it slows down], [Step 3, Figure 4.1, Problems 4.1(2) and 4.1(3)]),
  ([Find the acceleration from $a = V (dif V \/ upright(d) x)$ when the velocity is a function of position], [Step 4, the example “A braking car,” Problem 4.3]),
)

#nextsec([Section 5: Integrals])[
  So far we have moved in the direction of differentiation, from position to velocity and from velocity to acceleration. But in physics we usually want to go the other way. When we have found the acceleration from the force, we need to find the velocity and the position from it. For this we need a tool that follows differentiation backward: the integral.
]
