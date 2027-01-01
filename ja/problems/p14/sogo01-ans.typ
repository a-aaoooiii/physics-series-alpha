#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：r と p_r の相空間（m = 0.10 kg、ℓ = 0.10 J·s）。横 1 m = 4.6 cm、縦 0.1 kg·m/s = 0.45 cm。
// (a) F = 0.80 N。E = 0.60 J（点）、0.65、0.75、0.90 J。(b) F = 6.4 N。もとの E = 0.75 J の軌道（灰）と、ゆっくり8倍にしたあとの E = 3.0 J の軌道（橙）、
// 円軌道から急に8倍にしたあとの E = 3.4 J の軌道（紫の破線）
#let orbit(F, E, r1, r2, sx, sy, ox, ..sty) = {
  let pr(r) = calc.sqrt(calc.max(0, 0.2 * (E - F * r) - 0.01 / (r * r)))
  let mid = (r1 + r2) / 2
  let hw = (r2 - r1) / 2
  let pts = range(121).map(i => {
    let u = -90 + 1.5 * i
    let r = mid + hw * calc.sin(u * 1deg)
    (r, pr(r))
  })
  let up = pts.map(((r, p)) => (ox + r * sx, p * sy))
  let dn = pts.rev().map(((r, p)) => (ox + r * sx, -p * sy))
  cetz.draw.line(..up, ..dn, close: true, ..sty)
}
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 4.6
  let sy = 4.5
  let st = (paint: c.sub, thickness: 0.5pt)
  let axes(ox, w) = {
    line((ox - 0.15, 0), (ox + w, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -2.3), (ox, 2.4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + w + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$r$])
    content((ox, 2.45), anchor: "south", lab(size: 8pt, fill: c.sub)[$p_r$])
  }
  // (a)
  axes(0, 5.3)
  orbit(0.8, 0.65, 0.380256, 0.675548, sx, sy, 0, stroke: (paint: c.blue, thickness: 1.1pt))
  orbit(0.8, 0.75, 0.317501, 0.851248, sx, sy, 0, stroke: (paint: c.blue, thickness: 1.1pt))
  orbit(0.8, 0.90, 0.270439, 1.070456, sx, sy, 0, stroke: (paint: c.blue, thickness: 1.1pt))
  circle((0.5 * sx, 0), radius: 0.07, fill: c.red, stroke: none)
  line((0.5 * sx, 0), (0.62 * sx, 1.55), stroke: (paint: c.red, thickness: 0.4pt))
  content((0.62 * sx + 0.03, 1.55), anchor: "south-west", lab(size: 8pt, fill: c.red)[円軌道 $r_0$])
  arr((0.44 * sx, 0.24465 * sy), (0.5 * sx, 0.24495 * sy), color: c.blue, w: 1.1pt, s: 0.5)
  arr((0.5 * sx, -0.24495 * sy), (0.44 * sx, -0.2435 * sy), color: c.blue, w: 1.1pt, s: 0.5)
  content((0.5 * sx, -2.6), anchor: "north", lab(size: 8.5pt)[(a) $F = 0.80$~N の軌道])
  // (b)
  let ox = 7.3
  axes(ox, 4.4)
  orbit(0.8, 0.75, 0.317501, 0.851248, sx, sy, ox, stroke: (paint: c.sub, thickness: 0.9pt, dash: "dotted"))
  orbit(6.4, 3.0, 0.158750, 0.425624, sx, sy, ox, stroke: (paint: c.orange, thickness: 1.4pt))
  orbit(6.4, 3.4, 0.141596, 0.5, sx, sy, ox, stroke: (paint: c.purple, thickness: 1.1pt, dash: "dashed"))
  circle((ox + 0.25 * sx, 0), radius: 0.06, fill: c.orange, stroke: none)
  circle((ox + 0.5 * sx, 0), radius: 0.07, fill: c.red, stroke: none)
  content((ox + 0.68 * sx, 0.95), anchor: "south-west", lab(size: 8pt, fill: c.sub)[はじめ])
  content((ox + 0.4 * sx, 1.75), anchor: "south-west", lab(size: 8pt, fill: c.purple)[急に8倍（円から）])
  line((ox + 0.36 * sx, -1.23), (ox + 0.5 * sx, -1.75), stroke: (paint: c.orange, thickness: 0.4pt))
  content((ox + 0.5 * sx + 0.04, -1.78), anchor: "west", lab(size: 8pt, fill: c.orange)[ゆっくり8倍])
  content((ox + 0.45 * sx, -2.6), anchor: "north", lab(size: 8.5pt)[(b) 力を8倍にしたあと])
})

