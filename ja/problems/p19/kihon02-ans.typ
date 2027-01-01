#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：継ぎ目をはさむ薄い円柱の面（青の破線）。電場（緑）は、銅の中で短く、鉄の中で長い（比は 1:6 で、銅の矢印は見やすいよう 0.35 cm、鉄は 2.1 cm）
#let fig-k02a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let h = 0.62
  rect((-4.2, -h), (0, h), fill: c.orange-l, stroke: none)
  rect((0, -h), (4.2, h), fill: c.gray-l, stroke: none)
  line((-4.2, h), (4.2, h), stroke: (paint: c.ink, thickness: 0.8pt))
  line((-4.2, -h), (4.2, -h), stroke: (paint: c.ink, thickness: 0.8pt))
  line((0, -h), (0, h), stroke: (paint: c.ink, thickness: 0.8pt))
  // 円柱の面
  rect((-0.62, -h), (0.62, h), stroke: (paint: c.blue, thickness: 1pt, dash: "dashed"))
  content((0, h + 0.1), anchor: "south", lab(fill: c.blue)[継ぎ目をはさむ円柱の面])
  // 電場：矢印の根元を面の外側に置く
  for y in (-0.32, 0.32) {
    arr((-1.55, y), (-1.2, y), color: c.green, w: 1.1pt)
    arr((1.0, y), (3.1, y), color: c.green, w: 1.1pt)
  }
  content((-1.75, 0), anchor: "east", lab(fill: c.green)[$E_1$])
  content((3.2, 0), anchor: "west", lab(fill: c.green)[$E_2$])
  // 面の法線
  arr((-0.62, 0), (-1.0, 0), color: c.blue, w: 0.7pt, s: 0.45)
  arr((0.62, 0), (0.98, 0), color: c.blue, w: 0.7pt, s: 0.45)
  // たまった正の電荷
  for y in (-0.42, -0.14, 0.14, 0.42) {
    circle((0, y), radius: 0.11, fill: white, stroke: (paint: c.red, thickness: 0.7pt))
    line((-0.06, y), (0.06, y), stroke: (paint: c.red, thickness: 0.8pt))
    line((0, y - 0.06), (0, y + 0.06), stroke: (paint: c.red, thickness: 0.8pt))
  }
  content((-2.9, -h - 0.1), anchor: "north", lab[銅（$E_1 approx 0.017$~V/m）])
  content((2.9, -h - 0.1), anchor: "north", lab[鉄（$E_2 = 0.10$~V/m）])
  arr((-5.2, 0), (-4.4, 0), color: c.orange, w: 1.2pt)
  content((-5.3, 0), anchor: "east", lab(fill: c.orange)[$I$])
})

