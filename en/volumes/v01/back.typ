#import "/en/template/physics.typ": *

#chapter(kind: "back", title: [End-of-Volume Problems])
#test-note[Solutions appear at the end of the Solutions book.]

#exercise([1], kind: [End-of-Volume Problem])[
  An object moves along a straight line, and its position is $x(t) = t^3 - 3 t$ ($t >= 0$, $x$ in m, $t$ in s).
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Simplify $(x(t + h) - x(t)) \/ h$ for $h != 0$, take the limit, and find the velocity $v(t)$ directly from the definition. Then find the acceleration $a(t)$.],
    [(2) Find the time at which the object turns around and its position at that time. Then find the displacement and the distance traveled from $t = 0$ to $t = 2$~s.],
    [(3) Find the time intervals in which the object is speeding up and in which it is slowing down. Also explain, in words and with equations, why the condition you used is correct.],
    [(4) Make a table of the positions at $t = 0, 1, 2$~s. The average velocity from $t = 0$ to 2 s is the slope of a line through two points on the $x$-$t$ graph. Which two points are they? For $t > 0$, is the $x$-$t$ graph concave down or concave up? Connect your answer with the sign of the acceleration that you found in (1).],
  )
]

#exercise([2], kind: [End-of-Volume Problem])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1) Differentiate $(2 t + 1) \/ \(t^2 + 1\)$ with respect to $t$.],
    [(2) Differentiate $t \(1 + t^2\)^(3 \/ 2)$ with respect to $t$.],
    [(3) In the chain rule, we multiply by the derivative of the inner function. Explain why, using the idea of a rate of change.],
  )
]

#exercise([3], kind: [End-of-Volume Problem])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Divide the interval $0 <= t <= 1$ into $n$ equal parts. Write $integral_0^1 t^2 dif t$ as the limit of a sum of rectangles, with the value at the left end of each part as the height. Use a formula for sums to write the sum as a formula in $n$, take the limit, and find the value.],
    [(2) When $F'(t) = f(t)$, we have $integral_a^b f(t) dif t = F(b) - F(a)$. Explain in words why this is true.],
  )
]

#exercise([4], kind: [End-of-Volume Problem])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1) Calculate $integral_0^1 t \(1 + t^2\)^3 dif t$ using integration by substitution.],
    [(2) Calculate $integral_0^1 t (1 - t)^3 dif t$ using integration by parts. Then check the result with the substitution $u = 1 - t$.],
  )
]

#exercise([5], kind: [End-of-Volume Problem])[
  A cart of mass 2 kg is at rest on a smooth, frictionless floor. We push it horizontally during the time $0 <= t <= 2$~s. The pushing force is $F(t) = 2 (2 - t)^2$ ($F$ in N, $t$ in s). It is 8 N at the start and becomes weaker and weaker. At $t = 2$~s it becomes 0, and the hand leaves the cart.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Integrate the equation of motion to find the velocity $v(t)$ and the position $x(t)$ for $0 <= t <= 2$ (take the starting point as the origin).],
    [(2) Explain how the cart moves after the hand leaves it. Give a reason for your answer.],
    [(3) Calculate the work done by the pushing force as $integral_0^2 F v dif t$, and check that it is equal to the kinetic energy at $t = 2$~s.],
    [(4) Find $x(2)$ again, this time with the formula that gives the position from the acceleration with a single integral, $x(t) = x_0 + v_0 t + integral_0^t (t - s) a(s) dif s$. Check that the result agrees with your answer to (1).],
  )
]

#exercise([6], kind: [End-of-Volume Problem])[
  Box A (4 kg, on the left) and box B (1 kg, on the right) are side by side on a smooth, frictionless floor, touching each other.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) We push B from the right with a force of 10 N to the left, and A and B move together. Find the acceleration and the magnitude of the force with which B pushes A.],
    [(2) Suppose that we push A from the left instead, with a force of 10 N to the right. What is the magnitude of the force with which A pushes B?],
    [(3) Explain why the force between the boxes has a different magnitude in (1) and in (2). Also, name one action–reaction pair in the case of (1).],
    [(4) In (1), A and B start from rest. Find their speed when they have moved 3 m together, in two ways, without finding the time. For the first way, derive the formula for motion under a constant force, $v^2 - v_0^2 = 2 a (x - x_0)$, by integrating the equation of motion, and use it. For the second way, use the work–energy theorem.],
  )
]

