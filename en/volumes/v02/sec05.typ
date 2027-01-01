#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 5.1: height of a bouncing ball. Each bounce multiplies the speed by beta
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let beta = 0.7
  let t0 = 1.0
  let (sx, sy) = (1.75, 2.2)
  xy-axes(x1: 5.9, y1: 1.15, sx: sx, sy: sy, xt: (), yt: (), xl: [time], yl: [height])
  fplot(t => 1 - (t / t0) * (t / t0), 0, t0, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.2pt))
  let start = t0
  let v = beta
  for k in range(9) {
    let d = 2 * v * t0
    let hk = v * v
    let s0 = start
    fplot(t => calc.max(0, 4 * hk * (t - s0) * (s0 + d - t) / (d * d)), s0, s0 + d, sx: sx, sy: sy, n: 40, stroke: (paint: c.blue, thickness: 1.2pt))
    start = start + d
    v = v * beta
  }
  let T = t0 * (1 + beta) / (1 - beta)
  line((T * sx, -0.06), (T * sx, 0.5), stroke: (paint: c.red, thickness: 0.7pt, dash: "dashed"))
  content((T * sx, 0.55), anchor: "south", lab(size: 8pt, fill: c.red)[stops at time $T$])
  content((-0.1, 1 * sy), anchor: "east", lab(size: 8pt)[$h$ ])
  content((t0 * sx, -0.12), anchor: "north", lab(size: 8pt)[$t_0$])
})

#opener(no: 5, title: [Series and Convergence], subtitle: [Limits of partial sums])

#goals(
  [Define the sum of a series as the limit of its partial sums, and derive the sum of a #strong[geometric series] and the condition for it to converge],
  [Find the #strong[radius of convergence] of a power series with the #strong[ratio test]],
  [Show that a Taylor series equals the original function by showing that the remainder approaches 0, and use the series to calculate values such as $upright(e)^x$ and $ln 2$],
)

#prereq[Section 2 (natural logarithm, $ln (a \/ b) = ln a - ln b$), Section 3 (derivatives of trigonometric functions), and Section 4 (Taylor's theorem); Volume 1, Section 5 (a definite integral is the limit of a sum of rectangles). You also need high school math (limits of sequences, reviewed in the Background box below) and high school physics (free fall, reviewed in the example “A bouncing ball comes to rest”).]

#part[Context]

In Section 4 we saw cases in which the approximation of a function gets better and better as we raise the degree of the Taylor polynomial. Then can we let the degree grow without bound, and write the function exactly, as a sum that goes on forever? For example, it would be useful if we could write $upright(e)^x = 1 + x + x^2 \/ 2! + dots.c$, a sum with no end.

But a sum that goes on forever does not always have a meaning. The sum $1 + 1 + 1 + dots.c$ grows without bound. The value of $1 - 1 + 1 - 1 + dots.c$ goes back and forth between 0 and 1, depending on where we stop. Convergence determines whether an infinite series has a sum. In physics, we also use these ideas to find a total over infinitely many events. One example is the time that a bouncing ball takes to come to rest.

#recall(src: [high school math and Section 4])[
  - Limit of a sequence: if $|r| < 1$, then $r^n -> 0$ (as $n -> infinity$). If $|r| > 1$, then $|r^n|$ grows without bound.
  - An increasing sequence that is bounded above converges. (Its terms keep increasing, but they never exceed some fixed number.) We accept this property from high school calculus.
  - Taylor's theorem: suppose that $f$ can be differentiated $n + 1$ times, and that $|f^((n + 1))| <= M$ between 0 and $x$. Then the remainder $R_n$ in the following equation satisfies $|R_n| <= M abs(x)^(n + 1) \/ (n + 1)!$.
    $ f(x) = sum_(k=0)^n (f^((k))(0)) / k! x^k + R_n. $
]

#part[The sum of a series]

#definition(title: [Definition: Convergence of a series])[
  If we keep adding the terms of a sequence $a_0, a_1, a_2, dots$ without end, we get
  $ a_0 + a_1 + a_2 + dots.c = sum_(k=0)^infinity a_k. $
  This is called a #strong[series]. The sum of the first $n + 1$ terms, $S_n = a_0 + a_1 + dots.c + a_n$, is called a #strong[partial sum]. If $S_n$ approaches a value $S$ as $n -> infinity$, we say that the series #strong[converges], and we call $S$ the sum of the series. If there is no value that $S_n$ approaches, we say that the series #strong[diverges].
]

