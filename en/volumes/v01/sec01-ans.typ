#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// Figure for Solution 1.1(1): the four points and the curve through them (same parts and scale as Figure 1.2)
#let fig-ans11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.0, 0.55)
  xy-axes(x0: 0, x1: 3.4, y0: -2.5, y1: 2.6, sx: sx, sy: sy, xt: (1, 2, 3), yt: (-2, -1, 1, 2), xl: [$t$ (s)], yl: [$x$ (m)])
  fplot(t => 1 + 2 * t - t * t, 0, 3.15, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  for t in (0, 1, 2, 3) {
    circle((t * sx, (1 + 2 * t - t * t) * sy), radius: 0.06, fill: c.blue, stroke: none)
  }
})

#ans-chapter([Section 1: Position and Time])

#answer([1.1], aim: [Positions, displacement from endpoints, and distance traveled across a change of direction.])[
  #strong[(1)] Putting the numbers into $t$ gives
  $ x(0) = 1, quad x(1) = 1 + 2 - 1 = 2, quad x(2) = 1 + 4 - 4 = 1, quad x(3) = 1 + 6 - 9 = -2 $
  (in m). Connect the four points with a smooth, hill-shaped curve (part of a parabola that opens downward). When we complete the square in (3), we can check that the top of the hill is at $t = 1$~s, $x = 2$~m.
  #align(center, fig-ans11)

  #strong[(2)] The displacement is $Delta x = x(3) - x(0) = -2 - 1 = -3$~m. The object is now 3 m away from its first position, in the negative direction.

  #strong[(3)] Completing the square gives
  $ x(t) = 1 + 2 t - t^2 = 2 - (t^2 - 2 t + 1) = 2 - (t - 1)^2. $
  The square $(t - 1)^2$ is 0 at $t = 1$ and positive at every other time. So $x$ has its largest value, 2 m, at $t = 1$~s, and the object turns around there (from moving in the positive direction to moving in the negative direction).

  From $t = 0$ to $t = 1$~s, $x$ increases from 1 m to 2 m, so the distance traveled is 1 m. From $t = 1$~s to $t = 3$~s, $x$ decreases from 2 m to $-2$~m, so the distance traveled is $abs(-2 - 2) = 4$~m. In total, the distance traveled is $1 + 4 = 5$~m.

  The distance is 5 m. The 1 m forward offsets part of the 4 m backward, giving displacement $-3$~m of magnitude 3 m. Distance adds both lengths.
]

#answer([1.2], aim: [Piecewise position, displacement, distance traveled, and the effects of changing the origin or positive direction.])[
  #strong[(1)] For $4 <= t <= 8$, the person starts walking from $x = 6$~m at $t = 4$~s. In the $(t - 4)$ seconds after that, the person goes $2 (t - 4)$~m to the west. West is the negative direction, so $x = 6 - 2 (t - 4)$.

  At $t = 2$, the first formula gives $3 times 2 = 6$, and the second formula gives $6$. At $t = 4$, the second formula gives $6$, and the third formula gives $6 - 2 times 0 = 6$. The two formulas agree at each of these times, so the position of the person does not jump there. At $t = 8$, the third formula gives $6 - 2 times 4 = -2$. The positions are therefore $x(2) = 6$~m, $x(4) = 6$~m, and $x(8) = -2$~m.

  #strong[(2)] The displacement is $x(8) - x(0) = -2 - 0 = -2$~m (2 m to the west). To find the distance traveled, split the motion at the times when the direction changes, and add the parts. For $0 <= t <= 2$, the person goes 6 m to the east. For $2 <= t <= 4$, the person does not move, so the distance is 0 m. For $4 <= t <= 8$, the person goes from 6 m to $-2$~m, which is 8 m to the west. The total is $6 + 0 + 8 = 14$~m.

  #strong[(3)] The new origin is at the old position $x = 6$~m. West is now positive. Seen from the new origin, the point at the old position $x$ is $6 - x$ to the west, so $x' = 6 - x$. We check this formula. The old $x = 6$ (the new origin) gives $x' = 0$, and the old $x = 0$ (6 m west of the new origin) gives $x' = 6$. Both are correct.

  The displacement is
  $ x'(8) - x'(0) = (6 - (-2)) - (6 - 0) = 8 - 6 = 2 "m". $
  Shifting the origin does not change the displacement, and reversing the positive direction changes only its sign. So the new displacement is $-(-2) = 2$~m. “2 m, with west as positive” and “$-2$~m, with east as positive” describe the same shift: 2 m to the west.
]
