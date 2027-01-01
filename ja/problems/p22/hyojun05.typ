#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題5.1は、もれのない2層のコンデンサーのエネルギー。ここは2層とも電気をわずかに通し、境目に自由な電荷がたまっていく。つながる量が、はじめの D から、あとの電流密度に変わる。

// 図1：極板のあいだの2つの層。上が正の極板、層1（青の地）、層2（橙の地）、下が負の極板。電場は下向き
#let fig-leak = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (W, h1, h2) = (4.4, 0.85, 1.05)
  let H = h1 + h2
  let dm = (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35)
  rect((0, h2), (W, H), fill: c.blue-l, stroke: none)
  rect((0, 0), (W, h2), fill: c.orange-l, stroke: none)
  line((0, h2), (W, h2), stroke: (paint: c.ink, thickness: 0.8pt, dash: "dashed"))
  rect((0, H), (W, H + 0.13), fill: c.sub, stroke: none)
  rect((0, -0.13), (W, 0), fill: c.sub, stroke: none)
  for x in (0.55, 1.1) {
    arr((x, H - 0.08), (x, h2 + 0.1), color: c.blue, w: 1pt, s: 0.45)
    arr((x, h2 - 0.1), (x, 0.08), color: c.blue, w: 1pt, s: 0.45)
  }
  content((1.25, h2 + h1 / 2), anchor: "west", lab(fill: c.blue)[$E_1$])
  content((1.25, h2 / 2), anchor: "west", lab(fill: c.blue)[$E_2$])
  content((W - 0.15, h2 + h1 / 2), anchor: "east", lab[層1：$epsilon_1$、$g_1$])
  content((W - 0.15, h2 / 2), anchor: "east", lab[層2：$epsilon_2$、$g_2$])
  line((W + 0.25, h2), (W + 0.25, H), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  line((W + 0.25, 0), (W + 0.25, h2), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((W + 0.33, h2 + h1 / 2), anchor: "west", lab[$d_1$])
  content((W + 0.33, h2 / 2), anchor: "west", lab[$d_2$])
  let m = H / 2
  line((0, H + 0.065), (-0.9, H + 0.065), (-0.9, m + 0.06), stroke: (paint: c.ink, thickness: 0.7pt))
  line((0, -0.065), (-0.9, -0.065), (-0.9, m - 0.06), stroke: (paint: c.ink, thickness: 0.7pt))
  line((-1.12, m + 0.06), (-0.68, m + 0.06), stroke: (paint: c.ink, thickness: 0.8pt))
  line((-1.0, m - 0.06), (-0.8, m - 0.06), stroke: (paint: c.ink, thickness: 1.6pt))
  content((-1.2, m), anchor: "east", lab[$V$])
})

#problem([5], level: "hyojun", title: [もれのある2層のコンデンサー：はじめは誘電体、あとは導体], fuda: "22-3, 22-4, 22-8, 3-4", time: [45分], types: ([長い計算], [作図]))[
  平行板コンデンサーの極板のあいだを、厚さ $d_1$、誘電率 $epsilon_1$ の層1と、厚さ $d_2$、誘電率 $epsilon_2$ の層2で満たします（図1）。どちらの層も、わずかに電気を通します。電気伝導度を、面電荷密度の $sigma$ と区別して $g_1$、$g_2$ と書きます。層の中の電流密度は、$J = g E$ です。

  はじめ、電荷はどこにもありません。時刻 $t = 0$ に、ポテンシャルの差 $V$ の電池をつなぎ、そのままにします。導線の抵抗は無視でき、極板は一瞬で充電されるとします。端の効果は無視し、層の中の電場 $E_1$、$E_2$ は、極板に垂直で、それぞれの層の中で一様とします。正の極板から負の極板へ向かう向きを正とします。

  #zu([1], fig-leak, [正の極板の側に層1、負の極板の側に層2がある。層の境目（破線）には、自由な電荷がたまることがある。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　電池をつないだ直後と、十分に長い時間がたったあとの $E_1$ と $E_2$ を求めなさい。それぞれのとき、境目の両側で等しくなる量は何ですか。理由とともに答えなさい。],
    [(2)　十分に長い時間がたったあと、境目にたまっている自由な電荷の面密度 $sigma$ を求めなさい。また、電荷がたまらない条件を求めなさい。一様な物質の中の自由な電荷は、$epsilon \/ g$ を時間の目安として減っていきます（使ってよい）。このことを使って、条件の意味を説明しなさい。],
    [(3)　途中の時刻 $t$ の $E_1$ が満たす微分方程式を立てて、$E_1 (t)$ と、その時定数 $tau$ を求めなさい。],
    [(4)　$d_1 = d_2 = d$、$epsilon_1 = epsilon_2 = epsilon$、$g_1 = 3 g_2$ のとき、$E_1 (t)$ と $E_2 (t)$ を求め、1枚のグラフに描きなさい。電場は、どちらの層に集まっていきますか。その理由を、境目の電荷で説明しなさい。],
  )
]
