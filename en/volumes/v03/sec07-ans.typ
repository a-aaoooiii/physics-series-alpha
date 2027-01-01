#import "/en/template/physics.typ": *

#ans-chapter([Section 7: Solving Oscillations with Complex Numbers])

#answer([7.1], aim: [Writing the real general solution $upright(e)^(-alpha t) (C_1 cos beta t + C_2 sin beta t)$ from the complex solutions $-alpha plus.minus ii beta$ of the characteristic equation.])[
  #strong[(1)] From $lambda^2 + 9 = 0$ we get $lambda = plus.minus 3 ii$ ($alpha = 0$, $beta = 3$), so
  $ x = C_1 cos 3 t + C_2 sin 3 t. $

  #strong[(2)] From $lambda^2 + 2 lambda + 10 = 0$ we get $lambda = -1 plus.minus sqrt(1 - 10) = -1 plus.minus 3 ii$, so
  $ x = upright(e)^(-t) (C_1 cos 3 t + C_2 sin 3 t). $
  The motion oscillates while it gets smaller.

  #strong[(3)] From $lambda^2 - 2 lambda + 5 = 0$ we get $lambda = 1 plus.minus sqrt(1 - 5) = 1 plus.minus 2 ii$ ($alpha = -1$), so
  $ x = upright(e)^t (C_1 cos 2 t + C_2 sin 2 t). $
  The motion oscillates while its amplitude gets larger and larger.
]

#answer([7.2], aim: [Reading the complex amplitude from the formula for an oscillation, and writing the oscillation from its complex amplitude. Using the fact that the complex amplitude of the velocity is $-ii omega A$.])[
  #strong[(1)] Since $a = 2$ and $phi = pi \/ 3$, we get $A = 2 upright(e)^(ii pi \/ 3) = 2 (cos (pi \/ 3) + ii sin (pi \/ 3)) = 1 + sqrt(3) ii$.

  #strong[(2)] Since $-sin theta = cos (theta + pi \/ 2)$, we have $-3 sin omega t = 3 cos (omega t - (-pi \/ 2))$. So $a = 3$ and $phi = -pi \/ 2$, which gives $A = 3 upright(e)^(-ii pi \/ 2) = -3 ii$. To check this, calculate
  $ op("Re") [-3 ii (cos omega t - ii sin omega t)] = op("Re") [-3 ii cos omega t - 3 sin omega t] = -3 sin omega t $
  (we used $ii^2 = -1$).

  #strong[(3)] The complex amplitude of the velocity is $-ii omega A = upright(e)^(-ii pi \/ 2) omega dot 2 upright(e)^(ii pi \/ 3) = 2 omega upright(e)^(-ii pi \/ 6)$. Its absolute value is $2 omega$ and its argument is $-pi \/ 6$, so
  $ v = 2 omega cos (omega t + pi / 6). $
  If we differentiate $x$ directly, we get $-2 omega sin (omega t - pi \/ 3) = 2 omega cos (omega t - pi \/ 3 + pi \/ 2)$, which agrees.
]

#answer([7.3], aim: [Calculating a sum of oscillations with the same angular frequency as a sum of complex amplitudes.])[
  #strong[(1)] The complex amplitude of $2 cos omega t$ is 2, and the complex amplitude of $2 sin omega t = 2 cos (omega t - pi \/ 2)$ is $2 ii$. Their sum is $A = 2 + 2 ii = 2 sqrt(2) upright(e)^(ii pi \/ 4)$, so
  $ 2 cos omega t + 2 sin omega t = 2 sqrt(2) cos (omega t - pi / 4). $

  #strong[(2)] The complex amplitudes of the three oscillations are 1, $upright(e)^(2 pi ii \/ 3)$, and $upright(e)^(-2 pi ii \/ 3)$ (for $cos (omega t + 2 pi \/ 3)$, we have $phi = -2 pi \/ 3$). Their sum is
  $ 1 + upright(e)^(2 pi ii \/ 3) + upright(e)^(-2 pi ii \/ 3) = 1 + 2 cos (2 pi) / 3 = 1 + 2 times (- 1 / 2) = 0, $
  so the sum of the three oscillations is always 0. In the complex plane, the three arrows of length 1 are $120 degree$ apart. When we add them, they form a closed equilateral triangle.
]

#answer([7.4], aim: [When the square of an oscillation appears, as in the kinetic energy, we must take the real part first and then calculate.])[
  #strong[(1)] The complex amplitude of the velocity is $-ii omega A = a omega upright(e)^(ii (phi - pi \/ 2))$, so
  $ v = a omega cos (omega t - phi + pi / 2) = -a omega sin (omega t - phi). $
  The kinetic energy is $(1 \/ 2) m a^2 omega^2 sin^2 (omega t - phi)$. The average of $sin^2$ over one period is $1 \/ 2$ (Section 5), so the average of the kinetic energy is $m a^2 omega^2 \/ 4$.

  #strong[(2)] Since $A^2 = a^2 upright(e)^(2 ii phi)$,
  $ V^2 = (-ii omega)^2 A^2 upright(e)^(-2 ii omega t) = -a^2 omega^2 upright(e)^(-ii (2 omega t - 2 phi)), quad op("Re") (V^2) = -a^2 omega^2 cos (2 omega t - 2 phi). $
  The average of $cos$ over one period is 0, so taking the real part after squaring gives an average of 0. This is different from the true average, $m a^2 omega^2 \/ 4$.
]