// 図3：円に近い軌道 r = r0(1 − 0.18 cos √3 φ)。近い点は φ = 0、207.8°、415.7°（＝55.7°）
#let fig3 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r0 = 1.55
  let r(u) = r0 * (1 - 0.18 * calc.cos(calc.sqrt(3) * u))
  let P(u) = (r(u) * calc.cos(u), r(u) * calc.sin(u))
  curve(u => (r0 * calc.cos(u), r0 * calc.sin(u)), 0, 2 * calc.pi, n: 90, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  curve(P, 0, 2 * calc.pi * 2 / calc.sqrt(3), n: 240, stroke: (paint: c.blue, thickness: 1.2pt))
  let cols = (c.red, c.red, c.red)
  for (k, an, dx, dy, tx) in ((0, "west", 0.42, -0.12, [近い点1]), (1, "north-east", -0.33, -0.35, [近い点2]), (2, "south-west", 0.24, 0.42, [近い点3])) {
    let u = 2 * calc.pi * k / calc.sqrt(3)
    let q = P(u)
    line((0, 0), q, stroke: (paint: c.red, thickness: 0.7pt))
    circle(q, radius: 0.065, fill: c.red, stroke: none)
    content((q.at(0) + dx, q.at(1) + dy), anchor: an, lab(size: 8pt, fill: c.red, tx))
  }
  curve(u => (0.42 * calc.cos(u), 0.42 * calc.sin(u)), 0, 2 * calc.pi / calc.sqrt(3), n: 40, stroke: (paint: c.sub, thickness: 0.7pt))
  content((-0.3, 0.42), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$208 degree$])
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
})

