#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：軸を含む断面。10~℃ の線（黒、θ = 54.7° の2直線）、0~℃ の線（青の破線、z² − s²/2 = a²/4）、
// 熱の流れ（橙）。流れの線は、熱の流れの密度 (−s, 2z) にそう曲線 s²z = 一定
#let fig-k09 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let A = 2.5
  circle((0, 0), radius: A, fill: c.gray-l, stroke: none)
  // 表面：熱が入る部分（赤）と出ていく部分（青）
  let t0 = 35.26deg
  for (s0, s1, col) in ((-t0, t0, c.red), (180deg - t0, 180deg + t0, c.red), (t0, 180deg - t0, c.blue), (180deg + t0, 360deg - t0, c.blue)) {
    arc((0, 0), start: s0, stop: s1, radius: A, anchor: "origin", stroke: (paint: col, thickness: 2pt))
  }
  // 軸
  line((0, -A - 0.4), (0, A + 0.55), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, A + 0.6), anchor: "south", lab(size: 8pt, fill: c.sub)[軸])
  // 10~℃ の線
  let (px, pz) = (A * calc.cos(t0), A * calc.sin(t0))
  line((-px, -pz), (px, pz), stroke: (paint: c.ink, thickness: 1.1pt))
  line((-px, pz), (px, -pz), stroke: (paint: c.ink, thickness: 1.1pt))
  // 0~℃ の線
  let sm = 1 / calc.sqrt(2)
  for sg in (1, -1) {
    curve(s => (s * A, sg * calc.sqrt(0.25 + s * s / 2) * A), -sm, sm, n: 60, stroke: (paint: c.blue, thickness: 1.1pt, dash: "dashed"))
  }
  // 熱の流れ：z が z0 から z1 まで（第1象限）。鏡に映して4つ
  for (z0, z1) in ((0.1392, 0.9231), (0.3420, 0.7841)) {
    let k = (1 - z0 * z0) * z0
    for sx in (1, -1) {
      for sz in (1, -1) {
        let g = z => (sx * calc.sqrt(k / z) * A, sz * z * A)
        curve(g, z0, z1, n: 60, stroke: (paint: c.orange, thickness: 0.9pt))
        for zz in (z0 * 1.35, z1 * 0.86) {
          arr(g(zz * 0.985), g(zz * 1.03), color: c.orange, w: 0.9pt, s: 0.6)
        }
      }
    }
  }
  content((px + 0.08, pz + 0.02), anchor: "west", lab(size: 8pt)[10~℃（軸から $54.7 degree$）])
  content((sm * A + 0.08, sm * A + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.blue)[0~℃])
  content((A + 0.12, -0.02), anchor: "west", lab(size: 8pt, fill: c.red)[赤道 30~℃（熱が入る）])
  content((0.12, A + 0.14), anchor: "south-west", lab(size: 8pt, fill: c.blue)[極 $-30$~℃（熱が出る）])
  content((0.12, -A - 0.1), anchor: "north-west", lab(size: 8pt, fill: c.blue)[極 $-30$~℃（熱が出る）])
})

