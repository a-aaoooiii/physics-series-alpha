#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：正方形 1≤q≤2、1≤p≤2（灰）が、e^(λt) = 2 の時刻に移る先（青）。(a) 2≤q≤4、1/2≤p≤1。(b) 2≤q≤4、2≤p≤4。
// 橙の線は、4つの角の動き（(a) は qp = 一定の曲線、(b) は原点を通る直線）
#let fig-k06 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.82
  let st = (paint: c.sub, thickness: 0.5pt)
  let ln2 = calc.ln(2)
  for (ox, kp, q1, q2, p1, p2, ttl) in (
    (0, -1, 2, 4, 0.5, 1, [(a) $dot(q) = lambda q$、$dot(p) = -lambda p$]),
    (5.6, 1, 2, 4, 2, 4, [(b) $dot(q) = lambda q$、$dot(p) = lambda p$]),
  ) {
    line((ox - 0.15, 0), (ox + 4.6 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -0.15), (ox, 4.6 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 4.6 * s + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$q$])
    content((ox, 4.6 * s + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$p$])
    for k in (1, 2, 3, 4) {
      line((ox + k * s, -0.05), (ox + k * s, 0.05), stroke: st)
      content((ox + k * s, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
      line((ox - 0.05, k * s), (ox + 0.05, k * s), stroke: st)
      content((ox - 0.12, k * s), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
    }
    rect((ox + s, s), (ox + 2 * s, 2 * s), fill: c.line, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
    rect((ox + q1 * s, p1 * s), (ox + q2 * s, p2 * s), fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.1pt))
    for (a, b) in ((1, 1), (2, 1), (1, 2), (2, 2)) {
      curve(u => (ox + a * calc.exp(u) * s, b * calc.exp(kp * u) * s), 0, 0.9 * ln2, n: 40, stroke: (paint: c.orange, thickness: 0.8pt))
      arr((ox + a * calc.exp(0.88 * ln2) * s, b * calc.exp(kp * 0.88 * ln2) * s), (ox + a * 2 * s, b * calc.exp(kp * ln2) * s), color: c.orange, w: 0.8pt, s: 0.45)
      circle((ox + a * s, b * s), radius: 0.045, fill: c.orange, stroke: none)
    }
    content((ox + 2.2 * s, -0.62), anchor: "north", lab(size: 8.5pt, ttl))
  }
  content((1.5 * s, 2.08 * s), anchor: "south", lab(size: 8pt)[時刻0])
  content((5.6 + 1.5 * s, 0.9 * s), anchor: "north", lab(size: 8pt)[時刻0])
  content((4.1 * s, 0.75 * s), anchor: "west", lab(size: 8pt, fill: c.blue)[面積1])
  content((5.6 + 4.1 * s, 3 * s), anchor: "west", lab(size: 8pt, fill: c.blue)[面積4])
})

#solution([6], level: "kihon", title: [ハミルトニアンのある流れ、ない流れ], aim: [流れの式から $"tr" A$ を計算して、ハミルトニアンがあるかどうかを見分け、あるものは $H$ を作ること。面積が保たれるしくみを言葉で言えること。], fuda: "14-6, 14-2", back: [第6節の $"tr" A$ とリウヴィルの定理、第2節の正準方程式])[
  #plan[$H$ があるなら、$"tr" A$ は $partial^2 H \/ partial q partial p - partial^2 H \/ partial p partial q = 0$ です。だから、$"tr" A$ が0でない流れには $H$ がありません。0になる流れでは、$dot(q) = partial H \/ partial p$ を $p$ で積分して $H$ の候補を作り、残りの式で確かめます。]
  #solve[
    #strong[(1)]　$dot(q)$ を $q$ で、$dot(p)$ を $p$ で偏微分して足します。(a) は $lambda + (-lambda) = 0$、(b) は $lambda + lambda = 2 lambda$、(c) は $0 + 0 = 0$ です。

    (b) は、正準方程式の形に書けません。もし $H$ があれば、偏微分の順序を入れかえられるので
    $ (partial dot(q)) / (partial q) + (partial dot(p)) / (partial p) = (partial^2 H) / (partial q partial p) - (partial^2 H) / (partial p partial q) = 0 $
    になるはずだからです。

    (a) では、$partial H \/ partial p = lambda q$ を $p$ で積分して、$H = lambda q p + h(q)$ とおきます（$h$ は $q$ だけの関数）。もう1つの式 $dot(p) = -partial H \/ partial q$ は、$-lambda p = -lambda p - h'(q)$ になるので、$h'(q) = 0$ です。$h$ は定数で、0に選べば $H = lambda q p$ です。

    (c) では、$partial H \/ partial p = lambda p$ から $H = lambda p^2 \/ 2 + h(q)$ です。$lambda q = -h'(q)$ なので、$h = -lambda q^2 \/ 2$ に選ぶと、$H = (lambda \/ 2)(p^2 - q^2)$ です。
    #kotae[$"tr" A$ は (a) $0$、(b) $2 lambda$、(c) $0$。(a) は $H = lambda q p$、(c) は $H = (lambda \/ 2)(p^2 - q^2)$（定数を足してもよい）。\ (b) は、$"tr" A$ が0でないので $H$ がない。]

    #strong[(2)]　時刻0の位置を $(q_0, p_0)$ とします。(a) の解は $q = q_0 ee^(lambda t)$、$p = p_0 ee^(-lambda t)$ です。$ee^(lambda t) = 2$ のときは $q = 2 q_0$、$p = p_0 \/ 2$ なので、正方形は
    $ 2 <= q <= 4, quad 1 / 2 <= p <= 1 $
    の長方形に移ります。面積は $2 times 1 \/ 2 = 1$ で、はじめと同じです。

    (b) の解は $q = q_0 ee^(lambda t)$、$p = p_0 ee^(lambda t)$ です。どちらも2倍になるので、正方形は
    $ 2 <= q <= 4, quad 2 <= p <= 4 $
    の正方形に移ります。面積は $2 times 2 = 4$ です。
    #zu([1], fig-k06, [点の集まりが占める範囲。灰色は時刻0、青は $ee^(lambda t) = 2$ の時刻。橙の線は、4つの角の点の動き。])
    #kotae[(a) $2 <= q <= 4$、$1 \/ 2 <= p <= 1$ で、面積1。(b) $2 <= q <= 4$、$2 <= p <= 4$ で、面積4。]

    #strong[(3)]　$q$ の向きには、どちらも2倍にのびます。(a) では、のびた分をちょうど打ち消すように、$p$ の向きに $1 \/ 2$ に縮みます。だから面積は変わりません。(b) では、$p$ の向きにも2倍にのびるので、面積は4倍になります。

    $H$ があると、片方の向きにのびる割合 $partial^2 H \/ partial q partial p$ と、もう片方の向きに縮む割合が、いつも同じになります。のびと縮みが打ち消し合うのは、偶然ではなく、2つの式が1つの $H$ から出てくるからです。

    点の数は変わらないので、密度は面積に反比例します。(a) では1倍、(b) では $1 \/ 4$ 倍です。
    #kotae[(a) は $q$ の向きにのびた分だけ $p$ の向きに縮み、(b) は両方の向きにのびるから。\ 密度は、(a) がはじめの1倍、(b) が $1 \/ 4$ 倍。]
  ]
  #verify(
    unit: [$q$ と $p$ の単位をそろえてあるので、$lambda q p$ と $lambda (p^2 - q^2)$ の単位は同じです。$partial H \/ partial p$ は $lambda q$ で、$dot(q)$ と同じ単位です。],
    number: [(a) では $H = lambda q p$ が一定なので、角の点 $(2, 1)$ は積 $q p = 2$ を保って動くはずです。移った先 $(4, 1 \/ 2)$ の積も2です。],
    other: [面積は $ee^("tr" A dot t)$ 倍になるはずです。(a) では $ee^0 = 1$ 倍、(b) では $ee^(2 lambda t) = 2^2 = 4$ 倍で、(2) と合います。],
  )
  #pitfall[
    #slip([(b) も $dot(q) = lambda q$ なので、$H = lambda q p$ とする], [正準方程式は2本1組です。片方だけが合っても、$H$ とは言えません。], [この $H$ から $dot(p) = -partial H \/ partial q$ を作ると $-lambda p$ で、(b) の $dot(p) = lambda p$ と符号が合いません。])
    #slip([(c) は、$q$ も $p$ も増えていくので、面積も増えるとする], [形はななめにのびますが、それと垂直な向きに同じ割合で縮みます。], [$ee^(lambda t) = 2$ のとき、(2) の正方形の角 $(1, 1)$、$(2, 1)$、$(1, 2)$ は、$(2, 2)$、$(13 \/ 4, 11 \/ 4)$、$(11 \/ 4, 13 \/ 4)$ に移ります。となり合う辺は $(5 \/ 4, 3 \/ 4)$ と $(3 \/ 4, 5 \/ 4)$ で、面積は $25 \/ 16 - 9 \/ 16 = 1$ のままです。])
  ]
  #further[(c) は、(a) を45°回したものです。$X = (q + p) \/ sqrt(2)$、$Y = (p - q) \/ sqrt(2)$ とおくと、${X, Y} = 1$ で、$H = lambda X Y$、$dot(X) = lambda X$、$dot(Y) = -lambda Y$ になります。(c) の $H$ は、山の頂上のような不安定なつり合いの点の近くの形で、軌道は双曲線です。点の集まりは、一方へのび、もう一方へ縮みながら、山から離れていきます。]
]
