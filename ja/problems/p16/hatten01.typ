#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第3節 ステップ7・確認問題3.2・到達テスト2 は、縁の式がわかっている図形の面積を線積分で計算する。深追い注意は面積計の名前だけ。ここは、式のない縁をなぞる機械の腕の動きから面積の式を作り、支点を囲むときに残る定数を、穴のある領域の循環として説明する。

// 図1：機械を上から見た図。O（固定）、Q（継ぎ目と車輪）、P（先端）。b : L = 4 : 3、β = 18°、ψ = 88°
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let b = 2.8
  let l = 2.1
  let be = 18deg
  let ps = 88deg
  let q = (b * calc.cos(be), b * calc.sin(be))
  let p = (q.at(0) + l * calc.cos(ps), q.at(1) + l * calc.sin(ps))
  // 曲線 C（P を通る）
  let cx = p.at(0) + 0.95
  let cy = p.at(1) + 0.12
  let g(u) = {
    let r = 1 + 0.10 * calc.cos(2 * u) + 0.08 * calc.sin(3 * u)
    (cx + 0.97 * r * calc.cos(u), cy + 0.72 * r * calc.sin(u))
  }
  // 曲線を平行移動して、P が曲線の上にのるようにする
  let u0 = 3.3
  let g0 = g(u0)
  let gg(u) = { let w = g(u); (w.at(0) - g0.at(0) + p.at(0), w.at(1) - g0.at(1) + p.at(1)) }
  line(..range(91).map(i => gg(i * calc.pi / 45)), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.1pt))
  arr(gg(0.95), gg(1.12), color: c.blue, w: 1.1pt, s: 0.6)
  content((gg(0).at(0) + 0.1, gg(0).at(1)), anchor: "west", lab(fill: c.blue)[$C$])
  content((p.at(0) + 0.95, p.at(1) + 0.12), lab(size: 8.5pt, fill: c.blue)[面積 $A$])
  // 角の補助線
  line((0, 0), (1.5, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line(q, (q.at(0) + 1.2, q.at(1)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  curve(u => (1.05 * calc.cos(u), 1.05 * calc.sin(u)), 0deg, be, n: 12, stroke: st)
  content((1.15, 0.16), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$beta$])
  curve(u => (q.at(0) + 0.55 * calc.cos(u), q.at(1) + 0.55 * calc.sin(u)), 0deg, ps, n: 16, stroke: st)
  content((q.at(0) + 0.5, q.at(1) + 0.46), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$psi$])
  // 腕
  line((0, 0), q, stroke: (paint: c.ink, thickness: 1.6pt))
  line(q, p, stroke: (paint: c.ink, thickness: 1.6pt))
  content((1.6, 0.4), anchor: "north", lab[$b$])
  content((q.at(0) - 0.02, q.at(1) + 1.25), anchor: "east", lab[$L$])
  // 車輪：腕 QP を車軸とする（QP に垂直な向きに長い、うすい円板を真横から見た形）
  let n = (-calc.sin(ps), calc.cos(ps))
  line((q.at(0) - 0.3 * n.at(0), q.at(1) - 0.3 * n.at(1)), (q.at(0) + 0.3 * n.at(0), q.at(1) + 0.3 * n.at(1)), stroke: (paint: c.orange, thickness: 3.2pt))
  arr((q.at(0) + 0.42 * n.at(0), q.at(1) + 0.42 * n.at(1)), (q.at(0) + 1.05 * n.at(0), q.at(1) + 1.05 * n.at(1)), color: c.orange, w: 1pt)
  content((q.at(0) + 1.12 * n.at(0), q.at(1) + 1.12 * n.at(1) + 0.02), anchor: "east", lab(size: 8.5pt, fill: c.orange)[転がりの正の向き])
  // 点
  rect((-0.13, -0.13), (0.13, 0.13), fill: c.ink, stroke: none)
  content((-0.2, 0), anchor: "east", lab[O])
  circle(q, radius: 0.07, fill: white, stroke: (paint: c.ink, thickness: 0.9pt))
  content((q.at(0) + 0.08, q.at(1) - 0.16), anchor: "north", lab[Q])
  circle(p, radius: 0.07, fill: c.blue, stroke: none)
  content((p.at(0) - 0.12, p.at(1) + 0.06), anchor: "east", lab[P])
})

#problem([1], level: "hatten", title: [縁をなぞるだけで、面積を測る機械], fuda: "16-1, 16-3, 16-4, 4-3", time: [75分], types: ([長い計算], [説明]))[
  机に固定した支点 O に、長さ $b$ の腕 OQ がついています。その先の継ぎ目 Q に、長さ $L$ の腕 QP がついています。2本の腕は、机の面の中を自由に回ります。先端 P で、机の上の閉じた曲線 $C$ を反時計回りに1周なぞり、出発点にもどります（図1）。$C$ は自分自身と交わらず、O を通りません。

  Q には、腕 QP を車軸とする小さな車輪がついていて、机に触れています。Q が動くと、車輪は、Q の動きのうち QP に垂直な成分の分だけ転がり、QP にそう成分ではすべります。QP の向きを反時計回りに $90 degree$ 回した向きへ転がるときを正として、1周のあいだに転がった長さの合計を $w$ とします。

  $x$ 軸から測った OQ と QP の向きの角を $beta$、$psi$ とします。P が動くあいだ、いつも $0 < psi - beta < pi$ とします。

  #zu([1], fig1, [機械を上から見た図。O は動かない。車輪（橙の太線）は、腕 QP に垂直な向きにだけ転がる。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　O が $C$ の外側にあるとき、$C$ が囲む面積 $A$ を、$w$、$b$、$L$ のうち必要なもので表しなさい。],
    [(2)　O が $C$ の内側にあるとき、$A$ を求めなさい。また、P が O を中心とする円を1周しても、車輪がずっと転がらない円があります。その半径を求め、転がらない理由を、2本の腕の角から説明しなさい。さらに、$b = 16.0$~cm、$L = 12.0$~cm の機械で、O が外側で $w = 5.00$~cm のときと、O が内側で $w = -10.0$~cm のときの面積を求めなさい。],
    [(3)　$w$ は、P の動ける範囲で決まる、机の面の中の場 $bold(E)$ の $C$ にそった循環とみなせます。その理由を説明し、$bold(E)$ の回転の、机に垂直な成分を求めなさい。また、(2) の $A$ には、$w = 0$ でも残る項があります。この項が現れる理由を、P の動ける範囲の形から説明しなさい。],
  )
]
