#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
#let poisson-list(lam, nmax) = {
  let out = ()
  let P = calc.exp(-lam)
  for n in range(nmax + 1) {
    out.push(P)
    P = P * lam / (n + 1)
  }
  out
}

// Figure 5.1
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.36
  let sy = 7.5
  line((0, 0), (19.5 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 0.42 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((19.6 * sx, 0), anchor: "west", lab(size: 8pt)[$n$])
  content((0.05, 0.43 * sy), anchor: "south-west", lab(size: 8pt)[$P(n)$])
  for n in (0, 5, 10, 15) {
    line((n * sx, 0), (n * sx, -0.08), stroke: 0.5pt + c.sub)
    content((n * sx, -0.12), anchor: "north", lab(size: 8pt)[#n])
  }
  for (y, t) in ((0.1, "0.1"), (0.2, "0.2"), (0.3, "0.3")) {
    line((0, y * sy), (-0.08, y * sy), stroke: 0.5pt + c.sub)
    content((-0.12, y * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  for (lam, col, ds) in ((1, c.green, "dotted"), (4, c.orange, "dashed"), (10, c.blue, "dash-dotted")) {
    let l = poisson-list(lam, 19)
    line(..range(20).map(n => (n * sx, l.at(n) * sy)), stroke: (paint: col, thickness: 0.7pt, dash: ds))
    for n in range(20) { circle((n * sx, l.at(n) * sy), radius: 0.055, fill: col, stroke: none) }
  }
  content((1.4 * sx, 0.37 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[$lambda = 1$])
  content((4.6 * sx, 0.22 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$lambda = 4$])
  content((11.4 * sx, 0.14 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$lambda = 10$])
})

#opener(no: 5, title: [The Poisson Distribution], subtitle: [Counting rare events when there are many chances for them])

#goals(
  [Take the limit $N -> infinity$, $p -> 0$ of the binomial distribution (with $N p$ held constant), and derive the #strong[Poisson distribution]],
  [Show that the expectation value and the variance of the Poisson distribution are both $lambda$, and estimate the relative spread of a counted number],
  [Derive Poisson counts and exponential waiting times for a constant rate, independent counts in disjoint intervals, and a probability of multiple events negligible relative to the interval length],
)

#prereq[Sections 2–4 (the exponential distribution, expectation value and variance, the binomial distribution); Volume 2, Sections 2 and 5 ($(1 + x \/ N)^N -> upright(e)^x$, the Taylor series of $upright(e)^x$).]

#part[Context]

A detector near a weak radioactive source counts particles in one-second intervals. The source contains about $10^20$ nuclei. During one second, each nucleus decays independently, with the same small probability, so the number of counts should follow a binomial distribution. Direct binomial evaluation for $N = 10^20$ is impractical. The exact values of $N$ and $p$ are unknown. The observed quantity is the mean count per second. In the independent rare-event limit this mean determines the Poisson distribution.

#recall(src: [Sections 2–4; Volume 2, Sections 2 and 5])[
  - Binomial distribution (Section 4): an event of probability $p$ occurs $n$ times in $N$ independent trials with probability $P(n) = binom(N, n) p^n (1 - p)^(N - n)$. The expectation value is $N p$, and the variance is $N p (1 - p)$.
  - Exponential distribution (Section 2): if the probability that $T > t$ is $upright(e)^(-t \/ tau)$, then the probability density function of $T$ is $(1 \/ tau) upright(e)^(-t \/ tau)$, and its expectation value is $tau$ (Section 3).
  - Exponential function (Volume 2, Sections 2 and 5): as $N -> infinity$, $(1 + x \/ N)^N -> upright(e)^x$. Also, $upright(e)^x = sum_(k = 0)^infinity x^k \/ k!$ for every $x$.
]

#part[A limit of the binomial distribution]

#step(1, [Hold the expectation value fixed and make $N$ large])[
  In the binomial distribution, keep the expectation value $lambda = N p$ constant, and let $N -> infinity$, so that $p = lambda \/ N -> 0$. The number $n$ is fixed.

  First, rewrite $binom(N, n) p^n$ as
  $ binom(N, n) p^n = (N (N - 1) dots.c (N - n + 1)) / (n!) (lambda / N)^n = lambda^n / (n!) dot 1 (1 - 1 / N) dots.c (1 - (n - 1) / N). $
  As $N -> infinity$, the product of the brackets at the end approaches 1, so this expression approaches $lambda^n \/ n!$.

  Next, $(1 - p)^(N - n) = (1 - lambda \/ N)^N (1 - lambda \/ N)^(-n)$. Set $x = -lambda$ in the limit from Volume 2. The first factor then approaches $upright(e)^(-lambda)$, and the second approaches 1. Putting these together,
  $ P(n) -> lambda^n / (n!) upright(e)^(-lambda). $
  Both $N$ and $p$ have disappeared, and only $lambda$ is left.
]

#definition(title: [Definition: Poisson distribution])[
  Let $lambda > 0$ be a constant. The distribution given by
  $ P(n) = lambda^n / (n!) upright(e)^(-lambda) quad (n = 0, 1, 2, dots) $
  is called the #strong[Poisson distribution].
]

#readeq[
  - #strong[The sum is 1]: Setting $x = lambda$ in the Taylor series of $upright(e)^x$ gives
    $ sum_(n = 0)^infinity lambda^n / (n!) = upright(e)^lambda, $
    so $sum_n P(n) = upright(e)^(-lambda) upright(e)^lambda = 1$.
  - #strong[When it applies]: When events occur independently, the chances for them are very many, and the probability at each chance is very small, the counted number follows a Poisson distribution. The expectation value $lambda$ alone determines the distribution.
  - #strong[Shape]: When $lambda$ is small, the peak is at $n = 0$ or 1. As $lambda$ grows, the peak moves to the right, and the distribution spreads out and becomes closer to symmetric (Figure 5.1).
]

#zu([5.1], fig51, [Poisson distributions for $lambda = 1, 4, 10$ (points joined by lines). For larger $lambda$, the distribution moves to the right, spreads out, and becomes closer to symmetric.])

#part[Expectation value and variance]

#step(2, [Shift the sum])[
  In the expectation value, the term with $n = 0$ is 0. Using $n \/ n! = 1 \/ (n - 1)!$, we get
  $ chevron.l n chevron.r = sum_(n = 1)^infinity n lambda^n / (n!) upright(e)^(-lambda) = lambda sum_(n = 1)^infinity lambda^(n - 1) / ((n - 1)!) upright(e)^(-lambda) = lambda. $
  With $m = n - 1$, the last sum is the sum of all the probabilities of the distribution, so it is 1. For the variance we need $chevron.l n^2 chevron.r$. Here $n^2 \/ n! = n \/ (n - 1)!$ still contains an $n$, so we split $n^2 = n (n - 1) + n$. Using $n (n - 1) \/ n! = 1 \/ (n - 2)!$, we find $chevron.l n (n - 1) chevron.r = lambda^2$ in the same way. The variance is therefore
  $ sigma^2 = chevron.l n^2 chevron.r - chevron.l n chevron.r^2 = chevron.l n (n - 1) chevron.r + chevron.l n chevron.r - chevron.l n chevron.r^2 = lambda^2 + lambda - lambda^2 = lambda. $
  This also agrees with the variance of the binomial distribution, $N p (1 - p) = lambda (1 - p)$, in the limit $p -> 0$.
]

#theorem(title: [Expectation value and variance of the Poisson distribution])[
  The expectation value and the variance of the Poisson distribution are both $lambda$:
  $ chevron.l n chevron.r = lambda, quad sigma^2 = lambda, quad sigma = sqrt(lambda). $
]

