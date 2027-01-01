#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：円の上の q の値。横軸は θ（度）、曲線は q = 9/2 + (5/2)cos(2θ − α)
#let fig-k06 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.027
  let sy = 0.56
  let al = calc.atan2(3, 4).deg()
  let q(t) = 4.5 + 2.5 * calc.cos((2 * t - al) * 1deg)
  // 目印の横線
  line((0, 7 * sy), (360 * sx, 7 * sy), stroke: (paint: c.red, thickness: 0.5pt, dash: "dashed"))
  line((0, 2 * sy), (360 * sx, 2 * sy), stroke: (paint: c.green, thickness: 0.5pt, dash: "dashed"))
  line((0, 4.5 * sy), (360 * sx, 4.5 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  arr((-0.15, 0), (360 * sx + 0.45, 0), color: c.sub, w: 0.5pt, s: 0.45)
  arr((0, -0.15), (0, 8.2 * sy), color: c.sub, w: 0.5pt, s: 0.45)
  content((360 * sx + 0.5, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$theta$])
  content((0, 8.3 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$q$])
  for k in (90, 180, 270, 360) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k degree$])
  }
  content((-0.12, 7 * sy), anchor: "east", lab(size: 8pt, fill: c.red)[$7$])
  content((-0.12, 4.5 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$9 \/ 2$])
  content((-0.12, 2 * sy), anchor: "east", lab(size: 8pt, fill: c.green)[$2$])
  curve(t => (t * sx, q(t) * sy), 0, 360, n: 180, stroke: (paint: c.blue, thickness: 1.2pt))
  for t in (0, 45, 90, 135, 180, 225, 270, 315, 360) { circle((t * sx, q(t) * sy), radius: 0.055, fill: c.blue, stroke: none) }
  // 山と谷
  let tm = al / 2
  for t in (tm, tm + 180) {
    circle((t * sx, 7 * sy), radius: 0.075, fill: c.red, stroke: none)
    line((t * sx, 7 * sy), (t * sx, 0), stroke: (paint: c.red, thickness: 0.4pt, dash: "dotted"))
  }
  for t in (tm + 90, tm + 270) {
    circle((t * sx, 2 * sy), radius: 0.075, fill: c.green, stroke: none)
    line((t * sx, 2 * sy), (t * sx, 0), stroke: (paint: c.green, thickness: 0.4pt, dash: "dotted"))
  }
  content((tm * sx, 7 * sy + 0.1), anchor: "south", lab(size: 8pt, fill: c.red)[約 $27 degree$])
  content(((tm + 180) * sx, 7 * sy + 0.1), anchor: "south", lab(size: 8pt, fill: c.red)[約 $207 degree$])
  // 山から谷までの幅
  let yy = 1.0 * sy
  arr((tm * sx + 0.03, yy), ((tm + 90) * sx - 0.03, yy), color: c.ink, w: 0.6pt, s: 0.4)
  arr(((tm + 90) * sx - 0.03, yy), (tm * sx + 0.03, yy), color: c.ink, w: 0.6pt, s: 0.4)
  content(((tm + 45) * sx, yy + 0.06), anchor: "south", box(fill: white, inset: 1pt, lab(size: 8pt)[$90 degree$]))
})