#exercise([7], kind: [End-of-Volume Problem])[
  An object of mass 1 kg moves along a straight line. The only force on it is a force with the potential energy $U(x) = x^4 - 2 x^2$ ($U$ in J, $x$ in m).
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the force $F(x)$. Then find the positions where the force is 0 and the value of $U$ at each of them.],
    [(2) The mechanical energy is $E = -0.5$~J, and the object is on the side $x > 0$. Find the range in which it can move (the turning points) and its greatest speed.],
    [(3) Find the range in which the object can move when $E = 0.5$~J. Use an energy diagram to explain how this case is different from (2).],
  )
]

#exercise([8], kind: [End-of-Volume Problem])[
  An object of mass $m$ is on a smooth, frictionless floor. It is attached to a spring with spring constant $k$ and moves along a straight line. Let $x = 0$ be the position of the object when the spring has its natural length.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Multiply the equation of motion by the velocity $v$, and integrate over time. Derive the work–energy theorem for the motion of the object from $x_1$ to $x_2$. Also state where you use integration by substitution, and how that step uses the fact that the force depends only on position.],
    [(2) Build the potential energy $U(x)$ from the spring force. The object is released from rest at $x = A$. Find its speed when it passes through $x = A \/ 2$. Then write the velocity on the way from $x = A$ to the origin as a function of position, $V(x)$. Check that the acceleration from $a = V (dif V \/ upright(d) x)$ agrees with the acceleration from the spring force.],
    [(3) Now suppose that there is friction on the floor, and that a friction force of constant magnitude $f$ acts opposite to the direction of motion ($f$ is a positive constant). Find the work done by the friction force while the object moves from $x = A$ to $x = A \/ 2$. Also find the speed when the object passes through $x = A \/ 2$. (Assume that the object does not stop before $x = A \/ 2$.) Finally, explain why we cannot use the conservation of mechanical energy in this case.],
  )
]

#chapter(kind: "back", title: [Symbols and Terms])

