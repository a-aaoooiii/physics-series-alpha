#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 8.1: a damped oscillation stays between the curves ±a e^(-γt/2) (dashed)
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.42, 1.5)
  let g = 0.3
  let w1 = calc.sqrt(4 - g * g / 4)
  xy-axes(x0: 0, x1: 16.5, y0: -1.1, y1: 1.15, sx: sx, sy: sy, xt: (), yt: (), xl: [$t$], yl: [$x$])
  for (k, l) in ((1, [$a$]), (-1, [$-a$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: (paint: c.sub, thickness: 0.5pt))
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, l))
  }
  fplot(tt => calc.exp(-g * tt / 2), 0, 16.5, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 0.8pt, dash: "dashed"))
  fplot(tt => -calc.exp(-g * tt / 2), 0, 16.5, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 0.8pt, dash: "dashed"))
  fplot(tt => calc.exp(-g * tt / 2) * calc.cos(w1 * tt), 0, 16.5, sx: sx, sy: sy, n: 260, stroke: (paint: c.blue, thickness: 1.3pt))
  content((3.2 * sx, calc.exp(-g * 3.2 / 2) * sy + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.red)[$a upright(e)^(-gamma t \/ 2)$])
  line((2 * calc.pi / w1 * 4 * sx, -1.0 * sy), (2 * calc.pi / w1 * 5 * sx, -1.0 * sy), stroke: (paint: c.sub, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((2 * calc.pi / w1 * 4.5 * sx, -1.02 * sy - 0.04), anchor: "north", lab(size: 8pt, fill: c.sub)[$2 pi \/ omega_1$])
})

// Figure 8.2: three cases, released from rest at the same position
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.85, 1.9)
  xy-axes(x0: 0, x1: 7.6, y0: -0.6, y1: 1.1, sx: sx, sy: sy, xt: (1, 3, 5, 7), yt: (1,), xl: [$omega_0 t$], yl: [$x \/ x_0$])
  let g1 = 0.5
  let w1 = calc.sqrt(1 - g1 * g1 / 4)
  fplot(tt => calc.exp(-g1 * tt / 2) * (calc.cos(w1 * tt) + g1 / (2 * w1) * calc.sin(w1 * tt)), 0, 7.6, sx: sx, sy: sy, n: 200, stroke: (paint: c.blue, thickness: 1.2pt))
  fplot(tt => (1 + tt) * calc.exp(-tt), 0, 7.6, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.5pt))
  let lp = -2.5 + calc.sqrt(6.25 - 1)
  let lm = -2.5 - calc.sqrt(6.25 - 1)
  fplot(tt => (lm * calc.exp(lp * tt) - lp * calc.exp(lm * tt)) / (lm - lp), 0, 7.6, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 1.2pt, dash: "dashed"))
  content((5.2 * sx, 0.42 * sy), anchor: "south-west", lab(size: 8pt, fill: c.green)[overdamping])
  content((5.35 * sx, -0.25 * sy), anchor: "north-west", lab(size: 8pt, fill: c.orange)[critical damping])
  content((3.25 * sx, -0.5 * sy), anchor: "north", lab(size: 8pt, fill: c.blue)[damped oscillation])
})

#opener(no: 8, title: [Damped Oscillations], subtitle: [Three ways to come to rest, depending on the strength of the drag])