We can never finish adding all the terms of an infinite sum. So we add the terms only up to some point (a partial sum), and we define the sum of the series as the value that the partial sums approach. In Volume 1 we used the same idea when we defined the definite integral as the limit of a sum of rectangles.

#step(1, [Add up a geometric series])[
  Consider the series with $a_k = r^k$ ($k = 0, 1, 2, dots$). Multiply the partial sum $S_n = 1 + r + r^2 + dots.c + r^n$ by $r$ to get $r S_n = r + r^2 + dots.c + r^(n + 1)$. When we subtract, almost all the terms cancel, and we are left with $S_n - r S_n = 1 - r^(n + 1)$. So, if $r != 1$,
  $ S_n = (1 - r^(n + 1)) / (1 - r). $
  If $|r| < 1$, then $r^(n + 1) -> 0$, so $S_n -> 1 \/ (1 - r)$. If $|r| >= 1$, the series diverges, and there are three cases to check. For $r = 1$, the partial sum $S_n = n + 1$ grows without bound. For $r = -1$, the partial sum $S_n$ goes back and forth between 1 and 0. For $|r| > 1$, the size of the power, $|r^(n + 1)|$, grows without bound, so $|S_n|$ also grows without bound.
]

#theorem(title: [Geometric series])[
  If $|r| < 1$, then
  $ sum_(k=0)^infinity r^k = 1 + r + r^2 + dots.c = 1 / (1 - r). $
  If $|r| >= 1$, the series diverges. This series is called a #strong[geometric series].
]

#example(title: [A bouncing ball comes to rest])[
  A ball is released from rest at height $h$. Assume that each time the ball hits the floor, its speed just after the bounce is $beta$ times its speed just before the bounce ($0 < beta < 1$). Ignore air resistance.

  Let $t_0 = sqrt(2 h \/ g)$ be the time that the first fall takes. The ball reaches the floor with speed $g t_0$, so its speed after the first bounce is $beta$ times this speed. A ball that leaves the floor straight up with speed $v$ comes back after a time $2 v \/ g$. So the first round trip (up and back down) takes $2 beta t_0$, the second takes $2 beta^2 t_0$, and so on. The round trips never end, but the total time is
  $ T = t_0 + 2 beta t_0 (1 + beta + beta^2 + dots.c) = t_0 + (2 beta t_0) / (1 - beta) = (1 + beta) / (1 - beta) t_0, $
  which is finite. The ball bounces infinitely many times, and yet it comes to rest at time $T$ (Figure 5.1). If $h = 1.25$~m and $g = 9.8 space "m/s"^2$, then $t_0 approx 0.505$~s. With $beta = 0.8$, we get $T = 9 t_0 approx 4.5$~s.
]

#zu([5.1], fig51, [The height of a bouncing ball as a function of time (for $beta = 0.7$). Each round trip takes $beta$ times as long as the one before. The round trips never end, but their total time is finite, so the ball comes to rest at time $T$.])

#part[Checking convergence]

#step(2, [Terms must approach 0, but that is not enough])[
  If a series converges, its terms approach 0. The reason is that $a_n = S_n - S_(n - 1)$, and both $S_n$ and $S_(n - 1)$ approach the same value $S$. But the reverse is not true: a series can diverge even though its terms approach 0. For example, the terms $a_k = 1 \/ k$ ($k = 1, 2, dots$) approach 0, but $sum 1 \/ k$ diverges. For $k <= x <= k + 1$ we have $1 \/ x <= 1 \/ k$, so $1 \/ k >= integral_k^(k + 1) dif x \/ x$. Adding these inequalities gives
  $ 1 + 1 / 2 + dots.c + 1 / n >= integral_1^(n + 1) 1 / x dif x = ln (n + 1). $
  As $n$ increases, $ln (n + 1)$ grows without bound, so the partial sums also grow without bound.
]

