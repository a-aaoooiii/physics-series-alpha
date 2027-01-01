#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第6節 ステップ4・確認問題6.2・到達テスト6(3) は、静電場だけでは電荷を安定に止められないことを示すところまで。ここは、止まった電極では逃げることを運動方程式の解で確かめたあと、電極を回すと、ある速さから上で止められることを、回転座標系の運動方程式で求める。

// 図1：4本の電極の断面。x² − y² = ±r0² の双曲線。+V0/2（赤）と −V0/2（青）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 0.85
  let m = 1.28
  let pts(sg, hor) = range(41).map(i => {
    let t = -m + 2 * m * i / 40
    let u = sg * r * calc.cosh(t)
    let v = r * calc.sinh(t)
    if hor { (u, v) } else { (v, u) }
  })
  let e = r * calc.cosh(m) + 0.28
  let w = r * calc.sinh(m)
  for sg in (1, -1) {
    line(..pts(sg, true), (sg * e, w), (sg * e, -w), close: true, fill: c.red-l, stroke: none)
    line(..pts(sg, true), stroke: (paint: c.red, thickness: 1.3pt))
    line(..pts(sg, false), (w, sg * e), (-w, sg * e), close: true, fill: c.blue-l, stroke: none)
    line(..pts(sg, false), stroke: (paint: c.blue, thickness: 1.3pt))
  }
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.7, 0), (0.7, 0), stroke: st)
  line((0, -0.7), (0, 0.7), stroke: st)
  line((-e - 0.15, 0), (-e - 0.02, 0), stroke: none)
  line((e, 0), (e + 0.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, e), (0, e + 0.4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((e + 0.46, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$x$])
  content((0, e + 0.46), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$y$])
  content((1.42, 0), lab(size: 8.5pt, fill: c.red)[$+V_0 \/ 2$])
  content((-1.42, 0), lab(size: 8.5pt, fill: c.red)[$+V_0 \/ 2$])
  content((0, 1.4), lab(size: 8.5pt, fill: c.blue)[$-V_0 \/ 2$])
  content((0, -1.4), lab(size: 8.5pt, fill: c.blue)[$-V_0 \/ 2$])
  line((0, 0), (r, 0), stroke: (paint: c.ink, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((0.45, -0.07), anchor: "north", lab(size: 8.5pt)[$r_0$])
  circle((0, 0), radius: 0.06, fill: c.orange, stroke: none)
  content((-0.08, 0.08), anchor: "south-east", lab(size: 8.5pt, fill: c.orange)[軸])
})

#problem([4], level: "hatten", title: [回る鞍なら、電荷をつかまえられる], fuda: "18-5, 18-6, 7-7", time: [80分], types: ([説明],))[
  $z$ 軸の向きに長い4本の導体の電極が、$z$ 軸を囲んでいます。電極の表面は、2本が $x^2 - y^2 = r_0^2$ で、ポテンシャルは $+V_0 \/ 2$、残りの2本が $x^2 - y^2 = -r_0^2$ で、ポテンシャルは $-V_0 \/ 2$ です（図1。$V_0 > 0$）。電極は $z$ 軸から遠くまでのびているとし、電極の端の影響は無視します。

  質量 $m$、電荷 $q$（$q > 0$）の1つのイオンが、$z$ 軸の近くを、ほかの電荷のない真空の中で動きます。重力は無視します。イオンにはたらく力は $z$ 成分をもたないので、$x y$ 平面での運動だけを考えます。必要なら、$omega_0 = sqrt(q V_0 \/ (m r_0^2))$ とおいて、答えに使ってかまいません。

  #zu([1], fig1, [4本の電極の断面。どの電極も、$z$ 軸からいちばん近いところまでの距離は $r_0$。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　電極のあいだのポテンシャルを求め、それが正しい理由を説明しなさい。また、$z$ 軸の上のイオンを少しだけずらしたときの運動を、運動方程式を解いて求め、イオンが安定に止まれないことを示しなさい。],
    [(2)　電極全体を、$z$ 軸のまわりに一定の角速度 $Omega$（$Omega > 0$）で回します。各瞬間の電場は、その瞬間の電極がつくる静電場とみなします。どんなに小さなずれと速さから動き始めても、イオンが $z$ 軸の近くにとどまり続けるための、$Omega$ の条件を求めなさい。境目ちょうどの場合も調べなさい。],
    [(3)　$m = 6.6 times 10^(-26)$~kg、$q = 1.6 times 10^(-19)$~C、$V_0 = 66$~V、$r_0 = 1.0$~mm のとき、電極を毎秒何回転より速く回せばよいですか。また、ほかの電荷がつくる静電場だけでは電荷を安定に止められないという定理（アーンショーの定理）と、この結果が矛盾しない理由を説明しなさい。],
  )
]
