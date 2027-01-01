#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 1.1: an origin and a positive direction on a straight road
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((-4.6, 0), (4.8, 0), stroke: (paint: c.sub, thickness: 0.8pt), mark: (end: "stealth", fill: c.sub, scale: 0.5))
  content((4.9, 0), anchor: "west", lab[$x$])
  for k in range(-4, 5) {
    line((k, -0.08), (k, 0.08), stroke: (paint: c.sub, thickness: 0.6pt))
  }
  for (k, t) in ((-3, [$-30$]), (-2, [$-20$]), (-1, [$-10$]), (1, [$10$]), (2, [$20$]), (3, [$30$])) {
    content((k, -0.3), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
  }
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((0, -0.3), anchor: "north", lab[origin O])
  rect((2.6, 0.12), (3.4, 0.48), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt), radius: 2pt)
  circle((3, 0.3), radius: 0.05, fill: c.blue, stroke: none)
  content((3, 0.62), anchor: "south", lab(fill: c.blue)[car ($x = 30$~m)])
  circle((-2, 0.3), radius: 0.12, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  content((-2, 0.55), anchor: "south", lab(fill: c.orange)[person ($x = -20$~m)])
  content((-4.5, -0.8), anchor: "north-west", lab(fill: c.sub)[west])
  content((4.7, -0.8), anchor: "north-east", lab(fill: c.sub)[east (positive direction)])
})

// Figure 1.2: the graph of x(t) = 4t - t^2
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.0
  let sy = 0.75
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.3, 0), (5.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.6), (0, 4.0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$ (s)])
  content((0, 4.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$ (m)])
  for k in (1, 2, 3, 4) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    if k == 4 {
      content((k * sx - 0.06, -0.12), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$#k$])
    } else {
      content((k * sx, -0.15), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
    }
  }
  for k in (1, 2, 3, 4) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  curve(t => (t * sx, (4 * t - t * t) * sy), 0, 4.4, stroke: (paint: c.blue, thickness: 1.4pt))
  for t in (0, 1, 2, 3, 4) {
    let x = 4 * t - t * t
    circle((t * sx, x * sy), radius: 0.06, fill: c.blue, stroke: none)
  }
  line((2 * sx, 0), (2 * sx, 4 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((2 * sx + 0.1, 4 * sy + 0.15), anchor: "south-west", lab(fill: c.orange)[turns around ($t = 2$~s, $x = 4$~m)])
  content((4.4 * sx + 0.05, (4 * 4.4 - 4.4 * 4.4) * sy), anchor: "west", lab(fill: c.blue)[$x = 4 t - t^2$])
})

#opener(no: 1, title: [Position and Time], subtitle: [Write a motion as a function])

#goals(
  [Choose an origin and a positive direction on a straight line, describe the position of an object by a number $x$ with a sign, and write it as a function $x(t)$ of time $t$],
  [Find the #strong[displacement] between two times from the position function],
  [Explain the difference between displacement and distance traveled, and calculate both for a motion that changes direction],
)

#prereq[High school math (functions and graphs, completing the square) and high school physics (motion along a straight line). All of these are reviewed in the Background box below.]

#part[Context]

One goal of physics is to predict, by calculation, how things will move. When and where will a thrown ball land? Where will a braking car stop? Before we can make such predictions, we must write the motion itself in a form that we can calculate with.

In this volume we consider only motion along a straight line (motion in one dimension). To describe such a motion, it is enough to say where the object is at each time. We describe “when” by a number $t$, the time, and “where” by a number $x$, the position. Each value of $t$ determines one value of $x$, so we can write this relation as a function $x(t)$. The first derivative of $x(t)$ gives velocity. Differentiating $x(t)$ twice gives acceleration. Integration with initial conditions recovers position.

#recall(src: [high school math and high school physics])[
  - Function: a rule that gives exactly one output number for each input number. To draw its graph, we put the input on the horizontal axis and the output on the vertical axis, and plot the points.
  - Number line: once we choose an origin, a positive direction, and a unit of length on a straight line, each point on the line is described by one number (positive, 0, or negative).
  - Motion along a straight line (high school physics): an object that moves at a constant speed $v$ travels a distance $v t$ in a time $t$.
  - Completing the square: rewriting a quadratic expression in a form that uses $(t - p)^2$, as in $t^2 - 4 t = (t - 2)^2 - 4$. The square $(t - p)^2$ is 0 at $t = p$ and positive for every other $t$. So this form shows the value of $t$ at which the quadratic expression is largest (or smallest).
]

