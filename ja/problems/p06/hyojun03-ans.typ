#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：らせんで落ちる衛星の速度と力（内向きの傾きを大きく誇張）
#let fig-drag = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let tilt = 20deg
  // (a) 速度の分け方。衛星は軌道のいちばん上、反時計回り。e_φ は左向き、e_r は上向き
  let R = 3.0
  line(..range(31).map(i => { let t = 62deg + 62deg * i / 30; (R * calc.cos(t), -R + R * calc.sin(t)) }), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((1.5, -0.55), anchor: "west", lab(size: 8pt, fill: c.sub)[円])
  let V = (-2.6, -2.6 * calc.tan(tilt))
  line((-2.6, 0), V, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((0, V.at(1)), V, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  arr((0, 0), (0, V.at(1)), color: c.red, w: 1.3pt)
  arr((0, 0), (-2.6, 0), color: c.blue, w: 1.3pt)
  arr((0, 0), V, color: c.ink, w: 1.5pt)
  circle((0, 0), radius: 0.075, fill: c.orange, stroke: none)
  content((0.05, 0.12), anchor: "south", lab(size: 8pt, fill: c.orange)[衛星])
  content((-1.6, 0.1), anchor: "south", lab(fill: c.blue)[$r phi' bold(e)_phi$])
  content((0.1, -0.95), anchor: "west", lab(fill: c.red)[$r' bold(e)_r$])
  content((V.at(0) - 0.08, V.at(1)), anchor: "east", lab[$bold(v)$])
  content((-1.2, -2.5), anchor: "north", lab(size: 8pt)[(a) 速度])
  // (b) 力の、進む向きの成分
  let ox = 6.6
  let u = (-calc.cos(tilt), -calc.sin(tilt))
  let F = 2.3
  let at(s) = (ox + s * u.at(0), s * u.at(1))
  line(at(-1.0), at(2.5), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content(at(2.55), anchor: "east", lab(size: 8pt, fill: c.sub)[進む向き])
  let s = F * calc.sin(tilt)
  line((ox, -F), at(s), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  arr((ox, 0), (ox, -F), color: c.green, w: 1.3pt)
  content((ox + 0.1, -1.7), anchor: "west", lab(fill: c.green)[引力 $G M m \/ r^2$])
  arr((ox, 0), at(s), color: c.green, w: 1.7pt, s: 0.5)
  content((ox - 0.62, 0.02), anchor: "south", lab(fill: c.green)[$2 D$])
  arr((ox, 0), at(-s / 2), color: c.red, w: 1.7pt, s: 0.45)
  content((ox + 0.32, -0.02), anchor: "north-west", lab(fill: c.red)[抵抗力 $D$])
  circle((ox, 0), radius: 0.075, fill: c.orange, stroke: none)
  content((ox - 0.4, -2.5), anchor: "north", lab(size: 8pt)[(b) 力])
})

#solution([3], level: "hyojun", title: [抵抗を受けると速くなる衛星], aim: [仕事率からエネルギーの減り方を出し、速さと半径の変わり方に直すこと。速さが増える原因を、速度と力の向きから言い当てること。], fuda: "6-2, 6-4, 4-11", back: [第6巻第2節の全エネルギー、第4節の極座標の速度、第4巻第11節の仕事率])[
  #plan[
    抵抗力は小さいので、軌道はいつも円とみなせます。すると、$E$ が決まれば $r$ も $v$ も決まります。そこで、まず抵抗力の仕事率から $E$ の減り方を求め、それを $v$ と $r$ の変わり方に読みかえます。

    (3) では、同じ結果を力から見なおします。衛星は内側へ落ちながら回っているので、速度は接線の向きからわずかに傾きます。引力は中心を向いているので、傾いた速度に対しては、進む向きの成分をもちます。
  ]
  #solve[
    #strong[(1)]　力の仕事率は、力の、進む向きの成分に、速さをかけたものです。抵抗力は速度と逆向きなので、仕事率は $-D v$ です。保存力でない力が仕事をした分だけ、力学的エネルギーは変わります。
    $ (dif E) / (dif t) = -D v $

    $E$ を $v$ だけで表すために、$v^2 = G M \/ r$ を使います。
    $ E = -(G M m) / (2 r) = -1 / 2 m v^2 $
    これを時刻で微分すると $upright(d) E \/ upright(d) t = -m v v'$ です。上の式と等しいとおくと
    $ -m v v' = -D v quad "より" quad v' = D / m $
    です。右辺は正なので、衛星は速くなります。しかも、大きさ $D$ の力で前へ押したときと同じ割合です。
    #kotae[1秒あたり $D \/ m$ ずつ速くなる（$v' = D \/ m > 0$）。]

    #strong[(2)]　$v^2 = G M \/ r$ から $r = G M v^(-2)$ です。合成関数の微分で時刻について微分し、$G M = r v^2$ と (1) の結果を入れます。
    $ r' = -2 G M v^(-3) v' = -(2 r) / v times D / m $
    負なので、半径は減っていきます。1周の時間は $T = 2 pi r \/ v$ なので、$r \/ v = T \/ (2 pi)$ です。1周のあいだの $r'$ の変化は小さいので、1周で減る長さは $abs(r') T$ とみなせます。
    $ abs(r') T = (2 D) / m times T / (2 pi) times T = D / m times T^2 / pi $

    数を入れます。
    $ 5.0 times 10^(-7) times (5.6 times 10^3)^2 / pi = 15.68 / pi approx 5.0 "m" $
    1日は $24 times 3600 = 8.64 times 10^4$~s なので、衛星は1日に $8.64 times 10^4 \/ (5.6 times 10^3) approx 15.4$ 周します。1日で減る長さは、約 $5.0 times 15.4 approx 77$~m です。
    #kotae[1周で $(D \/ m) T^2 \/ pi$ だけ減る。1周で約 5.0 m、1日で約 77 m。]

    #strong[(3)]　極座標の速度は $bold(v) = r' bold(e)_r + r phi' bold(e)_phi$ です。円軌道なら $r' = 0$ で接線の向きだけですが、いまは $r' < 0$ なので、$-bold(e)_r$ の向き（内向き）の成分がわずかにあります（図1(a)）。

    引力は $-(G M m \/ r^2) bold(e)_r$ です。力の、進む向きの成分は、力と、速度の向きの単位ベクトル $bold(v) \/ v$ の内積です。$bold(e)_r$ と $bold(e)_phi$ は直交する単位ベクトルなので、残るのは $bold(e)_r$ の成分どうしの積です。
    $ -(G M m) / r^2 times r' / v = (G M m) / r^2 times abs(r') / v $

    (2) の $abs(r') = (2 r \/ v)(D \/ m)$ を入れ、$G M = r v^2$ を使うと、$r$ と $v$ はすべて約されます。
    $ (r v^2 m) / r^2 times 1 / v times (2 r) / v times D / m = 2 D $
    引力の進む向きの成分は、抵抗力のちょうど2倍です。進む向きの力を合わせると $2 D - D = D$ で、これが $m v'$ に等しいので、(1) の $v' = D \/ m$ と合います（図1(b)）。
    #kotae[図は図1。引力の進む向きの成分は $2 D$。速くしているのは、地球の引力。]
    #zu([1], fig-drag, [(a) 落ちながら回る衛星の速度。(b) 進む向きの力。引力の成分 $2 D$ が、抵抗力 $D$ にまさる。どちらも、内向きの傾きを大きく誇張して描いた。])

    #strong[(4)]　1秒あたりのエネルギーの出入りを並べます。
    - 抵抗力の仕事：$-D v$。この分の力学的エネルギーは、空気や衛星を温める熱になります。
    - 引力の仕事：（進む向きの成分 $2 D$）×（速さ $v$）で、$+2 D v$。その分だけ、ポテンシャルエネルギーが減ります。
    - 運動エネルギーの変化：2つの仕事の和で、$+D v$。
    抵抗力は、たしかに衛星を遅くする向きにはたらいて、運動エネルギーを $D v$ ずつうばっています。けれども、そのために衛星が落ちていくと、引力がその2倍の仕事をします。差し引きで、運動エネルギーは増えます。意見の誤りは、抵抗力だけを見て、落ちることで引力がする仕事を数えていないところにあります。
    #kotae[抵抗力は1秒に $D v$ をうばうが、落ちるあいだに引力が $2 D v$ の仕事をするので、運動エネルギーは $D v$ ずつ増える。]
  ]
  #verify(
    unit: [$D \/ m$ は加速度で、$"m/s"^2$ です。$(D \/ m) T^2$ は $"m/s"^2 times "s"^2 = "m"$ で、長さになります。],
    limit: [$D -> 0$ とすると $v' -> 0$、$r' -> 0$ で、抵抗のない円軌道に戻ります。],
    number: [#set par(justify: false);$v prop r^(-1 \/ 2)$ なので、1次の近似では、速さの増える割合は、半径の減る割合の半分のはずです。1周で、半径は $4.99 \/ (6.8 times 10^6) approx 7.3 times 10^(-7)$ の割合で減ります。速さは $5.0 times 10^(-7) times 5.6 times 10^3 = 2.8 times 10^(-3)$~m/s 増え、もとの速さ $2 pi r \/ T approx 7.6 times 10^3$~m/s で割ると $approx 3.7 times 10^(-7)$ で、たしかに半分です。],
  )
  #pitfall[
    - 「抵抗力が $-D$ なので $m v' = -D$」とする誤りです。引力の進む向きの成分を落としています。すると $v' < 0$ なので、$v = sqrt(G M \/ r)$ から $r$ が増えることになります。$r$ が増えると $E = -G M m \/ (2 r)$ も増えるので、「抵抗を受けたのにエネルギーが増えた」ことになり、おかしいと気づけます。
    - (2) で、抵抗力の仕事が、ポテンシャルエネルギーの減った分に等しいとする誤りです。運動エネルギーが増えることを忘れています。このとき、減る長さは正しい値の半分になり、1周で約 2.5 m です。(4) のように、減ったポテンシャルエネルギーの半分は運動エネルギーになります。
  ]
  #further[
    この計算では $D$ を一定としました。実際には、低いところほど空気が濃く、衛星も速くなるので、$D$ はだんだん大きくなり、落ち方は速くなっていきます。円軌道で運動エネルギーがポテンシャルエネルギーの大きさの半分になる関係は、多くの星の集まりにも広がります（第58巻第3節「ビリアル定理」）。
  ]
]
