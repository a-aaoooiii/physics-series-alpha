#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：管の輪を流れる電流（幅あたり）の分布 u/(1+u²)^{5/2}（u = z/b）。いちばん大きいのは u = ±1/2
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.35
  let sy = 3.6
  let st = (paint: c.sub, thickness: 0.5pt)
  let f(u) = u / calc.pow(1 + u * u, 2.5)
  line((-3.1 * sx, 0), (3.2 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.36 * sy), (0, 0.4 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.2 * sx + 0.07, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  content((0, 0.4 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[幅あたりの電流])
  for (k, tx) in ((-2, [$-2 b$]), (2, [$2 b$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, if k > 0 { -0.14 } else { 0.14 }), anchor: if k > 0 { "north" } else { "south" }, lab(size: 8pt, fill: c.sub, tx))
  }
  for (k, tx) in ((-0.5, [$-b \/ 2$]), (0.5, [$b \/ 2$])) {
    line((k * sx, 0), (k * sx, f(k) * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    content((k * sx, if k > 0 { -0.14 } else { 0.14 }), anchor: if k > 0 { "north" } else { "south" }, lab(size: 8pt, fill: c.sub, tx))
  }
  fplot(f, -3, 3, sx: sx, sy: sy, n: 160, stroke: (paint: c.orange, thickness: 1.4pt))
  content((1.15 * sx, 0.24 * sy), anchor: "west", lab(size: 8.5pt, fill: c.orange)[上の輪：反時計回り])
  content((-1.15 * sx, -0.24 * sy), anchor: "east", lab(size: 8.5pt, fill: c.orange)[下の輪：時計回り])
})

#solution([2], level: "hatten", title: [銅の管を落ちる磁石の速さ], aim: [広がった導体を細い輪に分け、輪ごとの電流と熱を足し合わせること。エネルギーの出入りから、直接は計算しにくい力を求めること。], fuda: "20-2, 20-4, 20-5, 19-10", back: [第2節のファラデーの法則、第4節のレンツの法則とブレーキのエネルギー、第5節の磁束とベクトルポテンシャルの循環、第19巻第10節の磁気双極子のベクトルポテンシャル])[
  #plan[
    管を、幅 $dif z$ の輪が積み重なったものとみます。輪1つなら、磁束の変わり方から起電力、抵抗から電流が求まります。磁束は、磁場を面の上で積分するより、ベクトルポテンシャルを輪にそって1周するほうが、輪の上で一定なので短く済みます。

    力は、輪ごとの力を足す代わりに、エネルギーから求めます。磁石が失うエネルギーが、すべて管の熱になるからです。輪ごとの熱を足し合わせ、力の仕事率と等しいとおきます。
  ]
  #solve[
    #strong[(1)]　#strong[輪を通る磁束]。上から見て反時計回りを、輪をたどる正の向きとします。右ねじの関係から、上向きに通る磁束が正です。

    高さ $z$ の輪の上の点は、磁石から $r = sqrt(b^2 + z^2)$ だけ離れています。$bold(m)$ は軸の向きなので、$bold(m) times hat(bold(r))$ の大きさは、$m$ に、$hat(bold(r))$ の軸に垂直な成分 $b \/ r$ をかけたもので、向きは反時計回りです。ベクトルポテンシャルの大きさは
    $ A = mu_0 / (4 pi) (m b \/ r) / r^2 = mu_0 / (4 pi) (m b) / (b^2 + z^2)^(3 \/ 2) $
    で、輪の上のどこでも同じです。磁束は $bold(A)$ の循環なので、これに輪の長さ $2 pi b$ をかけたものです。
    $ Phi(z) = 2 pi b A = (mu_0 m b^2) / (2 (b^2 + z^2)^(3 \/ 2)) $

    #strong[起電力]。磁石が速さ $v$ で下がると、止まっている輪の、磁石から測った高さ $z$ は $upright(d) z \/ upright(d) t = v$ で増えます。起電力は
    $ cal(E) = -(dif Phi) / (dif t) = -v (dif Phi) / (dif z) = (3 mu_0 m b^2 z v) / (2 (b^2 + z^2)^(5 \/ 2)) $
    です。最後の等号では、$(b^2 + z^2)^(-3 \/ 2)$ の微分が $-3 z (b^2 + z^2)^(-5 \/ 2)$ であることを使いました。

    #strong[電流]。輪の長さは $2 pi b$、断面積は $h dif z$ なので、輪の抵抗は $2 pi b \/ (sigma h dif z)$ です。割り算すると
    $ dif I = cal(E) times (sigma h dif z) / (2 pi b) = (3 mu_0 sigma h m b v) / (4 pi) z / (b^2 + z^2)^(5 \/ 2) dif z $
    です。$z > 0$（磁石より上）では正なので反時計回り、$z < 0$（下）では時計回りです（図2）。レンツの法則で読むと、上の輪では上向きの磁束が減るので、それを補う反時計回り、下の輪では増えるので、それを弱める時計回りになります。

    #zu([2], fig2, [輪の幅あたりの電流 $dif I \/ upright(d) z$ の分布。磁石の真横（$z = 0$）では0で、$z = plus.minus b \/ 2$ でいちばん大きい。遠くでは $1 \/ z^4$ で弱まるので、熱が出るのは、ほとんどが磁石のすぐ近くの管。])

    #kotae[大きさは $3 mu_0 sigma h m b v abs(z) dif z \/ {4 pi (b^2 + z^2)^(5 \/ 2)}$。上の輪は反時計回り、下の輪は時計回り。]

    #strong[(2)]　#strong[輪で出る熱]。1つの輪で1秒あたりに出る熱は、起電力の2乗を抵抗で割ったものです。
    $ dif P = cal(E)^2 times (sigma h dif z) / (2 pi b) = (9 mu_0^2 m^2 b^4 z^2 v^2) / (4 (b^2 + z^2)^5) times (sigma h dif z) / (2 pi b) = (9 mu_0^2 m^2 sigma h b^3 v^2) / (8 pi) z^2 / (b^2 + z^2)^5 dif z $

    #strong[管全体で足す]。管は長いので、$z$ を $-infinity$ から $infinity$ まで積分します。分母を簡単にするため、$z = b tan theta$ とおきます。$b^2 + z^2 = b^2 \/ cos^2 theta$、$dif z = b dif theta \/ cos^2 theta$ なので
    $ integral_(-infinity)^infinity z^2 / (b^2 + z^2)^5 dif z &= integral_(-pi \/ 2)^(pi \/ 2) (b^2 sin^2 theta) / (cos^2 theta) times (cos^10 theta) / b^10 times (b dif theta) / (cos^2 theta) \
      &= 1 / b^7 integral_(-pi \/ 2)^(pi \/ 2) sin^2 theta cos^6 theta dif theta = (5 pi) / (128 b^7) $
    です。管全体で1秒あたりに出る熱 $P$ は、これに前の係数をかけたものです。
    $ P = (9 mu_0^2 m^2 sigma h b^3 v^2) / (8 pi) times (5 pi) / (128 b^7) = (45 mu_0^2 m^2 sigma h) / (1024 b^4) v^2 $

    #strong[エネルギーから力へ]。管が磁石を上向きに押す力の大きさを $F$ とします。この力は1秒あたり $F v$ のエネルギーを磁石から奪います。管は止まっていて、渦電流のつくる磁場のエネルギーも無視しているので、奪われたエネルギーの行き先は熱だけです。$F v = P$ とおき、$v$ で割ると
    $ F = k v, quad k = (45 mu_0^2 m^2 sigma h) / (1024 b^4) $
    です。力は、速さに比例します。

    #kotae[上向きに $F = 45 mu_0^2 m^2 sigma h v \/ (1024 b^4)$。速さに比例する。]

    #strong[(3)]　#strong[落ちる時間]。速さ 1.0 m/s で 0.42 N なので、$k = 0.42$~kg/s です。磁石の運動方程式は、下向きを正として
    $ m_0 (dif v) / (dif t) = m_0 g - k v $
    です。これは速さに比例する抵抗力のある落下で、速さは、目安の時間 $m_0 \/ k$ で一定の値（終端速度）$v_infinity = m_0 g \/ k$ に近づきます。数値では
    $ m_0 / k = (8.5 times 10^(-3)) / 0.42 approx 0.020 "s", quad v_infinity = (8.5 times 10^(-3) times 9.8) / 0.42 approx 0.20 "m/s" $
    です。0.020 s のあいだに進む距離は、終端速度で進んだとしても 4 mm なので、1.0 m のほとんどを終端速度で落ちるとみてよく、かかる時間はおよそ
    $ 1.0 / 0.20 = 5.0 "s" $
    です。管がなければ $sqrt(2 times 1.0 \/ 9.8) approx 0.45$~s なので、およそ11倍の時間がかかります。

    #colbreak()
    #strong[渦電流のつくる磁場]。管の中の誘導電場は、磁石の磁場の大きさを $B$ として $v B$ の程度です。電流密度は $sigma v B$、厚さ $h$ の層を面電流とみなした面電流密度は $sigma h v B$ の程度で、それがつくる磁場は $mu_0 sigma h v B$ の程度です。磁石の磁場 $B$ との比は
    $ mu_0 sigma h v_infinity approx 4 pi times 10^(-7) times 6.0 times 10^7 times 1.0 times 10^(-3) times 0.20 approx 0.015 $
    で、1よりずっと小さく、無視してよかったことがわかります。

    #strong[大きさを2倍にする]。同じ材料なら、磁気モーメントも質量も体積に比例し、どちらも8倍です。$k$ は $m^2 h \/ b^4$ に比例するので $8^2 times 2 \/ 2^4 = 8$ 倍です。$v_infinity = m_0 g \/ k$ の分子も分母も8倍になり、終端速度は変わりません。

    #kotae[およそ 5.0 s（管がなければ 0.45 s）。渦電流の磁場は磁石の磁場の 0.015 倍ほどで、無視してよい。大きさを2倍にしても、一定になったときの速さは同じ（1倍）。]
  ]
  #verify(
    unit: [$mu_0 m \/ b^3$ は磁場の単位 T をもつので、$k$ の単位は、$sigma h b^2$ の単位 S·m² に T² をかけたものです。S $=$ A/V、T $=$ V·s/m² を入れると、V·A·s²/m² $=$ J·s/m² $=$ N·s/m $=$ kg/s となり、$k v$ は力の単位をもちます。],
    limit: [$sigma -> 0$（電気を通さない管）や $b -> infinity$（広い管）では $k -> 0$ で、力がなくなり、自由落下に戻ります。$v = 0$ では力も0です。渦電流のブレーキは、磁石を完全に止めて支えることはできません。],
    number: [与えた数値を $k$ の式に入れると $k = 0.416$~kg/s で、問題文の 0.42 N と合います。磁石の近くの磁場は、軸の上で 1 cm 離れた点で $mu_0 m \/ (2 pi b^3) = 0.20$~T と、強い小さな磁石らしい大きさです。],
    other: [輪ごとの力を直接足しても、同じ $k$ になります。輪の電流 $dif I$ が磁石から受ける力は、上向きを正として $dif I times upright(d) Phi \/ upright(d) z$ です。磁石が受けるのは、その反作用 $-(dif I) times upright(d) Phi \/ upright(d) z = cal(E) dif I \/ v$ で、足すと $P \/ v$ です。],
  )
  #pitfall[
    #slip([磁束を、軸の上の磁場 $mu_0 m \/ (2 pi abs(z)^3)$ に面積 $pi b^2$ をかけて求める], [輪の内側の磁場を一様とみなせるのは、$abs(z)$ が $b$ よりずっと大きいときだけです。熱の8割あまりは、$abs(z)$ が $b$ より小さいところで出ます。], [$z = 0$ で磁束が限りなく大きくなり、熱の積分も無限大になります。])
    #v(1em)
    #slip([上の輪と下の輪で電流が逆向きなので、力も打ち消し合うとする], [力は、電流の向きと、$upright(d) Phi \/ upright(d) z$ の符号の積で決まります。上と下では、その両方が逆なので、力はどちらも磁石に上向きです。], [力が0なら磁石はエネルギーを失わないのに、管では熱が出ていることになります。])
    #v(1em)
    #slip([磁石より下の輪（または上の輪）だけで積分する], [近づかれる輪も、遠ざかられる輪も、同じだけ熱を出します（$z^2$ の関数なので）。], [$k$ が半分の 0.21 kg/s になり、終端速度は 0.40 m/s、時間は 2.5 s になります。図2の左右の山の大きさが同じことを見ると気づけます。])
  ]
  #v(1em)
  #further[
    比 $mu_0 sigma h v_infinity$ に終端速度の式を入れると、$sigma$ と $h$ が消えます。よく電気を通す厚い管ほど磁石は遅くなり、比は変わらないのです。渦電流のつくる磁場が無視できず、電流が導体の表面に集まるようすは、第24巻第7節「導体中の電磁波」で扱います。
  ]
]