#goals(
  [Write the motion of an object on a spring with a drag force as $x'' + gamma x' + omega_0^2 x = 0$, and use the characteristic equation to tell the three cases apart],
  [Find the solution for a #strong[damped oscillation]. Explain that its amplitude decreases as $upright(e)^(-gamma t \/ 2)$, that for weak drag its energy, averaged over a period, decreases as $upright(e)^(-gamma t)$, and that its angular frequency is smaller than $omega_0$],
  [Find the solutions for #strong[critical damping] and #strong[overdamping], and explain why critical damping brings the object to rest fastest without overshooting (going past the equilibrium position)],
)

#prereq[Section 3 (drag force); Section 5 (simple harmonic motion, energy); Section 6 (characteristic equation, repeated solution); Section 7 (real solutions from complex solutions, complex representation); Volume 1, Section 9 (work and kinetic energy); Volume 2, Section 1 (linear approximation). The main points are reviewed in the Background box below.]

#part[Context]

The simple harmonic motion in Section 5 went on forever with the same amplitude. But a real pendulum or a real spring feels the drag of air or water. Its amplitude gets smaller and smaller, and in the end it comes to rest.

The way it comes to rest depends strongly on the strength of the drag. A pendulum in air swings back and forth dozens of times before it comes to rest. In a thick, sticky oil, it returns slowly and does not oscillate. The springs of a car are fitted with dampers, which are devices that stop the shaking. After the car goes over a bump, the body of the car should not keep shaking. It should return quickly to its original height, and the dampers are designed for this. In this section we solve the equation of motion of an object on a spring with a drag force, using the methods of Sections 6 and 7. We show that there are three ways for the object to come to rest.

#recall(src: [Sections 3, 5, 6, and 7; Volume 1, Section 9; Volume 2, Section 1])[
  - Drag force (Section 3): a drag force proportional to the speed is $-b v$ ($b > 0$).
  - Simple harmonic motion (Section 5): the solution of $x'' + omega_0^2 x = 0$ is $a cos (omega_0 t - phi)$. For a spring, $omega_0 = sqrt(k \/ m)$. The energy is $(1 \/ 2) m v^2 + (1 \/ 2) k x^2$.
  - Characteristic equation (Section 6): the solutions of $x'' + p x' + q x = 0$ ($p$ and $q$ are constants) are determined by the solutions $lambda_1$ and $lambda_2$ of $lambda^2 + p lambda + q = 0$. If $lambda_1$ and $lambda_2$ are different real numbers, the general solution is $C_1 upright(e)^(lambda_1 t) + C_2 upright(e)^(lambda_2 t)$. If there is one repeated solution, it is $(C_1 + C_2 t) upright(e)^(lambda_1 t)$.
  - Complex solutions (Section 7): if the solutions of the characteristic equation are $-alpha plus.minus ii beta$, the general solution is
    $ x = upright(e)^(-alpha t) (C_1 cos beta t + C_2 sin beta t). $
    Also, when we write an oscillation as $op("Re") [A upright(e)^(-ii omega t)]$, differentiating means multiplying by $-ii omega$.
  - Work and kinetic energy (Volume 1, Section 9): multiplying the equation of motion by velocity gives the rate of change of kinetic energy as net force $times$ velocity.
  - Linear approximation (Volume 2, Section 1): for $u$ near zero, $sqrt(1 - u) approx 1 - u \/ 2$.
]

#part[The equation and its three cases]

#step(1, [Examine the solutions of the characteristic equation])[
  An object of mass $m$ is attached to a spring with spring constant $k$. If a drag force $-b v$ also acts on the object, the equation of motion is $m x'' = -k x - b x'$. Divide by $m$, and set $gamma = b \/ m$ and $omega_0 = sqrt(k \/ m)$. Then
  $ (dif^2 x) / (dif t^2) + gamma (dif x) / (dif t) + omega_0^2 x = 0. $
  The characteristic equation is $lambda^2 + gamma lambda + omega_0^2 = 0$, and its solutions are
  $ lambda = - gamma / 2 plus.minus sqrt(gamma^2 / 4 - omega_0^2). $
  There are three cases, depending on the sign of the expression under the square root. If $gamma < 2 omega_0$, the solutions are complex numbers. If $gamma = 2 omega_0$, there is one repeated solution. If $gamma > 2 omega_0$, there are two different real solutions. In every case the real parts of the solutions are negative, so $x$ approaches 0 as time passes.
]

#part[Damped oscillations]