#readeq[
  - #strong[Spread of a counted number]: If the expectation value of a counted number is $lambda$, its spread is about $sqrt(lambda)$. A single count $n$ estimates $lambda$, giving an estimated spread of $sqrt(n)$.
  - #strong[Relative spread]: This is $sigma \/ lambda = 1 \/ sqrt(lambda)$. Quadrupling the expected count halves the relative spread. A relative spread of 1% requires an expected count of $10^4$.
]

#part[Events that occur in time]

#step(3, [Divide the time into small intervals])[
  Assume a constant rate $r$ and independent counts in disjoint intervals. Divide $t$ into $N$ intervals of length $t \/ N$. The probability of two or more events is negligible compared with the interval length as it tends to zero. To first order, the probability of one event is $r t \/ N$. The binomial approximation with $p = r t \/ N$ becomes exact in the limit $N -> infinity$ of Step 1. The count is Poisson with $lambda = r t$.

  In particular, the probability that no event occurs in the time $t$ is $P(0) = upright(e)^(-r t)$. This is the probability that the waiting time $T$ until the first event is longer than $t$. So the waiting time follows an exponential distribution with $tau = 1 \/ r$, and the average waiting time is $1 \/ r$.
]

#example(title: [Counts in a detector])[
  Particle arrivals at a detector form a Poisson process at an average rate of 2.0 per second. The number of counts in one second follows a Poisson distribution with $lambda = 2.0$. The probability of no counts is $upright(e)^(-2) approx 0.135$, and the probability of 4 or more counts is
  $ 1 - upright(e)^(-2) (1 + 2 + 2^2 / 2 + 2^3 / 6) = 1 - upright(e)^(-2) times 19 / 3 approx 1 - 0.857 = 0.143. $
  Even though the average is 2.0, about one second in every 7 has 4 or more counts.
]