#step(3, [Look at the ratio of neighboring terms])[
  Take a series $sum a_k$ whose terms are all positive. Suppose that the ratio of neighboring terms, $a_(k + 1) \/ a_k$, approaches a value $L$ as $k -> infinity$. If $L < 1$, choose one number $q$ with $L < q < 1$. The ratio approaches $L$, so from some index $N$ onward the ratio is smaller than $q$, and $a_(k + 1) <= q a_k$. Then $a_(N + j) <= a_N q^j$, so a partial sum that starts from the term $a_N$ never exceeds the geometric series $a_N (1 + q + q^2 + dots.c) = a_N \/ (1 - q)$. Now add the first $N$ terms, $a_0 + dots.c + a_(N - 1)$, to $a_N \/ (1 - q)$. The partial sums of the whole series never exceed this total. Because the terms are positive, the partial sums keep increasing, and they never exceed this fixed number, so the series converges. If $L > 1$, the terms get larger and larger from some point onward. They do not approach 0, so the series diverges.
]

#theorem(title: [Ratio test])[
  Let $sum a_k$ be a series with positive terms, and suppose that $a_(k + 1) \/ a_k -> L$. If $L < 1$, the series converges. If $L > 1$, the series diverges. (If $L = 1$, this method cannot decide.) This is called the #strong[ratio test].
]

Some series also contain negative terms. Even then, if the series of absolute values $sum |a_k|$ converges, the original series converges too. The reason is as follows. Split $a_k$ into two parts. The positive part is $p_k = (|a_k| + a_k) \/ 2$, which is $a_k$ if $a_k$ is positive and 0 otherwise. The negative part is $m_k = (|a_k| - a_k) \/ 2$, which is $-a_k$ if $a_k$ is negative and 0 otherwise. Then $a_k = p_k - m_k$. Since $0 <= p_k <= |a_k|$, the partial sums of $sum p_k$ never decrease and never exceed $sum |a_k|$, so $sum p_k$ converges. For the same reason, $sum m_k$ converges. Each partial sum of $sum a_k$ is the difference between the partial sums of these two series, so $sum a_k$ converges.

#part[Power series and the radius of convergence]

A series of the form $sum_(k=0)^infinity c_k x^k$ is called a #strong[power series]. If we let the degree of a Taylor polynomial grow without bound, we get the #strong[Taylor series], which is a power series. Whether a power series converges depends on the value of $x$.

#step(4, [Apply the ratio test to a power series])[
  Assume that $c_k != 0$. The ratio of the absolute values of neighboring terms is
  $ (|c_(k + 1) x^(k + 1)|) / (|c_k x^k|) = (|c_(k + 1)|) / (|c_k|) |x|. $
  If $|c_k \/ c_(k + 1)|$ approaches $R$ as $k -> infinity$, this ratio approaches $abs(x) \/ R$. For $|x| < R$, the ratio test tells us that the series of absolute values converges, so the original series converges too. For $|x| > R$, as in Step 3, the absolute values of the terms, $|c_k x^k|$, get larger and larger as we go on, and do not approach 0. Then the terms $c_k x^k$ do not approach 0 either, so by Step 2 the original series diverges. If $|c_k \/ c_(k + 1)|$ grows without bound, the ratio of neighboring terms approaches 0. Then the series converges for every $x$, and $R = infinity$. If $|c_k \/ c_(k + 1)|$ approaches 0, the ratio of neighboring terms grows without bound for $x != 0$. Then the terms do not approach 0, so the series diverges, and $R = 0$.
]

#definition(title: [Definition: Radius of convergence])[
  Suppose that a power series $sum c_k x^k$ converges for $|x| < R$ and diverges for $|x| > R$. Then $R$ is called the #strong[radius of convergence]. If $|c_k \/ c_(k + 1)|$ approaches a value, that value is $R$. If the series converges for every $x$, we write $R = infinity$.
]

For example, the Taylor series of $upright(e)^x$ has $c_k = 1 \/ k!$. So $|c_k \/ c_(k + 1)| = (k + 1)! \/ k! = k + 1 -> infinity$, and $R = infinity$. The Taylor series of $ln (1 + x)$ is $x - x^2 \/ 2 + x^3 \/ 3 - dots.c$, which has $|c_k| = 1 \/ k$. So $|c_k \/ c_(k + 1)| = (k + 1) \/ k -> 1$, and $R = 1$. In Section 4 we could not use the expansion of $ln (1 + x)$ at $x = 2$. The reason is that $x = 2$ is outside the radius of convergence.

#part[Does a Taylor series equal the original function?]

Even if a Taylor series converges, its sum is not always equal to the original function. To show that they are equal, we check that the remainder $R_n$ in Taylor's theorem approaches 0.

