#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題8.3 は箱の共振する振動数（8.3(2) と同じ a = 0.30 m なので、振動数の値は (3) の問題文で与える）、第23巻の到達テスト8 は2枚の鏡のあいだの定在波で、どちらも壁の損失は考えない。ここは、箱の6つの壁の熱を足してQ値を出し、斜めに当たる平面波の反射の損失を数える別の道で確かめる。

// 図1：箱と電場。底面 a × a（x と z）、高さ b（y）。電場は y の向きで、まん中がいちばん強い
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 斜めに見た図：x は右、y は上、z は左手前
  let ex = (1.0, 0.0)
  let ey = (0.0, 1.0)
  let ez = (-0.42, -0.36)
  let A = 2.9
  let B = 1.75
  let P(x, y, z) = (x * ex.at(0) + y * ey.at(0) + z * ez.at(0), x * ex.at(1) + y * ey.at(1) + z * ez.at(1))
  let hid = (paint: c.sub, thickness: 0.5pt, dash: "dashed")
  let vis = (paint: c.ink, thickness: 1.0pt)
  // 奥の辺
  line(P(0, 0, 0), P(A, 0, 0), stroke: hid)
  line(P(0, 0, 0), P(0, B, 0), stroke: hid)
  line(P(0, 0, 0), P(0, 0, A), stroke: hid)
  // 電場（z = a/2 の面の矢印）
  for i in range(1, 6) {
    let x = A * i / 6
    let len = 1.35 * calc.sin(calc.pi * i / 6)
    arr(P(x, B / 2 - len / 2, A / 2), P(x, B / 2 + len / 2, A / 2), color: c.blue, w: 1.0pt, s: 0.4)
  }
  // 手前の辺
  line(P(0, B, 0), P(A, B, 0), P(A, B, A), P(0, B, A), close: true, stroke: vis)
  line(P(0, 0, A), P(A, 0, A), P(A, B, A), stroke: vis)
  line(P(0, 0, A), P(0, B, A), stroke: vis)
  line(P(A, 0, A), P(A, 0, 0), P(A, B, 0), stroke: vis)
  // 寸法
  let q0 = P(0, 0, A)
  let q1 = P(A, 0, A)
  line((q0.at(0), q0.at(1) - 0.2), (q1.at(0), q1.at(1) - 0.2), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content(((q0.at(0) + q1.at(0)) / 2, q0.at(1) - 0.26), anchor: "north", lab(size: 8pt)[$a$])
  let q2 = P(A, 0, 0)
  line((q1.at(0) + 0.2, q1.at(1) - 0.08), (q2.at(0) + 0.2, q2.at(1) - 0.08), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content(((q1.at(0) + q2.at(0)) / 2 + 0.3, (q1.at(1) + q2.at(1)) / 2 - 0.12), anchor: "north-west", lab(size: 8pt)[$a$])
  let q3 = P(A, B, 0)
  line((q2.at(0) + 0.25, q2.at(1)), (q3.at(0) + 0.25, q3.at(1)), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((q2.at(0) + 0.33, (q2.at(1) + q3.at(1)) / 2), anchor: "west", lab(size: 8pt)[$b$])
  content((q3.at(0) + 0.3, q3.at(1) + 0.02), anchor: "west", lab(size: 8pt, fill: c.blue)[青：電場 $E_y$])
  // 座標軸
  let ox = -2.7
  let oy = 0.3
  arr((ox, oy), (ox + 0.7, oy), color: c.sub, w: 0.6pt, s: 0.35)
  content((ox + 0.75, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  arr((ox, oy), (ox, oy + 0.7), color: c.sub, w: 0.6pt, s: 0.35)
  content((ox, oy + 0.75), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  arr((ox, oy), (ox + 0.7 * ez.at(0) * 1.5, oy + 0.7 * ez.at(1) * 1.5), color: c.sub, w: 0.6pt, s: 0.35)
  content((ox + 0.75 * ez.at(0) * 1.5 - 0.02, oy + 0.75 * ez.at(1) * 1.5), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$z$])
})

#problem([5], level: "hatten", title: [銅の箱は、電波をどれだけ長くとどめるか], fuda: "24-2, 24-7, 24-8, 3-10", time: [90分], types: ([長い計算], [説明]))[
  底面が1辺 $a$ の正方形、高さが $b$ の銅の箱があります。箱の中（$0 < x < a$、$0 < y < b$、$0 < z < a$）は真空です。この箱に、電場が $y$ 成分だけの、次の形の電波を閉じこめます。
  $ E_y = E_0 sin((pi x) / a) sin((pi z) / a) cos omega t $
  壁が完全導体なら、この電波はいつまでも残ります。銅の壁では、少しずつ熱に変わって弱まります。

  銅の電気伝導度を $sigma$（透磁率は $mu_0$）、角振動数 $omega$ での表皮の深さを $delta$ とします。$delta$ は $a$、$b$ よりずっと小さいので、箱の中の場は、完全導体の壁のときと同じ形とみてかまいません。箱の角のところでのずれは無視します。

  壁の表面で、磁場の強さの接線成分の振幅が $H_upright(t)$ のところでは、壁の 1 m² あたり、1秒あたりに平均 $(1 \/ 2) (op("Re") Z) H_upright(t)^2$ の熱が出ます。ここで $op("Re") Z = mu_0 omega delta \/ 2$ です（この2つの式は使ってよい）。

  #zu([1], fig1, [銅の箱と、ある瞬間の電場。電場は箱のまん中でいちばん強く、側面で0になる。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$omega$ を $a$ で表し、箱の中の磁場を求めなさい。箱の中の、電場と磁場のエネルギーの合計 $U$ を求め、時間によらないことを示しなさい。],
    [(2)　箱の6つの面で、1秒あたりに出る熱の平均 $P$ を求め、$Q = omega U \/ P$ を $a$、$b$、$delta$ で表しなさい。この $Q$ を、箱の体積 $V$ と内側の表面積 $S$ を使って書きなおし、式の意味を説明しなさい。],
    [(3)　(2) の結果を、別の道で確かめます。はじめに、s 偏光の平面波が、真空からよい導体の面に入射角 $theta$ で当たるとき、反射で失うエネルギーの割合を、$Z \/ Z_0$（$Z$ は導体のインピーダンス、$Z_0$ は真空のインピーダンス）の1次まで求めなさい（導体の中の波は、面にほぼ垂直に進むとみてよい）。次に、箱の中の電波を、壁のあいだを往復する平面波の重ね合わせとみて、$b$ が $a$ よりずっと大きい箱で、1秒あたりに失うエネルギーの割合を数え、(2) と合うことを示しなさい。最後に、$a = 0.30$~m、$b = 0.20$~m、$sigma = 6.0 times 10^7$~S/m の箱（電波の振動数は $7.1 times 10^8$~Hz）について、$Q$ と、エネルギーが $1 \/ ee$ になる時間を求めなさい（$mu_0 = 4 pi times 10^(-7)$~H/m）。],
  )
]
