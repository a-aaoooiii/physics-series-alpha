#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：1~次元のほとんど自由な電子の帯（下から3本）。V(x) = −2U1 cos(2πx/a) − 2U2 cos(4πx/a)、U1 = 0.20E1、U2 = 0.15E1
// （E1 = ℏ²(π/a)²/(2m)）。平面波 21 個（G = 2πn/a、|n| ≤ 10）で対角化した値を、t = k/(π/a) = 0, 0.025, …, 1 で持ち、左右は対称に折り返す
// （check_v53.py で照合）。灰の破線は空の格子の放物線。すき間は、境目で 0.784〜1.199、中心で 3.867〜4.146（E1 単位）。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.6
  let sy = 0.75
  let ymax = 5.4
  let b1 = (-0.024, -0.023, -0.021, -0.018, -0.014, -0.009, -0.002, 0.006, 0.015, 0.026, 0.037, 0.050, 0.064, 0.079, 0.096, 0.113, 0.132, 0.152, 0.173, 0.195, 0.219, 0.244, 0.269, 0.296, 0.324, 0.353, 0.383, 0.414, 0.446, 0.479, 0.512, 0.546, 0.581, 0.615, 0.649, 0.682, 0.713, 0.741, 0.764, 0.779, 0.784)
  let b2 = (3.867, 3.836, 3.766, 3.682, 3.594, 3.504, 3.415, 3.325, 3.237, 3.149, 3.063, 2.977, 2.893, 2.809, 2.727, 2.646, 2.567, 2.489, 2.412, 2.336, 2.261, 2.188, 2.117, 2.046, 1.977, 1.910, 1.844, 1.779, 1.716, 1.655, 1.595, 1.537, 1.482, 1.429, 1.379, 1.332, 1.289, 1.253, 1.224, 1.205, 1.199)
  let b3 = (4.146, 4.179, 4.252, 4.342, 4.439, 4.540, 4.644, 4.750, 4.857, 4.966, 5.077, 5.189, 5.303, 5.417, 5.534, 5.651, 5.770, 5.890, 6.012, 6.134, 6.258, 6.384, 6.510, 6.638, 6.767, 6.898, 7.029, 7.162, 7.296, 7.432, 7.568, 7.706, 7.846, 7.986, 8.128, 8.271, 8.415, 8.561, 8.707, 8.855, 8.997)
  let ts = range(41).map(i => i / 40)
  let full(b) = range(40, 0, step: -1).map(i => (-ts.at(i), b.at(i))) + range(41).map(i => (ts.at(i), b.at(i)))
  xy-axes(x0: -1.15, x1: 1.15, y0: 0, y1: 5.7, sx: sx, sy: sy, xt: (), yt: (), xl: [$k$], yl: [$E slash E_1$])
  for v in (1, 4) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: 0.5pt + c.sub)
    content((-0.3, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  let dsh = (paint: c.sub, thickness: 0.6pt, dash: "dashed")
  fplot(t => t * t, -1, 1, sx: sx, sy: sy, n: 80, stroke: dsh)
  fplot(t => calc.pow(t + 2, 2), -1, calc.sqrt(ymax) - 2, sx: sx, sy: sy, n: 80, stroke: dsh)
  fplot(t => calc.pow(t - 2, 2), 2 - calc.sqrt(ymax), 1, sx: sx, sy: sy, n: 80, stroke: dsh)
  for (b, col) in ((b1, c.blue), (b2, c.orange), (b3, c.green)) {
    line(..full(b).filter(p => p.at(1) <= ymax).map(p => (p.at(0) * sx, p.at(1) * sy)), stroke: 1.1pt + col)
  }
  for x in (-1, 1) { line((x * sx, 0), (x * sx, 5.5 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted")) }
  for (t, s) in ((-1, [$-pi slash a$]), (1, [$pi slash a$])) {
    line((t * sx, -0.06), (t * sx, 0.06), stroke: 0.5pt + c.sub)
    content((t * sx, -0.14), anchor: "north", lab(size: 7.5pt, fill: c.sub, s))
  }
  // すき間の印（両端に短い横線のついた縦線）
  let gapmark(x, e0, e1) = {
    line((x, e0 * sy), (x, e1 * sy), stroke: 0.7pt + c.red)
    line((x - 0.06, e0 * sy), (x + 0.06, e0 * sy), stroke: 0.7pt + c.red)
    line((x - 0.06, e1 * sy), (x + 0.06, e1 * sy), stroke: 0.7pt + c.red)
  }
  gapmark(1.08 * sx, 0.784, 1.199)
  content((1.13 * sx, 0.99 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[$2 abs(V_(2 pi slash a))$])
  gapmark(0.07 * sx, 3.867, 4.146)
  content((0.14 * sx, 4.0 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[$2 abs(V_(4 pi slash a))$])
})

// 図3.2：ゾーンの境目（k = π/a）の2つの状態。上：ポテンシャル V(x) = −2U cos(2πx/a)（灰、U > 0）と、その谷にあるイオン（点）。
// 下：下の状態 |ψ−|² ∝ cos²(πx/a)（青、エネルギー E1 − U）はイオンの上に、上の状態 |ψ+|² ∝ sin²(πx/a)（橙、E1 + U）はイオンのあいだに集まる。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.7
  let W = 3 * a
  // 上：V(x)
  let y1 = 2.35
  line((0, y1), (W, y1), stroke: 0.4pt + c.sub)
  curve(t => (t * a, y1 - 0.42 * calc.cos(2 * calc.pi * t)), 0, 3, n: 200, stroke: 1.0pt + c.sub)
  content((W + 0.15, y1 + 0.1), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$V(x)$])
  for i in range(4) {
    circle((i * a, y1 - 0.72), radius: 0.07, fill: c.ink, stroke: none)
    line((i * a, y1 - 0.6), (i * a, -0.05), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  }
  // 下：|ψ−|² と |ψ+|²
  let y0 = 0.0
  line((0, y0), (W, y0), stroke: 0.4pt + c.sub)
  curve(t => (t * a, y0 + 1.0 * calc.pow(calc.cos(calc.pi * t), 2)), 0, 3, n: 200, stroke: 1.1pt + c.blue)
  curve(t => (t * a, y0 + 1.0 * calc.pow(calc.sin(calc.pi * t), 2)), 0, 3, n: 200, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  content((W + 0.15, y0 + 0.75), anchor: "west", lab(size: 7.5pt, fill: c.blue)[$abs(psi_-)^2$（下）])
  content((W + 0.15, y0 + 0.3), anchor: "west", lab(size: 7.5pt, fill: c.orange)[$abs(psi_+)^2$（上）])
  line((0, -0.3), (a, -0.3), stroke: 0.5pt + c.ink)
  line((0, -0.24), (0, -0.36), stroke: 0.5pt + c.ink)
  line((a, -0.24), (a, -0.36), stroke: 0.5pt + c.ink)
  content((a / 2, -0.38), anchor: "north", lab(size: 7.5pt)[$a$])
})

#opener(no: 3, title: [バンドギャップ], subtitle: [ゾーンの境目で2~つの平面波が混ざり、エネルギーにすき間が開く])

#goals(time: [80〜100分],
  [ポテンシャルが弱いとき、ゾーンの境目で同じエネルギーをもつ2~つの平面波を縮退のある摂動論で混ぜ、エネルギーのすき間（#strong[バンドギャップ]）$E_g = 2 abs(V_(bold(G)))$を導ける],
  [境目の近くの帯の形を2#sym.wj;行2#sym.wj;列の行列の固有値から求め、帯が境目で水平になり、すき間のまわりで強く曲がることを説明できる],
  [境目の2~つの状態が定在波になり、電子の密度がイオンの上とあいだに分かれることから、どちらのエネルギーが低いかを説明し、ブラッグ反射と結びつけられる],
)

#prereq[#box[第43巻]#sym.wj;#box[第2節]（2#sym.wj;次の摂動）、#box[第43巻]#sym.wj;#box[第3節]（縮退のある摂動論）、#box[第52巻]#sym.wj;#box[第4節]（ブラッグ面）、#box[第53巻]#sym.wj;#box[第2節]（平面波の展開、空の格子）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第2節]の空の格子では、ゾーンの境目で2~つの放物線が同じエネルギーになりました。実際の結晶にはイオンのポテンシャルがあり、それがこの重なりをときます。

#box[第39巻]#sym.wj;#box[第7節]のクローニッヒ-ペニー模型でも、帯と帯のあいだに、エネルギーのとれない範囲がありました。

この節では、ポテンシャルが弱いとして、すき間の幅がポテンシャルのフーリエ係数1~つで決まることを示します。

すき間の大きさと位置は、#box[第5節]で金属と絶縁体を分けるときの鍵になります。

#recall(src: [#box[第43巻]#sym.wj;#box[第2・3節]、#box[第52巻]#sym.wj;#box[第4節]、#box[第53巻]#sym.wj;#box[第2節]])[
  - 2#sym.wj;次の摂動（#box[第43巻]#sym.wj;#box[第2節]）：縮退していない状態$|n chevron.r$のエネルギーの2#sym.wj;次の補正は
    $ E_n^((2)) = sum_(m != n) abs(chevron.l m|hat(H)'|n chevron.r)^2 / (E_n^((0)) - E_m^((0))) $
    です。
  - 縮退のある摂動論（#box[第43巻]#sym.wj;#box[第3節]）：エネルギーが同じ状態がいくつかあるときは、その中だけで行列を作って対角化します。エネルギーが近いだけの状態どうしも、まとめて対角化するほうが正確です。2#sym.wj;行2#sym.wj;列のエルミート行列の固有値は、$(W_(11) + W_(22)) slash 2 plus.minus sqrt((W_(11) - W_(22))^2 slash 4 + abs(W_(12))^2)$です。
  - ブラッグ面（#box[第52巻]#sym.wj;#box[第4節]）：波数$bold(k)$が$abs(bold(k) + bold(G)) = abs(bold(k))$を満たすとき、$bold(k)$は原点と逆格子点$-bold(G)$を結ぶ線分の垂直二等分面（ブラッグ面）の上にあり、ブラッグ反射の条件を満たします。第1ブリルアンゾーンの境目は、ブラッグ面でできています。
  - 平面波の展開（#box[第53巻]#sym.wj;#box[第2節]）：$psi_(bold(k)) = sum_(bold(G)) c_(bold(G)) ee^(ii (bold(k) + bold(G)) dot bold(r))$とすると、すべての$bold(G)$について$(ℏ^2 abs(bold(k) + bold(G))^2 slash (2 m) - E) c_(bold(G)) + sum_(bold(G')) V_(bold(G) - bold(G')) c_(bold(G')) = 0$です。ポテンシャルが0なら、ゾーンの境目で2~つの平面波が同じエネルギーになります。
]

#part[弱いポテンシャルの効果]

#step(1, [ほとんど自由な電子])[
  ポテンシャルのフーリエ係数$V_(bold(G))$が、自由な電子のエネルギーの目盛り（たとえば$E_1 = ℏ^2 (pi slash a)^2 slash (2 m)$）よりずっと小さい場合を考えます。

  平均の値$V_(bold(0))$は、すべてのエネルギーを同じだけずらすだけなので、0にとります。$V$は実数なので、$V_(-bold(G)) = V_(bold(G))^*$です。

  ポテンシャルがなければ、波数$bold(k)$の状態は平面波$ee^(ii bold(k) dot bold(r))$ 1~つで、エネルギーは
  $ epsilon_(bold(k)) = (ℏ^2 k^2) / (2 m) $
  です。#box[第2節]ステップ5の式から、ポテンシャルは$ee^(ii bold(k) dot bold(r))$を$ee^(ii (bold(k) + bold(G)) dot bold(r))$とだけ、行列要素$V_(bold(G))$で結びます。

  ポテンシャルを摂動とみなして#box[第43巻]#sym.wj;#box[第2節]の式を使うと
  $ E(bold(k)) approx epsilon_(bold(k)) + sum_(bold(G) != bold(0)) abs(V_(bold(G)))^2 / (epsilon_(bold(k)) - epsilon_(bold(k) + bold(G))) $
  です。分母が大きいところでは、ずれは$abs(V_(bold(G)))$の2#sym.wj;乗に比例する小さな量で、電子は自由な電子とほとんど同じです。
]

#step(2, [分母が0に近いところ])[
  分母が0になるのは$epsilon_(bold(k)) = epsilon_(bold(k) + bold(G))$、つまり$abs(bold(k) + bold(G)) = abs(bold(k))$のときで、$bold(k)$がブラッグ面の上にあるときです（1~次元では$k = plus.minus pi slash a$、#h(1.2pt)$plus.minus 2 pi slash a$、…で、ゾーンの中に移すと境目か中心に来ます。図3.1）。

  そこでは2~つの平面波が縮退しているので、#box[第43巻]#sym.wj;#box[第3節]にならい、$ee^(ii bold(k) dot bold(r))$（係数$c_(bold(0))$）と$ee^(ii (bold(k) + bold(G)) dot bold(r))$（係数$c_(bold(G))$）の2~つだけを残します。#box[第2節]ステップ5の式は
  $ (epsilon_(bold(k)) - E) c_(bold(0)) + V_(-bold(G)) c_(bold(G)) = 0, quad V_(bold(G)) c_(bold(0)) + (epsilon_(bold(k) + bold(G)) - E) c_(bold(G)) = 0 $
  になります。$c_(bold(0))$と$c_(bold(G))$がともに0でない解があるのは、係数の行列式が0のとき、つまり$(epsilon_(bold(k)) - E)(epsilon_(bold(k) + bold(G)) - E) = abs(V_(bold(G)))^2$のときで
  $ E_plus.minus = (epsilon_(bold(k)) + epsilon_(bold(k) + bold(G))) / 2 plus.minus sqrt(((epsilon_(bold(k)) - epsilon_(bold(k) + bold(G))) / 2)^2 + abs(V_(bold(G)))^2) $
  です。境目の近くでも、エネルギーが近いあいだは、この式が正確です。
]

#definition(title: [定義　ほとんど自由な電子の近似])[
  周期的なポテンシャルが弱いとして、平面波から出発し、ポテンシャルを摂動として扱う近似を、#strong[ほとんど自由な電子の近似]（nearly free electron approximation）と呼びます。

  ゾーンの境目の近くでは、エネルギーの近い平面波どうしだけを残して対角化します。
]

#step(3, [境目のすき間])[
  境目の上では$epsilon_(bold(k)) = epsilon_(bold(k) + bold(G))$なので、ステップ2の式は
  $ E_plus.minus = epsilon_(bold(k)) plus.minus abs(V_(bold(G))) $
  になります。ポテンシャルがなければ同じだった2~つのエネルギーが、$2 abs(V_(bold(G)))$だけ分かれます。
]

#definition(title: [定義　バンドギャップ])[
  エネルギーの帯と帯のあいだの、どの波数の状態もないエネルギーの範囲を、#strong[バンドギャップ]（band gap）と呼びます。その幅を$E_g$と書きます。
]

