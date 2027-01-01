#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1(a)：軸の向きから見た図（z 軸の正の側から）。磁場は紙面の裏から表。電子（q < 0）は、軸から s0 の点で φ の増える向きに回り始め、
// 半径 s0/2 の円を反時計回りに回って軸 O を通る。3つの s0（向きも違う）。
#let fig1a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let cir(ang, s0, col) = {
    let ctr = (0.5 * s0 * calc.cos(ang), 0.5 * s0 * calc.sin(ang))
    // 出発点から半周（反時計回り）は実線、残りは破線
    arc(ctr, start: ang, stop: ang + 180deg, radius: 0.5 * s0, anchor: "origin", stroke: (paint: col, thickness: 1.2pt))
    arc(ctr, start: ang + 180deg, stop: ang + 360deg, radius: 0.5 * s0, anchor: "origin", stroke: (paint: col, thickness: 0.6pt, dash: "dashed"))
    let p = (s0 * calc.cos(ang), s0 * calc.sin(ang))
    circle(p, radius: 0.055, fill: col, stroke: none)
    arr(p, (p.at(0) - 0.55 * calc.sin(ang) * s0 / 1.5, p.at(1) + 0.55 * calc.cos(ang) * s0 / 1.5), color: c.red, w: 1pt, s: 0.5)
  }
  circle((0, 0), radius: 1.75, fill: c.green.lighten(92%), stroke: (paint: c.orange, thickness: 1pt))
  for (x, y) in ((-1.1, 1.0), (-0.45, 1.45), (-1.4, 0.2), (1.35, -0.75), (0.2, -1.5)) {
    circle((x, y), radius: 0.07, fill: white, stroke: (paint: c.green, thickness: 0.7pt))
    circle((x, y), radius: 0.02, fill: c.green, stroke: none)
  }
  cir(0deg, 1.5, c.blue)
  cir(0deg, 0.8, c.purple)
  cir(215deg, 1.2, c.ink)
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((-0.04, 0.3), anchor: "south-east", lab(size: 8pt)[軸])
  line((0, 0), (1.5, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((1.12, -0.05), anchor: "north", lab(size: 8pt, fill: c.sub)[$s_0$])
})
// 図1(b)：横から見た図。中では s = s0 |cos(πz/2z_f)|
#let fig1b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let zf = 3.6
  let top = 1.35
  rect((0, 0), (4.9, top), fill: c.green.lighten(92%), stroke: none)
  line((0, top), (4.9, top), stroke: (paint: c.orange, thickness: 1.2pt))
  line((-1.3, 0), (5.2, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.26, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  line((0, 0), (0, top + 0.35), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, top + 0.4), anchor: "south", lab(size: 8pt, fill: c.sub)[$s$])
  for (s0, col) in ((1.05, c.blue), (0.7, c.ink), (0.35, c.purple)) {
    line((-1.2, s0), (0, s0), stroke: (paint: col, thickness: 1pt))
    curve(t => (t, s0 * calc.abs(calc.cos(90deg * t / zf))), 0, 4.8, n: 96, stroke: (paint: col, thickness: 1pt))
  }
  circle((zf, 0), radius: 0.06, fill: c.red, stroke: none)
  content((zf, -0.1), anchor: "north", lab(size: 8pt, fill: c.red)[$z_f$])
  content((0, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[入口])
  content((3.6, top - 0.1), anchor: "north", lab(size: 8pt, fill: c.green)[一様な磁場 $B$])
  content((-0.68, 1.12), anchor: "south", lab(size: 8pt)[磁場なし])
})

