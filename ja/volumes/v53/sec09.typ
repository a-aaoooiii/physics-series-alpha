#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図9.1：空乏層の近似での pn 接合（N_a = 2N_d の例。長さは x_p = 1、x_n = 2、電場は eN_d/ε を単位にとる）。
// 上から、電荷の密度 ρ、電場 E、静電ポテンシャル φ。
// 電場：p 側 E = −2(x + 1)、n 側 E = −(2 − x)（x = 0 で −2）。
// 電位：p 側 φ = (x + 1)²（x = 0 で 1）、n 側 φ = 3 − (2 − x)²/2（x = 2 で V_bi = 3 = E_max W/2 = 2 × 3/2）。
#let fig91 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let xp = 1.0
  let xn = 2.0
  let xa = -2.6
  let xb = 3.5
  let st = (paint: c.sub, thickness: 0.5pt)
  let ya = 4.7
  let yb = 2.75
  let yc = 0.0
  // 3つの区切りの縦の点線
  for x in (-xp, 0, xn) {
    line((x, yc - 0.1), (x, ya + 0.55), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
  }
  // 空乏層の幅と、p 側・n 側
  line((-xp, ya + 0.85), (xn, ya + 0.85), stroke: 0.6pt + c.ink, mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
  content((0.5, ya + 0.95), anchor: "south", lab(size: 7.5pt)[空乏層（幅$W = x_p + x_n$）])
  content((-2.0, ya + 0.85), lab(size: 8pt, fill: c.orange)[p 側])
  content((3.0, ya + 0.85), lab(size: 8pt, fill: c.blue)[n 側])
  // (a) 電荷の密度
  rect((-xp, ya), (0, ya - 0.8), stroke: 0.6pt + c.orange, fill: c.orange.lighten(70%))
  rect((0, ya), (xn, ya + 0.4), stroke: 0.6pt + c.blue, fill: c.blue.lighten(75%))
  line((xa, ya), (xb, ya), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((xa - 0.05, ya), anchor: "east", lab(size: 8pt, fill: c.sub)[$rho$])
  content((-xp / 2, ya - 0.4), lab(size: 7.5pt)[$-e N_a$])
  content((xn / 2, ya + 0.2), lab(size: 7.5pt)[$+e N_d$])
  // (b) 電場
  line((-xp, yb), (0, yb - 0.8), (xn, yb), close: true, stroke: 0.8pt + c.red, fill: c.red.lighten(80%))
  line((xa, yb), (xb, yb), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((xa - 0.05, yb), anchor: "east", lab(size: 8pt, fill: c.sub)[$E$])
  content((-0.08, yb - 0.85), anchor: "east", lab(size: 7.5pt, fill: c.red)[$-E_"max"$])
  content((2.15, yb - 0.45), anchor: "west", lab(size: 7.5pt, fill: c.sub)[電場は$-x$の向き])
  // (c) 静電ポテンシャル
  let sy = 0.4
  let pot = x => if x < -xp { 0 } else if x < 0 { calc.pow(x + 1, 2) } else if x < xn { 3 - calc.pow(2 - x, 2) / 2 } else { 3 }
  line((xa, yc), (xb, yc), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((xb + 0.06, yc), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((xa - 0.05, yc + 0.6), anchor: "east", lab(size: 8pt, fill: c.sub)[$phi$])
  curve(t => (t, yc + sy * pot(t)), xa + 0.1, xb - 0.3, n: 120, stroke: 1.1pt + c.green)
  line((3.05, yc), (3.05, yc + 3 * sy), stroke: 0.6pt + c.ink, mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
  content((3.12, yc + 1.5 * sy), anchor: "west", lab(size: 7.5pt)[$V_"bi"$])
  for (x, t) in ((-xp, [$-x_p$]), (0, [$0$]), (xn, [$x_n$])) {
    line((x, yc - 0.05), (x, yc + 0.05), stroke: st)
    content((x, yc - 0.12), anchor: "north", lab(size: 7.5pt, fill: c.sub, t))
  }
})

// 図9.2：pn 接合の帯の図（模式図）。(a) つり合い：μ はどこでも同じで、伝導帯の下端の段差が eV_bi。
// (b) 順向きの電圧 V：段差が e(V_bi − V) に減り、両側の μ が eV ずれる。電子が p 側へ、正孔が n 側へ注入される。
// 帯の曲がりは図9.1と同じ放物線をつないだ形（対称な接合、半幅 w）。すき間 1.10、p 側の μ は E_v の 0.19 上、
// n 側の μ は E_c の 0.21 下（ケイ素の数値例の比 0.19 eV・0.21 eV/1.12 eV に近い）。
#let fig92 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 0.8
  let s = x => if x < -w { 0 } else if x < 0 { 0.5 * calc.pow((x + w) / w, 2) } else if x < w { 1 - 0.5 * calc.pow((w - x) / w, 2) } else { 1 }
  let panel(x0, d, title) = {
    let Ec = x => 1.10 - d * s(x)
    let Ev = x => 0.0 - d * s(x)
    curve(t => (x0 + t, Ec(t)), -2.3, 2.3, n: 100, stroke: 1.0pt + c.ink)
    curve(t => (x0 + t, Ev(t)), -2.3, 2.3, n: 100, stroke: 1.0pt + c.ink)
    content((x0 - 2.35, 1.10), anchor: "east", lab(size: 7.5pt)[$E_c$])
    content((x0 - 2.35, 0.0), anchor: "east", lab(size: 7.5pt)[$E_v$])
    // 化学ポテンシャル
    let mup = 0.19
    let mun = 1.10 - d - 0.21
    let dash = (paint: c.red, thickness: 0.8pt, dash: "dashed")
    if d > 0.6 {
      line((x0 - 2.3, mup), (x0 + 2.3, mup), stroke: dash)
      content((x0 + 2.35, mup), anchor: "west", lab(size: 7.5pt, fill: c.red)[$mu$])
    } else {
      line((x0 - 2.3, mup), (x0 - w, mup), stroke: dash)
      line((x0 + w, mun), (x0 + 2.3, mun), stroke: dash)
      content((x0 + 2.35, mun), anchor: "west", lab(size: 7.5pt, fill: c.red)[$mu$])
      content((x0 - 2.0, mup + 0.03), anchor: "south", lab(size: 7.5pt, fill: c.red)[$mu$])
      line((x0 + 1.15, mup), (x0 + 1.15, mun), stroke: 0.5pt + c.red, mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.35))
      line((x0 + 0.95, mup), (x0 + 1.35, mup), stroke: (paint: c.red, thickness: 0.4pt, dash: "dotted"))
      content((x0 + 1.22, (mup + mun) / 2), anchor: "west", lab(size: 7.5pt, fill: c.red)[$e V$])
    }
    // 段差
    let ecn = 1.10 - d
    line((x0 - 1.2, ecn), (x0 + 0.2, ecn), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    line((x0 - 1.0, ecn), (x0 - 1.0, 1.10), stroke: 0.5pt + c.ink, mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
    content((x0 - 1.12, (ecn + 1.10) / 2 - 0.01), anchor: "east", lab(size: 7.5pt)[#if d > 0.6 [$e V_"bi"$] else [$e(V_"bi" - V)$]])
    // 電子（青い点）と正孔（橙の輪）
    for (x, y) in ((1.2, 0.08), (1.5, 0.16), (1.8, 0.07), (2.1, 0.15), (1.35, 0.27), (1.95, 0.27)) {
      circle((x0 + x, ecn + y), radius: 0.045, fill: c.blue, stroke: none)
    }
    for (x, y) in ((-1.2, -0.08), (-1.5, -0.16), (-1.8, -0.07), (-2.1, -0.15), (-1.35, -0.27), (-1.95, -0.27)) {
      circle((x0 + x, y), radius: 0.045, fill: white, stroke: 0.6pt + c.orange)
    }
    let few = if d > 0.6 { 1 } else { 3 }
    for k in range(few) {
      circle((x0 - 1.7 + 0.25 * k, 1.10 + 0.08), radius: 0.045, fill: c.blue, stroke: none)
      circle((x0 + 1.7 - 0.25 * k, -d - 0.08), radius: 0.045, fill: white, stroke: 0.6pt + c.orange)
    }
    if d < 0.6 {
      arr((x0 + 0.95, ecn + 0.32), (x0 - 1.1, 1.36), color: c.blue, w: 0.7pt, s: 0.4)
      arr((x0 - 0.95, -0.32), (x0 + 1.1, -d - 0.36), color: c.orange, w: 0.7pt, s: 0.4)
    }
    content((x0, -1.15), lab(size: 8pt, title))
  }
  panel(0, 0.70, [(a) つり合い])
  panel(6.0, 0.35, [(b) 順向きの電圧$V$])
})

// 図9.3：ケイ素のダイオード（面積 1 mm²、I_s = 1.2 × 10⁻¹³ A、300 K で k_BT/e = 0.0259~V）の電流と電圧。
// (a) 縦は mA（線形）。(b) 縦は電流の大きさの対数（順向き）。点線は逆向きの電流の大きさ I_s。
#let fig93 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let Is = 1.2e-13
  let kt = 0.0259
  let st = (paint: c.sub, thickness: 0.5pt)
  // (a) 線形
  let sx = 6.0
  let sy = 0.15
  let curI = v => Is * (calc.exp(v / kt) - 1) * 1000
  let vtop = kt * calc.ln(20 / (Is * 1000) + 1)
  line((-0.3 * sx, 0), (0.78 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 21.5 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.78 * sx + 0.06, 0), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$V$ (V)])
  content((0, 21.5 * sy + 0.06), anchor: "south", lab(size: 7.5pt, fill: c.sub)[$I$ (mA)])
  for v in (-0.2, 0.2, 0.4, 0.6) {
    line((v * sx, -0.05), (v * sx, 0.05), stroke: st)
    content((v * sx, -0.1), anchor: "north", lab(size: 7.5pt, fill: c.sub)[#v])
  }
  for i in (5, 10, 15, 20) {
    line((-0.05, i * sy), (0.05, i * sy), stroke: st)
    content((-0.09, i * sy), anchor: "east", lab(size: 7.5pt, fill: c.sub)[#i])
  }
  curve(v => (v * sx, curI(v) * sy), -0.3, vtop, n: 160, stroke: 1.1pt + c.blue)
  content((-0.17 * sx, 0.12), anchor: "south", lab(size: 7.5pt, fill: c.sub)[逆向き：ほぼ 0])
  content((0.15 * sx, -0.95), lab(size: 8pt)[(a) 線形の目盛り])
  // (b) 対数
  let x0 = 7.6
  let tx = 5.5
  let ty = 0.215
  let logI = v => calc.log(Is * (calc.exp(v / kt) - 1), base: 10)
  let ylog = l => (l + 14) * ty
  line((x0, 0), (x0 + 0.78 * tx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((x0, 0), (x0, ylog(0.6)), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((x0 + 0.78 * tx + 0.06, 0), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$V$ (V)])
  content((x0, ylog(0.6) + 0.06), anchor: "south", lab(size: 7.5pt, fill: c.sub)[$I$ (A)])
  for v in (0.2, 0.4, 0.6) {
    line((x0 + v * tx, -0.05), (x0 + v * tx, 0.05), stroke: st)
    content((x0 + v * tx, -0.1), anchor: "north", lab(size: 7.5pt, fill: c.sub)[#v])
  }
  for l in (-12, -9, -6, -3, 0) {
    line((x0 - 0.05, ylog(l)), (x0 + 0.05, ylog(l)), stroke: st)
    content((x0 - 0.09, ylog(l)), anchor: "east", lab(size: 7.5pt, fill: c.sub)[$10^(#l)$])
  }
  curve(v => (x0 + v * tx, ylog(logI(v))), 0.02, 0.72, n: 120, stroke: 1.1pt + c.blue)
  line((x0, ylog(calc.log(Is, base: 10))), (x0 + 0.74 * tx, ylog(calc.log(Is, base: 10))), stroke: (paint: c.orange, thickness: 0.7pt, dash: "dashed"))
  content((x0 + 0.72 * tx, ylog(calc.log(Is, base: 10)) + 0.06), anchor: "south-east", lab(size: 7.5pt, fill: c.orange)[逆向きの電流の大きさ$I_s$])
  content((x0 + 0.42 * tx, ylog(-8.0)), anchor: "west", lab(size: 7.5pt, fill: c.blue)[60~mV ごとに10倍])
  content((x0 + 0.35 * tx, -0.95), lab(size: 8pt)[(b) 対数の目盛り])
})

#opener(no: 9, title: [pn接合], subtitle: [つなぎ目の電場が、電流を1~方向にだけ流す])

#goals(time: [80〜100分],
  [p型とn型をつないだ#strong[pn接合]のつり合いで、化学ポテンシャルがそろうことから#strong[拡散電位] $e V_"bi" = k_"B" T ln(N_a N_d slash n_i^2)$を導き、#strong[空乏層]の近似でポアソン方程式を解いて、電場・静電ポテンシャル・空乏層の幅を求められる],
  [電子の電流を、電場で流される分と拡散の分の和で書き、つり合いで打ち消しあう条件がアインシュタインの関係式になることを示せる],
  [電圧をかけると少数キャリアが注入されて拡散することから、ダイオードの式を導き、整流と太陽電池の電圧を説明できる],
)

#prereq[#box[第15巻]#sym.wj;#box[第9節]（連続の式）、#box[第17巻]#sym.wj;#box[第9節]（ポアソン方程式）、#box[第22巻]#sym.wj;#box[第3節]（誘電率）、#box[第33巻]#sym.wj;#box[第5節]（平衡条件）、#box[第36巻]#sym.wj;#box[第8節]（拡散係数、アインシュタインの関係式）、#box[第53巻]#sym.wj;#box[第1・7・8節]（ドルーデ模型、有効質量、不純物半導体）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第8節]で、ドナーやアクセプターを加えると、電子の多いn型、正孔の多いp型の半導体ができることを見ました。

この2~つを1~つの結晶の中でつなぐと、つなぎ目に、電子も正孔もほとんどない薄い層と、強い電場ができます。

その結果、電流は一方の向きにはよく流れ、反対の向きにはほとんど流れなくなります（整流）。この節では、つなぎ目の電場と、静電ポテンシャルの差を求め、電圧をかけたときの電流の式を導きます。

ダイオード、太陽電池、発光ダイオード、トランジスタは、どれもこのつなぎ目のはたらきを使っています。

#recall(src: [#box[第15巻]#sym.wj;#box[第9節]、#box[第17巻]#sym.wj;#box[第9節]、#box[第22巻]#sym.wj;#box[第3節]、#box[第33巻]#sym.wj;#box[第5節]、#box[第36巻]#sym.wj;#box[第8節]、#box[第53巻]#sym.wj;#box[第1・7・8節]])[
  - 連続の式と拡散（#box[第15巻]#sym.wj;#box[第9節]、#box[第36巻]#sym.wj;#box[第8節]）：数密度$n$の粒子の流れの密度を$j$とすると、1~次元では$partial n slash partial t + partial j slash partial x = 0$です。数密度に差があると、多いほうから少ないほうへ$j = -D thin partial n slash partial x$の流れが生じます（$D$は拡散係数）。
  - アインシュタインの関係式（#box[第36巻]#sym.wj;#box[第8節]）：速度に比例する抵抗力$-b v$を受けながら、まわりにたたかれてでたらめに動く粒子の拡散係数は$D = k_"B" T slash b$です。
  - ポアソン方程式（#box[第17巻]#sym.wj;#box[第9節]、#box[第22巻]#sym.wj;#box[第3節]）：誘電率$epsilon = epsilon_"r" epsilon_0$の一様な物質の中では、自由な電荷の密度$rho$と静電ポテンシャル$phi$が、1~次元で$dif^2 phi slash upright(d) x^2 = -rho slash epsilon$をみたします。電場は$E = -upright(d) phi slash upright(d) x$です。
  - 平衡条件（#box[第33巻]#sym.wj;#box[第5節]）：粒子をやりとりできる2~つの部分がつり合っていると、両方の化学ポテンシャルは等しくなります。
  - 不純物半導体（#box[第8節]）とドルーデ模型（#box[第1節]）：伝導帯の電子の数密度は$n = N_c ee^(-(E_c - mu) slash (k_"B" T))$で、$n p = n_i^2$です。n型では$n approx N_d$、$p approx n_i^2 slash N_d$、p型では$p approx N_a$、$n approx n_i^2 slash N_a$です。ドルーデ模型では、緩和時間$tau$、有効質量$m_e^*$（#box[第7節]）の電子は抵抗力$-m_e^* v slash tau$を受けます。
]

#part[つり合いの接合]

#step(1, [つなぐと何が起きるか])[
  左をp型、右をn型にして、1~つの結晶の中でつなぎます（つなぎ目を$x = 0$とします）。n側には電子が多く（$n approx N_d$）、p側には正孔が多い（$p approx N_a$）ので、電子はn側からp側へ、正孔はp側からn側へ拡散します。

  移った電子と正孔は、相手の多い側で出会って消えます。すると、つなぎ目の近くには、電子を失ったドナーの正のイオン（n側）と、電子を受け取ったアクセプターの負のイオン（p側）が、動けずに残ります。

  この電荷がつくる電場はn側からp側を向き、電子をn側へ、正孔をp側へ押しもどします。

  拡散で移ろうとする流れと、電場で押しもどされる流れがつり合ったところで、移動が止まります（図9.1）。
]

#definition(title: [定義　pn接合・空乏層・拡散電位])[
  1~つの結晶の中で、p型の部分とn型の部分が接しているものを#strong[pn接合]（p-n junction）と呼びます。

  つなぎ目の近くの、電子と正孔がほとんどなく、イオンになったアクセプター（負）とドナー（正）だけが残る層を#strong[空乏層]（depletion layer）、空乏層の両側の静電ポテンシャルの差$V_"bi"$を#strong[拡散電位]（built-in potential。biはbuilt-in）と呼びます。
]

#step(2, [化学ポテンシャルがそろう])[
  つり合いでは、電子をやりとりできるp側とn側の化学ポテンシャル$mu$は等しくなります。

  空乏層の電荷がつくる静電ポテンシャルを$phi(x)$とすると、電子のポテンシャルエネルギーは$-e phi(x)$なので、帯全体がそのぶん上下にずれ、伝導帯の下端は$E_c (x) = E_c^0 - e phi(x)$になります（$E_c^0$は$phi = 0$での値。図9.2(a)）。#box[第8節]の式から、電子の数密度は
  $ n(x) = N_c ee^(-(E_c^0 - e phi(x) - mu) slash (k_"B" T)) prop ee^(e phi(x) slash (k_"B" T)) $
  で、$phi$の高い（電子のポテンシャルエネルギーの低い）ところほど多くなります。p側の奥（$phi = phi_p$）では$n = n_i^2 slash N_a$、n側の奥（$phi = phi_n$）では$n = N_d$なので、比をとると
  $ N_d / (n_i^2 slash N_a) = ee^(e (phi_n - phi_p) slash (k_"B" T)) $
  です。$V_"bi" = phi_n - phi_p$とおいて対数をとると
  $ e V_"bi" = k_"B" T ln (N_a N_d) / n_i^2 $
  です。正孔の数密度（$p prop ee^(-e phi slash (k_"B" T))$）で計算しても、同じ式になります。
]

#step(3, [空乏層の電場と幅])[
  空乏層の中（#h(1.2pt)$-x_p < x < 0$と$0 < x < x_n$）には運び手がなく、電荷の密度はイオンだけで$rho = -e N_a$（p側）、$rho = +e N_d$（n側）、外では$rho = 0$とみなします（空乏層の近似）。

  ポアソン方程式は$dif E slash upright(d) x = rho slash epsilon$なので、空乏層の外で$E = 0$になるように積分すると
  $ E(x) = -(e N_a) / epsilon (x + x_p) quad (-x_p < x < 0), quad E(x) = -(e N_d) / epsilon (x_n - x) quad (0 < x < x_n) $
  です。2~つの式が$x = 0$でつながるには
  $ N_a x_p = N_d x_n $
  が必要で、空乏層の正と負の電荷は等しくなります。電場の大きさの最大は$E_"max" = e N_d x_n slash epsilon$です。両側の$phi$の差は、#h(1.2pt)$-E$の三角形の面積なので$V_"bi" = E_"max" W slash 2$（$W = x_p + x_n$）で、$x_n = W N_a slash (N_a + N_d)$を入れると
  $ W = sqrt((2 epsilon V_"bi") / e (N_a + N_d) / (N_a N_d)) $
  です。不純物が少ない側ほど、空乏層は深く広がります。
]

#example("read-10",split:false,title: [ケイ素のpn接合])[
  ケイ素（300~K、$n_i = 9 times 10^15 space "m"^(-3)$、$epsilon_"r" = 11.7$）で、$N_a = N_d = 1.0 times 10^22 space "m"^(-3)$（原子500万個に1~つ）とします。拡散電位は
  $ e V_"bi" = 0.0259 "eV" med times ln (1.0 times 10^44) / (8.1 times 10^31) = 0.0259 "eV" med times 27.8 approx 0.72 "eV" $
  です。空乏層の幅は
  $ W = sqrt((2 times 11.7 times 8.854 times 10^(-12) times 0.72) / (1.602 times 10^(-19)) times (2.0 times 10^22) / (1.0 times 10^44)) "m" med approx 4.3 times 10^(-7) "m" $
  で、0.43~μm（両側に0.22~μmずつ）です。電場の大きさの最大は、$E_"max" = 2 V_"bi" slash W$から$3.3 times 10^6$~#box[V/m]です。

  空気の中で放電が起きる電場（約$3 times 10^6$~#box[V/m]）と同じくらいの強い電場が、1~Vに満たない静電ポテンシャルの差でつくられています。
]

#zu("9.1", fig91, [空乏層の近似でのpn接合（$N_a = 2 N_d$の例）。上から、電荷の密度、電場、静電ポテンシャル。正と負の電荷の面積は等しく（$N_a x_p = N_d x_n$）、空乏層は不純物の少ないn側に深く広がる。静電ポテンシャルの差$V_"bi"$は、電場の三角形の面積。])

#part[電流]

#step(4, [流される電流と拡散の電流])[
  電子の電流密度は、電場で流される分と、拡散の分の和です。ドルーデ模型で、電子の平均の速度は$v = -(e tau slash m_e^*) E$なので、流される分は$-e n v = e n (e tau slash m_e^*) E$です。

  拡散による電子の流れは$-D_n dif n slash upright(d) x$で、電荷$-e$をかけた電流は$+e D_n dif n slash upright(d) x$です。あわせて
  $ J_n = e n (e tau) / m_e^* E + e D_n (dif n) / (dif x) $
  です。つり合いでは、どこでも$J_n = 0$です。ステップ2の$n prop ee^(e phi slash (k_"B" T))$から$dif n slash upright(d) x = (e slash (k_"B" T)) n thin dif phi slash upright(d) x = -(e slash (k_"B" T)) n E$なので
  $ J_n = e n E ((e tau) / m_e^* - (e D_n) / (k_"B" T)) = 0, quad "つまり" quad D_n = (k_"B" T tau) / m_e^* $
  です。これは、抵抗力の係数$b = m_e^* slash tau$のアインシュタインの関係式$D = k_"B" T slash b$そのものです。平均の速さを電場の大きさで割った$e tau slash m_e^*$（1~#box[V/m]あたりの速さ）を、電子の#strong[移動度]（mobility）と呼びます。

  拡散係数は、移動度に$k_"B" T slash e$をかけたものです。ケイ素の電子では、#box[第8節]の確認問題8.3の$tau$と$m^*$から移動度が$0.135 space "m"^2"/(V·s)"$なので、$D_n = 0.135 times 0.0259 space "m"^2"/s" med approx 3.5 times 10^(-3) space "m"^2"/s"$です。
]

#step(5, [電圧をかけると少数キャリアが注入される])[
  p側が正になるように電圧$V$をかけます（順向き）。空乏層には運び手がほとんどなく、電気抵抗が大きいので、かけた電圧はほとんど空乏層にかかり、$phi$の差は$V_"bi" - V$に減ります。

  空乏層の中では、流される電流と拡散の電流は、それぞれ$10^8 space "A/m"^2$ほどの大きさで、ほとんど打ち消しあっています（確認問題9.1(3)）。

  ダイオードに流れる電流（大きくても$10^6 space "A/m"^2$ほど）はそのわずかな差なので、空乏層の中では、つり合いの関係$n prop ee^(e phi slash (k_"B" T))$がほぼそのまま成り立ちます。すると、空乏層のp側の端の電子の数密度は
  $ n(-x_p) = N_d ee^(-e (V_"bi" - V) slash (k_"B" T)) = n_i^2 / N_a ee^(e V slash (k_"B" T)) $
  で、つり合いの値$n_i^2 slash N_a$の$ee^(e V slash (k_"B" T))$~倍です（ステップ2の$N_d ee^(-e V_"bi" slash (k_"B" T)) = n_i^2 slash N_a$を使いました）。同じく、n側の端の正孔は$(n_i^2 slash N_d) ee^(e V slash (k_"B" T))$です。

  電圧によって、相手の側に少数キャリアが送りこまれる（注入される）のです（図9.2(b)）。
]

#zu("9.2", fig92, [pn接合の帯の図（模式図）。青い点は電子、橙の輪は正孔。(a)つり合いでは$mu$がどこでも同じで、電子が越えるべき段差は$e V_"bi"$。(b)順向きの電圧$V$をかけると、段差が$e (V_"bi" - V)$に減り、両側の$mu$が$e V$ずれる。電子がp側へ、正孔がn側へ注入される。])

#step(6, [拡散して消える少数キャリア])[
  空乏層の外のp側には、正孔が多くて電気抵抗が小さいので、電場はほとんどありません。注入された電子は拡散で広がりながら、正孔と出会って消えていきます。

  つり合いの値からの増加分を$delta n$、電子が消えるまでの平均の時間（寿命。lifetime）を$tau_n$とすると、1~秒あたり体積あたり$delta n slash tau_n$だけ消えます（寿命は緩和時間$tau$とは別の、ずっと長い時間で、ケイ素では1~μsほどです）。

  空乏層の端からp側の奥へ測った距離を$x'$とすると、連続の式に消える分を加えて、時間によらない状態では
  $ 0 = (partial n) / (partial t) = D_n (dif^2 delta n) / (dif x'^2) - (delta n) / tau_n $
  です。奥（$x' -> infinity$）で$delta n -> 0$となる解は
  $ delta n(x') = delta n(0) ee^(-x' slash L_n), quad L_n = sqrt(D_n tau_n) $
  で、$L_n$を#strong[拡散長]（diffusion length）と呼びます。端でp側の奥へ向かう電子の流れは、#h(1.2pt)$-D_n thin dif delta n slash upright(d) x'$に$x' = 0$を入れて$D_n delta n(0) slash L_n$です。

  電子は負なので、電流はp側からn側へ向かう$e D_n delta n(0) slash L_n$です。$delta n(0) = (n_i^2 slash N_a)(ee^(e V slash (k_"B" T)) - 1)$を入れ、n側に注入される正孔の分も足すと、次の定理になります（空乏層は薄いので、その中で消える分は無視します）。
]

#theorem(title: [定理　ダイオードの式])[
  pn接合に、p側が正になる向きに電圧$V$をかけたときの電流密度は、注入される少数キャリアが多数キャリアよりずっと少ないとき
  $ J = J_s (ee^(e V slash (k_"B" T)) - 1), quad J_s = e n_i^2 (D_n / (L_n N_a) + D_p / (L_p N_d)) $
  です（$L_n = sqrt(D_n tau_n)$、$L_p = sqrt(D_p tau_p)$）。逆向き（$V < 0$）では、電流は$-J_s$に近づきます。
]

#example("read-11",split:false,title: [ケイ素のダイオード])[
  #study-ref("read-10")[解説例「ケイ素のpn接合」]の接合で、$tau_n = tau_p = 1.0$~μs、$D_n = 3.5 times 10^(-3) space "m"^2"/s"$、$D_p = 1.2 times 10^(-3) space "m"^2"/s"$とします。$L_n = 59$~μm、$L_p = 35$~μmで、$D_n slash L_n = 59$~#box[m/s]、$D_p slash L_p = 35$~#box[m/s]なので
  $ J_s = 1.602 times 10^(-19) times (9 times 10^15)^2 times (59 + 35) / (1.0 times 10^22) space "A/m"^2 med approx 1.2 times 10^(-7) space "A/m"^2 $
  です。面積1~mm#super[2]のダイオードでは$I_s = 1.2 times 10^(-13)$~Aです。0.6~Vの順向きでは$ee^(0.6 slash 0.0259) approx 1.2 times 10^10$~倍の1.4~mA、#h(1.2pt)$-0.6$~Vの逆向きでは$-1.2 times 10^(-13)$~Aで、大きさの比は$10^10$にもなります（図9.3）。
]

#zu("9.3", fig93, [ケイ素のダイオード（面積1~mm#super[2]、$I_s = 1.2 times 10^(-13)$~A、300~K）の電流と電圧。(a)順向きでは0.6~Vをこえたあたりから電流が急に増え、逆向きにはほとんど流れない。(b)対数の目盛りでは、順向きの電流は直線になり、60~mVごとに10~倍になる。])

#readeq[
  - #strong[整流]：順向きの電流は$ee^(e V slash (k_"B" T))$で増え、逆向きは$-J_s$でとまります。逆向きの電流は、空乏層の端まで拡散してきた少数キャリアが、電場で反対側へ運ばれる流れです。
  - #strong[60~mVで10~倍]：電流が10~倍になるのは、電圧が$(k_"B" T slash e) ln 10$（300~Kで約60~mV）増えるごとです。温度が同じなら、どの材料の理想的なダイオードでも同じです。
  - #strong[$J_s$は$n_i^2$に比例]：すき間が大きいほど$J_s$は小さく、温度とともに急に増えます。ゲルマニウムの$n_i$はケイ素の約2400~倍（確認問題8.2(1)）なので、同じつくりなら$J_s$は約$6 times 10^6$~倍です。
  - #strong[光で電流をつくる]：光で空乏層の近くに電子と正孔の対ができると、空乏層の電場が電子をn側へ、正孔をp側へ運び、逆向きの電流が加わります。これが太陽電池です（確認問題9.3）。
]

#stuck[
  #qa(
    [逆向きの電圧を大きくしても、電流が$-J_s$から増えないのはなぜですか。],
    [逆向きの電流は、空乏層の端にたどり着いた少数キャリア（p側の電子とn側の正孔）が、電場で反対側へ運ばれる流れだからです。その量は、端から拡散長ほどの範囲で、温度によって生まれる少数キャリアの数で決まり、電場の強さにはよりません。滝の高さを変えても、落ちる水の量が上流から来る水の量で決まるのに似ています（似ているのは、量が供給で決まる点だけです）。],
  )
]

#misread[
  「pn接合には0.7~Vほどの拡散電位があるので、導線でつなげば電池のように電流が流れる」というのは誤りです。

  つり合いでは、化学ポテンシャルが回路のどこでも同じです。金属の導線と半導体のつなぎ目にも静電ポテンシャルの差ができ、回路を1周すると差の和は0になります。

  電流を取り出すには、光をあてる（太陽電池）などで、つり合いをくずす必要があります。
]

