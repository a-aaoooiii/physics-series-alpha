#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題4.2・到達テスト3 は平面の等速円運動、確認問題11.3 は平面の −k r の運動、確認問題11.4・到達テスト8(3) はすべり台と振り子の速さ。第9節の例題は、どんな曲線でも重力の仕事が高さの差で決まること（ここでは、大きさのわからない垂直抗力の仕事を線積分で調べる）。ここは、曲がった面の上の3次元の運動を、面に垂直な向き → 円運動と垂直抗力 → エネルギー → 重力の仕事 → 底の近くの小さなゆれ → 弱い抵抗 → 面の形の設計と、1つのお椀で通す。

// 図1：お椀の面 z = (x² + y²)/(2L) と、高さ一定の円を回る玉（斜めから見た図）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // 鉛直な軸のまわりに 25° 回し、少し見下ろす向きから見た図
  let L = 1.15
  let cs = calc.cos(25deg)
  let sn = calc.sin(25deg)
  let pr(x, y, z) = (y * cs - x * sn, 1.12 * z - 0.30 * (x * cs + y * sn))
  let ring(s, ..sty) = line(..range(91).map(i => { let a = i * 4deg; pr(s * calc.cos(a), s * calc.sin(a), s * s / (2 * L)) }), ..sty)
  let S = 1.95
  // 面の色（ふちの輪と、断面の放物線で囲む）
  let side = range(61).map(i => { let w = -S + 2 * S * i / 60; pr(-w * sn, w * cs, w * w / (2 * L)) })
  line(..side, close: true, fill: c.blue-l, stroke: none)
  ring(S, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1pt))
  line(..side, stroke: (paint: c.blue, thickness: 1pt))
  // 軸
  line((0, 0), pr(0, 0, 2.55), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), pr(0, 2.7, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), pr(1.9, 0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(pr(0, 0, 2.6), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  content(pr(0, 2.76, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$y$])
  content(pr(2.0, 0, 0), anchor: "north", lab(size: 8pt, fill: c.sub)[$x$])
  // 円運動
  let a = 1.35
  ring(a, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  let ph = -20deg
  let P = pr(a * calc.cos(ph), a * calc.sin(ph), a * a / (2 * L))
  let C = pr(0, 0, a * a / (2 * L))
  line(C, P, stroke: (paint: c.ink, thickness: 0.6pt))
  content((C.at(0) * 0.45 + P.at(0) * 0.55, C.at(1) * 0.45 + P.at(1) * 0.55 + 0.06), anchor: "south", lab()[$a$])
  let Q = pr(a * calc.cos(ph) - 1.1 * calc.sin(ph), a * calc.sin(ph) + 1.1 * calc.cos(ph), a * a / (2 * L))
  arr(P, Q, color: c.green, w: 1.4pt)
  content((Q.at(0) + 0.02, Q.at(1) - 0.06), anchor: "north", lab(fill: c.green)[$bold(v)$])
  circle(P, radius: 0.1, fill: c.orange, stroke: none)
  content((P.at(0) - 0.42, P.at(1) - 0.08), anchor: "east", lab(size: 8pt, fill: c.orange)[玉])
  line((P.at(0) - 0.4, P.at(1) - 0.07), (P.at(0) - 0.12, P.at(1) - 0.02), stroke: (paint: c.orange, thickness: 0.4pt))
  circle((0, 0), radius: 0.045, fill: c.ink, stroke: none)
})
#problem([1], level: "sogo", title: [お椀の中を回る玉], fuda: "4", secs: "4-1, 4-2, 4-3, 4-4, 4-5, 4-6, 4-7, 4-8, 4-9, 4-10, 4-11", time: [120分], types: ([長い計算], [作図]))[
  軸を鉛直に立てたお椀の内側を、質量 $m$ の点とみなせる玉が、面を離れずに動きます。お椀の底を原点とし、水平に $x$ 軸と $y$ 軸、鉛直上向きに $z$ 軸をとると、面は $z = (x^2 + y^2) \/ (2 L)$（$L$ は正の定数）です（図1）。軸からの距離を $s = sqrt(x^2 + y^2)$ と書きます。

  面はなめらかで、玉を、面に垂直な向きに大きさ $N$ の力（垂直抗力）で押します。重力の加速度の大きさを $g$ とし、重力のポテンシャルエネルギー $U$ は底を基準にします。(7) のほかでは、空気の抵抗を無視します。数値が要るときは、$L = 0.20$~m、$m = 0.010$~kg、$g = 9.8 space "m/s"^2$、$pi = 3.14$、$ln 2 = 0.693$ とします。

  #zu([1], fig1, [お椀の中の玉。(1) と (3)〜(5) では、高さの変わらない半径 $a$ の円を回る運動を考える。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　玉が、高さの変わらない円の上を、一定の角速度 $omega > 0$ で回っています。位置は
    $ bold(r) = (a cos omega t, quad a sin omega t, quad a^2 / (2 L)) $
    です。速度 $bold(v)$ と加速度 $dif bold(v) \/ upright(d) t$ を求めなさい。また、玉が $x z$ 平面を通る瞬間について、面の断面と、玉にはたらく2つの力と、加速度を図に描きなさい。],
    [(2)　面に垂直なベクトルを、次の2つの方法で求め、一致することを確かめなさい。1つ目は、$f(x, y, z) = z - (x^2 + y^2) \/ (2 L)$ の勾配です。2つ目は、面の上の点 $bold(r) = (x, y, (x^2 + y^2) \/ (2 L))$ を $x$ と $y$ でそれぞれ偏微分してできる、面に沿う2つのベクトルの外積です。],
    [(3)　(1) の運動について、$omega = sqrt(g \/ L)$ で半径 $a$ によらないことと、$N = m g sqrt(1 + a^2 \/ L^2)$ であることを示しなさい。また、$omega$ と1周の時間を数値で求めなさい。],
    [(4)　(1) の運動では、運動エネルギー $K$ と $U$ が等しく、力学的エネルギーが $E = m g a^2 \/ L$ であることを示しなさい。次に、同じ玉を $s = a$ の点から静かにはなしたとき、底を通る速さが (1) の運動の速さと等しいことを示し、$a = 0.10$~m のときの値を求めなさい。],
    [(5)　玉を、$s = a$ の点から $s = 2 a$ の点まで、面に沿った道で動かします。垂直抗力がする仕事を線積分で表し、道の形にも、途中での $N$ の変わり方にもよらず0になることを、(2) のベクトルを使って示しなさい。このあいだに重力がする仕事も求めなさい。また、半径 $a$ の円運動をしている玉を、半径 $2 a$ の円運動に移すのに、外から加えるエネルギーを $m$、$g$、$a$、$L$ で表し、$a = 0.10$~m のときの値を求めなさい。],
    [(6)　玉の力学的エネルギーを $E = m g d^2 \/ (2 L)$ と書くと、$s <= d$ です。運動方程式から $x'' = -(x \/ L)(g + z'')$、$y'' = -(y \/ L)(g + z'')$ となることと、$z''$ の大きさが $g d^2 \/ L^2$ をこえないことを示しなさい（$'$ は時刻での微分）。$d$ が $L$ よりずっと小さく、$z''$ を $g$ に比べて無視してよいとき、真上から見た玉の道が楕円（円と線分をふくむ）になり、1周の時間が (3) と同じになることを示しなさい。],
    [(7)　玉が、弱い空気の抵抗 $-b bold(v)$（$b > 0$）も受けると、ほぼ (1) の円運動を保ちながら、半径 $a(t)$ がゆっくり縮みます。$a(t) = a(0) upright(e)^(-b t \/ (2 m))$ となることを示しなさい。$b = 1.0 times 10^(-4)$~kg/s のとき、半径が半分になるまでの時間を求めなさい。そのあいだ、玉の速さと1周の時間は、どう変わりますか。],
    [(8)　お椀の形を、軸のまわりに回転させた形の面 $z = h(s)$（$h'(s) > 0$）に変えます。どの半径の円運動でも角速度が同じ値 $omega$ になるような $h(s)$ を、すべて求めなさい。また、円すいの形 $h(s) = s$ では、半径を4倍にすると、1周の時間は何倍になりますか。],
  )
]
