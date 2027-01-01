#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "../../volumes/v20/circuit.typ": odot
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 第4節 ステップ4 はレールの上の棒のブレーキ、確認問題4.3 は一様に変わる磁場の中の円板の発熱。ここは、回る円板の一部だけに磁場がある場面で、電流の道を簡単な回路に見立てて、ブレーキの力と止まるまでの時間を見積もる。

// 図1：回る円板と、磁場のある正方形の範囲。軸から r0 のところ
#let fig-disk = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  let (R, r0, a) = (1.6, 1.28, 0.36)
  circle((0, 0), radius: R, fill: c.gray-l, stroke: (paint: c.ink, thickness: 1pt))
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  rect((r0 - a / 2, -a / 2), (r0 + a / 2, a / 2), fill: c.green.lighten(85%), stroke: (paint: c.green, thickness: 1pt))
  odot((r0, 0), r: 0.08)
  line((0, 0), (r0 - a / 2, 0), stroke: (paint: c.ink, thickness: 0.6pt, dash: "dashed"))
  content((0.6, 0.04), anchor: "south", lab[$r_0$])
  line((0, 0), (R * calc.cos(215deg), R * calc.sin(215deg)), stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.35))
  content((-0.72, -0.34), anchor: "south-east", lab[$b$])
  arc((0, 0), start: 100deg, stop: 150deg, radius: R + 0.18, anchor: "origin", stroke: (paint: c.red, thickness: 1pt), mark: (end: "stealth", fill: c.red, scale: 0.55))
  content((-1.2, 1.55), anchor: "south-east", lab(fill: c.red)[$omega$])
  arr((r0 - 0.05, a / 2 + 0.03), (r0 - 0.05, a / 2 + 0.6), color: c.red, w: 1pt)
  content((r0 - 0.13, 0.55), anchor: "east", lab(fill: c.red)[$v$])
  // 拡大図
  let (cx, s) = (4.2, 1.15)
  line((r0 + a / 2, a / 2), (cx - s / 2, s / 2), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((r0 + a / 2, -a / 2), (cx - s / 2, -s / 2), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  rect((cx - s / 2, -s / 2), (cx + s / 2, s / 2), fill: c.green.lighten(85%), stroke: (paint: c.green, thickness: 1pt))
  for (dx, dy) in ((-0.3, 0.3), (0.3, 0.3), (-0.3, -0.3), (0.3, -0.3)) { odot((cx + dx, dy), r: 0.08) }
  let dm = (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35)
  line((cx - s / 2, -s / 2 - 0.16), (cx + s / 2, -s / 2 - 0.16), stroke: (paint: c.sub, thickness: 0.5pt), mark: dm)
  content((cx, -s / 2 - 0.2), anchor: "north", lab[$a$])
  line((cx + s / 2 + 0.16, -s / 2), (cx + s / 2 + 0.16, s / 2), stroke: (paint: c.sub, thickness: 0.5pt), mark: dm)
  content((cx + s / 2 + 0.22, 0), anchor: "west", lab[$a$])
  content((cx, s / 2 + 0.1), anchor: "south", lab(size: 8pt, fill: c.green)[磁場 $B$ のある範囲])
})

#problem([8], level: "hyojun", title: [渦電流のブレーキを見積もる], fuda: "20-4, 7-1", time: [30分], types: ([見積もり],))[
  電車や機械の電磁ブレーキでは、回る金属の円板の一部に、面に垂直な磁場をかけます。アルミニウムの円板が、中心を通る軸のまわりに回っています。円板の半径は $b = 10$~cm、厚さは $h = 1.0$~mm、電気伝導度は $sigma = 3.5 times 10^7$~S/m、密度は $rho = 2.7 times 10^3 space "kg/m"^3$ です。軸から $r_0 = 8.0$~cm のところを中心とする、1辺 $a = 2.0$~cm の正方形の範囲だけに、大きさ $B = 0.30$~T の一様な磁場があります（図1）。ブレーキのほかに、回転を妨げるものはないとします。

  #zu([1], fig-disk, [回る円板（左）と、磁場のある正方形の範囲の拡大（右）。磁場（緑）は紙面の裏から表へ向く。正方形のところの円板は、速さ $v = r_0 omega$ で動く。])

  渦電流の正確な道すじは複雑です。そこで、次のように見立てます。
  - 正方形の中の円板は、どこも速さ $v = r_0 omega$ で、正方形の辺の向きに動く。
  - 正方形の部分を、内部に抵抗をもつ電池とみなす。電流は、その中を円板の半径の向きに一様に流れる。
  - 電流が正方形の外を回って戻る道の抵抗は、正方形の内部の抵抗と同じとする。
  - 電流は準定常電流とし、渦電流がつくる磁場は無視する。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　この見立てで、円板が磁場から受ける力の大きさ $F$ を、$sigma$、$h$、$a$、$B$、$v$ で表しなさい。$F \/ v$ の値も求めなさい。],
    [(2)　回転の運動方程式を立て、角速度が弱まっていく時間の目安を求めなさい。この時間が、円板の厚さ $h$ によらない理由を答えなさい。また、毎秒5回転で回っていた円板は、止まるまでにおよそ何回転しますか。],
    [(3)　このブレーキだけで、坂の途中の車を止めておけますか。理由とともに答えなさい。また、見立ての最後の項目がよい近似なのは、単位のない量 $mu_0 sigma h v$ が1よりずっと小さいときです。(2) のはじめの速さでこの値を求め、見積もりが使えることを確かめなさい。$mu_0 sigma h v = 1$ になる速さも求めなさい。],
  )
]