#theorem(title: [定理　境目のすき間])[
  ほとんど自由な電子の近似では、$bold(G)$のブラッグ面の上（ほかの面との交わりを除く）で、エネルギーは$epsilon_(bold(k)) plus.minus abs(V_(bold(G)))$に分かれます。1~次元では、そのあいだの幅
  $ E_g = 2 abs(V_(bold(G))) $
  の範囲が、バンドギャップになります。
]

#part[境目の近くの帯の形]

#step(4, [1~次元で、境目から少し離れる])[
  右の境目$k = pi slash a$の近くを調べます。$G = -2 pi slash a$とし、$k = pi slash a - Delta$とおくと、$k + G = -pi slash a - Delta$なので
  $ epsilon_k = ℏ^2 / (2 m) (pi / a - Delta)^2, quad epsilon_(k + G) = ℏ^2 / (2 m) (pi / a + Delta)^2 $
  です。$epsilon_Delta = ℏ^2 Delta^2 slash (2 m)$と書くと、2~つの和の半分は$E_1 + epsilon_Delta$です。差の半分は$-(ℏ^2 slash (2 m))(2 pi Delta slash a)$で、その2#sym.wj;乗は$4 E_1 epsilon_Delta$です。したがって
  $ E_plus.minus = E_1 + epsilon_Delta plus.minus sqrt(abs(V_G)^2 + 4 E_1 epsilon_Delta) $
  です。$E_plus.minus$は$Delta$の2#sym.wj;乗で変わり始めるので、#strong[帯は境目で水平]です。$4 E_1 epsilon_Delta$が$abs(V_G)^2$よりずっと小さい範囲では、平方根を展開して
  $ E_plus.minus approx E_1 plus.minus abs(V_G) + epsilon_Delta (1 plus.minus (2 E_1) / abs(V_G)) $
  です。上の帯は下に凸、下の帯は上に凸で、どちらも自由な電子よりずっと強く曲がります。この曲がり方は、#box[第7節]で有効質量として扱います。

  $Delta$が$(abs(V_G) slash (2 E_1))(pi slash a)$より大きくなると、帯は自由な電子の放物線にほとんど重なります（確認問題3.1、図3.1）。
]

