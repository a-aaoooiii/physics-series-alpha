#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：(a) 円にそった腕の両端の速度（円に接し、向きが少し違う）。(b) 半径の向きの腕の両端の速度（内側と外側で速さが違う）
#let fig-k08a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // (a)：O は左、腕の中心は (2.6, 0)、両端は角 ±22°
  let R = 2.6
  let e = 22deg
  let vv = 1.15
  group({
    line(..range(41).map(i => { let u = -38deg + i * 1.9deg; (R * calc.cos(u), R * calc.sin(u)) }), stroke: (paint: c.line, thickness: 0.8pt))
    circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
    content((-0.1, 0), anchor: "east", lab(size: 8pt)[O])
    let P = (R * calc.cos(e), -R * calc.sin(e))
    let Q = (R * calc.cos(e), R * calc.sin(e))
    line((0, 0), P, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    line((0, 0), Q, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    arc((0, 0), start: -e, stop: e, radius: 0.8, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
    content((0.9, 0), anchor: "west", lab(size: 8pt)[$ell \/ s$])
    line(P, Q, stroke: (paint: c.red, thickness: 2pt))
    let vP = (vv * calc.sin(e), vv * calc.cos(e))
    let vQ = (-vv * calc.sin(e), vv * calc.cos(e))
    arr(P, (P.at(0) + vP.at(0), P.at(1) + vP.at(1)), color: c.orange, w: 1.2pt)
    arr(Q, (Q.at(0) + vQ.at(0), Q.at(1) + vQ.at(1)), color: c.orange, w: 1.2pt)
    for p in (P, Q) { circle(p, radius: 0.055, fill: c.ink, stroke: none) }
    content((P.at(0) + 0.1, P.at(1) - 0.08), anchor: "north-west", lab(size: 8pt)[後ろの端])
    content((Q.at(0) + 0.12, Q.at(1) + 0.02), anchor: "west", lab(size: 8pt)[前の端])
    // 速度の差
    let o = (4.55, -0.35)
    arr(o, (o.at(0) + vP.at(0), o.at(1) + vP.at(1)), color: c.orange, w: 1pt)
    arr(o, (o.at(0) + vQ.at(0), o.at(1) + vQ.at(1)), color: c.orange, w: 1pt)
    arr((o.at(0) + vP.at(0), o.at(1) + vP.at(1)), (o.at(0) + vQ.at(0), o.at(1) + vQ.at(1)), color: c.green, w: 1.3pt)
    content((o.at(0), o.at(1) + 1.18), anchor: "south", lab(size: 8pt, fill: c.green)[速度の差 $v ell \/ s$])
    content((o.at(0), o.at(1) - 0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[向きの差は $ell \/ s$])
    content((2.5, -1.75), anchor: "north", lab[(a) 円にそった腕])
  })
  // (b)
  group({
    translate((6.6, 0))
    let (x1, x2, y0) = (1.35, 2.95, -0.55)
    circle((0, y0), radius: 0.05, fill: c.ink, stroke: none)
    content((-0.1, y0), anchor: "east", lab(size: 8pt)[O])
    line((0, y0), (x1, y0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    line((x1, y0), (x2, y0), stroke: (paint: c.blue, thickness: 2pt))
    arr((x1, y0), (x1, y0 + 1.5), color: c.orange, w: 1.2pt)
    arr((x2, y0), (x2, y0 + 0.95), color: c.orange, w: 1.2pt)
    for x in (x1, x2) { circle((x, y0), radius: 0.055, fill: c.ink, stroke: none) }
    content((x1, y0 + 1.55), anchor: "south", lab(size: 8pt, fill: c.orange)[$v(s - ell \/ 2)$])
    content((x2 + 0.1, y0 + 1.0), anchor: "south", lab(size: 8pt, fill: c.orange)[$v(s + ell \/ 2)$])
    content(((x1 + x2) / 2, y0 - 0.1), anchor: "north", lab(size: 8pt)[長さ $ell$])
    content((1.7, -1.75), anchor: "north", lab[(b) 半径の向きの腕])
  })
})

#solution([8], level: "kihon", title: [内側ほど速く回る流れに浮かべた羽根車], aim: [曲がった流れの回転が、「円にそって向きが変わる分」と「半径の向きに速さが変わる分」の和であることを、2本の腕で見ること。], fuda: "16-2, 16-6", back: [第2節の羽根車、第6節の円筒座標の回転])[
  #plan[腕の角速度は「両端の速度の差の、腕に垂直な成分 $div$ 腕の長さ」です。円にそった腕では、両端の速さは同じで、向きが違います。半径の向きの腕では、向きは同じで、速さが違います。それぞれの差を、腕の長さ $ell$ について1次の近似で求めます。(2) は、$s v$ の微分に積の微分の公式を使います。]
  #solve[
    #strong[(1)]　腕の長さを $ell$（$s$ よりずっと短い）とします。

    #strong[円にそった腕]：両端は、O から見て角 $ell \/ s$ だけ離れています。流れの速度は円に接するので、両端の速度は、同じ速さ $v$ で、向きが角 $ell \/ s$ だけ違います。2つの速度の矢印の根元をそろえると、先と先を結ぶ差の矢印の長さは $v ell \/ s$ です（図2(a)）。前の端の速度は、後ろの端より O の側へ向いているので、差は O の向き、つまり腕に垂直です。前の端が O の側へ押されるので、腕は反時計回りに回されます。$ell$ で割ると、角速度は $v \/ s = Omega$ です。

    #strong[半径の向きの腕]：両端の速度は、どちらも腕に垂直で、速さだけが違います（図2(b)）。外側の端と内側の端の差は
    $ v(s + ell / 2) - v(s - ell / 2) approx (dif v) / (dif s) ell $
    です。外側の端のほうが速ければ反時計回りなので、角速度は $dif v \/ upright(d) s$ です（負なら時計回り）。
    #zu([2], fig-k08a, [図1の瞬間の、2本の腕と両端の速度（橙）。(a) 円にそった腕では、速度の向きの差が腕を回す。緑は、前の端の速度から後ろの端の速度を引いた差で、O の側を向く。(b) 半径の向きの腕では、速さの差が腕を回す。図は、内側ほど速い場合。])

    $v$ を $s$ で微分します。$v = s Omega = Omega_0 s_0^q s^(1 - q)$ なので
    $ (dif v) / (dif s) = (1 - q) Omega_0 s_0^q s^(-q) = (1 - q) Omega $
    です。2本の平均は、$(Omega + (1 - q) Omega) \/ 2 = (1 - q \/ 2) Omega$ です。
    #kotae[円にそった腕は $Omega$、半径の向きの腕は $upright(d) v \/ upright(d) s = (1 - q) Omega$。十字は、その平均 $(1 - q \/ 2) Omega$ で回る。]

    #strong[(2)]　$E_phi = v$ として、積の微分の公式を使うと
    $ (op("rot") bold(v))_z = 1 / s (dif (s v)) / (dif s) = 1 / s (v + s (dif v) / (dif s)) = v / s + (dif v) / (dif s) $
    です。1つめは円にそった腕の角速度、2つめは半径の向きの腕の角速度です。$v(s)$ の形はどこにも使っていないので、円を描く流れなら、いつでも成り立ちます。

    この流れでは、(1) の2本の値を足して、$(op("rot") bold(v))_z = Omega + (1 - q) Omega = (2 - q) Omega$ です。十字は2本の平均で回るので、その角速度 $(1 - q \/ 2) Omega$ は、回転の $z$ 成分の半分です。

    図1の瞬間には、腕がちょうど円の向きと半径の向きにそろっています。時間がたつと十字は傾きますが、回転は「面積あたりの循環」で、どの向きに軸をとっても同じ値です。そのため、直角な2本の腕の平均は、いつも回転の半分のままです。
    #kotae[回転の $z$ 成分は $v \/ s + upright(d) v \/ upright(d) s$ で、2本の腕の角速度の和。この流れでは $op("rot") bold(v) = (2 - q) Omega thin bold(e)_z$。]

    #strong[(3)]　羽根車が O のまわりを1周する時間は $2 pi \/ Omega$ です。そのあいだに十字が回る角は
    $ (1 - q / 2) Omega times (2 pi) / Omega = (1 - q / 2) times 2 pi $
    なので、$1 - q \/ 2$ 回転です。$q = 0$ なら1、$q = 3 \/ 2$ なら $1 - 3 \/ 4 = 1 \/ 4$、$q = 2$ なら0です。
    #kotae[$q = 0$ で1回転、$q = 3 \/ 2$ で $1 \/ 4$ 回転（どちらも反時計回り）、$q = 2$ では回らず、同じ向きのまま運ばれる。]

    #strong[(4)]　(2) の回転の式は、積の微分をする前の形では
    $ (op("rot") bold(v))_z = 1 / s (dif (s v)) / (dif s) $
    です。符号を決めるのは、速さ $v$ の増え方ではなく、「距離 $times$ 速さ」$s v$ の増え方です。

    $q = 3 \/ 2$ では、速さ $v$ は $s^(-1 \/ 2)$ に比例し、外側ほど小さくなります。けれども $s v$ は $s^(1 \/ 2)$ に比例し、外側ほど大きくなります。だから回転は正で、十字は反時計回りです。2本の腕で言うと、半径の向きの腕は $-Omega \/ 2$ で時計回りに回されますが、円にそった腕の $+Omega$ のほうが大きいのです。
    #kotae[$s v$（O からの距離 $times$ 速さ）が外側ほど大きいかどうかで決まる。$q = 3 \/ 2$ では $s v$ が $sqrt(s)$ に比例して増えるので、反時計回り。]
  ]
  #verify(
    limit: [$q = 0$ では、水は円板のようにいっしょに回るので、十字も円板に描いた印と同じく、1周で1回転します。$q = 2$ では $v = Omega_0 s_0^2 \/ s$ で、渦の場と同じ形です。軸の外で回転が0という結果に戻ります。],
    number: [$q = 3 \/ 2$ では $Omega$ が $s^(-3 \/ 2)$ に比例するので、$Omega^2$ は $s^(-3)$ に比例し、問題文の惑星の動きと合います。2本の腕は $Omega$ と $-Omega \/ 2$ で、平均の $Omega \/ 4$ は、(2) の回転 $Omega \/ 2$ のちょうど半分です。],
  )
  #pitfall[
    - 内側のほうが速いから、十字は時計回りに回ると考える→これは、半径の向きの腕だけを見ています。→円にそった腕の $+Omega$ を忘れると、渦の場（$q = 2$）で十字が $-Omega \/ 2$ で回ることになり、回転が0であることと合いません。
    - O のまわりを1周するのだから、十字もいつも1回転するとする→運ばれることと、向きが変わることは別です。→$q = 2$ の十字は、円を描いて運ばれるのに、いつも同じ向きを向いています。
    - 回転 $(2 - q) Omega$ を、そのまま十字の角速度にする→2倍になります。→$q = 0$ で、1周のあいだに2回転することになり、いっしょに回る円板と合いません。
  ]
  #further[$q > 2$ なら、十字は時計回りに回ります。たとえば $q = 3$ では、1周のあいだに時計回りに半回転します。また、$s v$ は水 1 kg あたりの角運動量です。(4) は、「角運動量が外側ほど大きい流れでは、回転が正」とも読めます。]
]
