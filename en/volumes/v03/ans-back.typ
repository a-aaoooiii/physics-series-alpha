#import "/en/template/physics.typ": *

#ans-chapter([Solutions to End-of-Volume Problems])

#answer([1], kind: [End-of-Volume Problem], aim: [Differential equations for position- or velocity-dependent forces. Verification, initial conditions, and uniqueness from a conserved quantity $E$.], back: [Section 1, Steps 1–5, the definitions of general and particular solutions, and the theorem “General solution of the equation of motion of a spring.”])[
  #strong[(1)] For a force depending only on time, integrating the acceleration $F(t) \/ m$ gives velocity and a second integration gives position (Volume 1, Section 8). Dependence on $x$ or $x'$ introduces the unknown motion $x(t)$ on the right. Direct integration generally fails. The required function $x(t)$ must satisfy the differential equation relating position to its derivatives.

  #strong[(2)] Differentiation gives $x' = -2 A sin 2 t + 2 B cos 2 t$ and $x'' = -4 A cos 2 t - 4 B sin 2 t = -4 x$, verifying the solution. For $x = cos 4 t$, the two sides are $x'' = -16 cos 4 t$ and $-4 x = -4 cos 4 t$. At $t = 0$ they equal $-16$ and $-4$, respectively, so the equation fails. The initial conditions give $A = x(0) = 0.30$ and $x'(0) = 2 B = 0.40$, hence $B = 0.20$. Thus
  $ x = 0.30 cos 2 t + 0.20 sin 2 t. $

  #strong[(3)] The difference $y$ satisfies $y'' = x''_1 - x''_2 = -4 x_1 + 4 x_2 = -4 y$ with $y(0) = 0$ and $y'(0) = 0$. By analogy with mechanical energy, define $E = (y')^2 + 4 y^2$. Then
  $ E' = 2 y' y'' + 8 y y' = 2 y' (y'' + 4 y) = 0. $
  Thus $E$ is constant. At $t = 0$, $E = 0$, so $E = 0$ at all times. Both $(y')^2$ and $4 y^2$ are nonnegative, so $y = 0$. Hence $x_1 = x_2$, proving uniqueness for the given initial position and velocity.
]

#answer([2], kind: [End-of-Volume Problem], aim: [Separation of variables, excluded constant solutions, integration by substitution, cooling, and drainage.], back: [Section 2, Steps 1 and 2, the definition of separation of variables, and the examples “The time it takes coffee to cool” and “The time it takes a tank to empty.”])[
  #strong[(1)] Where $y != 0$, division by $y^2$ gives $(1 \/ y^2)(dif y \/ upright(d) x) = 2 x$. Integrate with respect to $x$. Substitution of $y = y(x)$ on the left-hand side gives $integral dif y \/ y^2 = -1 \/ y$. Hence
  $ -1 / y = x^2 + C, quad y = -1 / (x^2 + C). $
  Division by $y^2$ excludes $y = 0$, which satisfies the original equation since both sides vanish. Substitution converts $integral (1 \/ y^2) y' dif x$ into an integral with respect to $y$, namely $integral dif y \/ y^2$. This justifies the separation.

  #strong[(2)] Let $T$ be the tea temperature in °C and $t$ the elapsed time in min. The excess $u = T - 25$ satisfies $u' = -k u$ with $k > 0$, so $u = 64 upright(e)^(-k t)$. At $t = 6$, $u = 32$, hence $upright(e)^(-6 k) = 1 \/ 2$. Thus
  $ T = 25 + 64 (1 / 2)^(t \/ 6). $
  At $T = 33$, $u = 8 = 64 \/ 8$. Therefore $(1 \/ 2)^(t \/ 6) = 1 \/ 8$, or $t \/ 6 = 3$. The elapsed time is 18 min.

  #strong[(3)] For $h > 0$, divide by $sqrt(h)$ and integrate. Since $integral h^(-1 \/ 2) dif h = 2 sqrt(h)$,
  $ 2 sqrt(h) = 2 sqrt(0.81) - 0.030 t = 1.8 - 0.030 t. $
  The tank empties at $h = 0$, when $t = 1.8 \/ 0.030 = 60$~s.
]

