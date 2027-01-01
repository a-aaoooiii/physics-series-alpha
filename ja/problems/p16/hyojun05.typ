#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第5節の例題は (0, 0, z) の発散を2つの座標で計算して比べ、確認問題6.1(4) は剛体の速度の場の回転を球座標で求める。ここは速さがどこでも同じ風を球面に吹かせ、発散と回転が0でない理由を緯線の長さから説明し、上昇する空気の速さと羽根車の角速度を見積もる。

// 図1：北極から測った角 θ と、南向きの単位ベクトル、東向きの単位ベクトル
#let fig-globe = cetz.canvas(length: 1.2cm, {
  import cetz.draw: *
  let R = 1.7
  let k = 0.28 // 緯線の円をつぶす割合
  let st = (paint: c.sub, thickness: 0.5pt)
  circle((0, 0), radius: R, fill: c.blue-l, stroke: (paint: c.ink, thickness: 0.8pt))
  let lat(th, u) = (R * calc.sin(th) * calc.cos(u), R * calc.cos(th) * 0.96 + k * R * calc.sin(th) * calc.sin(u))
  // 赤道と、角 θ の緯線（手前は実線、奥は破線）
  for (th, col, w) in ((90deg, c.sub, 0.5pt), (50deg, c.blue, 1.1pt)) {
    curve(u => lat(th, u), 180deg, 360deg, n: 50, stroke: (paint: col, thickness: w))
    curve(u => lat(th, u), 0deg, 180deg, n: 50, stroke: (paint: col, thickness: w, dash: "dashed"))
  }
  line((0, -0.0), (0, R + 0.55), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.12, R + 0.5), anchor: "west", lab(size: 8.5pt)[北極])
  content((R + 0.1, -0.1), anchor: "west", lab(size: 8.5pt, fill: c.sub)[赤道])
  // 点 P（緯線の右の端の少し手前）
  let P = lat(50deg, -50deg)
  line((0, 0), P, stroke: (paint: c.ink, thickness: 0.6pt))
  curve(u => (0.3 * calc.sin(u), 0.3 * calc.cos(u)), 0deg, calc.atan2(P.at(1), P.at(0)), n: 20, stroke: st)
  content((0.05, 0.36), anchor: "south-west", lab[$theta$])
  content((0.36, 0.3), anchor: "north-west", lab[$R$])
  circle(P, radius: 0.05, fill: c.ink, stroke: none)
  arr(P, (P.at(0) + 0.42, P.at(1) - 0.72), color: c.red, w: 1.2pt)
  content((P.at(0) + 0.38, P.at(1) - 0.76), anchor: "north", box(fill: c.blue-l, inset: 1pt, lab(fill: c.red)[$hat(bold(theta))$（南）]))
  arr(P, (P.at(0) + 0.85, P.at(1) + 0.28), color: c.orange, w: 1.2pt)
  content((P.at(0) + 0.92, P.at(1) + 0.32), anchor: "west", lab(fill: c.orange)[$hat(bold(phi))$（東）])
})

#problem([5], level: "hyojun", title: [地球の上では、同じ速さの風も集まり、回る], fuda: "16-5, 16-6", time: [35分], types: ([見積もり], [説明]))[
  地球を半径 $R = 6.4 times 10^6$~m の球とみなし、表面にそって水平に吹く風を考えます。地球の中心を原点とする球座標で、$theta$ を北極から測った角、$phi$ を東向きに増える角とします（図1）。場所は北半球とし、風の向きが決まらない北極の点は除きます。

  考えるのは、地面から高さ $H$ までの空気の層です。$H$ は $R$ よりずっと小さいので、層の中では $r$ を $R$ とみなせます。風の速さ $V$ は、層の中のどこでも同じとします。

  #zu([1], fig-globe, [$theta$ は北極から測った角。$hat(bold(theta))$ は南向き、$hat(bold(phi))$ は東向きの単位ベクトル。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　どこでも北へ向かって吹く風 $bold(v) = -V hat(bold(theta))$ の発散を求めなさい。速さがどこでも同じなのに発散が0にならない理由を、2本の緯線にはさまれた細い帯に出入りする空気の量から説明しなさい。],
    [(2)　(1) の風で、空気の密度は場所にも時間にもよらず一定で、地面は空気を通さないとします。層の上の面から上へ抜けていく空気の速さ $w$ を求めなさい。$V = 10$~m/s、$H = 1.0$~km のとき、北緯 $45 degree$ での $w$ と、空気がその速さで1日に上る高さを見積もりなさい。],
    [(3)　今度は、どこでも東へ向かって吹く風 $bold(v) = V hat(bold(phi))$ を考えます。回転の $hat(bold(r))$ 成分を求めなさい。$V = 10$~m/s のとき、北緯 $45 degree$ で軸を鉛直に立てた小さな羽根車（直角に組んだ2本の腕の角速度の平均で回る十字）は、上から見てどちら向きに、どんな角速度で回りますか。],
    [(4)　(3) の風が、$theta = theta_0$ の緯線を東向きに1周する循環を求め、それより北の球面の上で回転を面積分した値と一致することを確かめなさい。また、東向きの風 $v_phi (theta) hat(bold(phi))$ の回転の $hat(bold(r))$ 成分がどこでも0になるのは、$v_phi$ が $theta$ とともにどう変わるときですか。],
  )
]