#summary[拡散電位は$e V_"bi" = k_"B" T ln(N_a N_d slash n_i^2)$、空乏層の幅は$W prop sqrt(V_"bi")$です。\ 電流は$J = J_s (ee^(e V slash (k_"B" T)) - 1)$で、順向きに大きく、逆向きは$-J_s$だけです。]

#exercise("E9-0", [空乏層はどちらに広がるか],kind:[例題])[
不純物の濃度が境界で急に変わるpn接合を空乏層近似で扱います。両側で1価の不純物がすべてイオンになり、アクセプターの濃度はドナーの3~倍です。

空乏層の全幅が$0.80$~μmなら、各側の幅はいくらですか。境界に別の電荷はありません。
]

#part[確認問題]

#exercise("s9.1", [9.1])[
  つり合いの接合を調べます（ケイ素、300~K、$n_i = 9 times 10^15 space "m"^(-3)$、$epsilon_"r" = 11.7$）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$N_a = 1.0 times 10^24 space "m"^(-3)$、$N_d = 1.0 times 10^21 space "m"^(-3)$の接合の拡散電位、空乏層の幅、p側への広がり$x_p$を求めなさい。],
    [(2)　ステップ3の電場の式から、$V_"bi" = E_"max" W slash 2$を確かめ、$W$の式を導きなさい。],
    [(3)　ここでは$N_a=N_d=1.0 times 10^22 space "m"^(-3)$とします。n側で$n(x) = N_d ee^(-(x_n - x)^2 slash (2 L^2))$を示して$L$を求め、流される電流の最大と、それを打ち消す拡散の電流から$D_n$を求めなさい（移動度は$0.135 space "m"^2"/(V·s)"$）。],
  )
]