#answer([3], kind: [End-of-Volume Problem], aim: [Linear and quadratic drag, speed, terminal velocity, time scale, and bounds on horizontal distance.], back: [Section 3, the definitions of drag force and terminal velocity, Steps 1–3, the example “The terminal velocity of a raindrop,” and Common misconception.])[
  #strong[(1)] The equation is $m v' = m g - b v$. With $v_t = m g \/ b$ and $tau = m \/ b$, it becomes $v' = (v_t - v) \/ tau$. The difference $u = v_t - v$ satisfies $u' = -u \/ tau$. Since $u(0) = v_t$, the solution is $u = v_t upright(e)^(-t \/ tau)$, giving
  $ v = v_t (1 - upright(e)^(-t \/ tau)). $
  Numerically, $v_t = 0.010 times 9.8 \/ 0.049 = 2.0$~m/s and $tau = 0.010 \/ 0.049 approx 0.20$~s. After a few multiples of $tau$, for example at $3 tau approx 0.6$~s, the speed is about 95% of terminal velocity.

  #strong[(2)] The equation is $m v' = m g - c v^2$. With $v_t = sqrt(m g \/ c)$, it becomes $v' = (g \/ v_t^2)(v_t^2 - v^2)$. For $0 <= v < v_t$, separate variables and use $1 \/ (v_t^2 - v^2) = (1 \/ (2 v_t)) (1 \/ (v_t - v) + 1 \/ (v_t + v))$. Integration gives
  $ 1 / (2 v_t) ln (v_t + v) / (v_t - v) = g / v_t^2 t. $
  Here $t = 0$ corresponds to $v = 0$. Solving $(v_t + v) \/ (v_t - v) = upright(e)^(2 g t \/ v_t)$ for $v$ gives
  $ v = v_t (upright(e)^(2 g t \/ v_t) - 1) / (upright(e)^(2 g t \/ v_t) + 1) = v_t tanh (g t \/ v_t). $
  Drag proportional to speed applies to small objects such as mist droplets or dust, and to slow motion in viscous liquids. Quadratic drag applies to faster motion through air, as for balls or raindrops.

  #strong[(3)] From $m v' = -b v$, the equation is $v' = -v \/ 0.50 = -2 v$, giving $v = 3.0 upright(e)^(-2 t)$~m/s. The distance is
  $ x = integral_0^t 3.0 upright(e)^(-2 s) dif s = 1.5 (1 - upright(e)^(-2 t)) "m". $
  The limiting distance is 1.5 m $= v_0 m \/ b$. For quadratic drag $-c v^2$, the equation $m v' = -c v^2$ gives $v = v_0 \/ (1 + c v_0 t \/ m)$. The distance $(m \/ c) ln (1 + c v_0 t \/ m)$ grows without bound, although only logarithmically.
]

