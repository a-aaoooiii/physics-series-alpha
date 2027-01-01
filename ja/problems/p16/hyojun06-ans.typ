#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：w が一定の線（青の破線。温度が一定の線）と、u が一定の線（橙。熱の流れる線）
#let fig-parab = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let (ym, xm) = (1.9, 2.9)
  let pt(u, w) = ((u * u - w * w) / 2, u * w)
  line((-2.6, 0), (3.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.1), (0, 2.15), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.46, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.21), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  for w in (0.45, 0.9, 1.4, 1.9) {
    let um = calc.min(ym / w, calc.sqrt(2 * xm + w * w))
    curve(u => pt(u, w), -um, um, n: 80, stroke: (paint: c.blue, thickness: 1.1pt, dash: "dashed"))
  }
  for u0 in (0.6, 1.1, 1.6, 2.1) {
    for g in (1, -1) {
      let u = g * u0
      let wm = calc.min(ym / u0, calc.sqrt(5.0 + u0 * u0))
      curve(w => pt(u, w), 0, wm, n: 60, stroke: (paint: c.orange, thickness: 1.1pt))
      arr(pt(u, wm * 0.62), pt(u, wm * 0.5), color: c.orange, w: 1.1pt, s: 0.55)
    }
  }
  // u = 0：x 軸の負の側
  line((-2.45, 0), (0, 0), stroke: (paint: c.orange, thickness: 1.1pt))
  arr((-0.75, 0), (-0.55, 0), color: c.orange, w: 1.1pt, s: 0.55)
  line((0, 0), (3.0, 0), stroke: (paint: c.ink, thickness: 3pt))
  content((3.0, -0.1), anchor: "north", box(fill: white, inset: 1pt, lab(size: 8.5pt)[板]))
  content((-2.35, 1.55), anchor: "center", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: c.orange)[$u$ が一定]))
  content((2.75, 1.45), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: c.blue)[$w$ が一定]))
})

