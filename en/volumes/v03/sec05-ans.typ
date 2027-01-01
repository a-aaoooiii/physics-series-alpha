#import "/en/template/physics.typ": *

#ans-chapter([Section 5: Simple Harmonic Motion])

#answer([5.1], aim: [Writing $A cos omega t + B sin omega t$ in the form with an amplitude and $phi$. Finding the period and the frequency from the angular frequency. Writing the largest values of the speed and the acceleration in terms of the amplitude and the angular frequency.])[
  #strong[(1)] The amplitude is
  $ a = sqrt(0.30^2 + 0.40^2) = sqrt(0.25) = 0.50 "m". $
  The angle $phi$ satisfies
  $ cos phi = 0.30 / 0.50 = 0.6, quad sin phi = 0.40 / 0.50 = 0.8. $
  Both $cos phi$ and $sin phi$ are positive, so $phi$ is an angle between $0$ and $pi \/ 2$, and $phi = arctan (4 \/ 3)$. The numerical value is $phi approx 0.93$~rad, so
  $ x(t) = 0.50 cos (2 t - 0.93). $

  #strong[(2)] Since $omega = 2$~rad/s, the period is $T = 2 pi \/ 2 = pi approx 3.1$~s, and the frequency is $f = 1 \/ T approx 0.32$~Hz.

  #strong[(3)] The largest value of the speed is $a omega = 0.50 times 2 = 1.0$~m/s. The largest value of the magnitude of the acceleration is $a omega^2 = 0.50 times 4 = 2.0$~m/s².
]

#answer([5.2], aim: [Finding the amplitude and $phi$ from the initial conditions. Checking that the energy of simple harmonic motion, $k a^2 \/ 2$, is the same whichever time we choose for the position and the velocity. Finding the positions at which the kinetic energy and the potential energy are equal.])[
  #strong[(1)] The angular frequency is $omega = sqrt(5.0 \/ 0.20) = 5.0$~rad/s. From the theorem in Section 1,
  $ A = 0.040 "m", quad B = v_0 / omega = (-0.15) / 5.0 = -0.030 "m", $
  so the amplitude is $a = sqrt(0.040^2 + 0.030^2) = 0.050$~m. The angle $phi$ satisfies
  $ cos phi = 0.040 / 0.050 = 0.8, quad sin phi = (-0.030) / 0.050 = -0.6. $
  Since $cos phi > 0$ and $sin phi < 0$, we have $-pi \/ 2 < phi < 0$, and $phi = -arctan (3 \/ 4) approx -0.64$~rad. The result $phi < 0$ means that $x$ was largest at a time before $t = 0$.

  #strong[(2)] From the amplitude, $E = (1 \/ 2) k a^2 = (1 \/ 2) times 5.0 times 0.050^2 = 6.25 times 10^(-3)$~J. From the position and the velocity at $t = 0$,
  $ E = 1 / 2 times 0.20 times 0.15^2 + 1 / 2 times 5.0 times 0.040^2 = 2.25 times 10^(-3) + 4.0 times 10^(-3) = 6.25 times 10^(-3) "J". $
  The two values agree.

  #strong[(3)] When the two energies are equal, each one is half of $E$, so $(1 \/ 2) k x^2 = (1 \/ 4) k a^2$. This gives $x^2 = a^2 \/ 2$, so $x = plus.minus a \/ sqrt(2) = plus.minus 0.050 \/ 1.41 approx plus.minus 0.035$~m.
]

#answer([5.3], aim: [Treating the motion of an object hanging from a spring as simple harmonic motion, with the displacement from the equilibrium position. Using the fact that gravity does not change the period.])[
  #strong[(1)] At the equilibrium position, $k x_e = m g$. So the spring is stretched by $x_e = 0.50 times 9.8 \/ 20 approx 0.25$~m.

  #strong[(2)] The angular frequency is $omega = sqrt(20 \/ 0.50) = sqrt(40) approx 6.3$~rad/s, and the period is $T = 2 pi \/ omega approx 0.99$~s. With downward as positive, $xi(0) = 0.10$~m and $xi'(0) = 0$, so
  $ xi(t) = 0.10 cos sqrt(40) t approx 0.10 cos 6.3 t $
  ($xi$ in m, $t$ in s).

  #strong[(3)] The highest position is $xi = -0.10$~m. This is $0.245 - 0.10 approx 0.15$~m below the position where the spring has its natural length. So the spring is still stretched.
]

#pagebreak(weak: true)
#answer([5.4], aim: [Finding the period of a pendulum, and finding the speed from the formula for the swing angle. Checking that the energy equation and the small-angle approximation give the same value.])[
  #strong[(1)] Since $omega = sqrt(9.8 \/ 2.45) = sqrt(4.0) = 2.0$~rad/s, the period is $T = 2 pi \/ 2.0 = pi approx 3.1$~s. The pendulum was released from rest, so
  $ theta(t) = 0.10 cos 2.0 t. $

  #strong[(2)] The speed of the bob is the rate at which its position along the circle, $s = ell theta$, changes. So the speed is
  $ abs(ell theta') = ell times 0.10 times 2.0 thin abs(sin 2.0 t). $
  Its largest value is $2.45 times 0.10 times 2.0 = 0.49$~m/s.

  From the energy, we find it as follows. The lowest point is lower than the point of release by $ell (1 - cos theta_0)$, so $(1 \/ 2) m v^2 = m g ell (1 - cos theta_0) approx m g ell theta_0^2 \/ 2$. Therefore
  $ v = theta_0 sqrt(g ell) = 0.10 times sqrt(9.8 times 2.45) = 0.10 times 4.9 = 0.49 "m/s". $
  The two values agree.
]
