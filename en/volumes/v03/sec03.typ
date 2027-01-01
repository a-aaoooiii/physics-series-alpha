#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 3.1
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.15, 2.0)
  xy-axes(x0: 0, x1: 4.2, y0: 0, y1: 1.3, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (), xl: [$t \/ tau$], yl: [$v$])
  line((0, sy), (4.2 * sx, sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line((0, 0), (1.3 * sx, 1.3 * sy), stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  fplot(tt => 1 - calc.exp(-tt), 0, 4.2, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  line((sx, 0), (sx, (1 - calc.exp(-1)) * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  circle((sx, (1 - calc.exp(-1)) * sy), radius: 0.05, fill: c.blue, stroke: none)
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$v_t$])
  content((-0.12, (1 - calc.exp(-1)) * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$0.63 v_t$])
  line((-0.06, (1 - calc.exp(-1)) * sy), (0.06, (1 - calc.exp(-1)) * sy), stroke: (paint: c.sub, thickness: 0.5pt))
  content((1.32 * sx + 0.08, 1.3 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$v = g t$ (no drag)])
  content((4.2 * sx, 1 * sy + 0.08), anchor: "south-east", lab(size: 8pt, fill: c.sub)[terminal velocity])
})

// Figure 3.2
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.15, 2.0)
  xy-axes(x0: 0, x1: 4.2, y0: 0, y1: 1.25, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (1,), xl: [$g t \/ v_t$], yl: [$v \/ v_t$])
  line((0, sy), (4.2 * sx, sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  fplot(tt => 1 - calc.exp(-tt), 0, 4.2, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  fplot(tt => calc.tanh(tt), 0, 4.2, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 1.3pt, dash: "dashed"))
  line((2.0 * sx, 0.55 * sy), (2.35 * sx, 0.55 * sy), stroke: (paint: c.red, thickness: 1.3pt, dash: "dashed"))
  content((2.42 * sx, 0.55 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[drag proportional to the square of the speed])
  line((2.0 * sx, 0.3 * sy), (2.35 * sx, 0.3 * sy), stroke: (paint: c.blue, thickness: 1.3pt))
  content((2.42 * sx, 0.3 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[drag proportional to the speed])
})


#opener(no: 3, title: [Motion with Drag], subtitle: [In air or water, the speed approaches a constant value])

#goals(
  [Distinguish a #strong[drag force] proportional to the speed from one proportional to the square of the speed, and set up the equation of motion],
  [Use separation of variables to find the speed of an object that falls with drag, and find its #strong[terminal velocity] and the time scale for approaching it],
  [Find the speed and the distance traveled of an object that moves horizontally with drag, and tell whether that distance is limited],
)

#prereq[Section 2 (separation of variables, constant solutions, the equation for the temperature of a cooling object); Volume 1, Section 7 (the equation of motion); Volume 1, Section 9 (work and kinetic energy); Volume 2, Section 2 (the exponential function, the natural logarithm); Volume 2, Section 4 (the linear approximations of $upright(e)^x$ and $ln (1 + x)$); Volume 2, Section 7 (hyperbolic functions); Volume 2, Section 8 (the estimate of air resistance). We also use partial fractions from high school math (reviewed in the Background box below).]

#part[Context]

In Section 8 of Volume 2 we made an order-of-magnitude estimate for a falling raindrop. When its speed reaches a few meters per second, the air resistance becomes about as large as gravity. Without air resistance, a raindrop that has fallen from a height of 1000 m would be moving at 140 m/s. Real raindrops come down at a much lower, nearly constant speed.

When an object moves through air or water, the resistance of the air or water around it depends on the speed of the object. Suppose that an object feels this resistance together with a constant force such as gravity. Then the equation of motion is a first-order differential equation for the velocity $v$, and we can solve it with the separation of variables from Section 2. In this section we use equations to follow two motions. We see how the speed of a falling object approaches a constant value, and how far an object goes when it slides horizontally.

#recall(src: [Section 2; Volume 1, Section 9; Volume 2, Sections 7 and 8; high school math])[
  - Separation of variables (Section 2): we can solve $dif v \/ upright(d) t = f(t) g(v)$ by $integral dif v \/ g(v) = integral f(t) dif t + C$. If $g(v_0) = 0$, there is also the constant solution $v = v_0$.
  - Estimate of air resistance (Volume 2, Section 8): consider a fast object, for which the stickiness of the air has no effect. Dimensional analysis shows that the magnitude of the air resistance is about $rho r^2 v^2$. Here $rho$ is the density of the air, that is, the mass of air per 1 m³, and $r$ is the radius of the object.
  - Hyperbolic functions (Volume 2, Section 7): the function $tanh x = (upright(e)^x - upright(e)^(-x)) \/ (upright(e)^x + upright(e)^(-x))$ is 0 at $x = 0$ and approaches 1 as $x -> infinity$.
  - Partial fractions (high school math): when $a != 0$, we can split the following fraction into two. (To check this, write the right-hand side over a common denominator.)
    $ 1 / (a^2 - v^2) = 1 / (2 a) (1 / (a - v) + 1 / (a + v)). $
  - Work (Volume 1, Section 9): the work done by a force $F$ from time $t_1$ to time $t_2$ is $integral_(t_1)^(t_2) F v dif t$. The work done by the net force equals the change in the kinetic energy.
]

#part[The drag force and a falling object]

#definition(title: [Definition: Drag force])[
  An object that moves through a fluid such as air or water feels a force from the fluid in the direction opposite to its velocity. This force is called the #strong[drag force]. Its magnitude depends on the speed of the object. We often use the following two forms, in which the magnitude is proportional to the speed or to the square of the speed:
  $ F = -b v quad "(speed)," quad quad F = -c v |v| quad "(square of the speed)." $
  Here $b$ and $c$ are positive constants. They are determined by the size and shape of the object and by the fluid around it.
]

The form proportional to the speed fits small objects, such as fog droplets and grains of dust, and objects that move slowly through thick, sticky oil. The form proportional to the square of the speed fits objects that move fast and push the air out of their way, such as balls, raindrops, and people. We write $-c v |v|$ so that the force is always opposite to the velocity and has magnitude $c v^2$, whichever direction $v$ has.

#step(1, [Falling with a drag force proportional to the speed])[
  Let downward be the positive direction, and release an object of mass $m$ from rest. The forces on the object are gravity, $m g$, and the drag force, $-b v$, so the equation of motion is
  $ m (dif v) / (dif t) = m g - b v. $
  The right-hand side is a function of $v$ only, and it is 0 when $v = m g \/ b$. So we set $v_t = m g \/ b$. Then the right-hand side can be written as $-b (v - v_t)$, and we have
  $ (dif v) / (dif t) = - b / m (v - v_t). $
  This equation has the same form as the equation for the temperature of a cooling object in Section 2 (now $T$ is $v$, $T_s$ is $v_t$, and $k$ is $b \/ m$). As in Section 2, we divide both sides by $v - v_t$ and integrate with respect to $t$. Including the constant solution $v = v_t$, we get $v - v_t = D upright(e)^(-b t \/ m)$, where $D$ is a constant. From $v(0) = 0$ we have $D = -v_t$, so
  $ v(t) = v_t (1 - upright(e)^(-t \/ tau)), quad tau = m / b. $
]

#definition(title: [Definition: Terminal velocity])[
  When an object falls with a drag force, its speed approaches a constant value $v_t$ as time passes. This value is called the #strong[terminal velocity]. At the terminal velocity, the drag force and gravity balance, and the net force is 0. For a drag force proportional to the speed, $v_t = m g \/ b$.
]