#solution([6], level: "hyojun", title: [うすい板の縁に、熱が集まる], aim: [小さな変位から、はじめて見る座標のスケール因子を求めること。形に合った座標を選ぶと、解が1つの座標の1次式になることと、縁の近くで流れが強くなるようすを読むこと。], fuda: "16-5, 16-6, 15-9", back: [第5節の直交曲線座標とスケール因子、第6節の曲線座標のラプラシアン、第15巻第9節のフーリエの法則])[
  #plan[
    新しい座標では、まず、$u$ や $w$ を少し変えたときに点がどちらへ、どれだけ動くかを、位置の偏微分で調べます。その長さがスケール因子です。スケール因子がわかれば、勾配とラプラシアンの式がそのまま使えます。

    板の上がどんな $u$、$w$ にあたるかがわかると、$T = T_0 + C w$ が自然な形だとわかります。熱の流れは、温度の下がる向き、つまり $w$ が減る向きです。
  ]
  #solve[
    #strong[(1)]　位置 $bold(r) = ((u^2 - w^2) \/ 2, u w, z)$ を、それぞれの座標で偏微分します。
    $ (partial bold(r)) / (partial u) = (u, w, 0), quad (partial bold(r)) / (partial w) = (-w, u, 0), quad (partial bold(r)) / (partial z) = (0, 0, 1) $
    はじめの2つの内積は $-u w + w u = 0$ で、3つめとの内積も0です。3つの向きはたがいに直交するので、$(u, w, z)$ は直交曲線座標です。

    スケール因子は、それぞれの長さです。
    $ h_u = h_w = sqrt(u^2 + w^2), quad h_z = 1 $
    縁からの距離 $s$ を $u$、$w$ で表します。
    $ s^2 = x^2 + y^2 = ((u^2 - w^2)^2 + 4 u^2 w^2) / 4 = ((u^2 + w^2) / 2)^2 $
    $s = (u^2 + w^2) \/ 2$ なので、$h_u = h_w = sqrt(2 s)$ です。縁では0になり、向きが決まらないので、縁を除きます。

    向きの順は、外積で確かめます。
    $ (partial bold(r)) / (partial u) times (partial bold(r)) / (partial w) = (0, 0, u^2 + w^2) $
    これは $z$ 軸の正の向きなので、単位ベクトルに直すと $bold(e)_u times bold(e)_w = bold(e)_z$ です。
    #kotae[偏微分の3つのベクトルが直交する。$h_u = h_w = sqrt(u^2 + w^2) = sqrt(2 s)$、$h_z = 1$。]

    #strong[(2)]　$w = 0$ のとき、$y = 0$、$x = u^2 \/ 2 >= 0$ で、これは板の上の点です。$u$ をすべての実数で動かすと、板の全体になります（$u > 0$ が上の面、$u < 0$ が下の面、$u = 0$ が縁です）。だから、板の上では $T = T_0 + C times 0 = T_0$ です。

    板の外では $w > 0$ です。曲線座標のラプラシアンの式に、$h_u = h_w = h$、$h_z = 1$ を入れます。$u$ の項と $w$ の項では、面積の因子 $h_w h_z \/ h_u$ と $h_z h_u \/ h_w$ がどちらも1になります。
    $ nabla^2 T = 1 / h^2 ((partial^2 T) / (partial u^2) + (partial^2 T) / (partial w^2)) + (partial^2 T) / (partial z^2) $
    $T = T_0 + C w$ は $w$ の1次式で、$u$ と $z$ によらないので、2階の偏微分はすべて0です。したがって $nabla^2 T = 0$ です。

    熱の流れの密度は、勾配の $bold(e)_w$ 成分 $(1 \/ h_w) partial T \/ partial w$ から求めます。
    $ bold(j) = -kappa / h_w (partial T) / (partial w) bold(e)_w = -(kappa C) / sqrt(2 s) bold(e)_w $
    大きさは $kappa C \/ sqrt(2 s)$ で、縁からの距離の平方根に反比例します。0.10 mm のところと 10 mm のところの比は、$sqrt(10 \/ 0.10) = sqrt(100) = 10$ です。
    #kotae[板の上は $w = 0$ なので $T_0$。$w$ の1次式なので $nabla^2 T = 0$。$abs(bold(j)) = kappa C \/ sqrt(2 s)$ で、10倍。]

    #strong[(3)]　$w$ が一定（$w > 0$）の線では、$u = y \/ w$ を $x$ の式に入れます。
    $ x = y^2 / (2 w^2) - w^2 / 2 $
    これは、右へ開いた放物線です。頂点は $(-w^2 \/ 2, 0)$ で、板の縁を左から包みます。$w = 0$ では、放物線がつぶれて板そのものになります。

    $u$ が一定（$u != 0$）の線では、$w = y \/ u$ を入れます。
    $ x = u^2 / 2 - y^2 / (2 u^2) $
    左へ開いた放物線です。ただし $w >= 0$ なので、$u > 0$ なら $y >= 0$ の側だけ、$u < 0$ なら $y <= 0$ の側だけです。頂点 $(u^2 \/ 2, 0)$ は、板の上にあります。$u = 0$ の線は、$x$ 軸の負の側です。

    熱は $-bold(e)_w$ の向き、つまり $u$ が一定の線にそって、$w$ が減る向きに流れます。$u != 0$ の線は、板に垂直にぶつかって終わります。$w$ が一定の線は、温度が一定の線です。2組の線は、いつも直交します（図2）。
    #zu([2], fig-parab, [$w$ が一定の線（青の破線。温度が一定）と、$u$ が一定の線（橙。熱の流れる線）。$w$ も $u$ も、ほぼ等しい間隔で選んだ。どちらの線も、縁の近くでこみ合う。])
    #kotae[$w$ が一定の線は右へ開いた放物線、$u$ が一定の線は左へ開いた放物線の、上か下の半分。熱は、$u$ が一定の線にそって板へ向かう。図は図2。]

    #strong[(4)]　$s = (u^2 + w^2) \/ 2$ と $x = (u^2 - w^2) \/ 2$ の差をとると、$u^2$ が消えて $w^2 = s - x$ です。$x = s cos phi$ と、半角の公式 $1 - cos phi = 2 sin^2 (phi \/ 2)$ を使います。
    $ w^2 = s (1 - cos phi) = 2 s sin^2 phi / 2 $
    $0 <= phi <= 2 pi$ では $sin(phi \/ 2) >= 0$ です。$w >= 0$ なので、平方根をとって $w = sqrt(2 s) sin(phi \/ 2)$ です。

    板の上では、縁からの距離は $s = x$ です。熱は両方の面から垂直に入るので、奥行き 1 m あたりでは、$kappa C \/ sqrt(2 x)$ を $x$ で積分して2倍します。縁で被積分関数が限りなく大きくなるので、$x = epsilon$ から積分し、$epsilon$ を0に近づけます。
    $ 2 integral_epsilon^L (kappa C) / sqrt(2 x) dif x = 2 kappa C (sqrt(2 L) - sqrt(2 epsilon)) -> 2 kappa C sqrt(2 L) $
    縁の近くの $epsilon$ までの部分に入る熱流は $2 kappa C sqrt(2 epsilon)$ で、幅を狭くすると0に近づきます。密度は大きくなっても、入る熱は有限です。
    #kotae[$w^2 = s - x = 2 s sin^2 (phi \/ 2)$ から示せる。入る熱は、奥行き 1 m あたり、1秒あたり $2 kappa C sqrt(2 L)$。]
  ]
  #verify(
    unit: [$x$ が m なので、$u$、$w$ の単位は $"m"^(1 \/ 2)$、$C$ の単位は $"K/m"^(1 \/ 2)$ です。$kappa C \/ sqrt(s)$ は（W/(m·K)）×（K/m）で W/m²、$kappa C sqrt(L)$ は W/m（奥行き 1 m あたりの熱の流れ）となり、どちらも合います。],
    limit: [縁から遠い板のすぐ上（$y$ が $x$ よりずっと小さいところ）では、$u approx sqrt(2 x)$、$w = y \/ u approx y \/ sqrt(2 x)$ です。温度は $T_0 + C y \/ sqrt(2 x)$ と、板からの高さ $y$ の1次式になります。広い平らな板のそばの温度と、同じ形です。],
    number: [縁を囲む半径 $L$ の円筒の面から入る熱も調べます。積分 $integral_0^(2 pi) sin(phi \/ 2) dif phi = 4$ を使います。$s = L$ での $kappa partial T \/ partial s = kappa C sin(phi \/ 2) \/ sqrt(2 L)$ に、奥行き 1 m あたりの面積 $L dif phi$ をかけて足し合わせると、$4 kappa C L \/ sqrt(2 L) = 2 kappa C sqrt(2 L)$ です。板に入る熱と一致し、途中で熱が消えていないことがわかります。],
  )
  #pitfall[
    #slip([(2) で、ラプラシアンを $partial^2 T \/ partial u^2 + partial^2 T \/ partial w^2$ とし、$1 \/ h^2$ を落とす], [$u$ を1増やしたときに点が動く距離は、1ではなく $h$ です。], [この問題の $T$ では、どちらも0になるので気づけません。$w^2$ で試すと、落とした式では2ですが、正しい値は $2 \/ h^2 = 1 \/ s$ です。$w^2 = s - x$ のラプラシアンを円筒座標と直交座標で計算すると、$1 \/ s$ になります。])
    #slip([(2) で、熱の流れの密度の大きさを $kappa partial T \/ partial w = kappa C$ とする], [勾配の成分は、スケール因子で割ったものです。], [場所によらない値になり、縁に熱が集まりません。単位も W/m² になりません。])
    #slip([(4) で、縁で密度が限りなく大きくなるから、入る熱も限りなく大きいとする], [大きくなり方が、距離の平方根の逆数なので、積分は有限です。], [縁から $epsilon$ までの部分に入る熱流 $2 kappa C sqrt(2 epsilon)$ は、$epsilon$ が100分の1になると10分の1になり、0に近づきます。])
  ]
  #further[
    板がなければ、この形の温度はありえません。$T_0 + C sqrt(2 s) sin(phi \/ 2)$ を、縁のまわりになめらかに1周のばすと、$phi$ が $2 pi$ 増えて $sin(phi \/ 2)$ の符号が変わり、同じ点で値が合わないからです。同じ平方根の形は、導体の板の縁の電場にも現れます（第25巻第13節「等角写像」）。
  ]
]