#example(title: [$upright(e)^x$ equals its Taylor series])[
  Choose one value of $x$ and keep it fixed. For $s$ between $0$ and $x$, we have $upright(e)^s <= upright(e)^(|x|)$, so Taylor's theorem gives
  $ |R_n| <= upright(e)^(|x|) (|x|^(n + 1)) / (n + 1)!. $
  Let $b_n = abs(x)^(n + 1) \/ (n + 1)!$. Then $b_(n + 1) \/ b_n = abs(x) \/ (n + 2) -> 0$, so by the ratio test $sum b_n$ converges, and its terms $b_n$ approach 0. Therefore $R_n -> 0$, and for every real number $x$,
  $ upright(e)^x = sum_(k=0)^infinity x^k / k! = 1 + x + x^2 / 2! + x^3 / 3! + dots.c. $
  The same reasoning works for $sin x$ and $cos x$, because the absolute values of their derivatives are always 1 or less. So $sin x$ and $cos x$ also equal their Taylor series for every $x$.
]

#example(title: [$ln (1 + x)$ and $ln 2$])[
  We can find the Taylor series of $ln (1 + x)$ from the geometric series. Rewrite the formula in Step 1 as
  $ 1 / (1 - r) = S_n + r^(n + 1) / (1 - r) $
  (if you write the right-hand side over a common denominator, you get back the left-hand side). Setting $r = -s$ gives
  $ 1 / (1 + s) = 1 - s + s^2 - dots.c + (-s)^n + (-s)^(n + 1) / (1 + s). $
  Integrate this equation from $s = 0$ to $x$:
  $ ln (1 + x) = x - x^2 / 2 + x^3 / 3 - dots.c + (-1)^n x^(n + 1) / (n + 1) + integral_0^x (-s)^(n + 1) / (1 + s) dif s. $
  If $0 <= x <= 1$, the absolute value of the last integral is at most $integral_0^x s^(n + 1) dif s = x^(n + 2) \/ (n + 2)$, which approaches 0. If $-1 < x < 0$, then $1 + s >= 1 + x > 0$ for $x <= s <= 0$, so
  $ abs(integral_0^x (-s)^(n + 1) / (1 + s) dif s) <= 1 / (1 + x) integral_x^0 |s|^(n + 1) dif s = (|x|^(n + 2)) / ((n + 2)(1 + x)). $
  Since $|x| < 1$, this also approaches 0. Therefore $ln (1 + x)$ equals its Taylor series for $-1 < x <= 1$. Setting $x = 1$ gives
  $ ln 2 = 1 - 1 / 2 + 1 / 3 - 1 / 4 + dots.c. $
  However, the error decreases only about as fast as $1 \/ (n + 2)$. So it takes a lot of work to find an accurate value of $ln 2 = 0.693 dots$ from this series.
]

#misread[
  “If a Taylor series converges, its sum is equal to the original function.” For example, let $f(x) = upright(e)^(-1 \/ x^2)$ for $x != 0$, and let $f(0) = 0$. All the derivatives of this function, of every order, are 0 at $x = 0$. (The reason is that $upright(e)^(-1 \/ x^2)$ approaches 0 faster than any power $x^m$ of $x$ as $x -> 0$.) So the Taylor series converges to 0 for every $x$, but $f(x) > 0$ for $x != 0$. We can say that a function equals its Taylor series only after we check that the remainder approaches 0.
]

#stuck[
  #qa(
    [Why does the ratio test give no answer when $L = 1$?],
    [Some series with $L = 1$ converge, and others diverge. For both $sum 1 \/ k$ and $sum 1 \/ k^2$, the ratio of neighboring terms approaches 1. But, as we saw in Step 2, the first series diverges. For the second series, add up $1 \/ k^2 <= integral_(k - 1)^k dif x \/ x^2$ ($k >= 2$). The partial sums never exceed $1 + integral_1^n dif x \/ x^2 = 2 - 1 \/ n$, which is less than 2, so the second series converges. The ratio test works by comparing a series with a geometric series. So it tells us nothing about a series whose terms decrease more slowly than the terms of a geometric series.],
  )
]

#summary[The sum of a series is the limit of its partial sums, and $sum r^k = 1 \/ (1 - r)$ for $|r| < 1$. The radius of convergence is $lim |c_k \/ c_(k + 1)|$. To check that a function equals its Taylor series, show that the remainder $R_n -> 0$.]

