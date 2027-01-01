#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 目次案から変えた所：目次案の「振り子時計の遅れ」は、問題集 第3巻 発展2 と第2巻 総合1 が同じ計算（振れが減ったときの1日のずれ）をしているので、谷の形を選ぶ問題に替えた。
// 本編との違い：第8節 ステップ4の ∂J/∂λ は、時刻とともに変わるパラメータのための式。ここは、少しだけ形の違う谷の周期を、J のずれから求めるのに使う。確認問題8.1・8.3、到達テスト8 は J がぴったり求まる谷だけ。運動エネルギーの側のずれも入るのが新しいところ。

// 図1：底の近くの針金。z = x²/2 + x⁴/8（R = 1）を、x = −0.75〜0.75 で描く。振れ幅 a = 0.55
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 3.4
  let st = (paint: c.sub, thickness: 0.5pt)
  let z(x) = x * x / 2 + calc.pow(x, 4) / 8
  line((-0.85 * s, 0), (0.95 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 0.42 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.95 * s + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 0.42 * s + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  curve(x => (x * s, z(x) * s), -0.75, 0.75, n: 80, stroke: (paint: c.ink, thickness: 1.3pt))
  let a = 0.55
  for k in (-1, 1) {
    line((k * a * s, 0), (k * a * s, z(a) * s), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    line((k * a * s, -0.06), (k * a * s, 0.06), stroke: st)
  }
  content((a * s, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$a$])
  content((-a * s, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$-a$])
  circle((a * s, z(a) * s), radius: 0.09, fill: c.blue, stroke: none)
  content((a * s + 0.16, z(a) * s - 0.04), anchor: "north-west", lab(size: 8pt, fill: c.blue)[ビーズ])
  content((-0.75 * s - 0.08, z(0.75) * s - 0.02), anchor: "north-east", lab(size: 8pt)[針金])
  arr((1.25 * s, 0.36 * s), (1.25 * s, 0.36 * s - 0.75), color: c.red, w: 1pt)
  content((1.25 * s + 0.1, 0.36 * s - 0.4), anchor: "west", lab(size: 8pt, fill: c.red)[重力 $m g$])
})

#problem([2], level: "hatten", title: [周期が振れ幅によらない谷を探す], fuda: "14-2, 14-5, 14-8, 2-4", time: [70分], types: ([長い計算], [見積もり]))[
  谷の中を往復する物体の周期は、ふつう、振れ幅で少し変わります。その変わり方を、作用変数から求めます。

  鉛直な面の中に固定したなめらかな針金に、質量 $m$ の小さなビーズを通します（図1）。針金のいちばん低い点を原点とし、水平に $x$ 軸、鉛直上向きに $z$ 軸をとります。底の近くの針金の形は
  $ z = x^2 / (2 R) + beta x^4 / R^3 $
  です。$R$ は正の長さで、底での曲がり方を決めます。$beta$ は単位のない定数です。ビーズは、底のまわりを往復します。$x$ のいちばん大きな値（振れ幅）を $a$ とし、$a$ は $R$ よりずっと小さいとします。重力加速度を $g$ とし、空気の抵抗は考えません。

  #zu([1], fig1, [底の近くの針金と、振れ幅 $a$ で往復するビーズ。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　自由度1の運動で、ハミルトニアンが $H = H_0 (q, p) + lambda V(q, p)$ と書けるとします（$lambda$ は小さい数で、どのエネルギーでも、軌道は閉じています）。同じエネルギー $E$ で比べると、作用変数は、$H_0$ だけのときの $J_0 (E)$ から、$lambda$ の1次までで、どれだけ変わりますか。$H_0$ だけのときの周期 $T_0$ と、その運動の1周期での $V$ の平均 $chevron.l V chevron.r$ を使って表しなさい。],
    [(2)　ビーズの往復の周期 $T$ を、$a \/ R$ の2次まで求めなさい。],
    [(3)　(2) の範囲で、周期が振れ幅によらなくなるのは、$beta$ がいくらのときですか。底から針金にそって測った長さ $s$ で高さ $z$ を表し、そのときの谷の特徴を説明しなさい。また、放物線 $z = x^2 \/ (2 R)$ の針金と、半径 $R$ の円の形の針金では、$a = 0.20 R$ のときの周期は、振れ幅がとても小さいときと比べて、それぞれ約何%長くなりますか。],
  )
]