#part[Describing a position by a number]

#step(1, [Choose an origin and a positive direction])[
  Think of a car on a straight road. We choose one point on the road and call it the #strong[origin] O. There are two directions along the road, and we choose one of them as the positive direction. In Figure 1.1, the origin is the black dot on the road, and the positive direction is east.

  Now we can describe every point on the road by its distance from the origin, with a sign attached. Points east of the origin are positive, and points west of it are negative. We call this number the #strong[position] of the point and write it as $x$. Its unit is the meter (m). For example, a car 30 m east of the origin has the position $x = 30$~m, and a person 20 m west of the origin has the position $x = -20$~m.

  A car has a length, so we choose one point in the body of the car (in Figure 1.1, the point at its center). The position of this point is what we call the position of the car. When a car drives straight, every part of its body moves in the same way. So the motion is the same whichever point we choose.
]

#zu([1.1], fig11, [Once we choose an origin O and a positive direction (east) on a straight road, a number $x$ with a sign describes each point on the road. It is positive east of the origin and negative west of it. The numbers on the scale are in m. The dot in the car is the point whose position we use as the position of the car.])

#step(2, [Choose the instant $t = 0$])[
  We choose an origin for time in the same way. Let $t = 0$ be the instant when we start a stopwatch. We measure how many seconds (s) have passed since that instant, and we call this number the #strong[time] $t$. Times before the start are negative numbers. For example, $t = -3$~s is 3 s before we start the stopwatch.
]

Choose any one time $t$. At that time, the car is in only one place. It is never in two places at the same instant. So the position $x$ is a function of the time $t$.

#definition(title: [Definition: Position as a function of time])[
  We write $x(t)$ for the position of an object at time $t$. We treat $x(t)$ as a function: each time determines one position. We call it the #strong[position as a function of time], or the position function for short. A graph with $t$ on the horizontal axis and $x$ on the vertical axis is called an $x$-$t$ graph.
]

Here, the $(t)$ in $x(t)$ does not mean “multiply $x$ by $t$.” It means “the value of $x$ at time $t$.” For example, $x(3)$ is the position at time 3 s.

Suppose, for example, that a car drives east at a constant speed of 3 m/s, and that at $t = 0$ it is at $x = 2$~m. In the $t$ seconds from $t = 0$ to time $t$, the car travels $3 t$ meters. Therefore
$ x(t) = 2 + 3 t $
(here $x$ and $t$ are numbers measured in m and in s). We only added the starting position, 2 m, to the formula “distance traveled $= v t$” from high school physics. But once the motion is written this way, we can calculate the position at any time right away: $x(0) = 2$, $x(1) = 5$, and $x(4) = 14$.

