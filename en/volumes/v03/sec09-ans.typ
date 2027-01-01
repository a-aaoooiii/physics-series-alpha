#import "/en/template/physics.typ": *

#ans-chapter([Section 9: Forced Oscillations and Resonance])

#answer([9.1], aim: [Finding one solution of an inhomogeneous equation, and adding the general solution of the homogeneous equation to build the general solution. Determining the constants from the initial conditions, and reading the motion.])[
  #strong[(1)] Put the constant function $x = c$ into the equation. This gives $4 c = 8$, so $x = 2$ is one solution. The general solution of the homogeneous equation $x'' + 4 x = 0$ is $C_1 cos 2 t + C_2 sin 2 t$, so the general solution is
  $ x = 2 + C_1 cos 2 t + C_2 sin 2 t. $

  #strong[(2)] From $x(0) = 2 + C_1 = 0$ we get $C_1 = -2$, and from $x'(0) = 2 C_2 = 0$ we get $C_2 = 0$. So
  $ x = 2 - 2 cos 2 t. $
  Since $cos 2 t$ goes from $-1$ to 1, the object moves back and forth in the range $0 <= x <= 4$ (in m). The center of the motion is $x = 2$, the equilibrium position when the force is applied gently. The object goes past this position and reaches $x = 4$, twice as far from the start.
]

#answer([9.2], aim: [Calculating numerical values of the amplitude $f_0 \/ sqrt((omega_0^2 - omega^2)^2 + gamma^2 omega^2)$ and the phase lag $phi$ of a forced oscillation. Noticing that $phi$ is larger than $pi \/ 2$ when $omega > omega_0$. Using the phases of the velocity and the force to explain why the amplitude becomes large at resonance.])[
  #strong[(1)] Here $omega_0^2 = 100$ and $gamma = 2.0$.

  For $omega = 5$, we have $omega_0^2 - omega^2 = 75$ and $gamma omega = 10$, so
  $ |A| = 0.50 / sqrt(75^2 + 10^2) approx 6.6 times 10^(-3) "m", quad phi = arctan 10 / 75 approx 0.13 "rad" $
  ($phi$ is about $7.6 degree$).

  For $omega = 10$, we have $omega_0^2 - omega^2 = 0$ and $gamma omega = 20$, so the amplitude is $0.50 \/ 20 = 0.025$~m, and the phase lag is $phi = pi \/ 2$ ($90 degree$).

  For $omega = 20$, we have $omega_0^2 - omega^2 = -300$ and $gamma omega = 40$, so the amplitude is
  $ |A| = 0.50 / sqrt(300^2 + 40^2) approx 1.7 times 10^(-3) "m". $
  Since $cos phi < 0$ and $sin phi > 0$, the phase lag $phi$ is between $pi \/ 2$ and $pi$:
  $ phi = pi - arctan 40 / 300 approx 3.01 "rad" $
  (about $172 degree$).

  At resonance, $omega = 10$, the amplitude is 5 times the amplitude for slow pushing, $f_0 \/ omega_0^2 = 0.0050$~m. This agrees with $omega_0 \/ gamma = 5$.

  #strong[(2)] At $omega = omega_0$, the phase lag is $phi = pi \/ 2$. The phase of the velocity is ahead of the displacement by $pi \/ 2$, so the velocity changes exactly in phase with the driving force (both are proportional to $cos 10 t$). The force always acts in the direction in which the object moves, so the power $F v$ is always 0 or positive. Energy therefore keeps going into the oscillation, and the amplitude becomes large.
]

#answer([9.3], aim: [Checking whether the solution for resonance without drag satisfies the initial conditions. Finding a time from the fact that the amplitude grows in proportion to the time.])[
  #strong[(1)] The function $x_p = (f_0 \/ (2 omega_0)) t sin omega_0 t$ satisfies $x_p (0) = 0$, and the formula for $x'_p$ in the example gives $x'_p (0) = 0$. So $x_p$ already satisfies the initial conditions. We do not need to add a solution of the homogeneous equation, and $x = x_p$ (both constants, $C_1$ and $C_2$, are 0).

  #strong[(2)] The amplitude is $f_0 t \/ (2 omega_0) = 0.20 t \/ 20 = 0.010 t$ (in m). It is larger than 0.10 m when $t > 10$~s.
]

#pagebreak(weak: true)
#answer([9.4], aim: [Using the fact that the amplitude at resonance is $omega_0 \/ gamma$ times the amplitude for slow pushing. Estimating, with an approximation, how far the angular frequency of the largest amplitude is from $omega_0$.])[
  Since $omega_0 \/ gamma = 3.0 \/ 0.030 = 100$, the amplitude is about 100 times the amplitude for slow pushing.

  The amplitude is largest at the following value of $omega$:
  $ omega = sqrt(omega_0^2 - gamma^2 / 2) = omega_0 sqrt(1 - gamma^2 / (2 omega_0^2)). $
  Set $u = gamma^2 \/ (2 omega_0^2)$ and use $sqrt(1 - u) approx 1 - u \/ 2$. The difference from $omega_0$ is
  $ omega_0 gamma^2 / (4 omega_0^2) = gamma^2 / (4 omega_0) = (0.030^2) / (4 times 3.0) approx 7.5 times 10^(-5) "rad/s", $
  which is only about 0.003% of $omega_0$. If the drag is weak, we may think of resonance as happening at $omega = omega_0$.
]
