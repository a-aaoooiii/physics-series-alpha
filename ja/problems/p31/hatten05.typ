#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 題の変更：目次案の題「…飛ぶ粒子は、円すいの上を走る」は (2) の答えを言ってしまうので短くした。
// 本編との違い：第7節の例題・確認問題7.2 は一様な磁場で、A の選び方ごとに一定になる成分を1つ見つけるだけ。ここは、1点から広がる磁場で、軸を選んだ A から出る保存量が、実は1つの一定なベクトルの成分であることを見つけ、道すじの形と、曲がる角まで決める。

// 図1：細いソレノイドの端から広がる磁場。z 軸の負の側にソレノイド、端が原点。粒子の位置 r と角 θ
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // z 軸
  line((0, 0.15), (0, 2.15), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 2.2), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  // 磁場
  for d in (-52, -18, 18, 54, 126, 162, 198, 232) {
    let t = d * 1deg
    arr((0.22 * calc.cos(t), 0.22 * calc.sin(t)), (1.35 * calc.cos(t), 1.35 * calc.sin(t)), color: c.blue, w: 0.9pt, s: 0.45)
  }
  content((-1.42, 0.55), anchor: "east", lab(size: 8.5pt, fill: c.blue)[$bold(B)$])
  // ソレノイド
  rect((-0.09, -2.1), (0.09, -0.02), fill: c.gray-l, stroke: 0.8pt + c.ink)
  for k in range(9) { line((-0.09, -0.2 - 0.22 * k), (0.09, -0.12 - 0.22 * k), stroke: 0.5pt + c.ink) }
  content((0.2, -1.75), anchor: "west", lab(size: 8pt)[ソレノイド（$z < 0$ の側へ長くのびる）])
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  // 粒子
  let th = 36deg
  let R = 2.35
  let (px, py) = (R * calc.cos(th), R * calc.sin(th))
  line((0, 0), (px, py), stroke: 0.8pt + c.ink)
  circle((px, py), radius: 0.09, fill: c.orange, stroke: none)
  content((px + 0.14, py - 0.05), anchor: "west", lab(size: 8.5pt, fill: c.orange)[粒子（$q$、$m$）])
  arr((px, py), (px - 0.35, py + 0.6), color: c.orange, w: 1.1pt, s: 0.5)
  content((px - 0.42, py + 0.62), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$bold(v)$])
  content((1.62, 0.98), anchor: "north-west", lab(size: 8.5pt)[$r$])
  arc((0, 0.62), start: 90deg, stop: 36deg, radius: 0.62, stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.36, 0.72), anchor: "south", lab(size: 8.5pt)[$theta$])
})

#problem([5], level: "hatten", title: [細い磁石の端のそばを飛ぶ粒子], fuda: "31-7, 13-2", time: [70分], types: ([作図], [長い計算]))[
  とても細くて長いソレノイドを、$z$ 軸の負の側にそって置き、その端を原点に合わせます（図1）。もう一方の端は、十分に遠くにあります。ソレノイドの中を通って原点から出てくる磁束を $Phi$ とすると、ソレノイドの上を除いて、磁場は
  $ bold(B) = Phi / (4 pi) hat(bold(r)) / r^2 $
  です。$r$ は原点からの距離、$hat(bold(r))$ は原点から遠ざかる向きの単位ベクトルです。

  質量 $m$、電荷 $q > 0$ の粒子が、遠くから、光よりずっと遅い速さ $v$ で近づき、ソレノイドに触れずに、また遠くへ去ります。重力と、粒子が光を出すことは考えません。球座標 $(r, theta, phi)$ を使い、$theta$ は $z$ 軸の正の向きからの角、$phi$ は $z$ 軸のまわりの方位角とします（この問題では、$phi$ は静電ポテンシャルではありません）。

  #zu([1], fig1, [細いソレノイドの端から、磁場（青）がどの向きにも同じ強さで広がる。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　この磁場のベクトルポテンシャルを1つ作り、粒子のラグランジアンを球座標で書いて、$z$ 軸のまわりの回転に対応して一定になる量を求めなさい。],
    [(2)　この磁場は、ソレノイドの上を除けば、原点を通るどの軸のまわりに回しても変わりません。このことを手がかりに、一定になるベクトルを見つけ、運動方程式から、一定であることを確かめなさい。そのベクトルから、粒子が、ある決まった面の上だけを動くことを示し、その面の形を、原点に最も近づいたときの距離 $r_"min"$ などを使って答えなさい。],
    [(3)　(2) の面を切り開いて平らに広げると、粒子の道すじはどんな線になりますか。理由をつけて、図に描きなさい。遠くから来て遠くへ去るまでに、粒子が、面の軸のまわりを何回転するかを求めなさい。電子（電荷 $-e$）の速さが $1.0 times 10^7$~m/s で、$Phi = 1.0 times 10^(-4)$~Wb のとき、ちょうど1回転半するのは、$r_"min"$ がいくらのときですか。そのとき、進む向きは、はじめと比べて何度変わりますか。$e = 1.6 times 10^(-19)$~C、電子の質量 $9.1 times 10^(-31)$~kg、$sin 19.5 degree = 1 \/ 3$ とします。],
  )
]