#example(title: [A motion that changes direction])[
  A cart is pushed up a smooth, frictionless incline and released. It gradually slows down, stops for an instant, and then comes back down. Let the positive direction be up the incline. Let $t = 0$ be the instant when the cart is released, and let the origin be the point where it is released. For one such cart, the position was
  $ x(t) = 4 t - t^2 quad (0 <= t <= 4) $
  ($x$ in m, $t$ in s). The table shows the values at several times.

  #table(columns: 6, align: center, inset: (x: 8pt, y: 5pt), stroke: 0.5pt + c.sub,
    [$t$ (s)], [0], [1], [2], [3], [4],
    [$x$ (m)], [0], [3], [4], [3], [0],
  )

  The position $x$ increases until $t = 2$~s and then decreases. The cart turns around at $t = 2$~s, at $x = 4$~m, and it returns to its starting point at $t = 4$~s (Figure 1.2). We can also check this with the formula. Completing the square gives
  $ x(t) = 4 t - t^2 = -(t^2 - 4 t) = -((t - 2)^2 - 4) = 4 - (t - 2)^2. $
  (Since $(t - 2)^2 = t^2 - 4 t + 4$, the expression $t^2 - 4 t$ is smaller than $(t - 2)^2$ by 4, so we can write it as $(t - 2)^2 - 4$.) The square $(t - 2)^2$ is 0 at $t = 2$ and positive at every other time. So $x$ is largest at $t = 2$, and its value there is 4 m.
]

#zu([1.2], fig12, [The $x$-$t$ graph of $x(t) = 4 t - t^2$. The dots are the values in the table. The cart turns around at $t = 2$~s, at $x = 4$~m, and returns to its starting point $x = 0$ at $t = 4$~s. If the same formula continued to hold after $t = 4$~s, $x$ would become negative (the cart would go down past its starting point).])

Where an $x$-$t$ graph goes up to the right, the object is moving in the positive direction. Where the graph goes down to the right, the object is moving in the negative direction. The steeper the graph, the faster the object is moving.

#part[Displacement and distance traveled]

Next, we need a quantity that tells us how much the position of an object has changed during some interval of time.

#definition(title: [Definition: Displacement])[
  The #strong[displacement] from time $t_1$ to time $t_2$ is the later position minus the earlier position:
  $ Delta x = x(t_2) - x(t_1). $
  The symbol $Delta$ (the Greek letter delta) stands for the difference “later value $-$ earlier value.” The two letters $Delta x$ together stand for one quantity. They do not mean $Delta$ multiplied by $x$.
]

#readeq[
  - #strong[Meaning]: This is how far the position has shifted from $t_1$ to $t_2$, and in which direction. It does not depend on how the object moved in between. Only the first and last positions matter.
  - #strong[Sign]: If $Delta x > 0$, the last position is on the positive side of the first position. If $Delta x < 0$, it is on the negative side.
  - #strong[Units]: The unit is m, the same as for the position.
  - #strong[Check]: If the object has come back to its starting point, then $x(t_2) = x(t_1)$, so $Delta x = 0$.
]

For the cart in the example, the displacement from $t = 0$ to $t = 2$~s is $x(2) - x(0) = 4 - 0 = 4$~m. The displacement from $t = 2$~s to $t = 4$~s is $x(4) - x(2) = 0 - 4 = -4$~m. The displacement over the whole time from $t = 0$ to $t = 4$~s is $x(4) - x(0) = 0$~m. If we add the displacements of the two intervals, we get the same answer: $4 + (-4) = 0$. The reason is that a displacement is “later value $-$ earlier value.” When we join the two intervals, the value in the middle cancels:
$ (x(4) - x(2)) + (x(2) - x(0)) = x(4) - x(0). $

The length that the cart actually moved is different. It moved 4 m on the way up and 4 m on the way down, which is 8 m in total. When we add up the lengths moved in this way, without regard to direction, the total is called the #strong[distance traveled]. The distance traveled is never negative. If the object does not change direction, the distance traveled is equal to $|Delta x|$. If the object changes direction, the distance traveled is greater than $|Delta x|$.

To calculate the distance traveled, split the time at the instants when the object turns around, and add the absolute values of the displacements in the separate intervals. This works because, in an interval where the object does not change direction, the distance traveled is equal to the absolute value of the displacement.

#misread[
  “If the displacement is 0, the object did not move during that time.” The cart in the example moved 8 m from $t = 0$ to $t = 4$~s, but its displacement is 0. The displacement gives only the difference between the first and last positions. It does not tell us how the object moved in between.
]

