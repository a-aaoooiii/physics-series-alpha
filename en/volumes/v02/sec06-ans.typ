#import "/en/template/physics.typ": *

#ans-chapter([Section 6: Complex Numbers and the Complex Plane])

#answer([6.1], aim: [Calculating with complex numbers as with algebraic expressions, using $ii^2 = -1$. In a division, multiplying by the conjugate of the denominator to turn the denominator into a real number.])[
  #strong[(1)] The sum is $z + w = (2 + 1) + ii (3 - 1) = 3 + 2 ii$. The product is
  $ z w = (2 + 3 ii)(1 - ii) = 2 - 2 ii + 3 ii - 3 ii^2 = 5 + ii. $
  The conjugate is $overline(z) = 2 - 3 ii$, and the absolute value is $|z| = sqrt(2^2 + 3^2) = sqrt(13)$.

  #strong[(2)] Multiply the numerator and the denominator by $overline(w) = 1 + ii$. Since $|w|^2 = 1 + 1 = 2$,
  $ z / w = ((2 + 3 ii)(1 + ii)) / 2 = (2 + 2 ii + 3 ii + 3 ii^2) / 2 = (-1 + 5 ii) / 2 = - 1 / 2 + 5 / 2 ii. $

  #strong[(3)] The number $z$ is the point $(2, 3)$, $w$ is the point $(1, -1)$, and $z + w = 3 + 2 ii$ is the point $(3, 2)$. The arrow from the point $(2, 3)$ to the point $(3, 2)$ is $(1, -1)$, the same as the arrow of $w$. So the four points, the origin, $z$, $z + w$, and $w$, are the vertices of a parallelogram, and $z + w$ is its diagonal from the origin.
]

#answer([6.2], aim: [Reading off the absolute value and the argument to write a number in polar form. Checking that to multiply in polar form, we multiply the absolute values and add the arguments.])[
  #strong[(1)] The number $1 + ii$ has absolute value $sqrt(2)$. It is the point $(1, 1)$, so its argument is $pi \/ 4$. The number $-1 + sqrt(3) ii$ has absolute value $sqrt(1 + 3) = 2$. The point $(-1, sqrt(3))$ is in the second quadrant, with $cos theta = -1 \/ 2$ and $sin theta = sqrt(3) \/ 2$, so the argument is $2 pi \/ 3$. The number $-2 ii$ has absolute value 2. It is on the negative side of the imaginary axis, so its argument is $- pi \/ 2$. In polar form, the three numbers are
  $ 1 + ii &= sqrt(2) (cos pi / 4 + ii sin pi / 4) \
    -1 + sqrt(3) ii &= 2 (cos (2 pi) / 3 + ii sin (2 pi) / 3) \
    -2 ii &= 2 (cos (- pi / 2) + ii sin (- pi / 2)). $

  #strong[(2)] The absolute value is $sqrt(2) times 2 = 2 sqrt(2)$, and the argument is $pi \/ 4 + 2 pi \/ 3 = 11 pi \/ 12$. (Since $-pi < 11 pi \/ 12 <= pi$, this is the principal value.) Expanding the product gives
  $ (1 + ii)(-1 + sqrt(3) ii) = -1 + sqrt(3) ii - ii + sqrt(3) ii^2 = (-1 - sqrt(3)) + (sqrt(3) - 1) ii. $
  The square of its absolute value is $(1 + sqrt(3))^2 + (sqrt(3) - 1)^2 = (4 + 2 sqrt(3)) + (4 - 2 sqrt(3)) = 8$. So the absolute value is $sqrt(8) = 2 sqrt(2)$, and the two results agree.

  #strong[(3)] The formula for multiplication gives $|z| = |(z \/ w) dot w| = |z \/ w| |w|$. Dividing by $|w| != 0$, we get $abs(z \/ w) = abs(z) \/ abs(w)$. For the argument, we have $arg z = arg (z \/ w) + arg w$ (the two sides may differ by an integer multiple of $2 pi$). Therefore $arg (z \/ w) = arg z - arg w$.
]

#answer([6.3], aim: [Finding an $n$th power with De Moivre's theorem. Finding $n$th roots from the $n$th root of the absolute value and the argument divided by $n$ (there are $n$ of them, each shifted by $2 pi \/ n$ from the one before).])[
  #strong[(1)] Since $1 + ii = sqrt(2) (cos (pi \/ 4) + ii sin (pi \/ 4))$,
  $ (1 + ii)^8 = (sqrt(2))^8 (cos 2 pi + ii sin 2 pi) = 16. $

  #strong[(2)] Let $z = r (cos theta + ii sin theta)$. By De Moivre's theorem, $z^3 = r^3 (cos 3 theta + ii sin 3 theta)$. On the other hand,
  $ 8 ii = 8 (cos pi / 2 + ii sin pi / 2). $
  So $r^3 = 8$, which gives $r = 2$. The argument satisfies $3 theta = pi \/ 2 + 2 pi k$ ($k$ is an integer), which gives $theta = pi \/ 6 + 2 pi k \/ 3$. For $k = 0, 1, 2$ we get $theta = pi \/ 6, 5 pi \/ 6, 3 pi \/ 2$, so
  $ z = sqrt(3) + ii, quad - sqrt(3) + ii, quad -2 ii. $
  The cube of each of these numbers is $8 ii$ (for example, $(-2 ii)^3 = -8 ii^3 = -8 ii^2 dot ii = 8 ii$).
]

#answer([6.4], aim: [Calculating a rotation of the plane as multiplication by a complex number with absolute value 1. A rotation does not change the distance from the origin.])[
  Represent the point $(3, 1)$ by $z = 3 + ii$.

  #strong[(1)] To rotate through $90 degree$, multiply by $ii$. Since $(3 + ii) ii = 3 ii + ii^2 = -1 + 3 ii$, the rotated point is $(-1, 3)$.

  #strong[(2)] To rotate through $60 degree$, multiply by $cos 60 degree + ii sin 60 degree = 1 \/ 2 + (sqrt(3) \/ 2) ii$:
  $ (3 + ii)(1 / 2 + sqrt(3) / 2 ii) = 3 / 2 + (3 sqrt(3)) / 2 ii + 1 / 2 ii + sqrt(3) / 2 ii^2 = (3 - sqrt(3)) / 2 + (3 sqrt(3) + 1) / 2 ii. $
  So the rotated point is $((3 - sqrt(3)) \/ 2, (3 sqrt(3) + 1) \/ 2) approx (0.634, 3.098)$.

  Now check the distances from the origin. For the original point, the distance is $sqrt(9 + 1) = sqrt(10)$. For the point in (1), it is $sqrt(1 + 9) = sqrt(10)$. For the point in (2), the square of the distance is $((3 - sqrt(3))^2 + (3 sqrt(3) + 1)^2) \/ 4 = ((12 - 6 sqrt(3)) + (28 + 6 sqrt(3))) \/ 4 = 10$, so the distance is again $sqrt(10)$. The reason is that multiplication by a number with absolute value 1 does not change the absolute value.
]