#solution([1], level: "hatten", title: [軸対称な磁場は、電子のレンズになる], aim: [力の式から「運動のあいだ変わらない量」を見つけ、それを使って、途中の複雑な区間を解かずに運動を決めること。軸の近くの1次の近似で、レンズのはたらきを1本の方程式にまとめること。], fuda: "19-2, 19-6, 19-9, 5-4", back: [第2節のサイクロトロン運動、第6節の軸の近くの小さな円筒、第9節の磁束、第5巻第4節の角運動量とトルク])[
  #plan[
    角運動量を変えるのはトルクです。$z$ 軸のまわりのトルクは、力の $bold(e)_phi$ 成分だけで決まります。この成分を、磁束 $Phi(s, z)$ の変わり方と見比べると、変わらない量が見つかります。

    (2) は、入口の区間を細かく追わずに、(1) の量だけで、入った直後の「回る向きの速さ」を決めます。あとは一様な磁場の中の円運動です。(3) は、(1) の量で角速度を消して、軸からの距離だけの方程式にします。
  ]
  #solve[
    #strong[(1)]　粒子の速度を、軸から遠ざかる向き、軸のまわりを回る向き、軸の向きの成分に分けて $(v_s, v_phi, v_z)$ と書きます。磁場は $B_phi = 0$ なので $(B_s, 0, B_z)$ です。$bold(e)_z times bold(e)_s = bold(e)_phi$、$bold(e)_s times bold(e)_z = -bold(e)_phi$ から、磁場からの力の $bold(e)_phi$ 成分は次のようになります。
    $ F_phi = q (v_z B_s - v_s B_z) $

    角運動量の $z$ 成分を変えるのは、トルクの $z$ 成分です。力の $bold(e)_s$ 成分は軸のほうを、$bold(e)_z$ 成分は軸と平行な向きを向くので、$z$ 軸のまわりに回そうとするのは $F_phi$ だけです。軸からの距離は $s$ なので、次の式になります。
    $ (dif L_z) / (dif t) = s F_phi = q s (v_z B_s - v_s B_z) $

    次に、$Phi$ の変わり方を調べます。$z$ を変えずに $s$ を $dif s$ だけ増やすと、面積 $2 pi s dif s$ の細い輪の分だけ磁束が増えます。
    $ (partial Phi) / (partial s) = 2 pi s B_z $

    $s$ を変えずに $z$ を変えるときは、半径 $s$、高さ $dif z$ の薄い円筒を考えます。磁場には湧き出しがないので、円筒の表面から外へ出る磁場の流束は、合わせて0です。上の面から $Phi(s, z + dif z)$ が出て、下の面から $Phi(s, z)$ が入り、側面から $B_s times 2 pi s dif z$ が出ます。
    $ Phi(s, z + dif z) - Phi(s, z) + 2 pi s B_s dif z = 0, quad "つまり" quad (partial Phi) / (partial z) = -2 pi s B_s $

    粒子が動くと、$s$ は $v_s$、$z$ は $v_z$ の割合で変わります。粒子の位置での $Phi$ が変わる割合は、2つの変化の和です。
    $ (dif Phi) / (dif t) = (partial Phi) / (partial s) v_s + (partial Phi) / (partial z) v_z = 2 pi s (v_s B_z - v_z B_s) $

    右辺のかっこの中は、$upright(d) L_z \/ upright(d) t$ の式のかっこの中の符号を変えたものです。したがって
    $ (dif L_z) / (dif t) = -q / (2 pi) (dif Phi) / (dif t), quad "つまり" quad dif / (dif t) (L_z + (q Phi) / (2 pi)) = 0 $
    です。磁場が場所でどう変わっていても、この量は変わりません。

    #kotae[$L_z + q Phi \/ (2 pi)$ が、運動のあいだ変わらない。]

    #strong[(2)]　はじめ、磁場のないところでは $Phi = 0$ です。粒子は軸に平行に進んでいるので、回る向きの速度はなく、$L_z = 0$ です。変わらない量の値は0と決まります。

    ソレノイドに入った直後、粒子はまだ軸から $s_0$ のところにいます。そこでの円を貫く磁束は $Phi = pi s_0^2 B$ です。回る向きの速度を $v_phi$ とすると、$L_z = m s_0 v_phi$ なので
    $ m s_0 v_phi + q / (2 pi) times pi s_0^2 B = 0, quad "つまり" quad v_phi = -(q B s_0) / (2 m) $
    です。回っていなかった粒子が、磁場に入ると回り始めます。入口では流線が軸へ集まるように曲がっていて（$B_s != 0$）、軸の向きの速度と $B_s$ から、回す向きの力を受けるからです。

    中では磁場が一様なので、軸の向きには速さ $v$ のまま進み、軸に垂直な面の中では等速円運動をします。円運動の速さは $abs(v_phi)$ なので、円の半径 $r$ は次のとおりです。
    $ r = (m abs(v_phi)) / (abs(q) B) = m / (abs(q) B) times (abs(q) B s_0) / (2 m) = s_0 / 2 $

    円の中心の位置は、力の向きで決まります。入った直後の速度の、軸に垂直な成分は $v_phi bold(e)_phi$ だけなので、力は $q v_phi B bold(e)_phi times bold(e)_z = q v_phi B bold(e)_s$ です。その成分は
    $ q v_phi B = -(q^2 B^2 s_0) / (2 m) < 0 $
    で、$q$ の符号によらず、軸へ向かいます。中心は、粒子から軸へ向かって $s_0 \/ 2$ のところ、つまり粒子と軸のちょうどまん中にあります。半径も $s_0 \/ 2$ なので、この円は軸を通ります（図1(a)）。

    #zu([1], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 10mm, row-gutter: 5pt, align: center + bottom,
        fig1a, fig1b,
        [(a) 磁場が手前を向くように見た図], [(b) 横から見た図],
      )
    }, [ソレノイドに入った電子の運動。(a) どの電子も、入った点（丸印）と軸を結ぶ線分を直径とする円を描き、半周で軸を通る（赤は、入った直後の、軸に垂直な速度）。(b) 軸からの距離 $s$。$s_0$ が違っても、同じ $z_f$ で0になる。])

    入った点から円の上を半周すると、直径の反対側の端、つまり軸に着きます。1周の時間 $2 pi m \/ (abs(q) B)$ は円の大きさによらないので、半周の時間は、どの粒子でも $pi m \/ (abs(q) B)$ です。そのあいだに軸の向きに進む距離は
    $ z_f = (pi m v) / (abs(q) B) $
    で、$s_0$ を含みません。どの粒子も、入口から $z_f$ のところで軸を通ります。

    数値を入れます。1.0 keV は $1.6 times 10^(-16)$~J なので、電子の速さは次のとおりです。
    $ v = sqrt((2 times 1.6 times 10^(-16)) / (9.1 times 10^(-31))) = sqrt(3.52 times 10^14) = 1.88 times 10^7 "m/s" $
    $ z_f = (3.14 times 9.1 times 10^(-31) times 1.88 times 10^7) / (1.6 times 10^(-19) times 1.0 times 10^(-2)) approx 3.4 times 10^(-2) "m" $

    #kotae[中では、軸を通る半径 $s_0 \/ 2$ の円を描きながら、速さ $v$ で軸の向きに進む（らせん）。\ 入口から $z_f = pi m v \/ (abs(q) B)$ で軸を通り、$s_0$ によらない。3.4 cm。]

    #strong[(3)]　軸の近くでは、円を貫く磁束を $Phi approx pi s^2 B(z)$ とみなせます（$s$ について2次までの近似）。$L_z$ は、角速度を $omega$ とすると $m s^2 omega$ です。粒子は磁場のないところから軸に平行に入ってきたので、(1) の量は0です。
    $ m s^2 omega + q / (2 pi) times pi s^2 B = 0, quad "つまり" quad omega = -(q B(z)) / (2 m) $
    角速度は、そのときいる高さの磁場だけで決まります。

    次に、軸から遠ざかる向きの運動方程式を書きます。極座標の加速度の式から、この向きの加速度は $upright(d)^2 s \/ upright(d) t^2 - s omega^2$ です。力は、$B_phi = 0$ と $v_phi = s omega$ から $q v_phi B = q s omega B$ です。
    $ m ((dif^2 s) / (dif t^2) - s omega^2) = q s omega B $

    $omega = -q B \/ (2 m)$ を入れて整理します。
    $ (dif^2 s) / (dif t^2) = s ((q^2 B^2) / (4 m^2) - (q^2 B^2) / (2 m^2)) = -((q B) / (2 m))^2 s $

    $z$ は一定の速さ $v$ で増えるので、$dif z = v dif t$ です。時刻での微分は $z$ での微分の $v$ 倍になり、2回の微分では $v^2$ 倍です。両辺を $v^2$ で割ると、軸の近くでの $s$ の方程式になります。
    $ (dif^2 s) / (dif z^2) = -((q B(z)) / (2 m v))^2 s $

    右辺の係数は $q B$ の2乗なので、$q$ の符号を変えても、$B$ の向きを変えても同じです。磁場が粒子を回す向きは、$q B$ の符号で決まります。軸へ引く力は、その回る速さと $B$ の積で決まるので、符号が2回かかって、いつも軸へ向かいます。磁場が0のところでは右辺は0で、軸から遠ざける向きになることはありません。

    最後に、円電流のレンズです。軸の上の磁場は、半径を $R$、中心の磁場を $B_0$ とすると
    $ B(z) = B_0 / (1 + z^2 \/ R^2)^(3\/2) $
    です（$mu_0 I R^2 \/ (2 (R^2 + z^2)^(3\/2))$ を、$z = 0$ の値 $B_0 = mu_0 I \/ (2 R)$ で書き直しました）。磁場は、中心から $R$ の数倍離れると、ほとんど0です。

    $s$ がほとんど変わらないとみなせる短いあいだに、傾き $upright(d) s \/ upright(d) z$ がどれだけ変わるかを求めます。入ってくるときの傾きは0なので、方程式の両辺を、$s = s_0$ のままにして $z$ で積分すると、通りぬけたあとの傾きは
    $ (dif s) / (dif z) = -s_0 ((q B_0) / (2 m v))^2 integral_(-infinity)^infinity (dif z) / (1 + z^2 \/ R^2)^3 = -s_0 ((q B_0) / (2 m v))^2 (3 pi R) / 8 $
    です（$z = R u$ とおきました）。

    磁場を通りぬけた粒子は、まっすぐ進みます。軸からの距離が $s_0$ で、傾きが $-s_0 \/ f$ なら、$f$ だけ進んだところで軸を通ります。上の式から
    $ 1 / f = ((q B_0) / (2 m v))^2 (3 pi R) / 8 $
    で、ここでも $s_0$ は消えます。数値は、$2 m v = 3.42 times 10^(-23)$~kg·m/s を使って
    $ (abs(q) B_0) / (2 m v) = (1.6 times 10^(-19) times 4.0 times 10^(-3)) / (3.42 times 10^(-23)) approx 18.7 space "m"^(-1), quad 1 / f approx 18.7^2 times 0.0118 approx 4.1 space "m"^(-1) $
    なので、$f approx 0.24$~m です（$3 pi R \/ 8 = 0.0118$~m）。円電流の半径 1.0 cm よりずっと長いので、近くを通るあいだに $s$ が変わらないとみなしたことと合っています。

    #kotae[$upright(d)^2 s \/ upright(d) z^2 = -(q B(z) \/ (2 m v))^2 s$。係数が $q B$ の2乗なので、電荷の符号にも磁場の向きにもよらず、軸へ集まる。円電流では、中心から約 24 cm 先で軸を通る。]
  ]
  #verify(
    unit: [$q Phi$ の単位は、$"T" = "kg/(C" dot "s)"$ から $"C" times "kg/(C" dot "s)" times "m"^2 = "kg" dot "m"^2"/s"$ で、角運動量と同じです。$q B \/ (m v)$ は $1"/m"$ なので、$z_f$ は m、$1 \/ f$ は $(1"/m")^2 times "m" = 1"/m"$ です。],
    limit: [$B -> 0$ では、$z_f -> infinity$、$f -> infinity$ で、粒子は軸に平行なまま進みます。(3) の方程式で $B$ を一定にすると、解は $s = s_0 cos(q B z \/ (2 m v))$ で、はじめて0になるのは $q B z \/ (2 m v) = pi \/ 2$（大きさで）、つまり $z = pi m v \/ (abs(q) B)$ です。(2) の答えに戻ります。],
    number: [(2) で $v_z approx v$ としてよいのは、回る速さ $abs(q) B s_0 \/ (2 m)$ が $v$ よりずっと小さいときです。$s_0 = 1.0$~mm なら、比は $abs(q) B s_0 \/ (2 m v) approx 0.047$ で、軸の向きの速さが減る割合は、その2乗の半分の約 0.1% です。],
  )
  #pitfall[
    #slip([(2) で「速度と磁場が平行だから力を受けず、まっすぐ進む」とする], [中では平行ですが、入口では流線が曲がっていて、軸から離れた粒子は $B_s$ を横切ります。], [中で $L_z = 0$、$Phi = pi s_0^2 B$ となり、(1) の変わらない量が、磁場に入る前の0と合わないことで気づけます。])
    #slip([円の半径を $m v \/ (abs(q) B)$ とする], [円運動の速さは、速度のうち磁場に垂直な成分です。軸の向きの速さ $v$ は、らせんの進む速さになります。], [この式では、(2) の数値で半径が約 1.1 cm になり、$s_0$ によらなくなります。軸のすぐそばを進む粒子が、急に 1 cm の円を描くのは不自然です。半周の時間は同じなので、$z_f$ の値だけでは気づけません。])
    #slip([(3) で、軸のまわりの角速度を $-q B \/ m$ とする], [これは、円の中心のまわりを回る角速度です。円は軸を通るので、軸から見た角速度はその半分です。], [$s omega^2$ と $q s omega B \/ m$ がちょうど打ち消し合い、$upright(d)^2 s \/ upright(d) z^2 = 0$ で集まらなくなります。(2) と食いちがうことで気づけます。])
  ]
  #further[
    電子顕微鏡では、コイルの磁場をこのように使って電子を集めます。$Phi = 2 pi s A_phi$（円にそった $bold(A)$ の循環）なので、(1) の量は $s (m v_phi + q A_phi)$ と書けます。かっこの中のように、運動量に $q bold(A)$ を足した組み合わせは、量子力学で主役になります（第41巻第9節「磁場中の荷電粒子」）。
  ]
]