#zu("3.1", fig31, [1~次元のほとんど自由な電子の帯（$V(x) = -2 U_1 cos(2 pi x slash a) - 2 U_2 cos(4 pi x slash a)$、$U_1 = 0.20 E_1$、$U_2 = 0.15 E_1$を、平面波21~個で計算した値）。灰の破線は空の格子の放物線。境目と中心ですき間が開き、幅は1#sym.wj;次の近似で$2 abs(V_(2 pi slash a))$と$2 abs(V_(4 pi slash a))$。])

#part[境目の2~つの状態]

#step(5, [定在波])[
  1~次元で、イオンが$x = n a$にあり、ポテンシャル$V(x) = -2 U cos(2 pi x slash a)$（$U > 0$）がイオンの位置で低いとします。$V_(plus.minus 2 pi slash a) = -U$です。

  境目$k = pi slash a$（$G = -2 pi slash a$）の下の状態$E_- = E_1 - U$では、ステップ2の1~つ目の式から
  $ U c_0 - U c_G = 0, quad c_G = c_0 $
  です。上の状態$E_+ = E_1 + U$では$c_G = -c_0$なので
  $ psi_- prop ee^(ii pi x slash a) + ee^(-ii pi x slash a) = 2 cos (pi x) / a, quad psi_+ prop ee^(ii pi x slash a) - ee^(-ii pi x slash a) = 2 ii sin (pi x) / a $
  です。#h(1.2pt)$abs(psi_-)^2 prop cos^2(pi x slash a)$はイオンの上で大きく、#h(1.2pt)$abs(psi_+)^2 prop sin^2(pi x slash a)$はイオンのあいだで大きくなります（図3.2）。ポテンシャルの低いところに電子が多くいる$psi_-$のほうが、エネルギーが低いのです。

  実際、#h(1.2pt)$abs(psi_-)^2 = (2 slash L) cos^2(pi x slash a)$（$L$は結晶の長さ）で平均すると
  $ chevron.l V chevron.r_- = 2 / L integral_0^L (-2 U cos (2 pi x) / a) cos^2 (pi x) / a dif x = -U $
  で、$psi_+$では$+U$です。
]

