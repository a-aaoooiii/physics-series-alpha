#import "/en/template/physics.typ": *

#chapter(kind: "back", title: [End-of-Volume Problems])
#test-note[Solutions appear at the end of the Solutions book.]

#exercise([1], kind: [End-of-Volume Problem])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) In $m x'' = F$, compare the methods for finding the motion when $F$ depends only on time and when it depends on $x$ or $x'$. Explain how to obtain $x(t)$ in each case.],
    [(2) Verify by substitution that $x = A cos 2 t + B sin 2 t$ with constants $A$ and $B$ solves $x'' = -4 x$. Show that $x = cos 4 t$ fails. Find the solution with $x(0) = 0.30$ and $x'(0) = 0.40$, where $x$ is in m and $t$ in s.],
    [(3) Suppose $x_1$ and $x_2$ solve $x'' = -4 x$ with the same position and velocity at $t = 0$. Use $y = x_1 - x_2$ to prove $x_1 = x_2$.],
  )
]

#exercise([2], kind: [End-of-Volume Problem])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Solve $dif y \/ upright(d) x = 2 x y^2$ by separation of variables. Include any solution excluded by division by $y^2$. Use integration by substitution to justify integrating both sides.],
    [(2) In a room at 25 °C, tea cools from 89 °C to 57 °C in 6 min. The cooling rate is proportional to the temperature difference. Find the temperature as a function of time and the time to reach 33 °C.],
    [(3) Water drains through a small hole in a tank. The depth $h$ in m satisfies $dif h \/ upright(d) t = -0.030 sqrt(h)$ with $t$ in s. Find the time to drain from 0.81 m to zero.],
  )
]

#exercise([3], kind: [End-of-Volume Problem])[
  Take the acceleration due to gravity to be $g = 9.8 space "m/s"^2$.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) A mass $m$ falls vertically from rest with linear drag $-b v$. Take the downward direction as positive. Set up the equation of motion and find the speed $v(t)$. For $m = 0.010$~kg and $b = 0.049$~kg/s, find the terminal velocity and the time scale for approaching it.],
    [(2) Repeat the calculation of the equation and speed for quadratic drag of magnitude $c v^2$. Use separation of variables. Give examples of objects for which each drag law applies.],
    [(3) An object slides along a floor at 3.0 m/s and slows under linear drag alone, with $m \/ b = 0.50$~s. Find the speed and distance traveled as functions of time. Find the limiting distance. Is the distance bounded under quadratic drag?],
  )
]

#exercise([4], kind: [End-of-Volume Problem])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Use an integrating factor to find the general solution of $dif x \/ upright(d) t + 2 x = 4 t$ and the solution with $x(0) = 0$.],
    [(2) Verify that the general solution in (1) is the sum of the general solution with zero right-hand side and one solution of the original equation. Explain why this holds for every first-order linear differential equation.],
    [(3) A mass $m$ moves along a line under drag $-b v$ and a force $F_0 cos omega t$. Show that the steady velocity has the form $v = V cos (omega t - delta)$. Express $V$ and $tan delta$ in terms of $tau = m \/ b$. Find the time lag behind the force at $omega tau = 1$.],
    [(4) A driven oscillator satisfies $x'' + gamma x' + omega_0^2 x = f_0 cos omega t$ with $omega_0 = 10$~rad/s and $gamma = 2.0$~1/s. For $x_p = |A| cos (omega t - phi)$, find $|A|$ and $tan phi$ by complex representation. At $omega = 10$~rad/s, compare $|A|$ and $phi$ with their limits for slow forcing as $omega -> 0$. Explain resonance using the shapes of both curves.],
    [(5) In the absence of drag, verify that $x_p = (f_0 \/ (2 omega_0)) t sin omega_0 t$ solves $x'' + omega_0^2 x = f_0 cos omega_0 t$. Use the general solution of the inhomogeneous equation to impose $x(0) = 0$ and $x'(0) = v_0$ with $v_0 > 0$. Describe the time dependence of the amplitude.],
  )
]

#exercise([5], kind: [End-of-Volume Problem])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) A 0.10 kg mass hangs from a spring of constant 40 N/m. Let $xi$ be its downward displacement from equilibrium. Derive the equation of motion, show that the motion is simple harmonic, and find the angular frequency, period, and frequency.],
    [(2) In (1), let $xi(0) = 0.030$~m and $xi'(0) = 0.80$~m/s. For $xi = a cos (omega t - phi)$, find $a$ and $phi$. Prove that $(1 \/ 2) m (xi')^2 + (1 \/ 2) k xi^2$ is constant and evaluate it. How many times per period does each energy term convert fully into the other?],
    [(3) A 2.0 kg mass moves along a line with potential energy $U(x) = x^3 - 12 x$, with $U$ in J and $x$ in m. Locate and classify the equilibrium points. Find the period of small oscillations about the stable point.],
    [(4) Estimate the amplitude range of the small-oscillation approximation in (3) by comparing the next term in the expansion with the quadratic term.],
    [(5) Displace the mass slightly from the unstable point in (3) and release it from rest. How does the displacement vary with time?],
  )
]