#step(2, [When the drag is weak])[
  For $gamma < 2 omega_0$, set $omega_1 = sqrt(omega_0^2 - gamma^2 \/ 4)$. Then the solutions of the characteristic equation are $lambda = -gamma \/ 2 plus.minus ii omega_1$. From Section 7, the general solution is
  $ x(t) = upright(e)^(-gamma t \/ 2) (C_1 cos omega_1 t + C_2 sin omega_1 t) = a upright(e)^(-gamma t \/ 2) cos (omega_1 t - phi) $
  (we combined the expression in parentheses into a single $cos$, as in Section 5).
]

The complex representation gives the same result. Take the function $z = A upright(e)^(-ii omega t)$ ($A != 0$), whose values are complex numbers, and put it into the equation. Even when $omega$ is a complex number, $z' = -ii omega z$ (Section 7 of Volume 2), so
$ z'' + gamma z' + omega_0^2 z = (-omega^2 - ii gamma omega + omega_0^2) z = (omega_1^2 - (omega + (ii gamma) / 2)^2) z. $
This expression is 0 when $omega + ii gamma \/ 2 = plus.minus omega_1$, that is, when $omega = plus.minus omega_1 - ii gamma \/ 2$. So $omega$ is a complex number. For this $omega$, the real part $x = op("Re") z$ is a solution of the original equation (Step 1 of Section 7). Since $upright(e)^(-ii omega t) = upright(e)^(-gamma t \/ 2) upright(e)^(minus.plus ii omega_1 t)$, the two parts of $omega$ have different roles. The imaginary part, $-gamma \/ 2$, tells us how the amplitude decreases, and the real part, $plus.minus omega_1$, tells us the angular frequency of the oscillation.

#definition(title: [Definition: Damped oscillation])[
  For $gamma < 2 omega_0$, the motion $x(t) = a upright(e)^(-gamma t \/ 2) cos (omega_1 t - phi)$, where $omega_1 = sqrt(omega_0^2 - gamma^2 \/ 4)$, is called a #strong[damped oscillation]. We call $gamma$ the damping coefficient.
]

#readeq[
  - #strong[Meaning]: The object oscillates with angular frequency $omega_1$ while its amplitude decreases as $a upright(e)^(-gamma t \/ 2)$. In every time interval of length $2 \/ gamma$, the amplitude is multiplied by $1 \/ upright(e)$ (Figure 8.1).
  - #strong[Sign]: Since $gamma > 0$, the amplitude decreases. Since $omega_1 < omega_0$, the drag makes the oscillation a little slower (the period $2 pi \/ omega_1$ is a little longer).
  - #strong[Units]: The unit of $gamma = b \/ m$ is (kg/s)/kg = 1/s, the same as the unit of $omega_0$. So $gamma t$ is a number without units.
  - #strong[Check]: As $gamma -> 0$, we have $omega_1 -> omega_0$ and $upright(e)^(-gamma t \/ 2) -> 1$, and we get back the simple harmonic motion of Section 5.
]

#zu([8.1], fig81, [A damped oscillation (blue). The amplitude $a upright(e)^(-gamma t \/ 2)$ gets smaller, as the dashed red lines show. Between these two lines, the oscillation continues with period $2 pi \/ omega_1$. The figure shows the case $gamma = 0.15 omega_0$.])

We also find how the energy decreases. Differentiate $E = (1 \/ 2) m v^2 + (1 \/ 2) k x^2$ with respect to time. With $v = x'$, we get
$ (dif E) / (dif t) = m v v' + k x v = v (m x'' + k x) = v (-b v) = -b v^2. $
The drag force always takes away energy, at the rate $b v^2$ per second. When $gamma$ is much smaller than $omega_0$, the energy is proportional to the square of the amplitude. So, averaged over a period, the energy decreases as $upright(e)^(-gamma t)$.

#part[Critical damping and overdamping]

