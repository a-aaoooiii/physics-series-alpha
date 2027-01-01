#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題3.1・4.1 は、4つの輪の分配関数を、数え上げと転送行列で出す。ここは輪のない2つの形（鎖と星）と比べ、分配関数が同じでも相関が違うことと、輪が隣どうしの相関を強めることを見る。

// 図1：4つの磁気モーメントのつなぎ方。鎖・星・正方形の輪
#let fig-k03 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let bond(a, b) = line(a, b, stroke: 1.2pt + c.sub)
  let site(p, t) = {
    circle(p, radius: 0.24, fill: c.blue-l, stroke: 0.9pt + c.blue)
    content(p, lab(size: 8pt)[#t])
  }
  // 鎖
  for k in range(3) { bond((k * 0.95, 0), ((k + 1) * 0.95, 0)) }
  for k in range(4) { site((k * 0.95, 0), $sigma_#(k + 1)$) }
  content((1.425, -1.25), anchor: "north", lab[(a) 鎖])
  // 星
  let o = (5.3, -0.05)
  let ends = ((5.3, 0.95), (4.43, -0.55), (6.17, -0.55))
  for e in ends { bond(o, e) }
  site(o, $sigma_0$)
  for (k, e) in ends.enumerate() { site(e, $sigma_#(k + 1)$) }
  content((5.3, -1.25), anchor: "north", lab[(b) 星])
  // 輪
  let q = ((8.3, 0.5), (9.4, 0.5), (9.4, -0.6), (8.3, -0.6))
  for k in range(4) { bond(q.at(k), q.at(calc.rem(k + 1, 4))) }
  for (k, e) in q.enumerate() { site(e, $sigma_#(k + 1)$) }
  content((8.85, -1.25), anchor: "north", lab[(c) 輪])
})

#problem([3], level: "kihon", title: [輪のないつながり方：鎖と星は同じ分配関数], fuda: "37-3, 37-4", time: [20分], types: ([説明],))[
  4つの磁気モーメント（向きは $sigma = plus.minus 1$）を、図1の3通りにつなぎます。線で結ばれた組だけが相互作用し、組1つのエネルギーは $-J sigma sigma'$ です（$J > 0$、磁場は0）。温度を $T$ とし、$K = J \/ (k_upright(B) T)$、$t = tanh K$ とおきます。

  #zu([1], fig-k03, [4つの磁気モーメントのつなぎ方。相互作用する組は、(a) と (b) で3つ、(c) で4つ。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　端にある磁気モーメント1つの向きについて先に和をとると、残りの向きによらない因子が出ることを示しなさい。これを使って、鎖と星の分配関数が、どちらも $Z = 2 (2 cosh K)^3$ になることを示しなさい。また、$N$ 個を、輪ができないようにひとつながりにすれば、どんな形でも $Z = 2 (2 cosh K)^(N - 1)$ になるわけを説明しなさい。],
    [(2)　鎖と星のエネルギーの平均を求めなさい。また、鎖の両端の $chevron.l sigma_1 sigma_4 chevron.r$ と、星の2つの先の $chevron.l sigma_1 sigma_2 chevron.r$ を、それぞれ $t$ で表しなさい。],
    [(3)　$sigma sigma' = plus.minus 1$ のとき $ee^(K sigma sigma') = cosh K (1 + t sigma sigma')$ であることを確かめ、これを使って、輪の分配関数と、隣どうしの $chevron.l sigma_1 sigma_2 chevron.r$ を求めなさい。$t = 1 \/ 2$ のとき、隣どうしの $chevron.l sigma_1 sigma_2 chevron.r$ は、鎖と輪でそれぞれいくらですか。違いが出るわけを、言葉で説明しなさい。],
  )
]