#answer([4], kind: [End-of-Volume Problem], aim: [Integrating factors for first-order linear differential equations, general solutions, response lag, complex amplitudes of forced oscillations, resonance, and undamped growth.], back: [Section 4, Steps 1–3, the integrating factor, and “Pushing with a periodic force.” Section 7, Steps 1–3 and the complex representation. Section 9, Steps 1–3, “General solution of an inhomogeneous equation,” Figure 9.1, and “Resonance without drag.”])[
  #strong[(1)] The integrating factor is $mu = upright(e)^(integral 2 dif t) = upright(e)^(2 t)$. Multiplication gives $(x upright(e)^(2 t))'$ on the left. Integration by parts yields
  $ x upright(e)^(2 t) = integral 4 t upright(e)^(2 t) dif t = 2 t upright(e)^(2 t) - upright(e)^(2 t) + C. $
  Thus $x = 2 t - 1 + C upright(e)^(-2 t)$. The condition $x(0) = -1 + C = 0$ gives $C = 1$, hence $x = 2 t - 1 + upright(e)^(-2 t)$.

  #strong[(2)] The homogeneous equation $x' + 2 x = 0$ has general solution $C upright(e)^(-2 t)$. One solution of the original equation is $x_p = 2 t - 1$ since $2 + 2 (2 t - 1) = 4 t$. Their sum gives the general solution. By linearity, subtracting two solutions cancels the forcing term. The difference $y$ solves the homogeneous equation. Thus every solution is $x_p$ plus a homogeneous solution.

  #strong[(3)] The equation is $v' + v \/ tau = (F_0 \/ m) cos omega t$. The homogeneous term $C upright(e)^(-t \/ tau)$ decays, leaving a response at the driving frequency. Set $v = op("Re") [V_c upright(e)^(-ii omega t)]$. Differentiation multiplies the complex amplitude by $-ii omega$, so
  $ (-ii omega + 1 / tau) V_c = F_0 / m, quad V_c = (F_0 tau \/ m) / (1 - ii omega tau) = (F_0 tau) / m (1 + ii omega tau) / (1 + omega^2 tau^2). $
  The amplitude is $V = |V_c| = F_0 tau \/ (m sqrt(1 + omega^2 tau^2))$. The lag is the argument of $V_c$, with $tan delta = omega tau$ and $0 < delta < pi \/ 2$. For $omega tau = 1$, the angle is $delta = pi \/ 4$ and the velocity lags the force by $delta \/ omega = pi \/ (4 omega) = pi tau \/ 4$.

  #strong[(4)] Substitution of $x_p = op("Re") [A upright(e)^(-ii omega t)]$ gives $(-omega^2 - ii gamma omega + omega_0^2) A = f_0$. Thus
  $ A = f_0 / (omega_0^2 - omega^2 - ii gamma omega), quad |A| = f_0 / sqrt((omega_0^2 - omega^2)^2 + gamma^2 omega^2), quad tan phi = (gamma omega) / (omega_0^2 - omega^2). $
  The phase satisfies $0 < phi < pi$. At $omega = 10$~rad/s, $|A| = f_0 \/ (2.0 times 10) = f_0 \/ 20$ and $phi = pi \/ 2$. For slow forcing, $|A| -> f_0 \/ 100$ and $phi -> 0$. The amplitude ratio is five, or $omega_0 \/ gamma$. The amplitude peaks near $omega = omega_0$. The lag rises from zero. At $omega = omega_0$ it passes through $pi \/ 2$ and then approaches $pi$. The large response near $omega_0$ is resonance.

  #strong[(5)] Applying the product rule twice gives
  $ x'_p = f_0 / (2 omega_0) (sin omega_0 t + omega_0 t cos omega_0 t), quad x''_p = f_0 / (2 omega_0) (2 omega_0 cos omega_0 t - omega_0^2 t sin omega_0 t). $
  Hence $x''_p = f_0 cos omega_0 t - omega_0^2 x_p$, verifying the particular solution. Adding the general homogeneous solution gives
  $ x = C_1 cos omega_0 t + C_2 sin omega_0 t + x_p. $
  Since $x_p (0) = 0$ and $x'_p (0) = 0$, the conditions $x(0) = C_1 = 0$ and $x'(0) = omega_0 C_2 = v_0$ give $C_2 = v_0 \/ omega_0$. Thus
  $ x = (v_0 / omega_0 + f_0 / (2 omega_0) t) sin omega_0 t. $
  The amplitude $v_0 \/ omega_0 + (f_0 \/ (2 omega_0)) t$ grows linearly with time.
]