#stuck[
  #qa(
    [If we choose a different origin or a different positive direction, the formula for $x(t)$ changes, even though the motion is the same. Do the physical results change too?],
    [No, they do not. Suppose we shift the origin by 5 m in the positive direction. Then the new position $x'$ is smaller than the old position $x$ by 5 at every time: $x' = x - 5$. But the displacement is
      $ x'(t_2) - x'(t_1) = (x(t_2) - 5) - (x(t_1) - 5) = x(t_2) - x(t_1), $
      which is the same as before. If we reverse the positive direction, then $x' = -x$, and only the sign of the displacement changes. This is only another way of saying the same thing: “4 m to the west” becomes “$-4$~m to the east.” Wherever we put the origin, and whichever direction we call positive, we are writing the same motion with different numbers. So you may choose whatever makes the calculation easiest.],
  )
]

#summary[The position is the distance from the origin with a sign, written as a function of time, $x(t)$. The displacement is the last position minus the first. The distance traveled is the total length moved.]

#part[Problems]

#exercise([1.1])[
  An object moves along a straight line, and its position is $x(t) = 1 + 2 t - t^2$ ($x$ in m, $t$ in s).
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the positions at $t = 0, 1, 2, 3$~s. Then sketch the rough shape of the $x$-$t$ graph.],
    [(2) Find the displacement from $t = 0$ to $t = 3$~s.],
    [(3) Complete the square to find the time at which the object turns around and its position at that time. Then find the distance traveled from $t = 0$ to $t = 3$~s. Explain why the distance traveled is different from the magnitude of the displacement in (2).],
  )
]

#exercise([1.2])[
  A person ran, stood still, and walked along a straight road (east is the positive direction, $x$ in m, $t$ in s). For $0 <= t <= 2$, the position was $x = 3 t$. For $2 <= t <= 4$, it was $x = 6$ (standing still). After that, for $4 <= t <= 8$, the person walked west at a constant speed of 2 m/s.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Write the position $x$ for $4 <= t <= 8$ as a formula in $t$. Find the positions at $t = 2, 4, 8$~s. At each time where two formulas meet, check that both give the same value.],
    [(2) Find the displacement and the distance traveled from $t = 0$ to $t = 8$~s.],
    [(3) Shift the origin 6 m to the east, and make west the positive direction. What is the displacement in (2) when you use this new position $x'$? Give a reason for your answer.],
  )
]

#deepdive[
  In this volume we consider only motion along a straight line. For motion in space, we describe the position by a set of three numbers (a position vector), $bold(r)(t) = (x(t), y(t), z(t))$, and the displacement also becomes a vector, $Delta bold(r)$. (For motion in a plane, the set has two numbers.) We study this description in Section 4 of Volume 4, “Position, Velocity, and Acceleration Vectors.” If you look at one component at a time, you can use the ideas of this volume exactly as they are.
]

#part[Topics and references]

#clear-check(
  ([Choose an origin and a positive direction, and describe a position on a straight line by a number with a sign], [Step 1, Figure 1.1, Notes, Problem 1.2(3)]),
  ([Write the position as a function of time, $x(t)$, and make a table and a graph of it], [Step 2, the definition of position as a function of time, the example “A motion that changes direction,” Problems 1.1(1) and 1.2(1)]),
  ([Calculate the displacement as $x(t_2) - x(t_1)$, and state what its sign means], [The definition of displacement, Reading the equation, Problem 1.1(2)]),
  ([Calculate the distance traveled by splitting the motion at the times when the object turns around], [Displacement and distance traveled, Common misconception, Problems 1.1(3) and 1.2(2)]),
)

#nextsec([Section 2: Velocity and Derivatives])[
  We saw that the steeper the $x$-$t$ graph, the faster the object moves. In the next section we define this “slope” as a limit. We start from the average velocity between two times, and then let the time interval go to 0. The limit is the velocity, and the tool for calculating it is the derivative.
]
