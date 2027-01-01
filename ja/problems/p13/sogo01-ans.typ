#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：L に垂直な平面の中で、回りながら伸び縮みする分子（L の先から見た図）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let ph = 32deg
  let r = 1.75
  let u = (calc.cos(ph), calc.sin(ph))
  let v = (-calc.sin(ph), calc.cos(ph))
  let at(a, b) = (a * u.at(0) + b * v.at(0), a * u.at(1) + b * v.at(1))
  line((-2.3, 0), (2.9, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  for s in (-0.05, 0.05) { line(at(-r, s), at(r, s), stroke: (paint: c.sub, thickness: 0.8pt)) }
  for a in (-r, r) {
    circle(at(a, 0), radius: 0.24, fill: c.red-l, stroke: (paint: c.red, thickness: 0.8pt))
    content(at(a, 0), lab(size: 8.5pt, fill: c.red)[O])
  }
  circle((0, 0), radius: 0.2, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  content((0, 0), lab(size: 8.5pt)[C])
  // 回る向き
  arr(at(r, 0.3), at(r, 1.0), color: c.green, w: 1.2pt)
  arr(at(-r, -0.3), at(-r, -1.0), color: c.green, w: 1.2pt)
  content((at(r, 0.75).at(0) - 0.22, at(r, 0.75).at(1)), anchor: "east", lab(size: 8.5pt, fill: c.green)[$r dot(phi)$])
  // 伸び縮み
  line(at(r + 0.3, 0), at(r + 0.95, 0), stroke: (paint: c.blue, thickness: 1.1pt), mark: (start: "stealth", end: "stealth", fill: c.blue, scale: 0.45))
  line(at(-r - 0.3, 0), at(-r - 0.95, 0), stroke: (paint: c.blue, thickness: 1.1pt), mark: (start: "stealth", end: "stealth", fill: c.blue, scale: 0.45))
  content((at(r + 0.65, 0).at(0) + 0.12, at(r + 0.65, 0).at(1) - 0.08), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[$dot(r)$])
  // φ
  arc((0, 0), start: 0deg, stop: ph, radius: 0.85, anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt))
  content((1.0, 0.27), anchor: "west", lab(size: 8.5pt, fill: c.red)[$phi$])
  // r
  line(at(0, -0.42), at(-r, -0.42), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content(at(-r / 2 + 0.1, -0.5), anchor: "north-west", lab(size: 8.5pt, fill: c.sub)[$r$])
})

// 図2：U_eff/(kℓ²) = ε/x² + (x − 1)²（x = r/ℓ、ε = 0.3）。谷の底は x ≈ 1.18
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let e = 0.3
  let x0 = 0.35
  let sx = 3.6
  let sy = 2.6
  let P(x, y) = ((x - x0) * sx, y * sy)
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  line(P(x0, 0), P(2.12, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(x0, -0.03), P(x0, 1.12), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((P(2.12, 0).at(0) + 0.06, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$r$])
  content((0, 1.14 * sy), anchor: "south", lab(size: 8.5pt, fill: c.sub)[エネルギー])
  curve(x => P(x, (x - 1) * (x - 1)), 0.35, 1.98, n: 90, stroke: (paint: c.sub, thickness: 1pt, dash: "dashed"))
  curve(x => P(x, e / (x * x)), 0.54, 2.02, n: 90, stroke: (paint: c.orange, thickness: 1pt, dash: "dotted"))
  curve(x => P(x, e / (x * x) + (x - 1) * (x - 1)), 0.575, 1.9, n: 120, stroke: (paint: c.blue, thickness: 1.5pt))
  let xs = 1.1821
  let ys = e / (xs * xs) + (xs - 1) * (xs - 1)
  circle(P(xs, ys), radius: 0.07, fill: c.red, stroke: none)
  line(P(xs, 0), P(xs, ys), stroke: dot)
  for (x, l, a) in ((1, [$ell$], "north"), (xs, [$r_*$], "north")) {
    line((P(x, 0).at(0), -0.06), (P(x, 0).at(0), 0.06), stroke: st)
    content((P(x, 0).at(0), -0.12), anchor: a, lab(size: 8.5pt, l))
  }
  content(P(1.66, 0.8), anchor: "east", lab(size: 8.5pt, fill: c.blue)[$U_"eff" (r)$])
  content(P(2.0, 0.93), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$k (r - ell)^2$])
  content(P(1.68, 0.125), anchor: "south-west", lab(size: 8.5pt, fill: c.orange)[$p^2 \/ (4 m_1 r^2)$])
})