#zu("3.2", fig32, [ゾーンの境目の2~つの状態。上はポテンシャル$V(x) = -2 U cos(2 pi x slash a)$とイオン（黒の点）。下は、下の状態の確率密度$abs(psi_-)^2 prop cos^2(pi x slash a)$（青）と、上の状態の$abs(psi_+)^2 prop sin^2(pi x slash a)$（橙の破線）。])

#readeq[
  - #strong[すき間はフーリエ係数1~つ]：$E_g = 2 abs(V_(bold(G)))$は、2~つの平面波を結ぶ1~つのフーリエ係数だけで決まります。単位胞の中の原子の並び方のせいで$V_(bold(G)) = 0$になる$bold(G)$では、そのブラッグ面に、1#sym.wj;次の近似ではすき間が開きません（確認問題3.3）。
  - #strong[ブラッグ反射]：境目の波数では、$bold(k)$と$bold(k) + bold(G)$がラウエ条件（#box[第52巻]#sym.wj;#box[第3節]。思い出そうのブラッグ反射の条件）を満たし、進む波は格子で反射されて、もう一方の波になります。2~つを同じ重みで重ねた定在波は、どちらにも進みません。帯が境目で水平になるのは、このためです（#box[第6節]）。
  - #strong[ほとんどの波数では自由]：自由な電子から大きくずれるのは、境目のすぐ近くだけです（ステップ4）。ポテンシャルが弱い金属で、#box[第1節]の自由電子模型がよく合うのは、このためです。
]

