#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第4節 ステップ3・4 と確認問題4.2 は、下向きの y で描いたサイクロイドを、最上点から最下点まで1回すべり下りる時間を求める。第6節 ステップ3 の振り子は角を座標にする。ここは上に開いたサイクロイドを「振り子」として使い、針金に沿った長さを座標に選び直すと近似なしに単振動になることと、ふつうの振り子の周期が振れ幅でのびる理由を、2つの U(s) を比べて説明する。

// 図1：上に開いたサイクロイドの針金と、それに通したビーズ。x = φ + sin φ、y = 1 − cos φ（R = 1 の縮尺）。ビーズは φ = 1.5
#let fig-wire = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 1.35
  let P(p) = ((p + calc.sin(p * 1rad)) * k, (1 - calc.cos(p * 1rad)) * k)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-4.6, 0), (4.7, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.76, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((0, -0.25), (0, 3.0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 3.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$（鉛直上向き）])
  curve(P, -calc.pi, calc.pi, n: 120, stroke: (paint: c.blue, thickness: 1.5pt))
  // 最下点からビーズまで（針金に沿った長さ s）
  curve(P, 0, 1.5, n: 60, stroke: (paint: c.orange, thickness: 2.6pt))
  let b = P(1.5)
  let q = P(0.75)
  content((q.at(0) + 0.05, q.at(1) + 0.16), anchor: "south-east", lab(fill: c.orange)[$s$])
  // 高さ y
  line((b.at(0), 0), b, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((b.at(0) + 0.1, b.at(1) / 2), anchor: "west", lab(size: 8pt, fill: c.sub)[高さ $y$])
  circle(b, radius: 0.12, fill: c.red, stroke: none)
  content((b.at(0) - 0.2, b.at(1) + 0.12), anchor: "south-east", lab(fill: c.red)[ビーズ $m$])
  // 重力
  arr((-1.5, 2.5), (-1.5, 1.7), color: c.green, w: 1pt)
  content((-1.42, 2.1), anchor: "west", lab(fill: c.green)[重力])
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((-0.1, -0.1), anchor: "north-east", lab(size: 8pt)[O])
  let e = P(calc.pi)
  let f = P(-calc.pi)
  content((e.at(0), e.at(1) + 0.1), anchor: "south", lab(size: 8pt, fill: c.blue)[$phi = pi$])
  content((f.at(0), f.at(1) + 0.1), anchor: "south", lab(size: 8pt, fill: c.blue)[$phi = -pi$])
})

#problem([1], level: "hyojun", title: [振れ幅によらない振り子：サイクロイドの上のビーズ], display: [振れ幅によらない振り子：\ サイクロイドの上のビーズ], fuda: "12-1, 12-4, 12-6, 3-5", time: [35分], types: ([作図], [説明]))[
  鉛直な平面の中に、上に開いたサイクロイドの形の、なめらかな針金があります（図1）。針金の形は、長さの定数 $R$ と媒介変数 $phi$ を使って
  $ x = R (phi + sin phi), quad y = R (1 - cos phi) quad (-pi <= phi <= pi) $
  です。$x$ は水平、$y$ は鉛直上向きで、最下点（$phi = 0$）が原点 O です。この針金に質量 $m$ のビーズを通し、針金の上の好きなところで静かにはなします。重力加速度の大きさを $g$ とし、空気の抵抗は無視します。

  #zu([1], fig-wire, [上に開いたサイクロイドの針金と、それに通したビーズ。$s$ は、最下点 O から針金に沿って測った長さ（橙）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$phi$ を一般化座標にして、ビーズの運動エネルギーを $phi$ と $dot(phi)$ で書きなさい。また、最下点から針金に沿って測った長さ $s$（$phi > 0$ の側を正、$phi < 0$ の側を負とします）と、高さ $y$ が
    $ s = 4 R sin phi / 2, quad y = s^2 / (8 R) $
    となることを示しなさい。],
    [(2)　$phi$ の代わりに $s$ を一般化座標に選び、ラグランジアンと運動方程式を書きなさい。周期と、はなしてから最下点に着くまでの時間を求め、はなす場所によらないことを説明しなさい。$R = 0.25$~m、$g = 9.8 space "m/s"^2$ のときの周期も求めなさい（$sqrt(0.25 \/ 9.8) approx 0.160$ を使ってよい）。],
    [(3)　長さ $4 R$ の糸につけた、質量 $m$ のおもりのふつうの振り子を考えます。最下点から円に沿って測った長さを同じ文字 $s$ で表すとき、ポテンシャルエネルギー $U(s)$ を書きなさい。針金のビーズの $U(s)$ と、この振り子の $U(s)$ を、$-4 R <= s <= 4 R$ の範囲で同じ図に描きなさい（$cos 0.5 approx 0.878$、$cos 1 approx 0.540$ を使ってよい）。],
    [(4)　(3) の図の2つの曲線の違いから、ふつうの振り子では、振れが大きいほど周期が長くなる理由を説明しなさい（$0 < u <= 1$ で、$(sin u) \/ u$ が1より小さく、$u$ が増えると減っていくことを使ってよい）。],
  )
]
