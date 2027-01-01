#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第6節の例題（床の上の中性子）は、閉じこめた中性子のエネルギー固有値を求める。確認問題4.3(2) は V に定数を足しても確率密度が変わらないことを示す。ここは、閉じこめずに飛ぶ中性子の波を高さのちがう2つの道に分け、重力による位相の差を、明暗のくり返しの回数で読む。

// 図1：長方形の2つの道。A で分かれ、下の道は A→B→C、上の道は A→D→C と進み、C で重なる
#let fig-loop = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 4.6
  let hh = 1.75
  arr((-1.7, 0), (-0.12, 0), color: c.ink, w: 1.1pt)
  content((-1.7, 0.12), anchor: "south-west", lab(size: 8pt)[中性子])
  arr((0, 0), (w * 0.55, 0), color: c.blue, w: 1.4pt)
  line((w * 0.5, 0), (w, 0), stroke: 1.4pt + c.blue)
  arr((w, 0), (w, hh * 0.6), color: c.blue, w: 1.4pt)
  line((w, hh * 0.5), (w, hh), stroke: 1.4pt + c.blue)
  arr((0, 0), (0, hh * 0.6), color: c.orange, w: 1.4pt)
  line((0, hh * 0.5), (0, hh), stroke: 1.4pt + c.orange)
  arr((0, hh), (w * 0.55, hh), color: c.orange, w: 1.4pt)
  line((w * 0.5, hh), (w, hh), stroke: 1.4pt + c.orange)
  arr((w, hh), (w + 1.5, hh), color: c.ink, w: 1.1pt)
  content((w + 1.55, hh), anchor: "west", lab(size: 8pt)[検出器])
  for (p, t, an, dx, dy) in (((0, 0), [A], "north-east", -0.08, -0.06), ((w, 0), [B], "north-west", 0.08, -0.02), ((w, hh), [C], "south-west", 0.02, 0.1), ((0, hh), [D], "south-east", -0.06, 0.06)) {
    circle(p, radius: 0.075, fill: c.ink, stroke: none)
    content((p.at(0) + dx, p.at(1) + dy), anchor: an, lab(size: 8pt, t))
  }
  content((w / 2, hh + 0.12), anchor: "south", lab(size: 8pt, fill: c.orange)[上の道])
  content((w / 2, 0.12), anchor: "south", lab(size: 8pt, fill: c.blue)[下の道])
  let dm = (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35)
  line((0, -0.42), (w, -0.42), stroke: 0.5pt + c.sub, mark: dm)
  content((w / 2, -0.5), anchor: "north", lab(size: 8pt)[$ell$])
  line((-0.55, 0.0), (-0.55, hh), stroke: 0.5pt + c.sub, mark: dm)
  content((-0.62, hh * 0.62), anchor: "east", lab(size: 8pt)[$H$])
  arr((w + 1.1, 1.05), (w + 1.1, 0.2), color: c.green, w: 1.1pt)
  content((w + 1.22, 0.6), anchor: "west", lab(size: 8pt, fill: c.green)[重力])
})

#problem([3], level: "hyojun", title: [重力で動く縞：上の道と下の道], fuda: "38-2, 38-3, 38-4", time: [35分], types: ([見積もり], [説明]))[
  波長 $lambda = 0.14$~nm の中性子の波を A で2つに分け、長方形の2つの道を通して、C で重ねます（図1）。下の道は A→B→C、上の道は A→D→C です。水平な道の長さは $ell = 5.0$~cm、高さの差は $H = 2.0$~cm です。たての道 AD と BC で変わる位相は同じで、向きを変えるときの位相の変化も、2つの道で同じとします。中性子は1個ずつ通り、C から検出器へ向かう確率は、2つの波の位相の差 $Delta phi$ によって $1 + cos Delta phi$ に比例して変わります。

  中性子の質量は $m = 1.675 times 10^(-27)$~kg、重力加速度の大きさは $g = 9.8 space "m/s"^2$ とします。また、$h = 6.63 times 10^(-34)$~J·s、$ℏ = 1.055 times 10^(-34)$~J·s、1 eV $= 1.60 times 10^(-19)$~J を使いなさい。
  #zu([1], fig-loop, [2つに分けた中性子の波の道。上の水平な道は、下の水平な道より $H$ だけ高い。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　下の水平な道での波数を $k$、速さを $v = ℏ k \/ m$、運動エネルギーを $K$ とします。上の水平な道での波数は、$k$ よりどれだけ小さいですか。$m g H << K$ として、$m$、$g$、$H$、$ℏ$、$v$ で表しなさい。$abs(epsilon) << 1$ のとき $sqrt(1 - epsilon) approx 1 - epsilon \/ 2$ を使ってかまいません。],
    [(2)　$v$、$K$（eV）、$m g H$（eV）を求め、C で重なるときの2つの波の位相の差の大きさを求めなさい。],
    [(3)　下の道 AB を軸にして、装置を回します。長方形の面が水平面となす角を $alpha$ とすると、図1は $alpha = 90 degree$、2つの道が同じ高さになるのは $alpha = 0$ です。$alpha$ を $0$ から $90 degree$ までゆっくり変えるあいだに、検出器に来る中性子の数は、約何回、増減をくり返しますか。],
    [(4)　$m g H$ は $K$ の何倍ですか。これほど小さい差が、なぜ見えるのですか。「重力で道が下へ曲がったから」という説明が当たらないことを、長さ $ell$ で落ちる距離を見積もり、2つの道でくらべて示しなさい。また、中性子の運動エネルギーを変えずに、$V$ の全体に同じ定数を足しても、結果が変わらないことを確かめなさい。],
  )
]
