#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第7節のステップ1〜4と確認問題7.1・7.2 は、どこまでも続く列で「とれるエネルギー」の条件だけを求める。ここは壁が N 枚で終わる列に粒子を当て、透過率を N の式で求めて、帯とすき間が枚数とともにできていくようすを見る。

// 図1：N 枚の壁と区間の番号
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 1.75
  line((-1.25 * w, 0), (4.65 * w, 0), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.65 * w + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  for (i, t) in ((0, [$0$]), (1, [$a$]), (3.4, [$(N - 1) a$])) {
    line((i * w, 0), (i * w, 1.25), stroke: 2.2pt + c.blue)
    content((i * w, -0.12), anchor: "north", lab(size: 8pt)[#t])
  }
  line((2 * w, 0), (2 * w, 1.25), stroke: 2.2pt + c.blue)
  content((2 * w, -0.12), anchor: "north", lab(size: 8pt)[$2 a$])
  content((2.7 * w, 0.55), lab(size: 9pt, fill: c.sub)[$dots.c$])
  for (x, t) in ((-0.62, [区間0]), (0.5, [区間1]), (1.5, [区間2]), (4.02, [区間 $N$])) {
    content((x * w, 1.3), anchor: "south", lab(size: 8pt, fill: c.sub)[#t])
  }
  arr((-1.15 * w, 0.85), (-0.35 * w, 0.85), color: c.orange)
  content((-0.3 * w, 0.85), anchor: "west", lab(size: 8pt, fill: c.orange)[$1$])
  arr((-0.35 * w, 0.4), (-1.15 * w, 0.4), color: c.orange)
  content((-0.3 * w, 0.4), anchor: "west", lab(size: 8pt, fill: c.orange)[$r$])
  arr((3.62 * w, 0.62), (4.35 * w, 0.62), color: c.orange)
  content((4.4 * w, 0.62), anchor: "west", lab(size: 8pt, fill: c.orange)[$t$])
})

#problem([3], level: "hatten", title: [壁をN枚並べると：帯はどう生まれるか], fuda: "39-2, 39-6, 39-7, 24-6", time: [85分], types: ([長い計算], [説明]))[
  強さ $lambda > 0$ のデルタ関数の壁 $lambda delta(x - j a)$（$j = 0, 1, dots, N - 1$）を、等しい間隔 $a$ で $N$ 枚並べます（図1）。左から、エネルギー $E > 0$（$k = sqrt(2 m E) \/ ℏ$）の粒子が来ます。通り抜ける割合を $T_N$ とします。

  #zu([1], fig1, [$N$ 枚の壁（青）と区間の番号。左から振幅1の波が来て、$r$ がはね返り、$t$ が右へ出ていく。右から来る波はない。])

  区間 $n$（$n = 0, 1, dots, N$）の波を $A_n ee^(ii k (x - (n - 1) a)) + B_n ee^(-ii k (x - (n - 1) a))$ と書きます。1枚の壁をはさむ係数の関係は、$g = m lambda \/ (ℏ^2 k)$ として
  $ vec(A_n, B_n) = M vec(A_(n - 1), B_(n - 1)), quad M = mat((1 - ii g) ee^(ii k a), -ii g ee^(-ii k a); ii g ee^(ii k a), (1 + ii g) ee^(-ii k a)) $
  で、$M$ の行列式は1です（使ってかまいません）。また、$cos K a = cos k a + g sin k a$ で $K$ を決めます。右辺が $-1$ と1のあいだにある $k$ の範囲を許容帯、ほかを禁制帯と呼びます。1つの許容帯の端から端まで動くと、$K a$ は0から $pi$ まで、または $pi$ から0まで、一方向に変わります。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　許容帯のエネルギーで、$T_N$ を $g$、$N$、$K a$ で表しなさい。],
    [(2)　(1) で求めた式を使って、次の2つに答えなさい。1つの許容帯の中に、粒子がすべて通り抜けるエネルギーはいくつありますか。禁制帯のエネルギーでは、壁を1枚ふやすごとに、$T_N$ はどう変わりますか（$N$ は大きいとします）。],
    [(3)　$g = 3 \/ (k a)$ の場合に、$k a = 4.0$ と $k a = 5.0$ で $T_5$ を求めなさい。$cos k a + g sin k a$ の値は、それぞれ $-1.221$、$-0.292$ です。$sin 5 theta \/ sin theta = 16 cos^4 theta - 12 cos^2 theta + 1$ を使ってかまいません。壁1枚の透過率を5回かけた値とくらべ、許容帯と禁制帯が何から生まれたのかを説明しなさい。],
  )
]