#exercise("s9.2", [9.2])[
  電圧をかけた接合を調べます。ケイ素の接合で、面積は1~mm#super[2]、温度は300~Kです。$N_a=N_d=1.0 times 10^22 space "m"^(-3)$、$V_"bi"=0.72$~V、$epsilon_"r"=11.7$、$J_s=1.2 times 10^(-7) space "A/m"^2$とします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　空乏層の電荷$Q = e N_d x_n A$の、電圧による変化$C = |dif Q slash upright(d) V|$が$epsilon A slash W$になることを示し、0~Vと$-5$~Vの$W$と$C$を求めなさい。],
    [(2)　n側に注入された正孔の拡散から、定理の$J_s$の第2#sym.wj;項を導きなさい。],
    [(3)　$J_s$の温度変化が$n_i^2 prop T^3 ee^(-E_g slash (k_"B" T))$だけで決まるとして、電流$10^3 space "A/m"^2$を流す電圧の温度による変化$dif V slash upright(d) T$を求めなさい（$E_g = 1.12$~eV）。],
  )
]

#exercise("s9.3", [9.3])[
  光をあてた接合（太陽電池）と、光を出す接合を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　温度は300~Kとします。光でできた電子と正孔による電流を加えると$J = J_s (ee^(e V slash (k_"B" T)) - 1) - J_L$です。$J_s = 1.2 times 10^(-7) space "A/m"^2$、$J_L = 300 space "A/m"^2$のとき、電流が0になる電圧（開放電圧）を求めなさい。],
    [(2)　取り出せる電力$-J V$が最大になる電圧の条件を導き、その電圧と電力を求めなさい。1000~#box[W/m]#super[2]の日光に対する割合はいくらですか。],
    [(3)　順向きの電流で注入された電子と正孔が出会うと、すき間ほどのエネルギーの光が出ます。ヒ化ガリウム（1.42~eV）と窒化ガリウム（3.4~eV）の光の波長を求めなさい。],
  )
]