#step(3, [When the oscillation just disappears])[
  For $gamma = 2 omega_0$, the characteristic equation has the repeated solution $lambda = -omega_0$, and the general solution is $x = (C_1 + C_2 t) upright(e)^(-omega_0 t)$. If we release the object from rest at $x(0) = x_0$ (so $x'(0) = 0$), then $C_1 = x_0$ and $C_2 - omega_0 C_1 = 0$. This gives
  $ x(t) = x_0 (1 + omega_0 t) upright(e)^(-omega_0 t). $
  For $t > 0$ we have $1 + omega_0 t > 0$, so $x$ never crosses 0. Also, the series for the exponential function shows that $upright(e)^s > s^2 \/ 2$ for $s > 0$, so $s upright(e)^(-s) < 2 \/ s$. As time passes, therefore, $omega_0 t upright(e)^(-omega_0 t) -> 0$, and $x$ approaches 0.
]

#step(4, [When the drag is strong])[
  For $gamma > 2 omega_0$, the two solutions of the characteristic equation,
  $ lambda_(plus.minus) = - gamma / 2 plus.minus sqrt(gamma^2 / 4 - omega_0^2), $
  are both negative real numbers, and the general solution is $x = C_1 upright(e)^(lambda_+ t) + C_2 upright(e)^(lambda_- t)$. After a long time, the term that remains is the term with $lambda_+$, because $lambda_+$ is closer to 0. When $gamma$ is much larger than $2 omega_0$, the number $u = 4 omega_0^2 \/ gamma^2$ is much smaller than 1. We can then use the linear approximation $sqrt(1 - u) approx 1 - u \/ 2$ from Section 1 of Volume 2:
  $ lambda_+ = - gamma / 2 + gamma / 2 sqrt(1 - u) approx - gamma / 2 + gamma / 2 (1 - (2 omega_0^2) / gamma^2) = - omega_0^2 / gamma. $
  So the larger $gamma$ is, the closer $lambda_+$ is to 0, and the more slowly the object returns. This is why a spring in a thick, sticky oil returns slowly.
]

#definition(title: [Definition: Critical damping and overdamping])[
  For $gamma = 2 omega_0$, the object does not oscillate, and $x$, which has the form $(C_1 + C_2 t) upright(e)^(-omega_0 t)$, approaches 0. This motion is called #strong[critical damping]. For $gamma > 2 omega_0$, the object does not oscillate, and $x$, which is a sum of two exponential functions, approaches 0. This motion is called #strong[overdamping].
]

#zu([8.2], fig82, [The three cases for an object released from rest at the same position $x_0$. The damped oscillation (blue, $gamma = 0.5 omega_0$) overshoots and oscillates. With overdamping (dashed green line, $gamma = 5 omega_0$), the object returns slowly. With critical damping (orange, $gamma = 2 omega_0$), $x$ approaches 0 fastest without overshooting.])

#misread[
  “The stronger the drag, the sooner the object comes to rest.” In overdamping, stronger drag makes the return slower (Step 4). For each kind of motion, we see how fast the term that remains longest decreases. In a damped oscillation this term decreases as $upright(e)^(-gamma t \/ 2)$ ($gamma \/ 2 < omega_0$), and in overdamping it decreases as $upright(e)^(lambda_+ t)$ ($|lambda_+| < omega_0$). Both decrease more slowly than $upright(e)^(-omega_0 t)$. Critical damping brings the object to rest fastest without overshooting. In real passenger cars, the ride must also be comfortable, so the drag constant $b$ of the dampers is often chosen to be about 0.2–0.4 times the value for critical damping. After a bump, such a car shakes a little before it comes to rest.
]

#example(title: [The dampers of a car])[
  At each wheel of a car, a spring with spring constant $2.5 times 10^4$~N/m supports 250 kg of the car body. So $omega_0 = sqrt(2.5 times 10^4 \/ 250) = 10$~rad/s. For critical damping we need $gamma = b \/ m = 2 omega_0$, so the drag constant is $b = 2 m omega_0 = 5.0 times 10^3$~kg/s. Suppose that, at a bump, the car body sinks by 1 cm and is at rest there for an instant ($x'(0) = 0$). With this value of $b$, the car body returns according to $x = (1 + 10 t) upright(e)^(-10 t)$ ($x$ in cm, $t$ in s). After 0.5 s, $x$ is about 0.04 cm, so the car body is almost at its original height.
]