#exercise([6], kind: [End-of-Volume Problem])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) For $x'' + a x' + b x = 0$ with constants $a$ and $b$, prove that if $x_1$ and $x_2$ are solutions, so is $C_1 x_1 + C_2 x_2$. For $x'' = -x^2$, verify that $x = -6 \/ t^2$ is a solution but $2 x$ fails. Explain the difference.],
    [(2) Solve $x'' - x' - 6 x = 0$ with $x(0) = 0$ and $x'(0) = 5$. Find and verify the general solution of $x'' - 4 x' + 4 x = 0$.],
    [(3) For an inverted pendulum, the small angle $theta$ from the upward vertical satisfies $theta'' = kappa^2 theta$ with $kappa = sqrt(g \/ ell)$. Reduce the equation to two first-order equations and prove that every solution has the form $C_1 upright(e)^(kappa t) + C_2 upright(e)^(-kappa t)$. Take $ell = 0.98$~m, $g = 9.8 space "m/s"^2$, $theta(0) = 0.010$~rad, and $theta'(0) = 0$. Estimate the time to reach 0.50 rad, assuming the small-angle equation remains valid up to that angle. Use $ln 10 = 2.30$.],
    [(4) Solve the characteristic equation of $x'' + 4 x' + 13 x = 0$. Prove that the real and imaginary parts of $upright(e)^((-2 + 3 ii) t)$ are real solutions. Write the general solution in real form.],
    [(5) For $x = op("Re") [A upright(e)^(-ii omega t)]$ with $omega = 5.0$~rad/s, $x$ in m, and $t$ in s, let $A = 2.0 upright(e)^(ii pi \/ 3)$. Express $x$ as $a cos (omega t - phi)$. Find the velocity amplitude and phase lag by complex representation. Show that the product of $cos 5 t$ and $sin 5 t$ differs from the result of multiplying the complex amplitudes 1 and $ii$ and taking the real part $op("Re") [ii upright(e)^(-10 ii t)]$.],
  )
]

#exercise([7], kind: [End-of-Volume Problem])[
  A 0.50 kg mass moves along a line under a spring force and drag $-b x'$. The spring constant is 8.0 N/m.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Write the equation as $x'' + gamma x' + omega_0^2 x = 0$. Express $omega_0$ and $gamma$ in terms of $m$, $k$, and $b$. Classify the motion for $b = 1.0$, 4.0, and 5.0 kg/s as damped oscillation, critical damping, or overdamping.],
    [(2) For $b = 1.0$~kg/s, $x(0) = 0.10$~m, and $x'(0) = -0.10$~m/s, find the solution, the angular frequency $omega_1$, and the time for the amplitude to halve. Use $ln 2 = 0.693$.],
    [(3) For $b = 4.0$~kg/s and $b = 5.0$~kg/s, solve with $x(0) = 0.10$~m and $x'(0) = 0$. Which solution approaches zero faster at late times? Explain from the solutions.],
  )
]

#exercise([8], kind: [End-of-Volume Problem])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Use complex representation to find the time average of the product of $x = 3 cos omega t$ and $y = 2 cos (omega t - pi \/ 3)$, denoted by $chevron.l x y chevron.r$.],
    [(2) A force $F_0 cos omega t$ with $F_0 = 0.20$~N drives a 0.50 kg oscillator with $omega_0 = 20$~rad/s and $gamma = 0.50$~1/s. Find the mean input power $chevron.l P chevron.r$ as a function of $omega$ and evaluate it at $omega = omega_0$. Show that it equals the mean power dissipated by drag.],
    [(3) Find the two angular frequencies where $chevron.l P chevron.r$ reaches half its maximum. Prove that their difference is $gamma$.],
    [(4) Find the Q factor in (2). After the drive stops, estimate the time for the energy to fall to $1 \/ upright(e)$ of its initial value and the corresponding number of cycles. Estimate the fraction lost per cycle.],
  )
]

#chapter(kind: "back", title: [Symbols and Terms])