#deepdive[
  少数キャリアの拡散でダイオードの電流を説明したのは、ショックレーの1949~年の論文です。不純物をとても多くすると空乏層は10~nmほどに薄くなり、電子がすき間をトンネル効果でくぐり抜けます（#box[第39巻]#sym.wj;#box[第2節]「トンネル効果」）。

  江崎玲於奈は1957~年に、このトンネルダイオードを見つけました。窒化ガリウムを使った青い発光ダイオードは、1989〜1993~年に実現しました。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([拡散電位と、空乏層の電場・静電ポテンシャル・幅を求められる], [ステップ1〜3、定義、#study-ref("read-10")[解説例「ケイ素のpn接合」]、図9.1、確認問題9.1(1)(2)・9.2(1)]),
  ([流される電流と拡散の電流がつり合う条件から、アインシュタインの関係式を導ける], [ステップ4、確認問題9.1(3)]),
  ([少数キャリアの注入と拡散からダイオードの式を導き、整流と太陽電池を説明できる], [ステップ5・6、定理、#study-ref("read-11")[解説例「ケイ素のダイオード」]、図9.2・9.3、式を読む、手が止まりやすいところ、よくある誤解、確認問題9.2(2)(3)・9.3]),
)

#nextsec([第10節　ホール効果])[
  磁場の中で電流を流すと横に生じる電圧から、運び手の電荷の符号と数密度を求めます。
]
]