#summary[Weak drag gives a damped oscillation, $gamma = 2 omega_0$ gives critical damping, and strong drag gives overdamping. The amplitude of a damped oscillation decreases as $upright(e)^(-gamma t \/ 2)$, and critical damping brings the object to rest fastest.]

#part[Problems]

#exercise([8.1])[
  Does each equation describe a damped oscillation, critical damping, or overdamping? Also find the general solution of each equation.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) $x'' + 2 x' + 26 x = 0$ #h(2em) (2) $x'' + 6 x' + 9 x = 0$ #h(2em) (3) $x'' + 5 x' + 4 x = 0$],
  )
]

#exercise([8.2])[
  An object of mass 0.50 kg is attached to a spring with spring constant 50 N/m. It oscillates while a drag force $-b v$ ($b = 1.0$~kg/s) acts on it.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find $gamma$, $omega_0$, and $omega_1$.],
    [(2) Find the time it takes for the amplitude to fall to half of its original value. Then find the number of oscillations during that time.],
    [(3) During the time in (2), the energy falls to about what fraction of its original value?],
  )
]

#exercise([8.3])[
  Answer the following questions about critical damping, $x(t) = x_0 (1 + omega_0 t) upright(e)^(-omega_0 t)$.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find $x'(t)$. Then show that $x' < 0$ at every $t > 0$ (when $x_0 > 0$).],
    [(2) Let $omega_0 = 10$~rad/s. Compare the values of $x$ at $t = 0.60$, 0.65, and 0.70 s. After about how many seconds does $x$ become 1% of $x_0$ or less?],
    [(3) With the same $omega_0$, let $gamma = 50$~1/s (overdamping). The term that remains after a long time is $upright(e)^(lambda_+ t)$. After about how many seconds does it become 0.01? Compare your answer with (2).],
  )
]

#exercise([8.4])[
  Answer the following questions about a damped oscillation with $gamma = 0.10$~1/s and $omega_0 = 2 pi$~rad/s.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) By what percentage is $omega_1$ smaller than $omega_0$? Estimate it with $sqrt(1 - u) approx 1 - u \/ 2$.],
    [(2) About what percentage of the initial energy is lost during one period?],
  )
]

#deepdive[
  There is a number that tells us how slowly a damped oscillation gets smaller. It is called the Q factor, and it is based on the fraction of the energy that is lost in each period. The smaller this fraction is, the larger the Q factor. In Section 10, “The Sharpness of Resonance,” the same number also appears as the sharpness of resonance. If we connect a coil, a capacitor, and a resistor in an electric circuit, the current in the circuit follows an equation of the same form. The current then makes a damped oscillation. We study this in Section 7 of Volume 20, “Oscillations in Circuits.”
]

#part[Topics and references]

#clear-check(
  ([Write the equation of motion as $x'' + gamma x' + omega_0^2 x = 0$, and tell the three cases apart], [Step 1, Problem 8.1]),
  ([Find the solution for a damped oscillation, and explain how its amplitude decreases and what its angular frequency $omega_1$ is], [Step 2, the definition of a damped oscillation, Reading the equation, Figure 8.1, Problems 8.2 and 8.4(1)]),
  ([Find the fraction of the energy that is lost], [The paragraph on energy, Problems 8.2(3) and 8.4(2)]),
  ([Find the solutions for critical damping and overdamping, and explain why critical damping brings the object to rest fastest], [Steps 3 and 4, the definition, Figure 8.2, Common misconception, the example “The dampers of a car,” Problem 8.3]),
)

#nextsec([Section 9: Forced Oscillations and Resonance])[
  In the oscillations so far, the object had energy at the start, and the drag only took this energy away. In the next section, we keep pushing the oscillating object with a force that changes periodically. A function of time then appears on the right-hand side of the equation. In Section 4 we built the general solution as the sum of two parts: the solution of the equation with the right-hand side set to 0, and one solution of the original equation. We check that this method also works for second-order equations. When the frequency of this force is close to the frequency of the spring, the amplitude becomes large. This is resonance.
]
