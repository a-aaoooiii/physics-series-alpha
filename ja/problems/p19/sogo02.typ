#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第10節の例題「地球の磁場」は赤道と極の値だけ（極の値は (2)、赤道の値は (3) の問題文で与える）、第2節の例題は電子の円の半径だけ、到達テスト6 は軸の近くの近似の磁場の中の粒子。ここは、源の電流の大きさ、どの緯度でも使える傾きと強さ、ベクトルポテンシャルから出す流線、流線にそって動く陽子、赤道の上空の輪の電流までを通す。

// 図1：地球（軸を含む平面で切った図）。左 (1) 赤道と同じ平面の円電流、右 緯度 λ と z 軸からの角 θ、磁気モーメント m（南向き）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let R = 1.2
  let earth(ox) = {
    circle((ox, 0), radius: R, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
    line((ox, -R - 0.35), (ox, R + 0.45), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 0.08, R + 0.42), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$（北）])
    line((ox - R - 0.2, 0), (ox + R + 0.2, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  }
  // 左：円電流
  earth(0)
  arc((-0.7, 0), start: 180deg, stop: 360deg, radius: (0.7, 0.2), anchor: "start", stroke: (paint: c.orange, thickness: 1.4pt))
  arc((0.7, 0), start: 0deg, stop: 180deg, radius: (0.7, 0.2), anchor: "start", stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  line((0.7, 0), (0.7, 0.5), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((0, 0.42), (0.7, 0.42), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((0.35, 0.46), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$a$])
  content((0, -0.3), anchor: "north", lab(size: 8pt, fill: c.orange)[円電流])
  content((R + 0.24, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[赤道])
  // 右：緯度と角
  let ox = 5.6
  earth(ox)
  let la = 40deg
  let p = (ox + R * calc.cos(la), R * calc.sin(la))
  line((ox, 0), p, stroke: st)
  circle(p, radius: 0.055, fill: c.ink, stroke: none)
  content((p.at(0) + 0.1, p.at(1) + 0.05), anchor: "west", lab(size: 8pt)[地表の点])
  arc((ox, 0), start: 0deg, stop: la, radius: 0.55, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((ox + 0.72, 0.24), lab(size: 8.5pt)[$lambda$])
  arc((ox, 0), start: la, stop: 90deg, radius: 0.42, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((ox + 0.26, 0.6), lab(size: 8.5pt)[$theta$])
  arr((ox, 0.3), (ox, -0.7), color: c.red, w: 1.4pt, s: 0.7)
  content((ox - 0.1, -0.55), anchor: "east", lab(size: 8.5pt, fill: c.red)[$bold(m)$])
})

#problem([2], level: "sogo", title: [地球の磁場を、1つの円電流とみる], fuda: "19", secs: "19-1, 19-2, 19-3, 19-5, 19-6, 19-9, 19-10", time: [100分], types: ([見積もり], [説明]))[
  地球の磁場を、地球の中心に置いた1つの磁気双極子の磁場とみなします。磁気モーメントの大きさを $m = 8.0 times 10^22 "A" dot "m"^2$、向きを自転の軸にそった南向きとします（実際には少し傾いています）。地球は半径 $R_upright(E) = 6.4 times 10^6$~m の球で、北向きに $z$ 軸をとります。

  $mu_0 \/ (4 pi) = 1.0 times 10^(-7) space "N/A"^2$、$e = 1.6 times 10^(-19)$~C、陽子の質量は $M = 1.67 times 10^(-27)$~kg です。$1.25^(3\/2) = 1.398$、$sqrt(2.5) = 1.58$、$sqrt(1.92) = 1.39$、$sqrt(13) = 3.61$ を使えます。

  #zu([1], fig1, [左：(1)(2) で考える円電流。右：地表の点の緯度 $lambda$ と、$z$ 軸からの角 $theta = 90 degree - lambda$。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　この磁気モーメントが、地球の中心を中心とし、赤道と同じ平面にある、半径 $a = 3.2 times 10^6$~m の1つの円電流によるものだと考えてみます。電流の大きさと、北極の上から見た向きを求めなさい。この電流が、半径 $1.0 times 10^6$~m の円の断面を一様に流れるとすると、電流密度は、断面積 1.0 mm² の導線を流れる 1.0 A の電流の何倍ですか。],
    [(2)　北極の地表の磁場の大きさは、磁気双極子の式では $6.1 times 10^(-5)$~T です。(1) の円電流の式で求めて、この値と比べなさい。円電流の軸の上で、双極子の式とのずれが 5% 以内になるのは、中心から $a$ の約何倍より遠くですか。],
    [(3)　ここからは、磁気双極子の磁場を使います。北半球の、緯度 $lambda$ の地表の磁場は、水平から $delta$ だけ下へ傾いています。$tan delta = 2 tan lambda$ であること、磁場の大きさが、$B_0 = 3.05 times 10^(-5)$~T として $B_0 sqrt(1 + 3 sin^2 lambda)$ であることを示しなさい。緯度 $45 degree$ での $delta$ と大きさを求めなさい（$tan 63 degree = 1.96$）。],
    [(4)　中心から距離 $r$、$z$ 軸からの角 $theta$ の点を通り、$z$ 軸を中心とする円を考えます。この円を貫く磁束の大きさが $mu_0 m sin^2 theta \/ (2 r)$ であることを、磁気双極子のベクトルポテンシャルから示しなさい。],
    [(5)　1本の流線の上では、(4) の磁束が一定であることを説明しなさい。緯度 $60 degree$ の地表から出た流線は、赤道の上空で、地球の中心から地球の半径の何倍のところを通りますか。],
    [(6)　(5) の赤道の上空の点の近くを、運動エネルギー 10 keV の陽子が、磁場に垂直に動いています。円運動の半径と、1周の時間を求めなさい。一様な磁場の中の運動の式を使ってよいかどうかを、数値で判断しなさい。],
    [(7)　(6) の陽子の円運動がつくる磁気モーメントは、そこの磁場に対してどちらを向きますか。陽子が、円運動をしながら (5) の流線にそって緯度 $60 degree$ の地表へ近づくと、磁場の大きさは赤道の上空の何倍になりますか。近づいていく陽子が、流線にそった向きに、どちら向きの力を受けるかを説明しなさい。],
    [(8)　赤道の上空の、(5) と同じ距離のところを、輪の形に地球を1周する電流が流れ、地球の中心に大きさ $1.0 times 10^(-7)$~T の磁場をつくっているとします。電流の大きさを求めなさい。この電流が赤道の地表の磁場を弱めているなら、北極の上から見てどちら回りですか。弱める割合は約何%ですか。輪の中では、磁場は中心と同じとみなします。],
  )
]