#solution([1], level: "sogo", title: [穴から糸を引いて、円運動をしめつける], aim: [1つの装置を、ハミルトニアン、括弧、相空間、主関数、正準変換、作用変数の順に調べ、それぞれの道具が何を教えてくれるかを、つなげて使えるようにすること。], fuda: "14", back: [第2節の中心力のハミルトニアン、第3節のつり合いの点のまわりの軌道、第5節の ${Q, P} = 1$、第7節の主関数と $partial S \/ partial alpha$、第8節の作用変数と断熱不変量、第6節のリウヴィルの定理、第9節の生成子、第6巻第8節の円軌道からのずれの振動])[
  #plan[
    (1)〜(5) は、$p_phi$ が一定であることを使って、$r$ と $p_r$ だけの自由度1の問題に直し、その相空間を調べます。角 $phi$ の動きは、あとから $dot(phi) = ell \/ (m r^2)$ で足します。

    (6) は、力が違う2つの問題が、縮尺を変えるだけで重なることを示します。(7) では、これと $J_r$ の保存を合わせます。運動を解かなくても、どんな軌道の行き先もわかります。

    (8) は、一瞬の変化なので、$r$ と $p_r$ がそのままで、$H$ の値だけがとびます。
  ]
  #solve[
    #strong[(1)]　極座標での速さの2乗は $dot(r)^2 + r^2 dot(phi)^2$ なので、ラグランジアンは次の式です。
    $ L = 1 / 2 m (dot(r)^2 + r^2 dot(phi)^2) - F r $
    取りかえる変数は $dot(r)$ と $dot(phi)$ です。傾きは
    $ p_r = (partial L) / (partial dot(r)) = m dot(r), quad p_phi = (partial L) / (partial dot(phi)) = m r^2 dot(phi) $
    で、逆に解くと $dot(r) = p_r \/ m$、$dot(phi) = p_phi \/ (m r^2)$ です。ルジャンドル変換 $H = p_r dot(r) + p_phi dot(phi) - L$ に入れます。
    $ H = p_r^2 / m + p_phi^2 / (m r^2) - (p_r^2 / (2 m) + p_phi^2 / (2 m r^2) - F r) = p_r^2 / (2 m) + p_phi^2 / (2 m r^2) + F r $

    #kotae[$p_r = m dot(r)$、$p_phi = m r^2 dot(phi)$ で $dot(r)$、$dot(phi)$ を消すと、$H = p_r^2 \/ (2 m) + p_phi^2 \/ (2 m r^2) + F r$。]

    #strong[(2)]　$p_phi$ の偏微分で0でないのは $partial p_phi \/ partial p_phi = 1$ だけなので、ポアソン括弧の定義から
    $ {p_phi, H} = -(partial H) / (partial phi) = 0 $
    です。$H$ は $phi$ を含まないからです。

    $p_phi$ を生成子にすると、$delta phi = epsilon {phi, p_phi} = epsilon$ で、$r$、$p_r$、$p_phi$ は変わりません。つまり $p_phi$ は、穴のまわりに角 $epsilon$ だけ回す変換を生み出します。$F r$ は物体の向きの角によらないので、回しても $H$ は変わりません。だから $p_phi$ は保存されます。

    $F$ が時刻の関数 $F(t)$ でも、$H$ が $phi$ を含まないことは同じです。$p_phi$ は時刻をじかに含まないので
    $ (dif p_phi) / (dif t) = {p_phi, H} + (partial p_phi) / (partial t) = 0 + 0 = 0 $
    で、$p_phi$ は一定です。

    #kotae[${p_phi, H} = -partial H \/ partial phi = 0$。$p_phi$ は穴のまわりの回転を生み出し、$H$ は回しても変わらない。$F$ が時刻とともに変わっても同じ。]

    #strong[(3)]　$p_phi = ell$ を定数として入れると、$r$ の運動は、有効ポテンシャル $U_"eff"$ の中の自由度1の運動です。
    $ H = p_r^2 / (2 m) + U_"eff" (r), quad U_"eff" (r) = ell^2 / (2 m r^2) + F r $
    つり合いの点では $dot(r) = p_r \/ m = 0$、$dot(p)_r = -U'_"eff" (r) = 0$ です。2つめから
    $ U'_"eff" (r) = -ell^2 / (m r^3) + F = 0 quad "より" quad r_0 = (ell^2 / (m F))^(1 \/ 3) $
    です。そこでの $H$ の値は、$ell^2 = m F r_0^3$ を使って
    $ E_0 = (m F r_0^3) / (2 m r_0^2) + F r_0 = 1 / 2 F r_0 + F r_0 = 3 / 2 F r_0 $
    です。$r$ が変わらないので、これは円軌道です。

    数値では、$ell^2 \/ (m F) = 0.010 \/ 0.080 = 0.125 space "m"^3$ です。3乗根をとると $r_0 = 0.50$~m で、$H$ の値は $E_0 = 1.5 times 0.80 times 0.50 = 0.60$~J です。

    $E > E_0$ の軌道は、$p_r = plus.minus sqrt(2 m (E - U_"eff" (r)))$ の曲線です。$U_"eff"$ の2階微分 $3 ell^2 \/ (m r^4)$ はいつも正なので、$U_"eff"$ は下に凸で、谷は1つだけです。しかも、$r -> 0$ でも $r -> infinity$ でも限りなく大きくなります。

    だから、どんな $E > E_0$ でも $U_"eff" = E$ となる折り返し点が両側に1つずつあり、軌道はその2点を通って $(r_0, 0)$ を囲む閉じた曲線です（図2(a)）。不安定なつり合いの点がないので、セパラトリクスもありません。

    #zu([2], fig2, [$r$ と $p_r$ の相空間。(a) 内側から $E = 0.65$、$0.75$、$0.90$~J の軌道。上半分では右へ進む。(b) (a) の $E = 0.75$~J の軌道（点線）は、力をゆっくり8倍にすると、橙の軌道に移る。面積は同じ。紫の破線は、赤い点の円軌道から急に8倍にしたときの軌道。])

    #kotae[$r_0 = (ell^2 \/ (m F))^(1 \/ 3) = 0.50$~m、$E_0 = (3 \/ 2) F r_0 = 0.60$~J。軌道は図2(a)。\ $U_"eff"$ は谷が1つで両側が限りなく高いので、どの軌道も $(r_0, 0)$ を囲んで閉じる。]

    #strong[(4)]　つり合いの点の近くで、$U_"eff"$ を2次まで展開すると、$r$ は角振動数 $sqrt(U''_"eff" (r_0) \/ m)$ の単振動をします。$ell^2 = m F r_0^3$ を使うと
    $ omega_r^2 = 1 / m dot (3 ell^2) / (m r_0^4) = (3 F) / (m r_0) $
    です。円軌道の角速度は、$dot(phi) = ell \/ (m r^2)$ に $r = r_0$ を入れて
    $ dot(phi)_0^2 = ell^2 / (m^2 r_0^4) = F / (m r_0) $
    です。2つを比べると、$omega_r = sqrt(3) thin dot(phi)_0$ です。

    数値では、$F \/ (m r_0) = 0.80 \/ 0.050 = 16 space "s"^(-2)$ です。平方根をとると、円軌道の角速度は 4.0 rad/s です。$r$ の角振動数はその $sqrt(3)$ 倍で、約 6.9 rad/s です。

    穴にいちばん近い点から、次のいちばん近い点までの時間は、$r$ の振動の1周期 $2 pi \/ omega_r$ です。そのあいだに回る角は、ずれを小さくしていくと、円軌道の角速度に、この時間をかけたものに近づきます。
    $ dot(phi)_0 dot (2 pi) / omega_r = (2 pi) / sqrt(3) = (360 degree) / sqrt(3) approx 208 degree $

    軌道が閉じるには、何回か振動したあとの角 $n times 360 degree \/ sqrt(3)$ が、$360 degree$ の整数倍に戻らなければなりません。$sqrt(3)$ は整数の比で書けないので、どんな $n$ でもそうはなりません。この角では、台の上の軌道は、近い点の向きを変えながら回り続け、閉じません（図3）。相空間の $r$ と $p_r$ の曲線が閉じることとは、別の話です。

    ずれが大きくなると、回る角は $360 degree \/ sqrt(3)$ から少しずつ小さくなります。たまたま $360 degree$ との比が整数の比になる振れでは、軌道は閉じます。たとえば、$r$ が約 $0.36$~m と $0.73$~m のあいだを往復する軌道では、回る角が $360 degree times 4 \/ 7 approx 206 degree$ で、7回往復するあいだに4周して、もとに戻ります（数値計算の値）。

    #zu([3], fig3, [円に近い軌道（$r$ の振れを大きめに描いた）。いちばん近い点（赤）は、$208 degree$ ずつ回った向きに現れる。点線は半径 $r_0$ の円。])

    #kotae[$omega_r = sqrt(3 F \/ (m r_0)) approx 6.9$~rad/s、$dot(phi)_0 = sqrt(F \/ (m r_0)) = 4.0$~rad/s。\ 回る角は、ずれを小さくすると $360 degree \/ sqrt(3) approx 208 degree$ に近づく。$sqrt(3)$ は整数の比で書けないので、この角では閉じない。]

    #strong[(5)]　ハミルトン-ヤコビ方程式は、$H$ の $p_r$ を $partial S \/ partial r = R'(r)$、$p_phi$ を $partial S \/ partial phi = ell$ に置きかえ、$partial S \/ partial t = -E$ を足して0とおいたものです。
    $ (R'(r)^2) / (2 m) + ell^2 / (2 m r^2) + F r - E = 0 $
    $r$ が増えていく部分では $p_r = R' > 0$ なので、正の平方根をとります。
    $ R'(r) = sqrt(2 m (E - F r) - ell^2 / r^2) $

    $ell$ は新しい運動量にあたる定数なので、$partial S \/ partial ell = phi + partial R \/ partial ell$ は、運動のあいだ一定です。この式を、軌道にそって $r$ で微分します。$R$ を $ell$ で微分してから $r$ で微分したものは、順序を入れかえて $partial R' \/ partial ell$ と書けるので
    $ (dif phi) / (dif r) + (partial R') / (partial ell) = 0, quad (partial R') / (partial ell) = 1 / (2 R') dot (-(2 ell) / r^2) = -ell / (r^2 R') $
    です。したがって $upright(d) phi \/ upright(d) r = ell \/ (r^2 R')$ です。

    正準方程式からは、$dot(phi) = partial H \/ partial p_phi = ell \/ (m r^2)$、$dot(r) = p_r \/ m = R' \/ m$ です。比をとると $m$ が消えて、同じ式になります。
    $ (dot(phi)) / (dot(r)) = ell / (m r^2) dot m / R' = ell / (r^2 R') $

    #kotae[$R'(r) = sqrt(2 m (E - F r) - ell^2 \/ r^2)$。$partial S \/ partial ell$ が一定なことから $upright(d) phi \/ upright(d) r = ell \/ (r^2 R')$ で、$dot(phi) \/ dot(r)$ と一致する。]

    #strong[(6)]　$Q = r \/ c$、$P = c p_r$ なので
    $ {Q, P} = (partial Q) / (partial r) (partial P) / (partial p_r) - (partial Q) / (partial p_r) (partial P) / (partial r) = 1 / c dot c - 0 = 1 $
    で、正準変換です（$phi$ と $p_phi$ は変えません）。$c$ は時刻によらないので、新しいハミルトニアンは、$H$ を $Q$ と $P$ で書いたものです。
    $ H = P^2 / (2 m c^2) + ell^2 / (2 m c^2 Q^2) + F c Q = 1 / c^2 (P^2 / (2 m) + ell^2 / (2 m Q^2) + F c^3 Q) $
    かっこの中の力が $F_0$ になるように、$F c^3 = F_0$、つまり $c = (F_0 \/ F)^(1 \/ 3)$ と選びます。このとき $1 \/ c^2 = (F \/ F_0)^(2 \/ 3)$ なので、示す式になります。

    #kotae[${Q, P} = 1$ で正準変換。$F c^3 = F_0$ と選ぶと、$H$ は、力 $F_0$ のハミルトニアンの $1 \/ c^2 = (F \/ F_0)^(2 \/ 3)$ 倍になる。]

    #strong[(7)]　$F = 8 F_0$ では $c = 1 \/ 2$ です。(6) から、力を8倍にしたあとの $H$ は、$Q = 2 r$、$P = p_r \/ 2$ の平面で見ると、力 $F_0$ のハミルトニアンの4倍です。4倍しても等高線の形は同じなので、あとの軌道は、$(Q, P)$ の平面では、もとの力 $F_0$ のときの軌道のどれか1つになります。

    どの1つかは、面積で決まります。正準変換は面積を変えないので、$(Q, P)$ の平面で囲む面積も $J_r$ です。力をゆっくり変えるあいだ $J_r$ は保たれ、$ell$ も (2) から一定です。(3) で見たように、力 $F_0$ の軌道は $(r_0, 0)$ を囲んで、外側ほど面積が大きくなります。だから、同じ面積の軌道は1つしかなく、それは、はじめの軌道そのものです。

    つまり、あとの軌道の点 $(r, p_r)$ は、はじめの軌道の点を $(Q, P)$ として、$r = Q \/ 2$、$p_r = 2 P$ で決まります（図2(b)）。$H$ の値は4倍です。

    円軌道では、半径は $0.50 \/ 2 = 0.25$~m、$H$ の値は $4 times 0.60 = 2.4$~J です。角速度は
    $ dot(phi)_0 = ell / (m r_0^2) = 0.10 / (0.10 times 0.25^2) = 16 "rad/s" $
    で、はじめの4倍です。

    $H$ の増えた分を、別の道で求めます。$H$ の中で時刻をじかに含むのは $F$ だけなので、$upright(d) H \/ upright(d) t = partial H \/ partial t = dot(F) r$ です。円軌道のまま縮んでいくので、$r$ に $r_0 (F) = (ell^2 \/ m)^(1 \/ 3) F^(-1 \/ 3)$ を入れ、時間での積分を $F$ での積分に直します。
    $ integral dot(F) r dif t = (ell^2 / m)^(1 \/ 3) integral_(F_0)^(8 F_0) F^(-1 \/ 3) dif F = 3 / 2 (ell^2 / m)^(1 \/ 3) F_0^(2 \/ 3) (8^(2 \/ 3) - 1) $
    はじめの半径は $(ell^2 \/ (m F_0))^(1 \/ 3) = 0.50$~m なので、$(ell^2 \/ m)^(1 \/ 3) F_0^(2 \/ 3) = 0.50 F_0 = 0.40$~J です。$8^(2 \/ 3) = 4$ から、増えた分は $1.5 times 0.40 times 3 = 1.8$~J です。$2.4 - 0.60 = 1.8$~J と合います。

    #kotae[$(Q, P) = (2 r, p_r \/ 2)$ の平面で、同じ面積の同じ軌道に戻るので、$r$ は $1 \/ 2$ 倍、$p_r$ は2倍。\ 円軌道では半径 0.25 m、角速度 16 rad/s、$H = 2.4$~J。増えた分 1.8 J は、積分した値と一致。]

    #strong[(8)]　一瞬の変化では、$r = 0.50$~m、$p_r = 0$ と $ell$ はそのままです。$F$ が $0.80$~N から $6.4$~N になり、$H$ の値は $F r$ の項だけが増えて
    $ E' = 0.60 + (6.4 - 0.80) times 0.50 = 3.4 "J" $
    です。折り返し点は $U_"eff" (r) = E'$ となる $r$ です。$ell^2 \/ (2 m) = 0.050$~J·m² なので、$r$ を m で測ると
    $ 0.050 / r^2 + 6.4 r = 3.4 quad "より" quad 6.4 r^3 - 3.4 r^2 + 0.050 = 0 $
    です。はじめの位置 $r = 0.50$ では $p_r = 0$ なので、これは解の1つです。$r - 0.50$ をくくり出すと
    $ (r - 0.50)(6.4 r^2 - 0.20 r - 0.10) = 0 $
    です。残りの2次方程式の正の解は
    $ r = (0.20 + sqrt(0.040 + 2.56)) / 12.8 = (0.20 + 1.61) / 12.8 approx 0.14 $
    です。もう1つの解は負なので、$r$ は約 $0.14$~m と $0.50$~m のあいだを往復します（図2(b) の破線）。新しいつり合いの値 $2.4$~J より $1.0$~J 大きいので、軌道は1点ではなく、$J_r$ は0ではなくなります。

    点の集まりの面積は、(7) でも (8) でも変わりません。リウヴィルの定理は、$H$ が時刻を含んでも、変わり方がゆっくりでも急でも、成り立つからです。

    違うのは形です。(7) では、集まりのふちの小さな軌道が、$r$ の向きに $1 \/ 2$ 倍、$p_r$ の向きに2倍の軌道に移ります。集まりはその中を満たしたまま、新しい円軌道の点 $(0.25 "m", 0)$ のまわりにまとまっています。

    幅の倍率がこう決まるのは、はじめの集まりのふちが、1つの軌道にそろっているからです。たとえば $r$ だけがばらついた集まりは、軌道にそって回るうちに $p_r$ もばらつき、2つの幅が時刻とともに変わります。

    (8) では、集まりは大きな軌道にそって動きます。往復の周期が軌道ごとに少し違うので、時間がたつと、面積を変えずに、軌道にそって細長くのびていきます。

    #kotae[$E' = 3.4$~J で、$r$ は $0.14$~m と $0.50$~m のあいだを往復する。面積はどちらも変わらない。\ 形は、(7) では $r$ の幅が $1 \/ 2$ 倍、$p_r$ の幅が2倍。(8) では軌道にそって細長くのびる。]
  ]
  #verify(
    unit: [$ell^2 \/ (m F)$ の単位は (kg·m²/s)² ÷ (kg·kg·m/s²) $=$ m³ で、3乗根は長さです。$F \/ (m r_0)$ は (kg·m/s²) ÷ (kg·m) $=$ 1/s² で、平方根は角振動数です。],
    limit: [(6) で $F = F_0$ とすると $c = 1$ で、何も変えない変換です。(3) の $r_0$ と $E_0$ は、$ell -> 0$ でどちらも0に近づきます。角運動量がなければ $U_"eff" = F r$ で、いちばん低いのは穴の位置 $r = 0$ だからです。],
    number: [円軌道では、糸の力が向心力になるので、$m r_0 dot(phi)_0^2$ が $F$ と等しいはずです。はじめは $0.050 times 16 = 0.80$~N、あとは $0.025 times 256 = 6.4$~N で、どちらも合います。(7) の倍率は、$F$ をゆっくり変える運動方程式を数値で解いた結果とも一致します。],
  )
  #pitfall[
    - (7) で、$H$ の増えた分 $1.8$~J を、糸が物体にした仕事だとする誤り：糸の仕事は、力と、引きこまれた距離の積を足したもので、$-integral F dif r_0 = 0.60$~J です。これは、運動エネルギーの増えた分（$0.20$~J から $0.80$~J）と合います。残りの $1.2$~J は、$U = F r$ が $0.40$~J から $1.6$~J に増えた分です。運動エネルギーを (2) の $ell$ から計算して比べると気づけます。
    - (4) で、近い点から次の近い点までを、$omega_r$ と $dot(phi)_0$ を逆にして $360 degree times sqrt(3) approx 624 degree$ とする誤り：$omega_r > dot(phi)_0$ なので、1周する前に $r$ の振動が1回終わるはずです。角が $360 degree$ より小さいかを見ると気づけます。
    - (8) で、円軌道なら急に引いても円のまま縮むとする誤り：一瞬では $r = 0.50$~m のままなのに、円に要る力 $0.80$~N の8倍で引かれます。力がつり合わないので、$r$ は縮みはじめ、行きすぎて戻ります。その瞬間の $dot(p)_r = -U'_"eff" (0.50)$ が $-5.6$~N で、0でないことで気づけます。
  ]
  #further[
    力の大きさが一定でなく、$r$ のべきに比例するときも、縮尺を変える正準変換を同じように使えます。逆2乗の引力 $U = -alpha \/ r$ では $c = alpha_0 \/ alpha$ で、$alpha$ をゆっくり半分にすると、軌道は同じ形のまま2倍に広がります。磁場をゆっくり強くすると、荷電粒子の回る円が小さくなって速くなるのも、作用変数が保たれることの例です（第60巻第4節「荷電粒子のドリフト」）。
  ]
]
