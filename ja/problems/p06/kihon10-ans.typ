#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：横軸 r/r0、縦軸はエネルギー/c。U_eff/c = ln(q) + 1/(2q²)（青）、U/c = ln q（破線）、E の線（赤）
#let fig-k10a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.55, 1.25)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.25, 0), (6 * sx + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.0 * sy), (0, 2.05 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6 * sx + 0.41, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$r$])
  content((0, 2.05 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  content((-0.1, -0.05), anchor: "north-east", lab(size: 8pt, fill: c.sub)[0])
  for q in (2, 4, 6) {
    line((q * sx, -0.06), (q * sx, 0.06), stroke: st)
    content((q * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#q r_0$])
  }
  content((-0.1, 0.5 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$c \/ 2$])
  line((0, 0.5 * sy), (sx, 0.5 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((sx, 0.5 * sy), (sx, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((sx + 0.05, -0.12), anchor: "north-west", lab(size: 8pt)[$r_0$])
  fplot(q => calc.ln(q), 0.45, 6, sx: sx, sy: sy, n: 120, stroke: (paint: c.green, thickness: 1pt, dash: "dashed"))
  fplot(q => calc.ln(q) + 1 / (2 * q * q), 0.424, 6, sx: sx, sy: sy, n: 160, stroke: (paint: c.blue, thickness: 1.4pt))
  // E = 1.3c の線：交わる点 q ≈ 0.5011 と 3.5245
  line((0.5011 * sx, 1.3 * sy), (3.5245 * sx, 1.3 * sy), stroke: (paint: c.red, thickness: 1pt))
  for q in (0.5011, 3.5245) { circle((q * sx, 1.3 * sy), radius: 0.065, fill: c.red, stroke: none) }
  content((1.9 * sx, 1.3 * sy + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.red)[$E$（動ける範囲）])
  circle((sx, 0.5 * sy), radius: 0.065, fill: c.blue, stroke: none)
  content((4.7 * sx, 1.72 * sy), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$U_"eff"$])
  content((4.5 * sx, 1.32 * sy), anchor: "north-west", lab(size: 8.5pt, fill: c.green)[$U = c ln (r \/ r_0)$])
})

// 図2：r = r0(1 − 0.25 cos √2φ) の軌道を、はじめの近点から3つ目の近点（φ = 2×254.56°）まで
#let fig-k10b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r0 = 1.6
  let h = 0.25
  let step = 360 / calc.sqrt(2)
  let rr(t) = r0 * (1 - h * calc.cos(calc.sqrt(2) * t * 1deg))
  let pt(t) = (rr(t) * calc.cos(t * 1deg), rr(t) * calc.sin(t * 1deg))
  circle((0, 0), radius: r0, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  let n = 220
  line(..range(n + 1).map(i => pt(2 * step * i / n)), stroke: (paint: c.blue, thickness: 1.3pt))
  // 回る向きの矢印
  let (a, b) = (pt(60), pt(64))
  arr(a, b, color: c.blue, w: 1.3pt, s: 0.6)
  // 近点と、O からの線。名前は、円の外まで点線をのばして書く
  for (k, name, an) in ((0, [近点1（$0 degree$）], "west"), (1, [近点2（約 $255 degree$）], "north"), (2, [近点3], "east")) {
    let p = pt(k * step)
    let q = (1.42 * r0 * calc.cos(k * step * 1deg), 1.42 * r0 * calc.sin(k * step * 1deg))
    line(p, q, stroke: (paint: c.red, thickness: 0.6pt, dash: "dotted"))
    line((0, 0), p, stroke: (paint: c.red, thickness: 0.8pt))
    circle(p, radius: 0.08, fill: c.red, stroke: none)
    content(q, anchor: an, padding: 0.06, lab(size: 8.5pt, fill: c.red, name))
  }
  // 1つ目から2つ目までに回る角
  arc((0, 0), start: 0deg, stop: step * 1deg, radius: 0.55, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt), mark: (end: "stealth", fill: c.ink, scale: 0.35))
  content((-0.05, 0.58), anchor: "south", lab(size: 8.5pt)[$255 degree$])
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((0.1, -0.08), anchor: "north-west", lab(size: 8.5pt)[O])
})

#solution([10], level: "kihon", title: [距離に反比例する引力：どの半径でも同じ速さ], aim: [万有引力とは違う引力で、有効ポテンシャルのグラフと、近点の向きの動きを、自分で組み立てること。], fuda: "6-5, 6-8", back: [第5節の有効ポテンシャル、第8節の距離の振動と近点の向き])[
  #plan[円軌道では、引力が円運動の加速度を生みます。(2) は、$U$ を微分して力に戻ることを確かめ、有効ポテンシャルの谷の底を微分で求めます。(3) では、$r$ が1回振動する時間に回る角が、近点から次の近点までの角です。軌道が閉じるかどうかは、$r$ が何回か振動したときに、ちょうど何周かしているかで決まります。]
  #solve[
    #strong[(1)]　半径 $r$、速さ $v$ の円軌道では、加速度は中心向きに $v^2 \/ r$ で、引力の大きさは $c \/ r$ です。運動方程式は
    $ m v^2 / r = c / r quad "より" quad v = sqrt(c / m) $
    です。$r$ が両辺で約されるので、速さは半径によりません。
    #kotae[$v = sqrt(c \/ m)$（どの半径でも同じ）。]

    #strong[(2)]　$ln (r \/ r_1)$ は $ln r - ln r_1$ と書けるので、$r$ で微分すると $1 \/ r$ です。$-upright(d) U \/ upright(d) r = -c \/ r$ が $f(r)$ に等しいので、$U$ はこの引力のポテンシャルエネルギーです。$r_1$ は、$U = 0$ とする基準の距離を決めているだけで、力には影響しません。

    有効ポテンシャル $U_"eff" = c ln (r \/ r_1) + L^2 \/ (2 m r^2)$ を微分して0とおくと
    $ (dif U_"eff") / (dif r) = c / r - L^2 / (m r^3) = 0 quad "より" quad r_0 = L / sqrt(m c) $
    です。$r < r_0$ では微分が負、$r > r_0$ では正なので、$r_0$ で最小です。

    $r_1 = r_0$ と選び、$L^2 = m c r_0^2$ を使うと、グラフにする式は
    $ U_"eff" (r) = c (ln (r / r_0) + r_0^2 / (2 r^2)) $
    です。$r = r_0$ での値は $c \/ 2$ です。$r$ が小さいところでは $r_0^2 \/ (2 r^2)$ の項で急に高くなり、大きいところでは $ln$ の項でゆっくり高くなります（図1）。
    #zu([1], fig-k10a, [有効ポテンシャル（青）。谷の底は $r_0$。$r$ が大きいところでは $U$（緑の破線）に近づき、ゆっくりと、限りなく高くなる。$E$ の線（赤）は、必ず右側でも曲線と交わる。])
    $ln (r \/ r_0)$ は、$r$ を大きくすると限りなく大きくなります。どんなに大きな $E$ をとっても、遠くのどこかで $U_"eff"$ が $E$ をこえるので、物体はそこより先へ行けません。万有引力では、$U_"eff"$ が遠くで0に近づいて頭打ちになるので、$E >= 0$ なら遠くへ去れます。
    #kotae[$r_0 = L \/ sqrt(m c)$。グラフは図1。$U_"eff"$ が遠くで限りなく高くなるので、どんな $E$ でも折り返す。]

    #strong[(3)]　近点から次の近点までは、$r$ がちょうど1回振動する時間 $2 pi \/ omega_r$ です。$omega_r = sqrt(2) omega_phi$ なので、そのあいだに回る角は
    $ omega_phi times (2 pi) / omega_r = (2 pi) / sqrt(2), quad "度で書くと" quad (360 degree) / sqrt(2) approx 255 degree $
    です。1周に約 $105 degree$ たりないところで、もう次の近点が来ます。つまり近点の向きは、1回の振動ごとに、回る向きと逆に約 $105 degree$ 戻ります。3つ目の近点は、はじめから約 $509 degree$、1周と約 $149 degree$ 回ったところです（図2）。

    近点がはじめの向きに戻るのは、$r$ が $j$ 回振動するあいだに、ちょうど $k$ 周したときです（$j$、$k$ は正の整数）。1回の振動で $1 \/ sqrt(2)$ 周するので、この条件は $j \/ sqrt(2) = k$、つまり $sqrt(2) = j \/ k$ です。$sqrt(2)$ は整数どうしの比では表せないので、条件を満たす $j$ と $k$ はありません。だから、近点がはじめの向きに戻ることはなく、軌道は閉じません。
    #zu([2], fig-k10b, [円（破線）から少しずれた軌道を、近点1から近点3まで描いたもの。見やすいように、$r$ のずれを半径の25%まで大きくして、余弦の形で描いている。])
    #kotae[近点から次の近点まで約 $255 degree$。軌道は図2。\ $sqrt(2) = j \/ k$ となる整数 $j$、$k$ がないので、何周しても閉じない。]
  ]
  #verify(
    unit: [$c = abs(f) r$ の単位は $"N" dot "m" = "J"$ なので、$U = c ln (r \/ r_1)$ はエネルギーの単位です。$sqrt(c \/ m)$ の単位は $sqrt("J"\/"kg") = "m/s"$ です。],
    other: [(3) の $sqrt(2)$ 倍は、(2) の微分をもう1回微分して確かめられます。$L^2 = m c r_0^2$ を使うと $U''_"eff" (r_0) = 2 c \/ r_0^2$ で、$omega_r^2 = U''_"eff" (r_0) \/ m$ は $omega_phi^2 = c \/ (m r_0^2)$ の2倍です。万有引力では比が1で、軌道は1周で閉じます。],
  )
  #pitfall[
    - 「引力は遠くで0に近づくから、十分速ければ、どこまでも遠くへ行ける」→$r$ から $2 r$ まで引き離すのに要る仕事は、どの $r$ でも同じ $c ln 2$ です。2倍遠くへ行くたびに同じだけ要るので、どんなエネルギーも、いつか使い切ります。→$U$ のグラフが頭打ちになるかを見ると、気づけます。
    - (3) の角を、$360 degree times sqrt(2) approx 509 degree$ とする→$omega_r$ が大きいほど、$r$ の振動は早く終わり、回る角は小さくなります。→$omega_r > omega_phi$ なら、次の近点は1周より手前に来るはずなので、気づけます（$509 degree$ は、3つ目の近点までの角です）。
  ]
  #further[多くの銀河の外側では、星やガスが回る速さが、中心からの距離によらずほぼ同じです。引力が $1 \/ r$ に近い形で弱くなっていることになります。その理由は、第58巻第12節「暗黒物質と暗黒エネルギー」で考えます。]
]