#readeq[
  - #strong[Meaning]: At first the object is accelerated by gravity alone. As the object gets faster, the drag force grows and the acceleration becomes smaller. The speed approaches $v_t$ but never reaches it.
  - #strong[Sign]: While $v < v_t$, we have $dif v \/ upright(d) t > 0$, and the object speeds up. If we throw the object downward faster than $v_t$, then $dif v \/ upright(d) t < 0$, and the speed approaches $v_t$ from above.
  - #strong[Units]: The unit of $b$ is $"N/(m/s)" = "kg/s"$. So the unit of $tau = m \/ b$ is s, and the unit of $v_t = m g \/ b$ is m/s.
  - #strong[Check]: When $t$ is much smaller than $tau$, we can use $upright(e)^(-t \/ tau) approx 1 - t \/ tau$ (Volume 2, Section 4). Then $v approx v_t t \/ tau = g t$, which agrees with a fall without drag.
]

#zu([3.1], fig31, [The speed of an object that falls with a drag force proportional to the speed (blue). At first the speed increases with the same slope as $v = g t$ (orange dashed line). At time $tau = m \/ b$ it reaches about 63% of the terminal velocity. After that, it approaches the terminal velocity (gray dashed line).])

At time $tau$ the speed is $v_t (1 - upright(e)^(-1)) approx 0.63 v_t$. At $3 tau$ it is about 95% of $v_t$, and at $5 tau$ it is about 99%. We call $tau$ the time scale for approaching the terminal velocity: it tells us roughly how long the approach takes (Figure 3.1).

#part[A drag force proportional to the square of the speed]

