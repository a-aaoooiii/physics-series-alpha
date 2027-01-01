#import "/template/physics.typ": *

#ans-chapter([第3節　静電エネルギー])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [電荷の組をもれなく数え、組ごとのエネルギーを足して、静電エネルギーを求めること。])[
  4つの電荷から2つを選ぶ組は6つあります。そのうち、正方形の辺の組が4つ（距離 $a$）、対角線の組が2つ（距離 $sqrt(2) a$）です。したがって
  $ U = q^2 / (4 pi epsilon_0) (4 / a + 2 / (sqrt(2) a)) = q^2 / (4 pi epsilon_0 a) (4 + sqrt(2)) $
  です（同じ符号の電荷どうしなので正）。
]
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [面に広がった電荷の静電エネルギーを、ポテンシャルを使う式と、電場のエネルギー密度の積分の2つの方法で求め、一致を確かめること。])[
  #strong[ポテンシャルを使う方法]　球殻の上のポテンシャルは、どこでも $Q \/ (4 pi epsilon_0 R)$ で一定なので、積分の外に出せます。$integral sigma dif S = Q$ なので、$U = (1 \/ 2) Q times Q \/ (4 pi epsilon_0 R) = Q^2 \/ (8 pi epsilon_0 R)$ です。

  #strong[電場を使う方法]　殻の中では電場が0、外では $Q \/ (4 pi epsilon_0 r^2)$ です。外だけを足して
  $ U = integral_R^infinity epsilon_0 / 2 (Q / (4 pi epsilon_0 r^2))^2 4 pi r^2 dif r = Q^2 / (8 pi epsilon_0) integral_R^infinity (dif r) / r^2 = Q^2 / (8 pi epsilon_0 R) $
  で、ポテンシャルを使う方法と一致します。
]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [$C V^2 \/ 2$ と、電場のエネルギー密度に体積をかけたものが一致することを、数値で確かめること。])[
  #strong[(1)]　静電容量は $C = epsilon_0 A \/ d = 8.85 times 10^(-11)$~F なので、$U = C V^2 \/ 2 approx 4.4 times 10^(-7)$~J です。

  #strong[(2)]　電場は $E = V \/ d = 100 \/ 0.0010 = 1.0 times 10^5$~V/m で、エネルギー密度は
  $ u = epsilon_0 / 2 E^2 = (8.85 times 10^(-12)) / 2 times (1.0 times 10^5)^2 approx 4.4 times 10^(-2) space "J/m"^3 $
  です。体積 $A d = 1.0 times 10^(-5) space "m"^3$ をかけると $4.4 times 10^(-7)$~J で、(1) と一致します。
]
]