#example("read-4",split:false,title: [1~次元の結晶のすき間])[
  間隔$a = 0.30$~nmの1~次元の結晶で、$V(x) = -2 U cos(2 pi x slash a)$、$U = 0.50$~eVとします。

  #strong[目盛り]　$pi slash a = 1.047 times 10^10 space "m"^(-1)$なので
  $ E_1 = ((1.055 times 10^(-34))^2 (1.047 times 10^10)^2) / (2 times 9.109 times 10^(-31)) "J" med = 6.70 times 10^(-19) "J" med = 4.18 "eV" $
  です。

  #strong[すき間]　$E_g = 2 U = 1.00$~eVで、$k = pi slash a$のエネルギーは$3.68$~eVと$4.68$~eVです。下の端の状態は$cos(pi x slash a)$でイオンの上に、上の端の状態は$sin(pi x slash a)$でイオンのあいだに集まります。

  #strong[ずれる範囲と曲がり方]　自由な電子から大きくずれるのは、境目から
  $ Delta approx U / (2 E_1) pi / a = 0.060 pi / a $
  ほどの範囲だけです。境目のすぐ近くでは、上の帯は自由な電子の$1 + 2 E_1 slash U approx 18$~倍の強さで曲がります。
]

#stuck[
  #qa(
    [ポテンシャルがどんなに弱くても、境目ではすき間が開くのですか。],
    [はい（$V_(bold(G)) != 0$なら）。境目では2~つの平面波のエネルギーがちょうど同じなので、どんなに弱い結合でも、2~つは半分ずつ混ざり、エネルギーは$plus.minus abs(V_(bold(G)))$だけ分かれます。これは$V_(bold(G))$の1#sym.wj;次の量です。境目から離れたところでは、エネルギーの差が結合よりずっと大きいので、ずれは2#sym.wj;次の小さな量になります。すき間の幅がポテンシャルの強さに比例して0から開くことは、#box[第39巻]#sym.wj;#box[第7節]の模型でも確かめられます（確認問題3.3）。],
  )
]

