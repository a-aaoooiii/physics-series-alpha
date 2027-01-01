#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：回る輪・回る棒のビーズ（ステップ5・6、確認問題3.2、到達テスト2）は、支えが回る系で、速度の1次の項 T1 が0。ここは支えがまっすぐ動く系で、T1 が0でなく、力学的エネルギーは増えも減りもする。仕事をしたのがだれかを、水平な力から答える。

// 図1：走る電車の天井からつるした振り子。θ は進む向きを正に測る
#let fig-k03 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let th = 32deg
  let len = 1.75
  line((-1.0, 0), (8.2, 0), stroke: (paint: c.ink, thickness: 1pt))
  rect((0.4, 0.32), (6.0, 3.1), fill: c.blue-l, stroke: (paint: c.blue, thickness: 1pt), radius: 3pt)
  for x in (1.3, 5.1) { circle((x, 0.18), radius: 0.18, fill: white, stroke: (paint: c.ink, thickness: 0.8pt)) }
  // 振り子
  let P = (3.0, 3.1)
  let B = (P.at(0) + len * calc.sin(th), P.at(1) - len * calc.cos(th))
  line(P, (P.at(0), P.at(1) - len - 0.35), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line(P, B, stroke: (paint: c.ink, thickness: 0.9pt))
  circle(B, radius: 0.14, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  circle(P, radius: 0.05, fill: c.ink, stroke: none)
  content((B.at(0) + 0.22, B.at(1)), anchor: "west", lab(fill: c.orange)[$m$])
  content(((P.at(0) + B.at(0)) / 2 + 0.14, (P.at(1) + B.at(1)) / 2 + 0.05), anchor: "west", lab[$ell$])
  arc(P, start: -90deg, stop: -90deg + th, radius: 0.8, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((P.at(0) + 0.27, P.at(1) - 0.86), anchor: "north", lab[$theta$])
  // 電車の速さ
  arr((6.2, 2.2), (7.6, 2.2), color: c.blue, w: 1.2pt)
  content((6.9, 2.3), anchor: "south", lab(fill: c.blue)[$u$])
  // 重力
  arr((1.1, 2.5), (1.1, 1.7), color: c.sub, w: 0.8pt, s: 0.45)
  content((1.2, 2.1), anchor: "west", lab(fill: c.sub)[$g$])
})

#problem([3], level: "kihon", title: [走る電車の中の振り子：エネルギーが増えたり減ったりするわけ], fuda: "13-3", time: [20分], types: ([説明],))[
  まっすぐな線路の上を、電車が一定の速さ $u$ で走っています。電車の天井から、長さ $ell$ の軽い糸で質量 $m$ のおもりをつるします（図1）。電車はとても重く、その速さは、おもりが振れても変わらないとします。糸が鉛直となす角 $theta$ は、電車の進む向きに振れるときを正とし、糸はたるみません。

  #zu([1], fig-k03, [一定の速さ $u$ で右へ走る電車と、天井からつるした振り子。角 $theta$ は、進む向き（右）に振れるときが正。])

  地上に固定した座標（進む向きに $x$、鉛直上向きに $z$、天井の高さを $z = 0$）では、おもりの位置は $(u t + ell sin theta, -ell cos theta)$ です。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　地上から見たおもりの運動エネルギー $T$ を、$dot(theta)$ の2次の項 $T_2$、1次の項 $T_1$、$dot(theta)$ を含まない項 $T_0$ に分けなさい。ラグランジアン $L = T - U$ から、エネルギー関数 $h = dot(theta) (partial L \/ partial dot(theta)) - L$ を求め、$h$ が一定である理由を答えなさい。],
    [(2)　地上から見た力学的エネルギー $E = T + U$ が $E = h + m u ell dot(theta) cos theta + m u^2$ と書けることを示しなさい。おもりを後ろ（$theta = -60 degree$）まで傾けて、電車に対して静かにはなします。はじめて最下点を通るまでに $E$ はどれだけ変わりますか。後ろ向きに最下点を通るときは、はなしたときとくらべてどうですか。式で答え、$m = 0.10$~kg、$ell = 0.80$~m、$u = 20$~m/s、$g = 9.8 space "m/s"^2$ のときの値も求めなさい。],
    [(3)　おもりにはたらく力の水平成分を $F_x$ とします。$upright(d) E \/ upright(d) t = u F_x$ を示し、(2) でおもりのエネルギーを変えた仕事は、何が、どのようにしたのかを説明しなさい。],
  )
]