#show table: set par(leading: 0.9em)
#glossary(
  ([differential equation], [An equation relating an unknown function to its derivatives. Its order is $n$ if the highest derivative has order $n$], [Section 1]),
  ([general solution, particular solution], [For an equation of order $n$, the general solution contains $n$ constants and covers all admissible initial conditions. Fixing the constants gives a particular solution], [Section 1]),
  ([separation of variables], [For $y' = f(t) g(y)$, integrate to obtain $integral dif y \/ g(y) = integral f(t) dif t + C$ where division is valid. If $g(y_0) = 0$, then $y = y_0$ is also a solution], [Section 2]),
  ([drag force], [A fluid force opposing relative velocity. Linear drag is $-b v$ and quadratic drag is $-c v abs(v)$], [Section 3]),
  ([terminal velocity $v_t$], [The limiting downward speed for $-b v$ is $m g \/ b$ and for $-c v abs(v)$ is $sqrt(m g \/ c)$], [Section 3]),
  ([time scale $tau$], [For linear drag and release from rest, $v = v_t (1 - upright(e)^(-t \/ tau))$ with $tau = m \/ b$. At $t = tau$ the speed is about 63% of the terminal velocity], [Section 3]),
  ([first-order linear differential equation], [An equation of the form $y' + p(t) y = q(t)$], [Section 4]),
  ([integrating factor $mu(t)$], [Multiplication by $mu = upright(e)^(integral p dif t)$ makes the left-hand side $(mu y)'$], [Section 4]),
  ([simple harmonic motion, amplitude $a$, angular frequency $omega$, phase], [Motion of the form $x = a cos (omega t - phi)$ with phase $omega t - phi$, period $T = 2 pi \/ omega$, and frequency $f = omega \/ (2 pi)$], [Section 5]),
  ([linear homogeneous equation], [An equation such as $x'' + a x' + b x = 0$. Every term contains $x$ or a derivative of the unknown function], [Section 6]),
  ([principle of superposition], [For solutions $x_1$ and $x_2$ of a linear homogeneous equation, $C_1 x_1 + C_2 x_2$ is also a solution], [Section 6]),
  ([characteristic equation], [For $x'' + a x' + b x = 0$, the equation is $lambda^2 + a lambda + b = 0$. Each root $lambda$ gives a solution $upright(e)^(lambda t)$], [Section 6]),
  ([complex representation, complex amplitude $A$], [Write $x = a cos (omega t - phi)$ as $op("Re") [A upright(e)^(-ii omega t)]$ with $A = a upright(e)^(ii phi)$. Differentiation multiplies the complex amplitude by $-ii omega$], [Section 7]),
  ([damping coefficient $gamma$, natural angular frequency $omega_0$], [In $x'' + gamma x' + omega_0^2 x = 0$, the parameters are $gamma = b \/ m$ and $omega_0 = sqrt(k \/ m)$], [Section 8]),
  ([damped oscillation], [For positive damping with $gamma < 2 omega_0$, the solution is $a upright(e)^(-gamma t \/ 2) cos (omega_1 t - phi)$ with $omega_1 = sqrt(omega_0^2 - gamma^2 \/ 4)$], [Section 8]),
  ([critical damping, overdamping], [At $gamma = 2 omega_0$ the solution is $(C_1 + C_2 t) upright(e)^(-omega_0 t)$. For $gamma > 2 omega_0$ it is a sum of two decaying exponentials], [Section 8]),
  ([inhomogeneous equation], [A linear equation with a forcing term independent of $x$. Its general solution is the general homogeneous solution plus one particular solution], [Section 9]),
  ([forced oscillation], [Steady motion $|A| cos (omega t - phi)$ at the angular frequency of a periodic force], [Section 9]),
  ([resonance], [For weak damping, the forced amplitude is large when the driving angular frequency $omega$ is near $omega_0$], [Section 9]),
  ([time average in the complex representation $chevron.l x y chevron.r$], [For $op("Re") [A upright(e)^(-ii omega t)]$ and $op("Re") [B upright(e)^(-ii omega t)]$ at the same angular frequency, the mean product over one period is $(1 \/ 2) op("Re") [A overline(B)]$], [Section 10]),
  ([resonance width $Delta omega$], [Width of the angular frequency interval with mean input power at least half the maximum. For linear drag, $Delta omega = gamma$], [Section 10]),
  ([Q factor], [The ratio $Q = omega_0 \/ gamma$ measures resonance sharpness. For weak damping, the fractional energy loss per cycle is approximately $2 pi \/ Q$], [Section 10]),
  ([equilibrium point, stability of equilibrium], [Zero force requires $U'(x_0) = 0$. Equilibrium is stable if $U''(x_0) > 0$ and unstable if $U''(x_0) < 0$. Zero curvature is inconclusive], [Section 11]),
  ([small-oscillation approximation], [At a stable point $x_0$, expand $U$ to second order in $x - x_0$. Positive curvature gives simple harmonic motion with angular frequency $sqrt(U''(x_0) \/ m)$ to this order], [Section 11]),
)
