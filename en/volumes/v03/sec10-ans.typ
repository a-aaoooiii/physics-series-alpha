#import "/en/template/physics.typ": *

#ans-chapter([Section 10: The Sharpness of Resonance])

#answer([10.1], aim: [Writing oscillations with complex amplitudes, and finding the time average of a product with $(1 \/ 2) op("Re") [A overline(B)]$.])[
  #strong[(1)] The complex amplitude of $cos omega t$ is 1, so $chevron.l cos^2 omega t chevron.r = (1 \/ 2) op("Re") [1 times 1] = 1 \/ 2$.

  #strong[(2)] Since $sin omega t = op("Re") [ii upright(e)^(-ii omega t)]$ (the real part of $ii (cos omega t - ii sin omega t)$ is $sin omega t$), the complex amplitude is $ii$. Its conjugate is $overline(ii) = -ii$, so
  $ chevron.l cos omega t sin omega t chevron.r = 1 / 2 op("Re") [1 times (-ii)] = 0. $

  #strong[(3)] The complex amplitude of $cos (omega t - phi)$ is $upright(e)^(ii phi)$, so
  $ chevron.l cos omega t cos (omega t - phi) chevron.r = 1 / 2 op("Re") [upright(e)^(-ii phi)] = 1 / 2 cos phi. $
  If the phases differ by $pi \/ 2$, the average is 0.
]

#answer([10.2], aim: [Finding the maximum of the average power, $F_0^2 \/ (2 m gamma)$, and the Q factor. Finding the angular frequencies at half the maximum height from quadratic equations, and checking that the width is $gamma$.])[
  #strong[(1)] The maximum of the average power is
  $ P_"max" = F_0^2 / (2 m gamma) = 0.10^2 / (2 times 0.20 times 2.0) = 1.25 times 10^(-2) "W". $
  The Q factor is $Q = omega_0 \/ gamma = 10 \/ 2.0 = 5$.

  #strong[(2)] The average power is $P_"max" \/ 2$ when $(100 - omega^2) \/ (2.0 omega)$ is 1 or $-1$, so
  $ omega^2 + 2.0 omega - 100 = 0, quad omega^2 - 2.0 omega - 100 = 0. $
  The quadratic formula gives the positive solutions
  $ omega = -1.0 + sqrt(101) approx 9.05 "rad/s", quad omega = 1.0 + sqrt(101) approx 11.05 "rad/s". $
  Their difference is $11.05 - 9.05 = 2.0$~rad/s, which is equal to $gamma$.
]

#answer([10.3], aim: [Finding $gamma$ from the fact that the amplitude of a damped oscillation decreases as $upright(e)^(-gamma t \/ 2)$, and converting it to the Q factor. Checking that the Q factor found from how slowly the oscillation decays also describes the sharpness of resonance.])[
  #strong[(1)] The amplitude decreases as $upright(e)^(-gamma t \/ 2)$, and it becomes half as large in 20 periods, so
  $ upright(e)^(-gamma times 20 T \/ 2) = 1 / 2, quad gamma = (ln 2) / (10 T). $
  Since $omega_0 = 2 pi \/ T$,
  $ Q = omega_0 / gamma = (2 pi) / T times (10 T) / (ln 2) = (20 pi) / (ln 2) approx 91. $

  #strong[(2)] The resonance width is $gamma = omega_0 \/ Q$, which is about $1 \/ 91$ of $omega_0$. When the force drives the pendulum exactly at $omega = omega_0$, the amplitude is $omega_0 \/ gamma = Q$ times the amplitude for slow pushing, that is, about 91 times. The Q factor that we found from the decrease of the amplitude also describes the sharpness of resonance.
]

#answer([10.4], aim: [Connecting the condition for half the maximum height with the formula for the phase lag.])[
  From Step 3, the average power is $P_"max" \/ 2$ when $(omega_0^2 - omega^2) \/ (gamma omega) = plus.minus 1$. Then
  $ tan phi = (gamma omega) / (omega_0^2 - omega^2) = plus.minus 1. $
  The phase lag $phi$ is between 0 and $pi$. So $phi = pi \/ 4$ if $omega < omega_0$ ($tan phi = 1$), and $phi = 3 pi \/ 4$ if $omega > omega_0$ ($tan phi = -1$).
]