#part[Problems]

#exercise([5.1])[
  Answer the following questions. In (1) and (2), find the sum of the series.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) $sum_(k=0)^infinity (1 \/ 3)^k$ #h(2em) (2) $sum_(k=1)^infinity (-1 \/ 2)^k$],
    [(3) Find the partial sum $S_n$ of $0.999 dots = 9 \/ 10 + 9 \/ 100 + 9 \/ 1000 + dots.c$. Then find the sum from the limit $n -> infinity$.],
    [(4) The series $sum_(k=1)^infinity 1 \/ sqrt(k)$ diverges, even though its terms $1 \/ sqrt(k)$ approach 0. Show this by comparing the series with an integral, as in Step 2.],
  )
]

#exercise([5.2])[
  In the example “A bouncing ball comes to rest,” let $h = 2.0$~m, $beta = 0.5$, and $g = 9.8 space "m/s"^2$.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the time until the ball comes to rest.],
    [(2) After the $k$th bounce, the ball rises to the height $beta^(2 k) h$. Find the total distance traveled by the ball until it comes to rest.],
  )
]

#exercise([5.3])[
  Find the radius of convergence of each power series.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) $sum_(k=1)^infinity k x^k$ #h(2em) (2) $sum_(k=0)^infinity x^k \/ 2^k$ #h(2em) (3) $sum_(k=1)^infinity x^k \/ k^2$ #h(2em) (4) $sum_(k=0)^infinity k! x^k$],
  )
]

#exercise([5.4])[
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) For $ln 2 = 1 - 1 \/ 2 + 1 \/ 3 - dots.c$, the example gave an upper bound on the error, $1 \/ (n + 2)$. How large must $n$ be to make this upper bound 0.01 or less?],
    [(2) Derive $ln (1 + y) - ln (1 - y) = 2 (y + y^3 \/ 3 + y^5 \/ 5 + dots.c)$ ($|y| < 1$) from the series for $ln (1 + y)$ and $ln (1 - y)$.],
    [(3) Check that the left-hand side in (2) becomes $ln 2$ when $y = 1 \/ 3$. Then find an approximate value of $ln 2$ from the first three terms on the right-hand side.],
  )
]

#exercise([5.5])[
  The Taylor series of $cos x$ is $1 - x^2 \/ 2! + x^4 \/ 4! - dots.c$. Show that the remainder approaches 0, and use this to show that $cos x$ equals its Taylor series for every real number $x$.
]

#deepdive[
  The radius of convergence of a power series can look strange if we consider only real values of $x$. For example, the radius of convergence of $1 \/ (1 + x^2) = 1 - x^2 + x^4 - dots.c$ is 1. But the function $1 \/ (1 + x^2)$ itself causes no problem at any real number $x$. The reason appears when we let $x$ be a complex number: the denominator becomes 0 at $x = plus.minus ii$, and the distance from the origin to these points is 1. We study this in Section 5 of Volume 25, “Power Series and Elementary Functions.”
]

#part[Topics and references]

#clear-check(
  ([Explain the sum of a series as the limit of its partial sums, and derive the sum of a geometric series and the condition for it to converge], [The definition of convergence of a series, Step 1, the example “A bouncing ball comes to rest,” Problems 5.1 and 5.2]),
  ([Use $sum 1 \/ k$ to explain that a series does not always converge even if its terms approach 0], [Step 2, Notes, Problem 5.1(4)]),
  ([Derive the ratio test, and find the radius of convergence of a power series], [Steps 3 and 4, the ratio test, the definition of the radius of convergence, Problem 5.3]),
  ([Show that a Taylor series equals the function by showing that the remainder approaches 0, and use the series to calculate values], [The examples “$upright(e)^x$ equals its Taylor series” and “$ln (1 + x)$ and $ln 2$,” Problems 5.4 and 5.5]),
)

#nextsec([Section 6: Complex Numbers and the Complex Plane])[
  We can now write the exponential function and the trigonometric functions as power series. The series for $upright(e)^x$ is very similar to the series for $cos x$ and $sin x$, but the pattern of the signs is different. To bring these series together, we need complex numbers, which contain a number $ii$ with $ii^2 = -1$. In the next section we draw complex numbers as points in a plane, and see that multiplication becomes “rotation and scaling.”
]