#solution([1], level: "sogo", title: [宙に浮かぶ二酸化炭素分子を、まるごと調べる], aim: [対称性と保存量、慣性テンソル、オイラー角、有効ポテンシャル、小さな振動を、回りながら伸び縮みする1つの分子でつなぎ、回転と振動がどれだけ影響し合うかを数で言えるようになること。], fuda: "13", back: [第1・2節の対称性と保存量、第3節のエネルギー関数、第7節の慣性テンソル、第6節のオイラー角による角速度、第5節の振動の数え方、第4節の小さな振動])[
  #plan[
    はじめに、対称性から保存量を決めます。角運動量 $bold(L)$ が一定で、しかも分子の軸に垂直なことから、分子の軸は1つの平面の中だけを回ります。

    そのあとは、平面の中の問題です。回転の角 $phi$ は循環座標なので、エネルギーの式から $dot(phi)$ を消すと、結合の長さ $r$ だけの1次元の運動になります。谷の底の位置が「回転による伸び」、底での曲がり具合が「回っているときの振動の角振動数」、底の高さが「いちばん低いエネルギー」を教えてくれます。
  ]
  #solve[
    #strong[(1)]　$U$ は、結合の長さと曲がりの角だけで決まります。これらは、原子どうしの位置の関係だけで決まる量です。

    - #strong[運動量の和]：分子の全体を、どの向きに平行にずらしても、結合の長さも曲がりの角も変わりません。速度も変わらないので、ラグランジアンは変わりません。ずらす向きは自由に選べるので、運動量の和の3つの成分がすべて一定です。
    - #strong[角運動量の和]：分子の全体を、どの軸のまわりに回しても、長さと角は変わりません。速度のベクトルも同じだけ回り、速さは変わりません。軸の向きは自由に選べるので、角運動量の和の3つの成分がすべて一定です。
    - #strong[エネルギー]：$U$ の式にも運動エネルギーにも時刻 $t$ はじかに入っていないので、時刻をずらしても法則は同じです。そこでエネルギー関数が一定です。原子の位置は、時刻をじかに含まない座標で表せるので、エネルギー関数は $T + U$ に等しくなります。

    運動量の和が一定なので、重心は一定の速度で動きます。だから、重心が止まって見える慣性系を選べます。

    #kotae[運動量の和は全体をずらす変換、角運動量の和は全体を回す変換、エネルギー $T + U$ は時刻をずらす変換で、ラグランジアンが変わらないことから保存される。]

    #strong[(2)]　重心は C の位置です。分子の軸を3番めの軸にとると、2つの O の位置は $(0, 0, plus.minus ell)$ で、C は原点です。対角の成分は、それぞれの軸からの距離の2乗に質量をかけて足したものです。O は1番めと2番めの軸から $ell$ 離れていて、3番めの軸の上にあります。対角でない成分は、2つの違う座標の積を含むので、どれも0です。
    $ I = mat(2 m_1 ell^2, 0, 0; 0, 2 m_1 ell^2, 0; 0, 0, 0) $

    分子の軸のまわりの主慣性モーメントは $I_3 = 0$ です。分子の軸のまわりに、どんな角速度 $omega_3$ で回っても、角運動量の成分 $I_3 omega_3$ も、運動エネルギー $(1 \/ 2) I_3 omega_3^2$ も0です。原子はどれも軸の上にあるので、この回転では、どの原子も動きません。原子の位置が変わらないので、運動として数える必要がありません。

    座標は、原子3つで9個です。平行移動が3つ、回転は、軸に垂直な2つの軸のまわりの2つなので、残りの $9 - 3 - 2 = 4$ つが振動です（対称な伸び縮み、反対称な伸び縮み、2つの向きの曲がり）。

    #kotae[慣性テンソルは、対角に $2 m_1 ell^2$、$2 m_1 ell^2$、0 が並ぶ行列。\ 軸のまわりの回転は、角運動量も運動エネルギーも0で、原子を動かさない。平行移動3、回転2、振動4。]

    #strong[(3)]　#strong[運動エネルギー]。主慣性モーメントで書くと、$I_3 = 0$ なので、軸に垂直な角速度の成分だけが残ります。その大きさの2乗に、問題文の式を使います。
    $ T = 1 / 2 times 2 m_1 ell^2 (omega_1^2 + omega_2^2) = m_1 ell^2 (dot(theta)^2 + dot(phi)^2 sin^2 theta) $

    #strong[軸は1つの平面の中を回る]。$bold(L)$ の分子の軸の向きの成分は $I_3 omega_3 = 0$ なので、分子の軸はいつも $bold(L)$ に垂直です。$bold(L)$ は、空間の中で向きも大きさも変わりません。したがって分子の軸は、重心を通り $bold(L)$ に垂直な、動かない平面の中にあります。

    #strong[角速度は一定]。オイラー角の $z$ 軸を、$bold(L)$ の向きに選びます。分子の軸は $z$ 軸に垂直なので、いつも $theta = 90 degree$ で、$dot(theta) = 0$ です。$phi$ は循環座標なので、対応する一般化運動量が一定です。
    $ p_phi = (partial T) / (partial dot(phi)) = 2 m_1 ell^2 dot(phi) sin^2 theta = 2 m_1 ell^2 dot(phi) $
    これは $z$ 軸のまわりの角運動量で、$z$ 軸は $bold(L)$ の向きなので、$abs(bold(L))$ に等しくなります。$dot(phi)$ について解くと $dot(phi) = abs(bold(L)) \/ (2 m_1 ell^2)$ で、一定です。

    #kotae[$bold(L)$ の軸の向きの成分が0なので、軸はいつも $bold(L)$ に垂直な平面の中にある。\ $z$ 軸を $bold(L)$ の向きにとると $theta = 90 degree$ で、$dot(phi) = abs(bold(L)) \/ (2 m_1 ell^2)$ は一定。]

    #strong[(4)]　2つの O は、重心にある C をはさんで反対側の、同じ距離 $r$ のところにあります（図1）。C は動きません。

    #zu([1], fig1, [$bold(L)$ の先から見た分子。C は重心に止まり、2つの O は、角 $phi$ の向きに回りながら（緑）、同じだけ伸び縮みする（青）。])

    平面の極座標では、O の速さの2乗は $dot(r)^2 + r^2 dot(phi)^2$ です。2つの O の運動エネルギーを足し、2本の結合のポテンシャルエネルギーを引きます。まっすぐなままなので、曲がりの角 $beta$ は0です。
    $ L = 2 times 1 / 2 m_1 (dot(r)^2 + r^2 dot(phi)^2) - 2 times 1 / 2 k (r - ell)^2 = m_1 dot(r)^2 + m_1 r^2 dot(phi)^2 - k (r - ell)^2 $

    $L$ は $phi$ を含まないので、$phi$ は循環座標です。また、$L$ は時刻を含まず、運動エネルギーは速度の2次の項だけなので、エネルギー関数は $T + U$ です。
    $ p = (partial L) / (partial dot(phi)) = 2 m_1 r^2 dot(phi), quad E = m_1 dot(r)^2 + m_1 r^2 dot(phi)^2 + k (r - ell)^2 $

    #kotae[$L$ は上の式のとおり。一定なのは、$p = 2 m_1 r^2 dot(phi)$ と $E = m_1 dot(r)^2 + m_1 r^2 dot(phi)^2 + k (r - ell)^2$。]

    #strong[(5)]　$p$ の式から $dot(phi) = p \/ (2 m_1 r^2)$ です。これを、ラグランジアンではなく、エネルギーの式に入れます。
    $ m_1 r^2 dot(phi)^2 = m_1 r^2 times p^2 / (4 m_1^2 r^4) = p^2 / (4 m_1 r^2) $
    したがって、$E$ は $r$ と $dot(r)$ だけで書けます。
    $ E = m_1 dot(r)^2 + U_"eff" (r), quad U_"eff" (r) = p^2 / (4 m_1 r^2) + k (r - ell)^2 $
    これは、質量 $2 m_1$ の1つの物体が、$U_"eff"$ の中を1次元で動くときのエネルギーと同じ形です（$m_1 dot(r)^2 = (1 \/ 2)(2 m_1) dot(r)^2$）。

    #strong[グラフ]。1つめの項は、$r$ が小さいほど大きく、$r$ とともに減ります。2つめの項は、$r = ell$ が底の放物線です。足すと、図2のような谷になります。$r = ell$ では、放物線の傾きは0で、1つめの項の傾きは負なので、合わせた傾きは負です。谷の底は、それより右、つまり $r > ell$ の側にあります。

    #zu([2], fig2, [有効ポテンシャル $U_"eff"$（青）は、回転の項（橙の点線）と、結合の項（灰の破線）の和。底 $r_*$（赤い点）は $ell$ より右にある。見やすいように、本物の分子よりずっと速く回る場合を描いた。])

    #kotae[$E = m_1 dot(r)^2 + U_"eff" (r)$ と書けるので、$r$ は $U_"eff"$ の中の1次元の運動をする（グラフは図2）。\ 谷の底は、結合が長くなる向き（$r > ell$）へ動く。]

    #strong[(6)]　谷の底では $U_"eff"$ の微分が0です。
    $ (dif U_"eff") / (dif r) = -p^2 / (2 m_1 r^3) + 2 k (r - ell) = 0 $
    $r = r_*$ とし、底での角速度 $Omega$ で書いた $p = 2 m_1 r_*^2 Omega$ を、1つめの項に入れます。
    $ p^2 / (2 m_1 r_*^3) = (4 m_1^2 r_*^4 Omega^2) / (2 m_1 r_*^3) = 2 m_1 r_* Omega^2 $
    これが $2 k (r_* - ell)$ に等しいので、両辺を2で割ると、$k (r_* - ell) = m_1 r_* Omega^2$ です。

    左辺は、伸びた結合が O を C のほうへ引く力の大きさです。右辺は、O が半径 $r_*$ の円を角速度 $Omega$ で回るのに必要な、中心へ向かう力の大きさです。回っている分子の結合は、O を円の上につなぎとめる力を出せるだけ、伸びていなければなりません。

    #strong[数値]。両辺を $k r_*$ で割り、$k = m_1 omega_upright(s)^2$ を使います。
    $ (r_* - ell) / r_* = (m_1 Omega^2) / k = (Omega / omega_upright(s))^2 = ((2.0 times 10^12) / (2.5 times 10^14))^2 = (8.0 times 10^(-3))^2 = 6.4 times 10^(-5) $
    伸びはとても小さいので、分母の $r_*$ を $ell$ に取りかえても、値は変わりません。結合は、もとの長さの $6.4 times 10^(-5)$ 倍、つまり1万分の1より少ない割合だけ伸びます。

    #kotae[結合の引く力が、O を円の上に保つのに必要な力 $m_1 r_* Omega^2$ に等しいという式。\ 伸びは、もとの長さの $6.4 times 10^(-5)$ 倍。]

    #strong[(7)]　$r = r_* + eta$ とおき、$eta$ の2次までとると、$U_"eff"$ は $U_"eff" (r_*) + (1 \/ 2) U''_"eff" (r_*) eta^2$ です（「″」は $r$ での2階微分）。運動エネルギーは $(1 \/ 2)(2 m_1) dot(eta)^2$ なので、$eta$ は単振動し、角振動数は $omega^2 = U''_"eff" (r_*) \/ (2 m_1)$ です。

    2階微分を計算し、$p = 2 m_1 r_*^2 Omega$ を入れます。
    $ U''_"eff" (r_*) = (3 p^2) / (2 m_1 r_*^4) + 2 k = (3 times 4 m_1^2 r_*^4 Omega^2) / (2 m_1 r_*^4) + 2 k = 6 m_1 Omega^2 + 2 k $
    $2 m_1$ で割ると、求める式になります。$r_*$ は約分で消え、$Omega$ の大きさについての近似は使っていません。
    $ omega^2 = k / m_1 + 3 Omega^2 = omega_upright(s)^2 + 3 Omega^2 $

    #strong[大きくなる理由]。伸び縮みのあいだ、角運動量 $p$ は一定です。結合が伸びると、回転は $dot(phi) = p \/ (2 m_1 r^2)$ にしたがって遅くなり、O を円の上に保つのに必要な力が減ります。すると、結合の引く力が余って、O を強く引きもどします。縮んだときは逆に、回転が速くなって、O が外へ出やすくなります。どちらでも、もどそうとするはたらきが強まるので、振動が速くなります。

    #kotae[$U''_"eff" (r_*) = 6 m_1 Omega^2 + 2 k$ を $2 m_1$ で割って $omega^2 = omega_upright(s)^2 + 3 Omega^2$。\ 伸びると回転が遅くなり、縮むと速くなるので、もどそうとするはたらきが強まる。]

    #strong[(8)]　いちばん低いエネルギーは、$dot(r) = 0$ で谷の底にいるときの $U_"eff" (r_*)$ です。伸びの割合を $x$ として $r = ell (1 + x)$ とおき、$U_"eff"$ を $x$ で書きます。谷の底の近くでは $x$ は小さいので、$1 \/ (1 + x)^2$ を $1 - 2 x$ で近似します。
    $ U_"eff" (r) = E_0 / (1 + x)^2 + k ell^2 x^2 approx E_0 - 2 E_0 x + k ell^2 x^2 $
    $E_0 \/ (1 + x)^2$ の次の項 $3 E_0 x^2$ は、$k ell^2 x^2$ に比べてずっと小さいので落としました。(6) の数値では、$p approx 2 m_1 ell^2 Omega$ から $E_0 approx m_1 ell^2 Omega^2$ で、$E_0 \/ (k ell^2) approx (Omega \/ omega_upright(s))^2 = 6.4 times 10^(-5)$ です。

    右辺がいちばん小さくなるのは、$x$ での微分が0になる $-2 E_0 + 2 k ell^2 x = 0$、つまり $x = E_0 \/ (k ell^2)$ のときです。これを入れます。
    $ U_"eff" (r_*) approx E_0 - (2 E_0^2) / (k ell^2) + E_0^2 / (k ell^2) = E_0 - E_0^2 / (k ell^2) $
    差は $E_0$ の $E_0 \/ (k ell^2)$ 倍で、これは谷の底での伸びの割合 $x$ そのものです。その値は、(6) と同じ $6.4 times 10^(-5)$ です。

    #strong[別々に扱ってよい理由]。回転が振動に与える影響と、振動できることが回転に与える影響を、割合で並べます。
    - 結合の長さ（したがって慣性モーメント）の変わり方：$10^(-4)$ くらい
    - 振動の角振動数の変わり方：$omega \/ omega_upright(s) approx 1 + (3 \/ 2)(Omega \/ omega_upright(s))^2$ なので、$9.6 times 10^(-5)$
    - 回転のエネルギーの変わり方：$6.4 times 10^(-5)$

    どれも1万分の1くらいです。これは、分子が1回転するあいだに、$omega_upright(s) \/ Omega approx 125$ 回も振動するからです。そのため、「長さ $ell$ のかたい棒の回転」と「回っていない分子の振動」を別々に計算して足しても、違いは1万分の1ほどにしかなりません。

    #kotae[差は $E_0^2 \/ (k ell^2)$ で、$E_0$ の約 $6.4 times 10^(-5)$ 倍。\ 回転と振動がたがいに与える影響は、どれも $(Omega \/ omega_upright(s))^2$ くらいの割合（1万分の1ほど）なので、別々に扱ってよい。]
  ]
  #verify(
    unit: [$p^2 \/ (m_1 r^2)$ は $("kg" dot "m"^2\/"s")^2 \/ ("kg" dot "m"^2) = "kg" dot "m"^2\/"s"^2$ で、$k (r - ell)^2$ の N/m × m² と同じ J です。$E_0 \/ (k ell^2)$ は J ÷ J で単位のない数、$k \/ m_1$ と $Omega^2$ はどちらも 1/s² です。],
    limit: [$Omega -> 0$ では $r_* -> ell$、$omega -> omega_upright(s)$ で、回っていない分子の対称な伸び縮みにもどります。$k -> infinity$（かたい結合）では、伸びの割合もエネルギーの差も0になり、かたい棒の回転にもどります。],
    number: [(6) の式から、$r_*$ を近似せずに解くと $r_* = ell \/ (1 - (Omega \/ omega_upright(s))^2)$ で、伸びの割合は $6.4004 dots times 10^(-5)$ です。1回転の時間は $2 pi \/ Omega approx 3.1 times 10^(-12)$~s、1回の振動の時間は $2 pi \/ omega_upright(s) approx 2.5 times 10^(-14)$~s で、比は125です。],
  )
  #pitfall[
    #slip([(5) で、$dot(phi) = p \/ (2 m_1 r^2)$ をラグランジアンに先に入れる], [$r$ のラグランジュ方程式は、$dot(phi)$ を止めて $r$ で偏微分して作ります。先に入れると、回転の項の符号が逆になります。], [有効ポテンシャルが $-p^2 \/ (4 m_1 r^2) + k (r - ell)^2$ となり、谷の底が $r < ell$ に来ます。速く回すと縮むことになり、おかしいと気づけます。])
    #slip([(7) で、$dot(phi)$ をいつも $Omega$ のままとして、$omega^2 = omega_upright(s)^2 - Omega^2$ とする], [外から回し続ける装置がないので、一定なのは角速度ではなく、角運動量です。], [つり合いの式は、$dot(phi) = Omega$ と決めても同じになるので、(6) では気づけません。(7) で、伸びたときに $p = 2 m_1 r^2 Omega$ が増えてしまい、角運動量の保存に反することを見ると気づけます。])
    #slip([(7) で、$U''_"eff"$ を $m_1$ で割って $omega^2 = 2 omega_upright(s)^2 + 6 Omega^2$ とする], [運動エネルギーは $m_1 dot(r)^2 = (1 \/ 2)(2 m_1) dot(r)^2$ なので、割るのは $2 m_1$ です。O が2つ動いているからです。], [$Omega = 0$ としたときに、$omega_upright(s)^2 = k \/ m_1$ にもどらないことで気づけます。])
  ]
  #further[
    この問題の $Omega$ は、どんな値でもとれる量として扱いました。分子くらい小さなものでは、回転のエネルギーも振動のエネルギーも、とびとびの値しかとれません。吸収する光の振動数に、その両方がどう現れるかは、第55巻第5節「分子のスペクトル」で調べます。
  ]
]
