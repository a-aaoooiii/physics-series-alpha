#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "../../volumes/v20/circuit.typ": odot
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 確認問題3.3 は、磁場のある円の上を回る電子の加速の条件（ベータトロン）。ここは、磁場が0の場所にある帯電した輪の角運動量を求め、輪の半径にも電流の減らし方にもよらないことを示し、輪と電子で大きさを見積もって比べる。

// 図1：ソレノイドと、それを囲む帯電した輪を、軸の向き（上）から見た図
#let fig-ring = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  let (a, b) = (0.75, 1.6)
  circle((0, 0), radius: a, fill: c.green.lighten(88%), stroke: (paint: c.orange, thickness: 1.5pt))
  for p in ((0, 0.42), (-0.4, 0.15), (0.4, 0.15), (-0.25, -0.35), (0.25, -0.35)) { odot(p, r: 0.07) }
  arc((0, 0), start: 200deg, stop: 235deg, radius: a, anchor: "origin", stroke: (paint: c.orange, thickness: 1.5pt), mark: (end: "stealth", fill: c.orange, scale: 0.6))
  content((-0.98, -0.62), anchor: "center", lab(size: 8pt, fill: c.orange)[$I$])
  circle((0, 0), radius: b, stroke: (paint: c.blue, thickness: 2.2pt))
  for k in range(8) {
    let t = k * 45deg + 22.5deg
    content(((b + 0.2) * calc.cos(t), (b + 0.2) * calc.sin(t)), anchor: "center", lab(size: 8pt, fill: c.red)[$+$])
  }
  line((0, 0), (a * calc.cos(0deg), 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((0.45, -0.05), anchor: "north", lab(size: 8pt)[$a$])
  line((0, 0), (b * calc.cos(62deg), b * calc.sin(62deg)), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((0.62, 0.98), anchor: "west", lab(size: 8pt)[$b$])
  content((2.15, 1.15), anchor: "west", lab(fill: c.blue)[帯電した輪（電荷 $q$、質量 $m$）])
  line((2.1, 1.13), (1.22, 1.07), stroke: (paint: c.blue, thickness: 0.5pt))
  content((2.15, -0.1), anchor: "west", lab(fill: c.orange)[ソレノイドの巻き線])
  line((2.1, -0.12), (0.76, -0.2), stroke: (paint: c.orange, thickness: 0.5pt))
})

#problem([5], level: "hyojun", title: [触れずに回す：ソレノイドを囲む帯電した輪], fuda: "20-3, 5-4", time: [35分], types: ([見積もり], [説明]))[
  半径 $a$、長さあたり $n$ 回巻きの長いソレノイドに、一定の電流 $I_0$ が流れています。同じ軸のまわりになめらかに回れる、半径 $b$（$b > a$）の軽い絶縁体の輪が、ソレノイドを囲んでいます（図1）。輪の質量は $m$ で、電荷 $q$（$q > 0$）が一様についていて、輪の上を動きません。はじめ、輪は止まっています。ここで、ソレノイドの電流を0まで減らします。電流は準定常電流とし、ソレノイドの外の磁場は0とします。輪が回ることで生まれる磁場は無視します。

  #zu([1], fig-ring, [ソレノイドと、それを囲む帯電した輪を、軸の向きから見た図。ソレノイドの中の磁場（緑）は、紙面の裏から表へ向く。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　電流が減っている途中の、輪の上の誘導電場の大きさと向きを、$upright(d) I \/ upright(d) t$ を使って表しなさい。また、輪が受ける、軸のまわりのトルクを求めなさい。],
    [(2)　電流が0になったときの、輪の角運動量を求めなさい。これが、輪の半径 $b$ にも、電流の減らし方にもよらないことを確かめ、輪が回る向きも答えなさい。],
    [(3)　$n = 2.0 times 10^3$ /m、$I_0 = 5.0$~A、$a = 2.0$~cm、$b = 5.0$~cm、$q = 1.0 times 10^(-7)$~C、$m = 1.0$~g とします。最後の角速度と、輪が1周するのにかかるおよその年数を見積もりなさい（1年を $3.2 times 10^7$~s とします）。],
    [(4)　輪のかわりに、同じ半径 $b$ の細い円い管の中に、電子を1個、止めておきます。電子は管にそってなめらかに動けるとします。同じように電流を切ると、電子の速さはいくらになりますか（電気素量 $1.6 times 10^(-19)$~C、電子の質量 $9.1 times 10^(-31)$~kg とします）。輪の速さと大きく違う理由を答えなさい。また、輪や電子のある場所の磁場はずっと0なのに動きだす理由を説明しなさい。],
  )
]
