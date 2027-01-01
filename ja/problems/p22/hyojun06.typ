#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題7.2は、磁化が与えられたときの H と B を求める。ここは外の磁場から磁化を連立して決め、形によって倍率が頭打ちになることを数で示す。球と板の置きかえ（-M/3、-M）は、確認問題7.2(2)・例題「一様に磁化した球」・到達テスト7(2) と同じ計算なので問わずに与え、(1) は形と η の大小の関係を問う。

// 図1：右向きの磁場 B0 の中に置いた4つの形（模式図）
#let fig-shapes = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = (paint: c.green, thickness: 0.9pt)
  let xs = (0, 2.4, 5.4, 9.4)
  // (a) 広い板
  rect((xs.at(0) - 0.13, -0.95), (xs.at(0) + 0.13, 0.95), fill: c.green-l, stroke: s)
  arr((xs.at(0) - 0.1, 0), (xs.at(0) + 0.1, 0), color: c.purple, w: 1pt, s: 0.3)
  // (b) 球
  circle((xs.at(1), 0), radius: 0.55, fill: c.green-l, stroke: s)
  arr((xs.at(1) - 0.35, 0), (xs.at(1) + 0.35, 0), color: c.purple, w: 1.1pt, s: 0.45)
  // (c) 細長い楕円体
  circle((xs.at(2), 0), radius: (1.4, 0.14), fill: c.green-l, stroke: s)
  arr((xs.at(2) - 0.5, 0), (xs.at(2) + 0.5, 0), color: c.purple, w: 1.1pt, s: 0.4)
  // (d) 長い針
  rect((xs.at(3) - 1.5, -0.06), (xs.at(3) + 1.5, 0.06), fill: c.green-l, stroke: s)
  line((xs.at(3) - 1.95, 0), (xs.at(3) - 1.55, 0), stroke: (paint: c.green, thickness: 1.2pt, dash: "dotted"))
  line((xs.at(3) + 1.55, 0), (xs.at(3) + 1.95, 0), stroke: (paint: c.green, thickness: 1.2pt, dash: "dotted"))
  arr((xs.at(3) - 0.5, 0.25), (xs.at(3) + 0.5, 0.25), color: c.purple, w: 1.1pt, s: 0.4)
  content((xs.at(3) + 0.58, 0.25), anchor: "west", lab(fill: c.purple)[$bold(M)$])
  content((xs.at(1), 0.1), anchor: "south", lab(fill: c.purple)[$bold(M)$])
  content((xs.at(2), 0.2), anchor: "south", lab(fill: c.purple)[$bold(M)$])
  content((xs.at(0) + 0.2, 0.0), anchor: "west", lab(fill: c.purple)[$bold(M)$])
  // 磁場
  arr((3.4, 1.15), (6.6, 1.15), color: c.blue, w: 1.1pt, s: 0.5)
  content((6.7, 1.15), anchor: "west", lab(fill: c.blue)[外からの磁場 $bold(B)_0$])
  for (x, tx) in ((xs.at(0), [(a) 広い板]), (xs.at(1), [(b) 球]), (xs.at(2), [(c) 細長い楕円体]), (xs.at(3), [(d) 限りなく長い針])) {
    content((x, -1.1), anchor: "north", lab(size: 8.5pt)[#tx])
  }
})

#problem([6], level: "hyojun", title: [鉄を磁場に入れると、中の磁場は何倍になるか], fuda: "22-4, 22-7", time: [35分], types: ([説明],))[
  真空の中の一様な磁場 $bold(B)_0 = mu_0 bold(H)_0$ に、比透磁率 $mu_upright(r)$ の物体を置きます。物体は一様で等方な磁性体で、磁化は物体の中の磁場の強さ $bold(H)$ に比例し、自由な電流はないとします。

  図1の4つの形の物体は、磁場の向きに一様に磁化します。その磁化を $bold(M)$ とすると、$bold(M)$ が物体の中につくる磁場の強さは、$bold(M)$ と逆向きで、$-eta bold(M)$ と書けます。$eta$ は、物体の形と、磁場に対する置き方だけで決まる数です。物体の中の $bold(H)$ は、外からの $bold(H)_0$ と、この $-eta bold(M)$ の和です。

  #zu([1], fig-shapes, [右向きの磁場の中に置いた4つの形（大きさの比は正確ではない）。(a) は磁場に垂直な広い板、(c) と (d) は磁場にそって置く。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　(a) は $eta = 1$、(b) は $eta = 1 \/ 3$ です（使ってよい）。(d) の $eta$ を求め、磁場の向きに細長いほど $eta$ が小さくなる理由を、磁化が途切れる面に注目して説明しなさい。],
    [(2)　物体の中の磁場 $B$ が $B_0$ の何倍になるかを、$mu_upright(r)$ と $eta$ で表しなさい。また、球の中の $H$ を $H_0$ で表し、一様な電場 $E_0$ の中の誘電体の球の中の電場 $3 E_0 \/ (epsilon_upright(r) + 2)$ と比べなさい。],
    [(3)　$mu_upright(r) = 2000$ の鉄の (a)〜(d) で、$B$ は $B_0$ のそれぞれ何倍ですか。(c) は長さが太さの約10倍で、$eta = 0.020$ です。また、(c) の鉄を $mu_upright(r) = 20000$ のものに替えると、何倍になりますか。],
    [(4)　$mu_upright(r)$ がとても大きいとき、(b) と (c) の中の磁場を決めるのは、材料ではなく形です。その理由を説明しなさい。また、鉄の輪に導線を巻いて電流を流すと、輪の中の磁場は、鉄がないときの $mu_upright(r)$ 倍になります。輪では、どうして形のために頭打ちにならないのかを説明しなさい。],
  )
]
