#import "/en/template/physics.typ": *

#ans-chapter([Section 5: The Poisson Distribution])

#answer([5.1], aim: [Finding the probability of a number of counts from the Poisson distribution, and connecting it with the exponential distribution of the waiting time.])[
  The number of counts in one minute follows a Poisson distribution with $lambda = 3.0$.

  #strong[(1)] $P(0) = upright(e)^(-3) approx 0.050$.

  #strong[(2)] Use the complementary event (no counts or one count): $1 - (1 + 3) upright(e)^(-3) approx 1 - 0.199 = 0.80$.

  #strong[(3)] The waiting time is longer than one minute exactly when there are no counts in the first minute. So the probability is the same as in (1), $upright(e)^(-3) approx 0.050$. The waiting time follows an exponential distribution with $tau = 1 \/ 3$~min.
]

#answer([5.2], aim: [Estimating the spread of a counted number as $sqrt(n)$, and finding the counting time that is needed.])[
  #strong[(1)] The estimate of the rate is $400 \/ 100$~s $= 4.0$~/s. The spread of the counted number is $sqrt(400) = 20$, so the spread of the rate is $20 \/ 100$~s $= 0.20$~/s.

  #strong[(2)] The relative spread is $1 \/ sqrt(n)$, so to bring it down to 1% we need $n = 10^4$ counts. There are about 4.0 counts per second, so we need about $10^4 \/ 4.0$~s $= 2.5 times 10^3$~s.
]

#answer([5.3], aim: [Comparing the values and variances of the binomial and Poisson distributions, and finding a variance by shifting the sum.])[
  #strong[(1)] For the binomial distribution the probability is $0.98^(100) approx 0.133$, and for the Poisson distribution it is $upright(e)^(-2) approx 0.135$.

  #strong[(2)] For the binomial distribution,
  $ binom(100, 2) times 0.02^2 times 0.98^98 = 4950 times 0.0004 times 0.138 approx 0.273, $
  and for the Poisson distribution, $2^2 upright(e)^(-2) \/ 2! = 2 upright(e)^(-2) approx 0.271$. In both cases the difference is only 1–2%, so the two agree well.

  #strong[(3)] The variance of the binomial distribution is $N p (1 - p) = 100 times 0.02 times 0.98 = 1.96$. For the Poisson distribution, use $n (n - 1) \/ n! = 1 \/ (n - 2)!$ and shift the sum by two. This gives $chevron.l n (n - 1) chevron.r = 2^2 times 1 = 4$ (the 1 is the sum of the probabilities), so the variance is $4 + 2 - 2^2 = 2$. The difference is 2%.
]