#stuck[
  #qa(
    [If $p -> 0$, why does the number of events not become 0?],
    [As $p$ becomes smaller, the number of chances $N$ becomes larger, and the expectation value $N p = lambda$ stays constant. If you change only one of them, the number of events either goes to 0 or grows without limit.],
  )
  #qa(
    [In Step 3, why can we ignore the probability that the event occurs twice in one interval?],
    [The probability that it occurs twice in a short interval is roughly proportional to $(r t \/ N)^2$. Even when we add up all $N$ intervals, we get only about $N (r t \/ N)^2 = (r t)^2 \/ N$, which approaches 0 as $N -> infinity$.],
  )
]

#misread[
  A fixed uncertainty of $plus.minus 1$ does not describe a Poisson count $n$. The standard deviation is $sqrt(lambda) approx sqrt(n)$. A count of 100 gives an estimated spread of $plus.minus 10$.
]

#summary[Assume constant rate $r$, independent counts in disjoint intervals and negligible probability of multiple events to first order. Then $P(n) = lambda^n upright(e)^(-lambda) \/ n!$. Mean and variance are $lambda$, with $lambda = r t$. Waiting times are exponential.]

#part[Problems]

#exercise([5.1])[
  A detector records particles in a Poisson process at an average rate of 3.0 per minute.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the probability that it counts no particles in one minute.],
    [(2) Find the probability that it counts two or more particles in one minute.],
    [(3) Find the probability that the waiting time until the first count is longer than one minute, and compare it with (1).],
  )
]

#exercise([5.2])[
  A detector records 400 counts from a steady radioactive source in 100 s. Assume a Poisson process.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Estimate the rate per second and its spread (standard deviation).],
    [(2) About how many seconds do you need to count to bring the relative spread of the rate down to 1%?],
  )
]

#exercise([5.3])[
  Compare the binomial distribution with $N = 100$ and $p = 0.02$ and the Poisson distribution with $lambda = 2$.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the probability of $n = 0$ for each distribution.],
    [(2) Find the probability of $n = 2$ for each distribution.],
    [(3) Find the variance of each distribution. For the Poisson distribution, find it by shifting the sum.],
  )
]

#deepdive[
  When you count the particles of laser light one by one, the number follows a Poisson distribution. Section 11 of Volume 55, “The Quantum Nature of Light,” deals with light whose variance differs from its average.
]

#part[Topics and references]

#clear-check(
  ([Derive the Poisson distribution as a limit of the binomial distribution], [Step 1, the definition, Figure 5.1, Problem 5.3]),
  ([Show that the expectation value and the variance are $lambda$ and that the spread is $sqrt(lambda)$], [Step 2, Problem 5.2]),
  ([Explain the distributions of the number of events and of the waiting time], [Step 3, the example, Problem 5.1]),
)

#nextsec([Section 6: The Gaussian Distribution])[
  We find the shape of the binomial distribution when $N$ is large, and derive the Gaussian distribution.
]