#solution([6], level: "kihon", title: [円の上を1周しながら、2次形式を読む], aim: [2次形式の固有値を「円の上での最大値と最小値」、固有ベクトルを「そのときの向き」として読むこと。], fuda: "9-5", back: [第5節の2次形式と主軸変換])[
  #plan[円の上では、$q$ は $theta$ だけの関数です。2乗と積を $cos 2 theta$、$sin 2 theta$ に直し、高校で学んだ三角関数の合成で1つの $cos$ にまとめると、山と谷がそのまま読めます。(2) は同じものを固有値の側から見る道で、(3) では、2つの道を文字のまま使います。]
  #solve[
    #strong[(1)]　$cos^2 theta = (1 + cos 2 theta) \/ 2$、$sin^2 theta = (1 - cos 2 theta) \/ 2$、$sin theta cos theta = (sin 2 theta) \/ 2$ を使うと
    $ q &= 6 cos^2 theta + 4 cos theta sin theta + 3 sin^2 theta \
      &= 3 (1 + cos 2 theta) + 2 sin 2 theta + 3 / 2 (1 - cos 2 theta) \
      &= 9 / 2 + 3 / 2 cos 2 theta + 2 sin 2 theta $
    です。あとの2つの項をまとめるために、$sqrt((3 \/ 2)^2 + 2^2) = 5 \/ 2$ をくくり出します。
    $ 3 / 2 cos 2 theta + 2 sin 2 theta &= 5 / 2 (3 / 5 cos 2 theta + 4 / 5 sin 2 theta) \
      &= 5 / 2 (cos alpha cos 2 theta + sin alpha sin 2 theta) = 5 / 2 cos(2 theta - alpha) $
    最後の変形は、加法定理です。これで、示したい形になりました。

    グラフは、高さ $9 \/ 2$ を中心に、上下に $5 \/ 2$ ずつゆれる曲線で、角が $2 theta$ なので、$theta$ が $180 degree$ 進むごとに同じ形をくり返します。目印に、$theta = 0 degree$、$45 degree$、$90 degree$、$135 degree$ での値 $6$、$6.5$、$3$、$2.5$ を打つと描きやすくなります（図1）。

    #zu([1], fig-k06, [円の上を1周したときの $q$（青）。最大の7（赤）と最小の2（緑）が、$90 degree$ おきにかわるがわる現れる。点は $45 degree$ ごとの値。])

    最大値は $9 \/ 2 + 5 \/ 2 = 7$、最小値は $9 \/ 2 - 5 \/ 2 = 2$ です。最大になるのは $2 theta = alpha$ のとき（と、そこから $180 degree$ 進んだ向き）なので、半角の公式から次のように求まります。
    $ tan theta = tan alpha / 2 = (sin alpha) / (1 + cos alpha) = (4 \/ 5) / (8 \/ 5) = 1 / 2 $
    #kotae[最大値7、最小値2。最大になる向きは $tan theta = 1 \/ 2$、つまり $(2, 1)$ の向き。]

    #strong[(2)]　$x y$ の係数4を半分ずつ分けて、$A$ の1行目は $(6, 2)$、2行目は $(2, 3)$ です。固有方程式は
    $ (6 - lambda)(3 - lambda) - 4 = lambda^2 - 9 lambda + 14 = (lambda - 7)(lambda - 2) = 0 $
    で、固有値は7と2です。固有ベクトルは、$lambda = 7$ では1行目の $-v_1 + 2 v_2 = 0$ から $(2, 1)$、$lambda = 2$ では1行目の $4 v_1 + 2 v_2 = 0$ から $(1, -2)$ です。

    $(2, 1)$ の向きは $tan theta = 1 \/ 2$ で、(1) の最大の向きです。$(1, -2)$ の向きは、それと直交し、図1で最小になる向き（最大から $90 degree$ ずれた向き）です。
    #kotae[固有値7（固有ベクトル $(2, 1)$）が最大値とその向き、固有値2（固有ベクトル $(1, -2)$）が最小値とその向きに一致する。]

    #strong[(3)]　#strong[グラフから]：(1) と同じ計算を文字で行うと
    $ q = (a + c) / 2 + (a - c) / 2 cos 2 theta + b sin 2 theta = (a + c) / 2 + R cos(2 theta - alpha), quad R = sqrt(((a - c) / 2)^2 + b^2) $
    です。$q$ が一定でないので、$R > 0$ です。ここの $alpha$ は、(1) の $3 \/ 5$、$4 \/ 5$ の代わりに、$cos alpha = (a - c) \/ (2 R)$、$sin alpha = b \/ R$ で決まる角です。

    山から隣の谷まで、$cos$ の中の角は $180 degree$ 進みます。中の角は $2 theta$ なので、$theta$ は $90 degree$ だけ進みます。だから、最大の向きと最小の向きは直交します。

    #strong[固有ベクトルから]：$q$ の実対称行列の固有値を $lambda_1 >= lambda_2$ とし、直交する長さ1の固有ベクトルの向きに座標軸 $x'$、$y'$ をとります（ここの $'$ は微分ではなく、新しい座標の印です）。円の上では $x'^2 + y'^2 = 1$ なので
    $ q = lambda_1 x'^2 + lambda_2 y'^2 = lambda_2 + (lambda_1 - lambda_2) x'^2 $
    です。$lambda_1 = lambda_2$ なら $q$ は一定なので、いまは $lambda_1 > lambda_2$ です。$q$ は、$x' = plus.minus 1$（$lambda_1$ の固有ベクトルの向き）で最大、$x' = 0$（$lambda_2$ の固有ベクトルの向き）で最小になります。違う固有値の固有ベクトルは直交するので、2つの向きは直交します。
    #kotae[グラフでは、$cos$ の中が $2 theta$ なので、山と谷は $90 degree$ 離れる。固有ベクトルでは、最大と最小の向きが、違う固有値の固有ベクトルの向きになるので直交する。]
  ]
  #verify(
    limit: [まざった項をなくして $q = 6 x^2 + 3 y^2$ とすると、$R = 3 \/ 2$、$alpha = 0$ で、最大は $x$ 軸の向きの6、最小は $y$ 軸の向きの3です。対角の成分そのものに戻ります。],
    number: [$(2, 1) \/ sqrt(5)$ を直接入れると $q = (24 + 8 + 3) \/ 5 = 7$、$(1, -2) \/ sqrt(5)$ では $q = (6 - 8 + 12) \/ 5 = 2$ です。],
  )
  #pitfall[
    #slip([対角の成分を見て、最大値は6、最小値は3と答える], [6と3は、座標軸の向きでの値です。まざった項 $4 x y$ があると、斜めの向きで、もっと大きくも小さくもなります。], [$theta = 45 degree$ の値6.5が、もう6をこえています。])
    #slip([最大の向きを $theta = alpha$、つまり $tan theta = 4 \/ 3$ と答える], [最大になるのは、$cos$ の中の $2 theta - alpha$ が0になるときです。], [$(3, 4) \/ 5$ を入れると $q = (54 + 48 + 48) \/ 25 = 6$ で、7になりません。])
  ]
  #further[(1) の $9 \/ 2$ は、2つの固有値の平均で、トレースの半分です。$5 \/ 2$ は、2つの固有値の差の半分です。材料の中の力の向きを調べるときにも、同じ「$2 theta$ のグラフ」が使われます。]
]