#step(2, [Falling with a drag force proportional to the square of the speed])[
  When the object falls downward ($v >= 0$), the drag force is $-c v^2$, so the equation of motion is
  $ m (dif v) / (dif t) = m g - c v^2. $
  The terminal velocity is the speed that makes the right-hand side 0, so $v_t = sqrt(m g \/ c)$. If we write $c = m g \/ v_t^2$, the right-hand side becomes $(m g \/ v_t^2)(v_t^2 - v^2)$. We release the object from rest ($v(0) = 0$). While $0 <= v < v_t$, we can separate the variables. We integrate over the time from 0 to $t$ and over the speed from 0 to $v$:
  $ integral_0^v (dif v') / (v_t^2 - v'^2) = g / v_t^2 t. $
  On the left-hand side, we split the integrand into partial fractions and integrate:
  $ 1 / (2 v_t) [ln (v_t + v') - ln (v_t - v')]_0^v = 1 / (2 v_t) ln (v_t + v) / (v_t - v). $
  So $ln ((v_t + v) \/ (v_t - v)) = 2 g t \/ v_t$. Now set $s = g t \/ v_t$ and solve for $v$. From $(v_t + v) = (v_t - v) upright(e)^(2 s)$ we get
  $ v = v_t (upright(e)^(2 s) - 1) / (upright(e)^(2 s) + 1) = v_t tanh (g t) / v_t. $
  (If we divide the numerator and the denominator by $upright(e)^s$, we get the definition of $tanh s$.)
]

The time scale is now $v_t \/ g$. The scale $v_t \/ g$ is the time at which the quantity $g t \/ v_t$ inside the $tanh$ becomes 1. When $t = v_t \/ g$, the speed is $v = v_t tanh 1 approx 0.76 v_t$, and when $t = 3 v_t \/ g$, it is $0.995 v_t$. For a drag force proportional to the speed, we can use $v_t = m g \/ b$ to write the time scale $tau = m \/ b$ as $v_t \/ g$, too. Figure 3.2 compares the two kinds of drag force. In both cases the speed is measured in units of the terminal velocity $v_t$, and the time in units of the time scale $v_t \/ g$. A drag force proportional to the square of the speed has almost no effect while the object is slow. So at first the object speeds up more quickly than it would with drag proportional to the speed. After that, it approaches the terminal velocity rapidly.

#zu([3.2], fig32, [How the speed changes, in units of the terminal velocity $v_t$ and the time scale $v_t \/ g$. For drag proportional to the speed (blue), the curve is $1 - upright(e)^(-g t \/ v_t)$. For drag proportional to the square of the speed (red dashed line), it is $tanh(g t \/ v_t)$.])

#example(title: [The terminal velocity of a raindrop])[
  To find the mass of a raindrop of radius $r = 1.0$~mm, we multiply the density of water, $1.0 times 10^3 space "kg/m"^3$, by the volume of a sphere, $(4 \/ 3) pi r^3$. This gives $m approx 4.2 times 10^(-6)$~kg. For a water drop of this size, the drag force from the air is described well by the form proportional to the square of the speed, $-c v |v|$. Experiments give $c approx 0.8 rho r^2$, where $rho approx 1.2 space "kg/m"^3$ is the density of air. Since $c approx 0.8 times 1.2 times (1.0 times 10^(-3))^2 approx 9.6 times 10^(-7)$~kg/m,
  $ v_t = sqrt((m g) / c) approx sqrt((4.2 times 10^(-6) times 9.8) / (9.6 times 10^(-7))) approx 6.5 "m/s". $
  This agrees well with the order-of-magnitude estimate in Section 8 of Volume 2 (about 6 m/s). The time scale is $v_t \/ g approx 0.67$~s, so the raindrop almost reaches its terminal velocity in less than 2 s. Even when it falls from a height of 1000 m, it spends most of the time falling at about 6.5 m/s.
]

#part[Moving horizontally and coming to a stop]

#step(3, [Slowing to a stop with a drag force proportional to the speed])[
  A boat with its engine off starts to glide over a horizontal water surface at speed $v_0$. Suppose that the only horizontal force on the boat is the drag force from the water, $-b v$. Then $m (dif v \/ upright(d) t) = -b v$, and just as in Section 2,
  $ v(t) = v_0 upright(e)^(-t \/ tau), quad tau = m / b. $
  The speed approaches 0 but never becomes 0. Even so, the distance traveled is
  $ x(t) = integral_0^t v_0 upright(e)^(-t' \/ tau) dif t' = v_0 tau (1 - upright(e)^(-t \/ tau)), $
  which does not exceed $v_0 tau$ even as $t -> infinity$. The boat almost stops a little short of the distance $v_0 tau$.
]

We calculate the work that the drag force does during this motion, using $b tau = m$:
$ integral_0^infinity (-b v) v dif t = -b v_0^2 integral_0^infinity upright(e)^(-2 t \/ tau) dif t = - (b v_0^2 tau) / 2 = - 1 / 2 m v_0^2. $
This shows that the drag force takes away all of the initial kinetic energy.

