#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第5節の例題は変換の式で導線を見直し、第6節「式を読む」は「遅いときだけビオ-サバールの近似に戻る」と述べる。ここは1個ずつのつぶれた場を列で足し合わせ、γ が消えることと、近似だった式が直線電流では正確に成り立つ理由を読む。
// 図1：x 軸の上に並んで動く電荷と、軸から s 離れた点 P
#let fig-row = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-3.4, 0), (3.6, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.65, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  for k in range(16) { circle((-3.0 + 0.4 * k, 0), radius: 0.07, fill: c.orange, stroke: none) }
  arr((1.9, -0.35), (2.7, -0.35), color: c.orange, w: 1.1pt)
  content((2.8, -0.35), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$V$])
  circle((0, 1.5), radius: 0.06, fill: c.ink, stroke: none)
  content((0.12, 1.55), anchor: "west", lab(size: 8.5pt)[P])
  line((0, 0.1), (0, 1.42), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((0.1, 0.75), anchor: "west", lab(size: 8.5pt)[$s$])
  // 1個の電荷から P へのベクトル
  arr((-1.8, 0), (-0.05, 1.46), color: c.blue, w: 1.0pt)
  content((-1.1, 0.85), anchor: "south-east", lab(size: 8.5pt, fill: c.blue)[$bold(R)$])
  line((-1.8, -0.15), (-1.8, -0.5), stroke: (paint: c.sub, thickness: 0.4pt))
  line((0, -0.15), (0, -0.5), stroke: (paint: c.sub, thickness: 0.4pt))
  line((-1.8, -0.4), (0, -0.4), stroke: 0.5pt + c.ink, mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((-0.9, -0.46), anchor: "north", lab(size: 8.5pt)[$X$])
})

#problem([4], level: "hyojun", title: [つぶれた電場も、並べて足すと丸い], fuda: "31-1, 31-6, 17-3", time: [30分], types: ([説明],))[
  $x$ 軸の上に、電荷 $q$ の粒子がたくさん並び、そろって $+x$ の向きに速さ $V = beta c$ で動いています（図1）。実験室で測った線密度（長さあたりの電荷）は $lambda$ です。軸から観測点 P までの距離を $s$ とします。粒子はとても細かく並んでいて、P での足し算は、積分に置きかえてよいとします。

  1個の粒子が P に作る電場と磁場は、その粒子のいまの位置から P へのベクトル $bold(R)$ の $x$ 成分を $X$、$gamma = 1 \/ sqrt(1 - beta^2)$ として
  $ bold(E) = (gamma q bold(R)) / (4 pi epsilon_0 (gamma^2 X^2 + s^2)^(3\/2)), quad bold(B) = (bold(V) times bold(E)) / c^2 $
  です。1個の電場は、運動に垂直な向きに集まった、つぶれた形をしています。

  #zu([1], fig-row, [$x$ 軸の上を、同じ速さ $V$ で動く電荷の列。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　粒子1つずつの場を足し合わせて、P での電場と磁場の大きさを求めなさい。$gamma$ は残りますか。],
    [(2)　P の電場の半分を受けもつのは、P の真下から両側へ、どれだけの長さの部分ですか。止まった電荷の列の場合と比べ、(1) の結果を「1個あたりの強さ」と「その区間内の電荷の個数」の2つの言葉で説明しなさい。],
    [(3)　遅い点電荷の磁場の近似の式 $bold(B) = mu_0 q bold(V) times hat(bold(R)) \/ (4 pi R^2)$ を、速い粒子の列にそのまま使って足し合わせます。結果は (1) の磁場と比べてどうなりますか。1個ずつでは正しくない式から、この結果が出る理由を説明しなさい。],
    [(4)　止まった陽イオンと、同じ速さ $V$ で動く電子が並んだ、中性の導線があります。実験室で測った陽イオンの間隔も電子の間隔も $d$ です。「動く電子の列は縮んで密になるので、電流を流した導線は、実験室で負に帯電する」という説明の、どこが誤りですか。電子と一緒に動く系での電子の間隔も求めなさい。また、実験室で導線の外の電場が0になることを、(1) を使って説明しなさい。],
  )
]