#answer([5], kind: [End-of-Volume Problem], aim: [Simple harmonic motion relative to equilibrium, initial amplitude and phase, energy exchange, stability of equilibrium, limits of the small-oscillation approximation, and growth near unstable equilibrium.], back: [Section 5, the definitions of simple harmonic motion, angular frequency, and phase, Steps 1 and 3, and “An object hanging from a spring.” Section 11, Steps 1–3, stability and the small-oscillation approximation, and “A potential energy with two valleys.”])[
  #strong[(1)] At equilibrium the extension $d$ satisfies $k d = m g$. For downward displacement $xi$, gravity cancels from $m xi'' = m g - k (d + xi) = -k xi$. This is simple harmonic motion with angular frequency $omega = sqrt(k \/ m) = sqrt(40 \/ 0.10) = 20$~rad/s, period $T = 2 pi \/ omega = pi \/ 10 approx 0.31$~s, and frequency $f = 1 \/ T approx 3.2$~Hz.

  #strong[(2)] From $xi(0) = a cos phi = 0.030$ and $xi'(0) = a omega sin phi = 0.80$, $a sin phi = 0.040$. Squaring and adding gives $a^2 = 0.030^2 + 0.040^2$, so $a = 0.050$~m. Since $cos phi = 0.6$ and $sin phi = 0.8$, $phi approx 0.93$~rad, about $53 degree$. The energy derivative is $xi' (m xi'' + k xi) = 0$, so the energy remains $k a^2 \/ 2 = 40 times 0.050^2 \/ 2 = 0.050$~J, equal to the sum at $t = 0$, namely $0.032 + 0.018$. Since $k xi^2 \/ 2 = E cos^2 (omega t - phi)$ and $m (xi')^2 \/ 2 = E sin^2 (omega t - phi)$, each form converts fully into the other twice per period.

  #strong[(3)] Differentiating $U$ gives $U'(x) = 3 x^2 - 12 = 3 (x - 2)(x + 2)$. The equilibrium points are $x = 2$ and $x = -2$. Since $U''(x) = 6 x$, the curvature $U''(2) = 12 > 0$ makes $x = 2$ stable, while $U''(-2) = -12 < 0$ makes $x = -2$ unstable. Near $x = 2$,
  $ omega = sqrt((U''(2)) / m) = sqrt(12 / 2.0) = sqrt(6) approx 2.4 "rad/s". $
  The period is $2 pi \/ omega approx 2.6$~s.

  #strong[(4)] Since $U'''(x) = 6$, the displacement scale is
  $ (3 U''(2)) / (|U'''(2)|) = (3 times 12) / 6 = 6 "m". $
  The amplitude must be much smaller than 6 m. With $xi = x - 2$,
  $ U(x) - U(2) = (x - 2)^2 (x + 4) = 6 xi^2 + xi^3. $
  The magnitude ratio of the cubic and quadratic terms is exactly $abs(xi) \/ 6$. The distance to the unstable point is comparable, 4 m. The amplitude must also be much smaller than this distance.

  #strong[(5)] For displacement from $x = -2$ denoted by $xi$, linearization gives $m xi'' = -U''(-2) xi = 12 xi$, hence $xi'' = 6 xi$. With $kappa = sqrt(6) approx 2.4$~1/s, the initial conditions $xi(0) = xi_0$ and $xi'(0) = 0$ give
  $ xi = xi_0 / 2 (upright(e)^(kappa t) + upright(e)^(-kappa t)) = xi_0 cosh kappa t. $
  While the displacement remains small, the growing term eventually dominates. The magnitude then grows as $upright(e)^(kappa t)$, by a factor of about 2.7 every 0.41 s.
]

#answer([6], kind: [End-of-Volume Problem], aim: [Linearity and superposition, distinct and repeated roots, completeness and growth, real solutions from complex roots, complex amplitudes, phase, velocity, and products.], back: [Section 6, the linear homogeneous equation, characteristic equation, “Principle of superposition,” Steps 1–3, and “The inverted pendulum.” Section 7, Steps 1–3, complex representation, and Common misconception.])[
  #strong[(1)] Substitution of $X = C_1 x_1 + C_2 x_2$ gives
  $ X'' + a X' + b X = C_1 (x''_1 + a x'_1 + b x_1) + C_2 (x''_2 + a x'_2 + b x_2) = 0. $
  For $x = -6 t^(-2)$, $x'' = -36 t^(-4)$ and $-x^2 = -36 t^(-4)$ agree. For $2 x$, $(2 x)'' = -72 t^(-4)$ differs from $-(2 x)^2 = -144 t^(-4)$. The term $x^2$ is nonlinear in $x$. Doubling $x$ quadruples the right-hand side but only doubles the left. Superposition applies to the linear homogeneous equation.

  #strong[(2)] The characteristic equation $(lambda - 3)(lambda + 2) = 0$ gives
  $ x = C_1 upright(e)^(3 t) + C_2 upright(e)^(-2 t). $
  The initial conditions give $C_1 + C_2 = 0$ and $3 C_1 - 2 C_2 = 5$, so $C_1 = 1$ and $C_2 = -1$. Thus $x = upright(e)^(3 t) - upright(e)^(-2 t)$.

  The second characteristic equation $(lambda - 2)^2 = 0$ has a repeated root $2$. The general solution is
  $ x = (C_1 + C_2 t) upright(e)^(2 t). $
  Differentiating $x = t upright(e)^(2 t)$ gives
  $ x' = (1 + 2 t) upright(e)^(2 t), quad x'' = (4 + 4 t) upright(e)^(2 t). $
  Hence
  $ x'' - 4 x' + 4 x = (4 + 4 t - 4 - 8 t + 4 t) upright(e)^(2 t) = 0. $
  Since $upright(e)^(2 t)$ also solves the equation, superposition verifies the general solution.

  #strong[(3)] Set $u = theta' + kappa theta$. Then $u' = theta'' + kappa theta' = kappa^2 theta + kappa theta' = kappa u$. Since $(u upright(e)^(-kappa t))' = 0$, necessarily $u = u_0 upright(e)^(kappa t)$. Multiplying $theta' + kappa theta = u_0 upright(e)^(kappa t)$ by the integrating factor $upright(e)^(kappa t)$ gives $(theta upright(e)^(kappa t))' = u_0 upright(e)^(2 kappa t)$. Integration yields
  $ theta = u_0 / (2 kappa) upright(e)^(kappa t) + C_2 upright(e)^(-kappa t). $
  Thus every solution has the form $C_1 upright(e)^(kappa t) + C_2 upright(e)^(-kappa t)$. Numerically, $kappa = sqrt(9.8 \/ 0.98) = sqrt(10) approx 3.16$~1/s. The initial conditions give $C_1 = C_2 = 0.005$ and $theta = 0.010 cosh kappa t$. At $theta = 0.50$, $cosh kappa t = 50$. Neglecting the small term $upright(e)^(-kappa t)$ gives $upright(e)^(kappa t) approx 100$, hence $kappa t approx 2 ln 10 = 4.6$ and $t approx 4.6 \/ 3.16 approx 1.5$~s.

  #strong[(4)] The characteristic equation $lambda^2 + 4 lambda + 13 = 0$ gives
  $ lambda = -2 plus.minus 3 ii. $
  Write $z = upright(e)^((-2 + 3 ii) t) = upright(e)^(-2 t) cos 3 t + ii upright(e)^(-2 t) sin 3 t$ as $x + ii y$. The real coefficients give $(x'' + 4 x' + 13 x) + ii (y'' + 4 y' + 13 y) = 0$. The real and imaginary parts vanish, so $x = upright(e)^(-2 t) cos 3 t$ and $y = upright(e)^(-2 t) sin 3 t$ are solutions. The general solution is $upright(e)^(-2 t) (C_1 cos 3 t + C_2 sin 3 t)$.

  #strong[(5)] Since $A = 2.0 upright(e)^(ii pi \/ 3)$, the displacement is $x = 2.0 cos (5.0 t - pi \/ 3)$. The complex velocity amplitude is
  $ -ii omega A = 5.0 upright(e)^(-ii pi \/ 2) times 2.0 upright(e)^(ii pi \/ 3) = 10 upright(e)^(-ii pi \/ 6). $
  The velocity amplitude is 10 m/s. Relative to the reference cosine, the lag is $-pi \/ 6$, a lead of $pi \/ 6$. Thus $v = 10 cos (5.0 t + pi \/ 6)$, also obtained by differentiating $x$. For the product,
  $ cos 5 t sin 5 t = 1 / 2 sin 10 t, quad op("Re") [ii upright(e)^(-10 ii t)] = op("Re") [ii cos 10 t + sin 10 t] = sin 10 t. $
  The results differ by a factor of two. The physical product uses the real parts of the two oscillations separately.
]

#answer([7], kind: [End-of-Volume Problem], aim: [Damped oscillation, critical damping, overdamping, amplitude decay, and the rate of return to equilibrium in Unit M4.], back: [Section 8, Steps 1–4, definitions of the three damping regimes, and Figure 8.2.])[
  #strong[(1)] Dividing $m x'' = -k x - b x'$ by $m$ gives $x'' + (b \/ m) x' + (k \/ m) x = 0$. Hence $gamma = b \/ m$ and $omega_0 = sqrt(k \/ m) = sqrt(8.0 \/ 0.50) = 4.0$~rad/s. The threshold is $2 omega_0 = 8.0$~1/s. For $b = 1.0$, $gamma = 2.0 < 8.0$ gives damped oscillation. For $b = 4.0$, $gamma = 8.0$ gives critical damping. For $b = 5.0$, $gamma = 10 > 8.0$ gives overdamping.

  #strong[(2)] With $gamma = 2.0$~1/s the angular frequency is $omega_1 = sqrt(omega_0^2 - gamma^2 \/ 4) = sqrt(15) approx 3.9$~rad/s. The solution is
  $ x = upright(e)^(-t) (C_1 cos omega_1 t + C_2 sin omega_1 t). $
  The conditions $x(0) = C_1 = 0.10$ and $x'(0) = -C_1 + omega_1 C_2 = -0.10$ imply $C_2 = 0$. Thus
  $ x = 0.10 upright(e)^(-t) cos (sqrt(15) t). $
  The envelope $0.10 upright(e)^(-t)$ halves at $t = ln 2 approx 0.69$~s.

  #strong[(3)] For $b = 4.0$, $gamma = 2 omega_0$ and $x = (C_1 + C_2 t) upright(e)^(-4 t)$. From $C_1 = 0.10$ and $x'(0) = C_2 - 4 C_1 = 0$, $C_2 = 0.40$. Thus $x = 0.10 (1 + 4 t) upright(e)^(-4 t)$. For $b = 5.0$, the characteristic equation $lambda^2 + 10 lambda + 16 = 0$ has roots $-2$ and $-8$, giving $x = C_1 upright(e)^(-2 t) + C_2 upright(e)^(-8 t)$. The conditions $C_1 + C_2 = 0.10$ and $-2 C_1 - 8 C_2 = 0$ give $C_1 = 2 \/ 15$ and $C_2 = -1 \/ 30$. At late times the critically damped and overdamped solutions decay as $t upright(e)^(-4 t)$ and $upright(e)^(-2 t)$, respectively. The factor $upright(e)^(-4 t)$ decays much faster than $upright(e)^(-2 t)$, so the critically damped solution approaches zero faster.
]

#answer([8], kind: [End-of-Volume Problem], aim: [Time averages of products, mean input and dissipated power, resonance width $gamma$, and the Q factor in resonance and decay.], back: [Section 8, energy and Problem 8.4. Section 10, Steps 1–3, time average in the complex representation, resonance width, Q factor, and “The Q factor of a tuning fork.”])[
  #strong[(1)] The complex amplitudes of $x$ and $y$ are 3 and $2 upright(e)^(ii pi \/ 3)$. Thus
  $ chevron.l x y chevron.r = 1 / 2 op("Re") [3 times 2 upright(e)^(-ii pi \/ 3)] = 3 cos pi / 3 = 1.5. $

  #strong[(2)] The complex velocity amplitude is $-ii omega A$, so $chevron.l P chevron.r = (1 \/ 2) op("Re") [F_0 overline((-ii omega A))] = (1 \/ 2) F_0 omega op("Im") A$. Substituting $A = f_0 \/ (omega_0^2 - omega^2 - ii gamma omega)$ with $f_0 = F_0 \/ m$ gives
  $ chevron.l P chevron.r = F_0^2 / (2 m) (gamma omega^2) / ((omega_0^2 - omega^2)^2 + gamma^2 omega^2). $
  At $omega = omega_0$, the power is $F_0^2 \/ (2 m gamma) = 0.20^2 \/ (2 times 0.50 times 0.50) = 0.080$~W. The mean power dissipated by drag is $b chevron.l v^2 chevron.r = (m gamma \/ 2) omega^2 abs(A)^2$. Substitution of $abs(A)^2$ gives the same result.

  #strong[(3)] Since $chevron.l P chevron.r = P_"max" \/ (1 + ((omega_0^2 - omega^2) \/ (gamma omega))^2)$, half power requires $omega_0^2 - omega^2 = plus.minus gamma omega$. The positive roots are
  $ omega = sqrt(omega_0^2 + gamma^2 / 4) plus.minus gamma / 2 approx 20.25, quad 19.75 "rad/s". $
  Their difference is exactly $gamma = 0.50$~rad/s.

  #strong[(4)] The Q factor is $Q = omega_0 \/ gamma = 20 \/ 0.50 = 40$. The energy envelope falls to $1 \/ upright(e)$ of its initial value in $1 \/ gamma = 2.0$~s, about $Q \/ (2 pi) approx 6.4$ cycles. The fractional loss per cycle is approximately $2 pi \/ Q approx 0.16$. Using $upright(e)^(-gamma t)$ gives $1 - upright(e)^(-2 pi \/ Q) approx 0.15$, which for large $Q$ approaches $2 pi \/ Q$.
]