#solution([2], level: "kihon", title: [継ぎ目にたまる電荷], aim: [定常電流の条件から電場の違いを求め、ガウスの法則で電荷に読みかえること。定常な状態が、電荷のたまり方で自分から整うことを説明すること。], fuda: "19-1, 17-4", back: [第1節の定常電流とオームの法則の局所形、第17巻第4節のガウスの法則])[
  #plan[定常電流では、どの断面にも同じ電流が流れます。太さが同じなら電流密度も同じで、電気伝導度が違う分だけ電場が違います。電場が継ぎ目で強くなるなら、そこから電場が湧き出しているので、正の電荷があります。その量を、継ぎ目をはさむ薄い円柱の面を通る、電場の流束から求めます。]
  #solve[
    #strong[(1)]　定常電流なので、銅にも鉄にも同じ $I$ が流れます。断面積も同じなので、電流密度は等しく
    $ J_1 = J_2 = I / A = 1.0 / (1.0 times 10^(-6)) = 1.0 times 10^6 space "A/m"^2 $
    です。電場は、$J = sigma E$ から $E = J \/ sigma$ です。
    $ E_1 = (1.0 times 10^6) / (6.0 times 10^7) approx 0.017 "V/m", quad E_2 = (1.0 times 10^6) / (1.0 times 10^7) = 0.10 "V/m" $
    同じ電流密度を流すのに、電気伝導度の小さい鉄では、6倍の電場が要ります。
    #kotae[$J_1 = J_2 = 1.0 times 10^6$~A/m²。$E_1 approx 0.017$~V/m、$E_2 = 0.10$~V/m。]

    #strong[(2)]　底面が導線の断面と同じで、継ぎ目をはさむ、薄い円柱の閉じた面をとります（図1）。電場は導線にそっているので、側面を通る流束は0です。鉄の側の底面では、電場は外向きなので流束は $+E_2 A$、銅の側の底面では、電場は面の中へ入る向きなので $-E_1 A$ です。

    ガウスの法則では、閉じた面から出る電場の流束は、中の電荷の $1 \/ epsilon_0$ 倍です。
    $ E_2 A - E_1 A = Q / epsilon_0 $
    $E_1 = I \/ (sigma_1 A)$、$E_2 = I \/ (sigma_2 A)$ を入れると、$A$ が消えます。
    $ Q = epsilon_0 A (I / (sigma_2 A) - I / (sigma_1 A)) = epsilon_0 I (1 / sigma_2 - 1 / sigma_1) $
    太さによらないのは、太くすると、面積が増える分だけ電流密度と電場が小さくなるからです。値は
    $ Q = 8.85 times 10^(-12) times 1.0 times (1.0 times 10^(-7) - 0.167 times 10^(-7)) approx 7.4 times 10^(-19) "C" $
    で、電気素量の $7.4 times 10^(-19) \/ (1.6 times 10^(-19)) approx 4.6$ 倍です。継ぎ目のまわりでは、電子が平均して4〜5個だけ足りません。
    #kotae[$Q = epsilon_0 I (1 \/ sigma_2 - 1 \/ sigma_1)$ で、太さによらない。\ $Q approx 7.4 times 10^(-19)$~C で、電気素量の約 4.6 倍。]

    #strong[(3)]　電場の大きさが同じ $E$ なら、電流密度は $sigma_1 E$ と $sigma_2 E$ で、銅のほうが6倍大きくなります。継ぎ目に入る電流が、出ていく電流より大きいので、連続の式から
    $ (dif Q) / (dif t) = sigma_1 E A - sigma_2 E A > 0 $
    で、継ぎ目に正の電荷がたまり始めます。

    たまった正の電荷は、まわりに、継ぎ目から離れる向きの電場をつくります。銅の側では、もとの電場と逆向きなので、電場が弱まり、入る電流が減ります。鉄の側では同じ向きなので、電場が強まり、出ていく電流が増えます。

    電荷がたまるほど2つの電流の差は縮まり、差が0になったところで、$Q$ は増えなくなります。これが (2) の $Q$ です。もし $Q$ がこれより多くたまると、出ていく電流のほうが大きくなって $Q$ は減るので、いつもこの値に戻ります。
    #kotae[銅から入る電流のほうが大きく、継ぎ目に正の電荷がたまる。その電荷が銅の中の電場を弱め、鉄の中の電場を強めて、2つの電流が等しくなったところで落ち着く。]
  ]
  #zu([1], fig-k02a, [継ぎ目をはさむ薄い円柱の面（青の破線）と、中の電場（緑）。青の矢印は面の外向きの法線。鉄の側から出ていく流束のほうが大きいので、継ぎ目には正の電荷がある。])
  #verify(
    unit: [$epsilon_0 I \/ sigma$ の単位は $("F/m") times "A" \/ ("S/m") = "F" dot "A"\/"S"$ です。$1 "S" = 1 "A/V"$、$1 "F" = 1 "C/V"$ なので $"F" dot "V" = "C"$ となり、電荷の単位です。],
    limit: [$sigma_1 = sigma_2$（同じ金属）なら $Q = 0$ で、継ぎ目に電荷はありません。$sigma_1$ を限りなく大きくすると $E_1 = 0$ で、$Q \/ A = epsilon_0 E_2$ です。これは、静電平衡の導体の表面（中の電場が0、外の電場が、面積あたりの電荷の $1 \/ epsilon_0$ 倍）と同じ関係です。],
    number: [1.0 A の電流では、1秒に $1.0 \/ (1.6 times 10^(-19)) approx 6.3 times 10^18$ 個の電子が断面を通ります。継ぎ目で足りない4〜5個は、それに比べてごくわずかです。],
  )
  #pitfall[
    #slip([「鉄は電流を通しにくいので、鉄を流れる電流のほうが小さい」と考える], [それが成り立つのは、(3) の流し始めだけです。定常電流では、どの断面にも同じ電流が流れます。], [#set par(justify: false);鉄を流れる電流が銅の $1 \/ 6$ のままなら、継ぎ目には1秒に $1.0 - 0.17 = 0.83$~C ずつ電荷がたまり続け、定常になりません。])
    #slip([「継ぎ目に電荷があるので、定常電流ではない」と考える], [定常電流の条件は、電荷密度が時間とともに変わらないことです。電荷密度が0であることではありません。], [もし $Q = 0$ なら、ガウスの法則から $E_1 = E_2$ になり、(1) の電場の値と合いません。])
  ]
  #further[電流の向きを逆にすると、$Q$ は $-7.4 times 10^(-19)$~C になり、今度は電子が4〜5個だけ余ります。電気伝導度が少しずつ変わる物の中では、継ぎ目がなくても、電荷密度 $rho = epsilon_0 bold(J) dot nabla (1 \/ sigma)$ の電荷が広がって分布します（$bold(E) = bold(J) \/ sigma$ の発散をとり、$op("div") bold(J) = 0$ を使います）。]
]