#glossary(
  ([position $x$], [The distance from the origin with a sign (unit:~m), on a straight line where we have chosen the origin and the positive direction], [Section 1]),
  ([position as a function of time $x(t)$], [The position of the object at time $t$. Each time gives exactly one position], [Section 1]),
  ([displacement $Delta x$], [$x(t_2) - x(t_1)$. The difference between the first and last positions. It does not depend on the motion in between], [Section 1]),
  ([distance traveled], [The total length of the motion, without regard to direction. Split the motion at the times when the object turns around, and add the parts], [Section 1]),
  ([average velocity $macron(v)$], [$Delta x \/ Delta t$. The slope of the line through two points on an $x$-$t$ graph], [Section 2]),
  ([limit $lim_(h -> 0)$], [The value that an expression approaches as $h$ gets closer and closer to 0 but is never set equal to 0], [Section 2]),
  ([velocity $v = upright(d) x \/ upright(d) t$], [The limit of the average velocity as the time interval goes to 0. The slope of the tangent line on an $x$-$t$ graph. Its magnitude $|v|$ is the speed], [Section 2]),
  ([speed $|v|$], [The magnitude of the velocity, without regard to direction], [Section 2]),
  ([derivative $f'(t) = upright(d) f \/ upright(d) t$], [$lim_(h -> 0) (f(t + h) - f(t)) \/ h$. Finding the derivative is called differentiation], [Section 2]),
  ([product rule], [$(f g)' = f' g + f g'$], [Section 3]),
  ([quotient rule], [$(f \/ g)' = (f' g - f g') \/ g^2$. In particular, $(1 \/ g)' = -g' \/ g^2$], [Section 3]),
  ([composite function], [$f(g(t))$, made by putting the value of a function $u = g(t)$ into another function $y = f(u)$], [Section 3]),
  ([chain rule], [$dif y \/ upright(d) t = (dif y \/ upright(d) u)(dif u \/ upright(d) t)$. Differentiate the outer function, and multiply by the derivative of the inner function], [Section 3]),
  ([acceleration $a$], [$dif v \/ upright(d) t$. The rate of change of the velocity (unit:~m/s²)], [Section 4]),
  ([second derivative $dif^2 x \/ upright(d) t^2$], [The derivative, differentiated once more. Also written $x''(t)$], [Section 4]),
  ([speeding up, slowing down], [The object is speeding up if $v a > 0$ and slowing down if $v a < 0$], [Section 4]),
  ([definite integral $integral_a^b f(t) dif t$], [Divide the interval into $n$ equal parts and add the rectangles. The definite integral is the limit of this sum as $n -> infinity$. A signed area], [Section 5]),
  ([fundamental theorem of calculus], [If $F' = f$ everywhere in the interval, then $integral_a^b f dif t = F(b) - F(a)$. Also, if $f$ varies smoothly, then $(dif \/ upright(d) t) integral_a^t f(s) dif s = f(t)$], [Section 5]),
  ([antiderivative, indefinite integral], [A function $F$ whose derivative is $f$. We write all of them together as $integral f dif t = F + C$], [Section 5]),
  ([initial condition], [A condition, such as the position or the velocity at a certain time, that we give to fix the constants that integration does not determine], [Section 5]),
  ([integration by substitution], [$integral_a^b f(g(t)) g'(t) dif t = integral_(g(a))^(g(b)) f(u) dif u$], [Section 6]),
  ([integration by parts], [$integral_a^b F' G dif t = [F G]_a^b - integral_a^b F G' dif t$], [Section 6]),
  ([position from acceleration in one step], [$x(t) = x_0 + v_0 t + integral_0^t (t - s) a(s) dif s$], [Section 6]),
  ([law of inertia], [An object with a net force of 0 stays at rest or keeps moving at a constant velocity], [Section 7]),
  ([equation of motion], [$m a = F$ ($F$ is the net force). $1 "N" = 1 "kg" dot "m/s"^2$], [Section 7]),
  ([law of action and reaction], [The force that A exerts on B and the force that B exerts on A have equal magnitudes and opposite directions. They act on different objects], [Section 7]),
  ([motion under a constant force], [$v = v_0 + a t$, $x = x_0 + v_0 t + a t^2 \/ 2$, $v^2 - v_0^2 = 2 a (x - x_0)$], [Section 8]),
  ([time-dependent force], [A force that is known as a function of time, $F(t)$. The change in velocity is $(1 \/ m) integral F dif t$, where the integral is the area on the $F$-$t$ graph], [Section 8]),
  ([kinetic energy $K$], [$(1 \/ 2) m v^2$ (unit: J)], [Section 9]),
  ([work $W$], [$integral_(x_1)^(x_2) F(x) dif x$. In general, $integral F v dif t$ (unit:~$"J" = "N" dot "m"$)], [Section 9]),
  ([work–energy theorem], [The work done by the net force $=$ the change in kinetic energy], [Section 9]),
  ([potential energy $U(x)$], [For a force $F(x)$ that depends only on position, $- integral_(x_0)^x F(s) dif s$ ($x_0$ is the reference position, where $U = 0$). $F = -upright(d) U \/ upright(d) x$], [Section 10]),
  ([mechanical energy $E$], [$(1 \/ 2) m v^2 + U(x)$. The sum of the kinetic energy and the potential energy], [Section 10]),
  ([conservation of mechanical energy], [If the net force depends only on position, $E = (1 \/ 2) m v^2 + U(x)$ is constant], [Section 10]),
  ([energy diagram], [The graph of $U(x)$ with a horizontal line at the height $E$. The object can move only in the range $U <= E$], [Section 10]),
  ([turning point], [A position where $U(x) = E$ and the force is not 0. The speed becomes 0 there, and the object turns around], [Section 10]),
)