#solution([9], level: "kihon", title: [赤道が暖かく、極が冷たい球], aim: [球面の上の温度を $P_l$ に分けて中の温度を求め、中心の温度と等温線を、式と面積の両方から読むこと。], fuda: "26-8, 26-9", back: [第8節の $P_l$ による展開、第9節の球面の上の値から中を求める方法])[
  #plan[$sin^2 theta = 1 - cos^2 theta$ なので、表面の温度は $cos theta$ の2次式です。定数と $P_2$ だけで書けて、積分は要りません。中では、$P_l$ の項に $(r \/ a)^l$ をかけます。

  (3) の等温線は、$z = r cos theta$ と、軸からの距離 $s = r sin theta$ で書くと、形が見やすくなります。]
  #solve[
    #strong[(1)]　$x = cos theta$ とおくと $sin^2 theta = 1 - x^2$ で、表面の温度は $30 - 60 x^2$ です。$P_2$ の式を $x^2$ について解くと $x^2 = (2 P_2 + 1) \/ 3$ なので
    $ 30 - 60 dot (2 P_2 + 1) / 3 = 30 - 40 P_2 - 20 = 10 - 40 P_2 $
    です。中には熱の源がなく、中心でも温度は有限なので、$l$ の項には $(r \/ a)^l$ がかかります。定数は $l = 0$ の項で、そのままです。
    $ u(r, theta) = 10 - 40 (r / a)^2 P_2 (cos theta) $
    #kotae[表面は $10 - 40 P_2 (cos theta)$、中は $u = 10 - 40 (r \/ a)^2 P_2 (cos theta)$（℃）。]

    #strong[(2)]　$r = 0$ では $P_2$ の項が消えるので、中心の温度は 10~℃ です。中心の温度は、球面の上の平均に等しくなります。この平均は、角 $theta$ についての平均ではなく、面積についての平均です。

    球面では、赤道の近くの面積が広く、極の近くの面積は狭くなっています。たとえば、赤道から緯度30度までの帯（$60 degree <= theta <= 120 degree$）は $abs(cos theta) <= 1 \/ 2$ の部分で、これだけで球面の面積の半分です。この帯の温度は 15~℃ から 30~℃ で、暖かい部分のほうが広いので、平均は 0~℃ より高くなります。

    $r = a \/ 2$ では $(r \/ a)^2 = 1 \/ 4$ なので、$u = 10 - 10 P_2$ です。軸の上では $P_2 (1) = 1$ なので 0~℃、赤道面の上では $P_2 (0) = -1 \/ 2$ なので 15~℃ です。
    #kotae[中心は 10~℃。暖かい赤道の近くのほうが、面積が広いから。\ $r = a \/ 2$ では、軸の上が 0~℃、赤道面の上が 15~℃。]

    #strong[(3)]　$r^2 P_2 (cos theta) = z^2 - s^2 \/ 2$ なので、中の温度は次のように書けます。
    $ u = 10 - 40 / a^2 (z^2 - s^2 / 2) $
    10~℃ の線は $z^2 = s^2 \/ 2$、つまり $P_2 (cos theta) = 0$ で、$cos theta = plus.minus 1 \/ sqrt(3)$ です。中心を通り、軸と $54.7 degree$ をなす2本の直線になります。

    0~℃ の線は $z^2 - s^2 \/ 2 = a^2 \/ 4$ です。軸の上（$s = 0$）では $z = plus.minus a \/ 2$ を通ります。表面（$z^2 + s^2 = a^2$）では、$s^2 = a^2 - z^2$ を入れると $z^2 = a^2 \/ 2$ なので、$theta = 45 degree$ と $135 degree$ の点を通ります。この2つを結ぶ、中心から見て外へ開いた曲線です（図1）。

    #zu([1], fig-k09, [軸を含む断面。黒の実線が 10~℃、青の破線が 0~℃ の等温線。橙の矢印が熱の流れで、等温線と垂直に交わる。表面の赤い部分から熱が入り、青い部分から出ていく。])

    熱が表面で出入りする向きは、$r$ の向きの傾きで決まります。フーリエの法則から、外へ出ていく熱の流れは $-kappa partial u \/ partial r$（$kappa$ は熱伝導率）です。
    $ (partial u) / (partial r) (a, theta) = -80 / a P_2 (cos theta) $
    赤道の側（$54.7 degree < theta < 125.3 degree$）では $P_2 < 0$ なので、外ほど温度が高く、熱は中へ入ります。極の側では $P_2 > 0$ で、熱は外へ出ていきます。

    合計は、これを球面の全体で積分したものです。面積要素は $2 pi a^2 sin theta dif theta$ なので、$x = cos theta$ とおくと、$P_2$ の積分に比例します。
    $ integral_(-1)^1 P_2 dif x = 1 / 2 [x^3 - x]_(-1)^1 = 0 $
    入る熱と出ていく熱は、ちょうど等しくなっています。
    #kotae[図1。10~℃ の線は軸から $54.7 degree$ の2直線、0~℃ の線は $z = plus.minus a \/ 2$ と表面の $45 degree$・$135 degree$ を通る曲線。\ 熱は赤道の側から入り、極の側から出る。$integral_(-1)^1 P_2 dif x = 0$ なので、合計は等しい。]
  ]
  #verify(
    limit: [$r = a$ では、軸の上が $10 - 40 = -30$~℃、赤道が $10 + 20 = 30$~℃ で、表面の温度に戻ります。],
    number: [球面の上の平均を直接計算します。平均は $x = cos theta$ についての平均と同じで、$x^2$ の平均は $1 \/ 3$ なので、$30 - 60 x^2$ の平均は $30 - 20 = 10$~℃ です。中心の温度と合います。],
    other: [面積の半分ずつでも確かめられます。赤道の側の帯（$abs(x) <= 1 \/ 2$）では $x^2$ の平均が $1 \/ 12$ で 25~℃、残りの半分では $7 \/ 12$ で $-5$~℃ です。2つの平均は 10~℃ です。],
  )
  #pitfall[
    #slip([中心の温度を、$theta$ についての平均で 0~℃ とする], [$theta$ を等しい幅で区切ると、極の近くの狭い輪も、赤道の近くの広い輪も、同じ重みで数えてしまいます。面積の重みは $sin theta$ です。], [$sin^2 theta$ の $theta$ についての平均は $1 \/ 2$ で、$-30 + 30 = 0$~℃ です。$r = 0$ を入れた 10~℃ と合いません。])
    #slip([表面の温度の全体に $(r \/ a)^2$ をかけて、$(r \/ a)^2 (10 - 40 P_2)$ とする], [$(r \/ a)^l$ は、$l$ ごとに違います。定数は $l = 0$ の項なので、$r$ を変えても変わりません。], [中心が 0~℃ になり、球面の上の平均 10~℃ と合いません。$10 (r \/ a)^2$ は、ラプラス方程式も満たしません（$nabla^2 r^2 = 6$）。])
  ]
  #further[表面を $-30 + 60 cos^2 theta$（極が暖かく、赤道が冷たい）にかえると、$-10 + 40 P_2$ で、中心は $-10$~℃ になります。暖かい部分と冷たい部分の温度を入れかえても、面積が違うので、中心の温度は 0~℃ をはさんで反対側へ移ります。]
]
