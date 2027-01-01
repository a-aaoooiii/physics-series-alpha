#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第3節の例題「カーブを曲がる車輪」は角速度を足すところまでで、第4節のこま（確認問題4.4、到達テスト3(4)）は支点が止まっている。ここは支点のない硬貨で、曲がるための摩擦力・垂直抗力のトルク・角運動量の向きの変化を同時に満たす円の半径を決め、自転しない物体と比べる。

// 図1：左 後ろから見た硬貨（左へ δ 傾く。傾きは大きく描く）、右 上から見た座標軸
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 20deg
  let a = 1.25
  let u = (-calc.sin(d), calc.cos(d))
  let n = (calc.cos(d), calc.sin(d))
  let G = (a * u.at(0), a * u.at(1))
  line((-1.9, 0), (1.5, 0), stroke: (paint: c.ink, thickness: 0.9pt))
  line((0, 0), (0, 2.75), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  let w = 0.06
  let pt(s, t) = (s * u.at(0) + t * n.at(0), s * u.at(1) + t * n.at(1))
  line(pt(0, -w), pt(2 * a, -w), pt(2 * a, w), pt(0, w), close: true, fill: c.orange-l, stroke: (paint: c.ink, thickness: 0.8pt))
  circle(G, radius: 0.06, fill: c.ink, stroke: none)
  content((G.at(0) - 0.16, G.at(1) - 0.04), anchor: "east", lab(size: 8.5pt)[中心])
  arc((0, 0), start: 90deg, stop: 90deg + d, radius: 1.95, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((-0.33, 2.02), anchor: "south", lab(size: 8.5pt)[$delta$])
  line((0.32, 0.116), (0.32 + a * u.at(0), 0.116 + a * u.at(1)), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((0.24, 0.8), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$a$])
  content((-0.2, -0.45), lab(size: 8pt)[後ろから見た図])
  // 右：上から
  let ox = 5.3
  line((ox - 0.09, 0.35), (ox - 0.09, 1.55), (ox + 0.09, 1.55), (ox + 0.09, 0.35), close: true, fill: c.orange-l, stroke: (paint: c.ink, thickness: 0.8pt))
  arr((ox, 1.6), (ox, 2.55), color: c.orange, w: 1.3pt)
  content((ox + 0.12, 2.3), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$V$（進む向き）])
  arr((ox - 0.6, 0.95), (ox - 1.35, 0.95), color: c.sub, w: 0.8pt)
  content((ox - 1.42, 0.95), anchor: "east", lab(size: 8.5pt, fill: c.sub)[左])
  arr((ox + 0.6, 0.95), (ox + 1.35, 0.95), color: c.sub, w: 0.8pt)
  content((ox + 1.42, 0.95), anchor: "west", lab(size: 8.5pt, fill: c.sub)[右])
  content((ox, -0.45), lab(size: 8pt)[上から見た図])
})

#problem([2], level: "hatten", title: [傾いた硬貨は、倒れずに曲がっていく], fuda: "7-2, 7-3, 7-4, 5-10", time: [75分], types: ([作図], [説明]))[
  半径 $a$、質量 $M$ の薄い一様な硬貨が、水平な床の上を、鉛直から小さな角 $delta$（単位は rad）だけ左へ傾いたまま、すべらずに転がっています（図1）。傾きは変わらず、硬貨の中心は、半径 $rho$ の水平な円を一定の速さ $V$ で描きます。硬貨の中心を通り、面に垂直な直線を「硬貨の軸」と呼びます。硬貨の軸のまわりの慣性モーメントは $(1 \/ 2) M a^2$ です。重力の加速度の大きさを $g$ とし、空気の抵抗は無視します。

  $rho$ は $a$ よりずっと大きく、$delta$ は1よりずっと小さいので、次の3つの近似を使います。

  - $sin delta approx delta$、$cos delta approx 1$ とする。
  - 硬貨の軸のまわりに回る角速度を、まっすぐ転がるときと同じ値とする。
  - 重心のまわりの角運動量は、硬貨の軸のまわりの回転の分だけとする。

  #zu([1], fig1, [左へ傾いて転がる硬貨。左は後ろから見た図（傾きは大きく描いた）、右は上から見た図。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　硬貨にはたらく力を、後ろから見た図に描きなさい。次に、重心のまわりの角運動量と、重心のまわりのトルクの向きを、上から見た図に描き、硬貨が左右のどちらへ曲がるかを、理由とともに答えなさい。],
    [(2)　円の半径 $rho$ を、$V$、$g$、$delta$ で表しなさい。また、氷の上をすべる人のように、自転しない物体が、同じ速さで同じ角だけ傾いて曲がるとき、円の半径は、硬貨の円の半径の何倍ですか。その違いが生まれる理由を、床が硬貨を押す2つの力のトルクの大きさを比べて説明しなさい。],
    [(3)　$a = 1.2$~cm、$V = 0.60$~m/s、$delta = 0.10$、$g = 9.8 space "m/s"^2$ のとき、$rho$、1周にかかる時間、すべらないために必要な静止摩擦係数を求め、$rho$ が $a$ よりずっと大きいことを確かめなさい。また、傾きが同じまま、硬貨がだんだん遅くなると、硬貨の道筋はどう変わりますか。],
  )
]