#misread[
  「ゾーンの境目にすき間が開けば、結晶の中にそのエネルギーの電子はいない」というのは、1~次元では正しいのですが、2~次元や3~次元では一般に誤りです。

  境目のエネルギー$epsilon_(bold(k))$は境目の上の場所によってちがい、たとえば正方格子では、境目のいちばん近い点より角のほうが2~倍高くなります。

  そのため、ある向きで開いたすき間が、別の向きの帯でうまることがあります。電子の数が帯をちょうど埋める数でも、すべての向きでそろったすき間がなければ金属です（#box[第5節]）。
]

#summary[境目では2~つの平面波が混ざり、エネルギーが$epsilon_(bold(k)) plus.minus abs(V_(bold(G)))$に分かれます。\ 境目の状態は定在波で、ポテンシャルの低いところに集まるほうが低くなります。]

#exercise("E3-0", [山を横にずらした結晶],kind:[例題])[
周期$a>0$の弱いポテンシャル$V(x)=2U sin(2pi x slash a)$を考えます。$U>0$です。展開に$ee^(ii G x)$を使い、$G=2pi slash a$の係数を求めてください。2つの平面波だけを残すと、ゾーンの境目でのすき間は、正弦を余弦に替えるとどう変わりますか。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  1~次元の境目の近くの帯を調べます（ステップ4の記号を使います）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$4 E_1 epsilon_Delta$が$abs(V_G)^2$よりずっと小さいとき、平方根を展開して、ステップ4の$E_plus.minus$の近似の式を導きなさい。],
    [(2)　$4 E_1 epsilon_Delta$が$abs(V_G)^2$よりずっと大きいとき、$E_plus.minus$が自由な電子のエネルギー$epsilon_(k + G)$と$epsilon_k$に近づくことを示しなさい。],
    [(3)　ポテンシャルが$V(x) = +2 U cos(2 pi x slash a)$（$U > 0$）で、イオンのあいだのほうが低いとします。境目の下の状態は$cos(pi x slash a)$と$sin(pi x slash a)$のどちらか、理由をつけて答えなさい。],
  )
]

