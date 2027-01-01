#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題7.2 は円に沿った 1/z の1周の積分を、確認問題7.3 は (a+ib)/z の循環と流束を問う。ここは1周ではなく、四角い窓の辺ごとの積分を「原点から見た角の増え方」と読み、原点を囲まない窓で0になるしくみを、入る量と出る量で確かめる。

// 図1：原点の湧き出し（矢印は流れの向き）と、2つの四角い窓 S1（±1±i）・S2（1≤x≤3、−1≤y≤1）
#let fig-k06 = cetz.canvas(length: 1.12cm, {
  import cetz.draw: *
  line((-2.0, 0), (4.0, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.7), (0, 1.7), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.76), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  for k in range(12) {
    let t = (15 + 30 * k) * 1deg
    arr((0.18 * calc.cos(t), 0.18 * calc.sin(t)), (0.72 * calc.cos(t), 0.72 * calc.sin(t)), color: c.green, w: 0.8pt, s: 0.4)
  }
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  rect((-1, -1), (1, 1), stroke: (paint: c.blue, thickness: 1.3pt))
  rect((1.0, -1), (3, 1), stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  arr((0.1, 1), (-0.25, 1), color: c.blue, w: 1.3pt, s: 0.55)
  arr((-0.1, -1), (0.35, -1), color: c.blue, w: 1.3pt, s: 0.55)
  arr((2.2, 1), (1.85, 1), color: c.orange, w: 1.3pt, s: 0.55)
  arr((1.8, -1), (2.2, -1), color: c.orange, w: 1.3pt, s: 0.55)
  arr((3, -0.3), (3, 0.35), color: c.orange, w: 1.3pt, s: 0.55)
  arr((-1, 0.2), (-1, -0.3), color: c.blue, w: 1.3pt, s: 0.55)
  content((-1.08, 1.02), anchor: "south-east", lab(size: 8pt)[$-1 + ii$])
  content((1.0, 1.06), anchor: "south", lab(size: 8pt)[$1 + ii$])
  content((3.05, 1.02), anchor: "south-west", lab(size: 8pt)[$3 + ii$])
  content((-1.08, -1.02), anchor: "north-east", lab(size: 8pt)[$-1 - ii$])
  content((1.0, -1.06), anchor: "north", lab(size: 8pt)[$1 - ii$])
  content((3.05, -1.02), anchor: "north-west", lab(size: 8pt)[$3 - ii$])
  content((-0.55, 1.08), anchor: "south", lab(fill: c.blue)[窓 $S_1$])
  content((2.0, 1.08), anchor: "south", lab(fill: c.orange)[窓 $S_2$])
})

#problem([6], level: "kihon", title: [四角い窓を通り抜ける流れ], fuda: "25-6, 25-7", time: [20分], types: ([説明],))[
  関数 $f(z) = 1 \/ z$ は、原点に強さ $2 pi$ の湧き出しがある平面の場 $bold(F)$ を、$f = F_x - ii F_y$ の形で表します。曲線に沿って進むとき、$integral f dif z$ の虚部は、進む向きの右側へ横切る流束です。閉じた曲線を反時計回りに1周するときは、右側が外側なので、外へ出ていく流束になります。図1の2つの正方形の窓 $S_1$ と $S_2$ を、反時計回りにたどって、場を数えます。

  #zu([1], fig-k06, [原点の湧き出しと、2つの正方形の窓。$S_1$ の頂点は $plus.minus 1 plus.minus ii$、$S_2$ は $1 <= x <= 3$、$-1 <= y <= 1$。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$S_1$ の右の辺（$1 - ii$ から $1 + ii$）に沿った $integral dif z \/ z$ を、$z = 1 + ii y$ とおいて求めなさい。$S_1$ を原点のまわりに $90 degree$ 回すと、右の辺は上の辺に重なります。このことから、$S_1$ を1周する積分を求めなさい。],
    [(2)　原点を通らない曲線を、点 $upright(P)$ から点 $upright(Q)$ まで進みます。曲線に沿って偏角 $theta$ を連続に追うと、$integral dif z \/ z$ の実部は $ln(r_upright(Q) \/ r_upright(P))$、虚部は $theta$ の増え方 $theta_upright(Q) - theta_upright(P)$ になることを、$z = r ee^(ii theta)$ とおいて示しなさい（$r_upright(P)$、$r_upright(Q)$ は、原点から2点までの距離です）。],
    [(3)　$a = arctan(1 \/ 3)$ とおきます。$S_2$ の4つの辺に沿った $integral dif z \/ z$ を、(2) を使って1つずつ求め（$a$、$pi$、$ln 5$ で表しなさい）、1周の積分が0になることを確かめなさい。],
    [(4)　$S_2$ では、流れはどの辺から入り、どの辺から出ていきますか。それぞれの量が、原点から湧き出す量 $2 pi$ の何%かを求め（$a approx 0.322$、$1 \/ pi approx 0.318$）、1周の積分が0になる理由を、流れの言葉で説明しなさい。],
  )
]
