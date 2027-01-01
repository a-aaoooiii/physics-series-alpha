#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第9節 ステップ4・5 と確認問題9.2(3) は、外の装置が一定の角速度で回す輪だけを扱う。第7節のよくある誤解は、中心力で「先に L に入れる」誤りを指摘する。ここは、輪を放して角運動量のほうを一定にし、つり合いは同じなのに小さな振動が違うことを示して、その理由を説明する。

// 図1：鉛直な直径のまわりに回れる輪と、輪に通したビーズ
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.5
  let th = 58deg
  let thin = (paint: c.sub, thickness: 0.5pt)
  // 軸と軸受け
  line((0, R + 0.75), (0, -R - 0.6), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  for sg in (1, -1) {
    let y0 = sg * (R + 0.32)
    for sx in (-1, 1) {
      rect((sx * 0.07, y0 - 0.09), (sx * 0.27, y0 + 0.09), fill: c.gray-l, stroke: (paint: c.sub.darken(30%), thickness: 0.6pt))
    }
    line((0, sg * R), (0, sg * (R + 0.46)), stroke: (paint: c.sub.darken(30%), thickness: 1.6pt))
  }
  circle((0, 0), radius: R, stroke: (paint: c.sub.darken(30%), thickness: 1.3pt))
  let B = (R * calc.sin(th), -R * calc.cos(th))
  line((0, 0), B, stroke: thin)
  line((0, B.at(1)), B, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  arc((0, 0), start: -90deg, stop: -90deg + th, radius: 0.5, anchor: "origin", stroke: (paint: c.orange, thickness: 0.8pt))
  content((0.33, -0.66), anchor: "center", lab(size: 8.5pt, fill: c.orange)[$theta$])
  circle(B, radius: 0.12, fill: c.blue, stroke: none)
  content((B.at(0) + 0.2, B.at(1) - 0.04), anchor: "west", lab(size: 8.5pt, fill: c.blue)[ビーズ（質量 $m$）])
  content((B.at(0) * 0.5 + 0.02, 0.0), anchor: "south", lab(size: 8.5pt)[$R$])
  arc((0, R + 0.72), start: 200deg, stop: 520deg, radius: (0.36, 0.11), anchor: "origin", stroke: (paint: c.green, thickness: 0.8pt), mark: (end: "stealth", fill: c.green, scale: 0.38))
  content((0.46, R + 0.76), anchor: "west", lab(size: 8.5pt, fill: c.green)[$phi$])
  content((-R * 0.74, R * 0.74), anchor: "south-east", lab(size: 8pt, fill: c.sub)[輪（慣性モーメント $I$）])
  content((-0.36, -R - 0.32), anchor: "east", lab(size: 8pt, fill: c.sub)[なめらかな軸受け])
})

#problem([4], level: "hatten", title: [回し続ける輪、放した輪], fuda: "12-7, 12-9, 5-9", time: [75分], types: ([作図], [説明]))[
  半径 $R$ の輪が、鉛直な直径を軸にして、なめらかに回れるように支えてあります。この軸のまわりの、輪だけの慣性モーメントを $I$ とします。輪には質量 $m$ の小さなビーズが通してあり、輪に沿ってなめらかに動きます。輪が軸のまわりに回った角を $phi$、輪の最下点から測ったビーズの角を $theta$ とします（図1）。重力の加速度の大きさを $g$ とします。

  #zu([1], fig1, [鉛直な軸（破線）のまわりに回れる輪と、輪に通したビーズ。])

  輪の回し方は、2通りあります。

  - 回し続ける輪：モーターで、輪の角速度をいつも一定の値 $Omega$ に保ちます。
  - 放した輪：はじめに勢いをつけて回したあとは、軸のまわりに、外からトルクを加えません。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　放した輪について、$phi$ と $theta$ でラグランジアンを書き、運動のあいだ一定に保たれる量 $p$ を1つ見つけなさい。それを使って $dot(phi)$ を消し、$theta$ の運動が、ある有効ポテンシャル $U_"eff" (theta)$ の中の動きになることを示しなさい。$dot(phi)$ を、方程式を出す前にラグランジアンに入れて消してはいけない理由も答えなさい。],
    [(2)　ビーズが、輪に対して $theta = theta_0$（$0 < theta_0 < 180 degree$）で止まっているとき、輪の角速度は $Omega_0$ でした。$theta_0$ と $Omega_0$ の関係を、2つの輪のそれぞれについて求めなさい。また、最下点のつり合いが不安定になる境の角速度を、それぞれについて求め、2つの輪を比べなさい。],
    [(3)　(2) のつり合いから、ビーズを輪に沿って少しだけずらし、静かにはなします。放した輪では、$p$ の値を変えないようにずらします。$theta_0$ のまわりの小さな振動の角振動数を、2つの輪のそれぞれについて求めなさい。\
      $theta_0 = 60 degree$、$I = (1 \/ 4) m R^2$ のとき、放した輪の角振動数は、回し続ける輪の何倍ですか。このときの2つの有効ポテンシャルを、$theta_0$ での高さをそろえて1枚のグラフに描き、違いが生まれる理由を、輪の回る速さの変わり方から説明しなさい。],
  )
]