#exercise("s3.2", [3.2])[
  間隔$a = 0.25$~nmの1~次元の結晶で、$V(x) = -2 U cos(2 pi x slash a)$、$U = 0.40$~eVとします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$E_1$を求め、$k = pi slash a$のすき間の幅と、その上下の端のエネルギーを求めなさい。],
    [(2)　帯が自由な電子から大きくずれる波数の範囲$Delta$が、$pi slash a$の何パーセントほどか求めなさい。],
    [(3)　ステップ1の式で、$k = 0$のいちばん低い状態のエネルギーのずれを求めなさい。],
  )
]

#exercise("s3.3", [3.3])[
  すき間の大きさを、ほかの見方で確かめます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　#box[第39巻]#sym.wj;#box[第7節]の$V = lambda sum_n delta(x - n a)$で$lambda>0$とします。このポテンシャルのフーリエ係数は、どの$G$でも$V_G = lambda slash a$です。$P = m lambda a slash ℏ^2$が小さいとき、$cos K a = cos q a + P sin(q a) slash (q a)$で$K a = pi$となる、$pi$に近い2~つの$q a$を$P$の1#sym.wj;次まで求め、すき間が$2 abs(V_G)$と一致することを示しなさい（$E = ℏ^2 q^2 slash (2 m)$）。],
    [(2)　$V(x) = -2 U cos(2 pi x slash a)$だけのとき、$k = 0$で3~つの平面波$1$、$ee^(plus.minus 2 pi ii x slash a)$だけを残し、$4 E_1$の近くの2~つの状態のエネルギーを求めなさい。$ee^(2 pi ii x slash a)$と$ee^(-2 pi ii x slash a)$の和と差の組み合わせを使い、すき間が$U^2 slash (2 E_1)$ほどになることを示しなさい。],
    [(3)　単位胞に原子A（$x = 0$）と原子B（$x = a slash 2$）がある1~次元の結晶で、ポテンシャルが
    $ V(x) = sum_n [v_A (x - n a) + v_B (x - n a - a slash 2)] $
    のとき、$V_(2 pi slash a)$を$tilde(v)(G) = integral_(-infinity)^infinity v(x) ee^(-ii G x) dif x$で表しなさい。また、AとBが同じ原子なら$k = pi slash a$にすき間が開かない理由を、ブラッグ反射の言葉で説明しなさい。],
  )
]

#deepdive[
  原子核のまわりのポテンシャルは強いのに、ナトリウムやアルミニウムの伝導電子が「ほとんど自由」にふるまうのは、伝導電子の波動関数が、内側の電子（内殻の電子）の状態と直交しなければならないからです。

  この条件が原子核の引力の大部分を打ち消し、伝導電子には弱い実効的なポテンシャル（擬ポテンシャル）だけがはたらくとみなせます。

  この考えは、フィリップスとクラインマンが1959~年に定式化しました。平面波と擬ポテンシャルで帯を計算する方法は、今では物質のエネルギーを第一原理から計算する標準の道具になっています。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([縮退した2~つの平面波を混ぜ、すき間$2 abs(V_(bold(G)))$を導ける], [ステップ1〜3、定理、手が止まりやすいところ、確認問題3.2(1)・3.3]),
  ([境目の近くの帯の形を求め、水平になることと曲がり方を説明できる], [ステップ4、図3.1、確認問題3.1(1)(2)・3.2(2)]),
  ([境目の定在波から、どちらが低いかを説明し、ブラッグ反射と結びつけられる], [ステップ5、図3.2、式を読む、#study-ref("read-4")[解説例「1~次元の結晶のすき間」]、確認問題3.1(3)・3.3(3)]),
)

#nextsec([第4節　強束縛近似])[
  反対の極限として、電子が原子に強く結びついている場合を考えます。原子の軌道を格子の上に並べてブロッホ関数を作り、となりの原子へ移る強さから帯の形と幅を求めます。
]
]
