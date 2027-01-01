#import "/template/companion.typ": *
// 本編との違い：確認問題3.3 は磁場の2つの項の比、4.3 は遠くの場の時間平均だけで、近くの項も残した平均の電力は、第4節の深追い注意が結果だけを紹介している。ここは $1/r^2$・$1/r^3$ の項をすべて残して平均の電力が半径によらないことを示し、瞬間の電力まで求める。
#problem([2], level: "hyojun", title: [どの球面でも、平均の電力は同じ], fuda: "28-2, 28-3, 28-4, 3-10", time: [40分], types: ([長い計算], [説明]))[
  原点に、$z$ の向きに振動する小さな双極子 $p(t) = p_0 cos omega t$ があります。双極子の大きさは、調べる点までの距離 $r$ と波長のどちらよりも、ずっと小さいとします。遅れた時刻を $t_upright(r) = t - r \/ c$ とすると、ポテンシャルは
  $ phi = (cos theta) / (4 pi epsilon_0) ((p(t_upright(r))) / r^2 + (dot(p)(t_upright(r))) / (r c)), quad bold(A) = (mu_0 dot(p)(t_upright(r))) / (4 pi r) bold(e)_z $
  で、磁場は方位角の向き $hat(bold(phi))$ を向き、その成分は
  $ B_phi = (mu_0 sin theta) / (4 pi) ((dot(p)(t_upright(r))) / r^2 + (dot.double(p)(t_upright(r))) / (r c)) $
  です（これらは使ってかまいません）。遠くの領域に限らず、近くの項も捨てずに、半径 $r$ の球面を通って外へ出る電力 $P(r, t)$ を調べます。$k = omega \/ c$ とします。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　電場の $hat(bold(theta))$ 成分が
    $ E_theta = (sin theta) / (4 pi epsilon_0) (p / r^3 + dot(p) / (r^2 c) + dot.double(p) / (r c^2)) $
    であることを示しなさい（$p$ とその微分は $t_upright(r)$ の値）。また、電場には $hat(bold(r))$ 成分もありますが、それが $P(r, t)$ に影響しないわけを説明しなさい。],
    [(2)　$P(r, t)$ の時間平均 $chevron.l P chevron.r$ を求め、どの半径でも同じ値になることを示しなさい。$integral sin^2 theta dif Omega = 8 pi \/ 3$ を使ってかまいません。],
    [(3)　瞬間の電力が、$delta$ を時刻によらない角として、次の形に書けることを示し、$C$ を $k r$ で表しなさい。
    $ P(r, t) = chevron.l P chevron.r [1 + C cos(2 omega t_upright(r) + delta)] $],
    [(4)　$k r = 0.1$ と $k r = 1$ のとき、$P(r, t)$ のいちばん大きい値といちばん小さい値は、それぞれ $chevron.l P chevron.r$ の何倍ですか。これらの結果から、「近くの場は、エネルギーを貸し借りするだけで、平均すると外へ運ばない」とはどういう意味かを説明しなさい。],
  )
]
