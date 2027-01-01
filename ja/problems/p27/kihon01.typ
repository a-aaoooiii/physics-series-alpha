#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題（V₀x²/R²）と確認問題1.2(2) は、決まった関数を Y_lm の和に書きかえる。ここは模様の軸の向きを立方体の対角線に変え、加法定理から係数を出す。2乗の和が1のままであることと、2次の多項式であることから、「軸を変えても l は同じで、m だけが混ざる」を読む。

// 図1：1つの頂点を原点に置いた立方体と、その対角線。x 軸は手前（左下）へ向けて描く
#let k01-P(x, y, z) = (1.7 * (y - 0.46 * x), 1.7 * (z - 0.34 * x))
#let fig-k01 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let P = k01-P
  let edge = (paint: c.line, thickness: 0.8pt)
  let hid = (paint: c.line, thickness: 0.7pt, dash: "dashed")
  // 見えない辺（原点から出る3本）は、軸と重なるので軸で描く
  line(P(1, 0, 0), P(1, 1, 0), P(1, 1, 1), P(1, 0, 1), close: true, stroke: edge)
  line(P(1, 1, 0), P(0, 1, 0), P(0, 1, 1), P(1, 1, 1), stroke: edge)
  line(P(0, 1, 1), P(0, 0, 1), P(1, 0, 1), stroke: edge)
  arr(P(0, 0, 0), P(1.65, 0, 0), color: c.sub, w: 0.6pt, s: 0.4)
  arr(P(0, 0, 0), P(0, 1.45, 0), color: c.sub, w: 0.6pt, s: 0.4)
  arr(P(0, 0, 0), P(0, 0, 1.4), color: c.sub, w: 0.6pt, s: 0.4)
  content((P(1.65, 0, 0).at(0) - 0.06, P(1.65, 0, 0).at(1) - 0.04), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$x$])
  content((P(0, 1.45, 0).at(0) + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$y$])
  content((0, P(0, 0, 1.4).at(1) + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  // 対角線（軸）
  arr(P(0, 0, 0), P(1.5, 1.5, 1.5), color: c.orange, w: 1.3pt, s: 0.55)
  content((P(1.5, 1.5, 1.5).at(0) + 0.06, P(1.5, 1.5, 1.5).at(1) + 0.04), anchor: "south-west", lab(size: 8.5pt, fill: c.orange)[模様の軸（向き $(1, 1, 1)$）])
  // 点 r の向き
  let rv = (0.35, 1.75, 0.5)
  arr(P(0, 0, 0), P(..rv), color: c.blue, w: 1.1pt, s: 0.5)
  content((P(..rv).at(0) + 0.07, P(..rv).at(1)), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$bold(r)$])
  // 角 γ（2つの向きのあいだを、2本の線がつくる面の中で結ぶ）
  let nn = 0.57735
  let rl = calc.sqrt(0.35 * 0.35 + 1.75 * 1.75 + 0.5 * 0.5)
  let u = (0.35 / rl, 1.75 / rl, 0.5 / rl)
  let g = calc.acos(nn * (u.at(0) + u.at(1) + u.at(2)))
  let sl(t) = {
    let (a, b) = (calc.sin((1 - t) * g) / calc.sin(g), calc.sin(t * g) / calc.sin(g))
    P(..range(3).map(i => 0.62 * (a * nn + b * u.at(i))))
  }
  line(..range(25).map(i => sl(i / 24)), stroke: (paint: c.ink, thickness: 0.8pt))
  content((sl(0.45).at(0) + 0.07, sl(0.45).at(1) + 0.05), anchor: "south-west", lab(size: 8.5pt)[$gamma$])
  content((-0.08, 0.04), anchor: "south-east", lab(size: 8pt)[O])
})

#problem([1], level: "kihon", title: [立方体の対角線を軸にした模様], fuda: "27-1, 26-7", time: [20分], types: ([説明],))[
  2次のルジャンドル多項式 $P_2 (x) = (3 x^2 - 1) \/ 2$ からつくった $P_2 (cos theta)$ は、$z$ 軸を軸とする、球面の上の模様です。この軸を、立方体の対角線の向き $(1, 1, 1)$ へ変えます（図1）。点 $bold(r) = (x, y, z)$ の向き $(theta, phi)$ と対角線のなす角を $gamma$ とすると、新しい模様は $P_2 (cos gamma)$ です。$bold(r)$ の大きさを $r$ とします。

  #zu([1], fig-k01, [1つの頂点を原点に置いた立方体と、その対角線。$gamma$ は、対角線と $bold(r)$ のなす角。])

  対角線の向きの、$z$ 軸からの角を $theta'$、方位角を $phi'$ とします。次の加法定理と $l = 2$ の表は、使ってかまいません。
  $ P_2 (cos gamma) = (4 pi) / 5 sum_(m = -2)^2 overline(Y_(2 m) (theta', phi')) thin Y_(2 m) (theta, phi) $
  $ Y_(2 0) = sqrt(5 / (16 pi)) (3 cos^2 theta - 1), quad Y_(2, plus.minus 1) = minus.plus sqrt(15 / (8 pi)) sin theta cos theta thin ee^(plus.minus ii phi) $
  $ Y_(2, plus.minus 2) = sqrt(15 / (32 pi)) sin^2 theta thin ee^(plus.minus 2 ii phi) $
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$cos gamma$ を $x$、$y$、$z$、$r$ で表し、$P_2 (cos gamma) = (x y + y z + z x) \/ r^2$ を示しなさい。],
    [(2)　大きさをそろえた模様を
      $ sqrt(5 / (4 pi)) thin P_2 (cos gamma) = sum_(m = -2)^2 c_m Y_(2 m) (theta, phi) $
      と書いたときの、5つの係数 $c_m$ を求めなさい。また、$sum abs(c_m)^2$ を計算しなさい。],
    [(3)　$r^2 P_2 (cos gamma)$ がラプラス方程式を満たすことを、(1) から確かめなさい。原点でも有限な、ラプラス方程式の解は、$r^l Y_(l m)$ の重ね合わせで書けます（これは使ってかまいません）。このことから、軸の向きを変えても $l = 2$ のままで、$m$ だけが混ざる理由を説明しなさい。(2) の2乗の和がその値になる理由も答えなさい。],
  )
]