#misread[
  “If there is drag, the distance traveled is always limited.” With a drag force proportional to the speed, the speed never becomes 0, but the distance traveled does not exceed $v_0 tau$ (Step 3). Now consider an object that moves horizontally and feels only a drag force $-c v^2$, proportional to the square of the speed. The distance that this object travels grows without bound as time passes (Problem 3.3). The reason is that, as the object slows down, the drag force $c v^2$ decreases much faster than the speed $v$, until the drag force has almost no effect. For a real object, the drag force approaches the form proportional to the speed when the object becomes slow, so the distance traveled is limited. Both forms are approximations, and each one works only in a limited range of speeds.
]

#summary[The drag force is opposite to the velocity, and the speed of a falling object approaches the terminal velocity. For $-b v$, it is $v_t = m g \/ b$ (time scale $m \/ b$). For $-c v |v|$, it is $v_t = sqrt(m g \/ c)$.]

#part[Problems]

#exercise([3.1])[
  A fog droplet (radius 10 μm, mass $4.2 times 10^(-12)$~kg) is released from rest and falls with a drag force $-b v$, proportional to the speed. Use $b = 3.4 times 10^(-9)$~kg/s and $g = 9.8 space "m/s"^2$.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the terminal velocity and the time scale $tau$.],
    [(2) Find the time from the release until the speed reaches 90% of the terminal velocity.],
    [(3) About how many seconds does this droplet take to fall 1.0 m?],
  )
]

#exercise([3.2])[
  A skydiver (mass 70 kg) falls with a drag force from the air, $-c v |v|$, proportional to the square of the speed. Use $c = 0.25$~kg/m and $g = 9.8 space "m/s"^2$.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the terminal velocity. Give the answer in km/h as well.],
    [(2) Find the speed 10 s after the skydiver jumps.],
    [(3) When the parachute is open, $c = 30$~kg/m. Find the terminal velocity in this case.],
  )
]

#exercise([3.3])[
  An object moves on a horizontal surface and feels only a drag force $-c v^2$ ($v > 0$), proportional to the square of the speed.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Let $v(0) = v_0$. Derive $v(t) = v_0 \/ (1 + c v_0 t \/ m)$ by separation of variables.],
    [(2) Find the distance traveled up to time $t$. What happens to this distance as $t -> infinity$? Compare your answer with the case of a drag force proportional to the speed (Step 3).],
  )
]

#exercise([3.4])[
  We throw an object of mass $m$ straight up at speed $v_0$. The drag force is $-b v$. Set $v_t = m g \/ b$ and $tau = m \/ b$, and let upward be the positive direction.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Write the equation of motion, and show that the time taken to reach the highest point is $tau ln (1 + v_0 \/ v_t)$.],
    [(2) Suppose that $v_0$ is much smaller than $v_t$. Use $ln (1 + x) approx x$ to check that the time in (1) approaches $v_0 \/ g$, the value without drag.],
    [(3) Now suppose that the drag force is not $-b v$ but $-c v |v|$, proportional to the square of the speed. Write the equation of motion while the object goes up ($v > 0$), and the equation while it falls from the highest point ($v < 0$). Write each equation without $|v|$.],
  )
]

#deepdive[
  Which form fits better: the one proportional to the speed, or the one proportional to the square of the speed? The answer is determined by a single dimensionless number, which combines the size and speed of the object with the density and stickiness of the fluid. We study this number in Section 8 of Volume 59, “The Reynolds Number.” In Section 5 of Volume 4, “The Equation of Motion in Three Dimensions,” we study the motion of a ball that flies in three dimensions with a drag force.
]

#part[Topics and references]

#clear-check(
  ([Distinguish the two forms of the drag force, and set up the equation of motion], [The definition of the drag force and the paragraph after it, Steps 1 and 2, Problems 3.4(1) and 3.4(3)]),
  ([Find the speed, the terminal velocity, and the time scale of an object that falls with a drag force proportional to the speed], [Step 1, the definition of terminal velocity, Reading the equation, Figure 3.1, Problem 3.1]),
  ([Find the speed of an object that falls with a drag force proportional to the square of the speed], [Step 2, Figure 3.2, the example “The terminal velocity of a raindrop,” Problem 3.2]),
  ([Find the speed and the distance traveled of an object that moves horizontally, and tell whether the distance is limited], [Step 3, Common misconception, Problem 3.3]),
)

#nextsec([Section 4: First-Order Linear Differential Equations])[
  We solved the equation in Step 1, $dif v \/ upright(d) t + v \/ tau = g$, by separation of variables, because its right-hand side is a constant. If the pushing force changes with time, the right-hand side is a function of time, and we can no longer separate the variables. In the next section we learn how to solve an equation of this form by multiplying both sides by a well-chosen function.
]
