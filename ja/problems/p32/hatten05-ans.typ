#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1 (a)：P-V 図。横 (V − V0)/(V0ε) = cos φ、縦 (P − P0)/(P0ε)。γ = 1.4
#let fig1a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.0
  let sy = 1.25
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-2.5, 0), (2.7, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.0), (0, 2.15), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.76, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$V$])
  content((0, 2.21), anchor: "south", lab(size: 8pt, fill: c.sub)[$P$])
  content((-2.5, 0.08), anchor: "south", lab(size: 8pt, fill: c.sub)[$P_0$])
  content((-0.08, -1.85), anchor: "east", lab(size: 8pt, fill: c.sub)[$V_0$])
  let pts = range(0, 121).map(i => { let f = 2 * calc.pi * i / 120; (sx * calc.cos(f), sy * (-1.2 * calc.cos(f) + 0.2 * calc.sin(f))) })
  line(..pts, close: true, fill: c.green-l, stroke: (paint: c.green, thickness: 1.3pt))
  line((-sx, sy), (sx, -sy), stroke: (paint: c.blue, thickness: 1.3pt))
  line((-sx, 1.4 * sy), (sx, -1.4 * sy), stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  // たどる向き（φ = 60° と 240° のあたり）
  for f in (62deg, 242deg) {
    let g(f) = (sx * calc.cos(f), sy * (-1.2 * calc.cos(f) + 0.2 * calc.sin(f)))
    arr(g(f - 7deg), g(f + 7deg), color: c.green, w: 1.3pt, s: 0.6)
  }
  for s in (-1, 1) {
    line((s * sx, -0.06), (s * sx, 0.06), stroke: st)
  }
  content((-sx - 0.05, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$V_0 (1 - epsilon)$])
  content((sx + 0.05, 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[$V_0 (1 + epsilon)$])
  content((-sx - 0.1, sy - 0.08), anchor: "east", lab(size: 8pt, fill: c.blue)[ゆっくり])
  content((-sx + 0.02, 1.4 * sy + 0.08), anchor: "south", lab(size: 8pt, fill: c.orange)[速い])
  content((0.45, 0.62), anchor: "west", lab(size: 8pt, fill: c.green)[$omega tau = 1$])
  content((0.1, -2.3), anchor: "north", lab(size: 8pt)[(a)　気体がたどる道])
})
// 図1 (b)：1周期の仕事（最大を1とする）。横は ωτ の対数の目盛り
#let fig1b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.05
  let sy = 2.6
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  let w(u) = { let r = calc.pow(10.0, u); 2 * r / (1 + r * r) }
  line((-2.1 * sx, 0), (2.35 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((-2.1 * sx, 0), (-2.1 * sx, 1.22 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.35 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$omega tau$])
  content((-2.1 * sx - 0.1, 1.22 * sy + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.sub)[1周期の仕事（最大を1とする）])
  for (u, tx) in ((-2, [$0.01$]), (-1, [$0.1$]), (0, [$1$]), (1, [$10$]), (2, [$100$])) {
    line((u * sx, -0.06), (u * sx, 0.06), stroke: st)
    content((u * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
  }
  for (v, tx) in ((0.2, [$0.2$]), (1, [$1$])) {
    line((-2.1 * sx - 0.06, v * sy), (-2.1 * sx + 0.06, v * sy), stroke: st)
    content((-2.1 * sx - 0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, tx))
  }
  line((-2.1 * sx, 0.198 * sy), (sx, 0.198 * sy), stroke: dot)
  line((-sx, 0), (-sx, w(-1) * sy), stroke: dot)
  line((sx, 0), (sx, w(1) * sy), stroke: dot)
  line((0, 0), (0, sy), stroke: dot)
  curve(u => (u * sx, w(u) * sy), -2, 2, n: 120, stroke: (paint: c.green, thickness: 1.4pt))
  content((-1.28 * sx, 0.6 * sy), anchor: "center", lab(size: 8pt, fill: c.blue)[等温に近い])
  content((1.45 * sx, 0.6 * sy), anchor: "center", lab(size: 8pt, fill: c.orange)[断熱に近い])
  content((0.1, -0.72), anchor: "north", lab(size: 8pt)[(b)　失われる仕事])
})
#let fig1 = grid(columns: (auto, auto), column-gutter: 14pt, align: bottom, fig1a, fig1b)

#solution([5], level: "hatten", title: [空気のばねで仕事が失われるのは、どんな速さのときか], display: [空気のばねで仕事が失われるのは、\ どんな速さのときか], aim: [等温と断熱のあいだを、熱の出入りの速さを入れた1つの式でつなぐこと。失われる仕事を、$P$-$V$ 図の面積と、エントロピーの増加の、2つの道で数えること。], fuda: "32-3, 32-4, 32-9, 3-7", back: [第3節の第一法則と $P$-$V$ 図の面積、第4節のマイヤーの関係式と断熱過程、第5節の可逆過程、第9節のエントロピー増大則、第3巻の複素表示])[
  #plan[
    気体の温度は、ピストンのする仕事と、壁から入る熱で変わります。第一法則を1秒あたりの式に書くと、温度のずれについての1階線形微分方程式になります。時間がたったあとの解は、複素表示で求めます。

    圧力のゆれは、体積のゆれと足並みがそろう部分（$cos omega t$）と、ずれた部分（$sin omega t$）に分かれます。(1) のばねの強さは、そろう部分で決まり、(2) の仕事は、ずれた部分だけで決まります。(3) では、壁と気体の温度の違いに注目します。
  ]
  #solve[
    #strong[(1)]　#strong[温度の式]　気体の温度を $T = T_0 (1 + theta)$ と書きます。$theta$ は $epsilon$ と同じくらい小さい、単位のない量です。気体の内部エネルギーの増え方は $C_V dif T \/ upright(d) t$ で、第一法則から、壁から入る熱と、ピストンがする仕事 $-P dif V \/ upright(d) t$ の和です。
    $ C_V (dif T) / (dif t) = k (T_0 - T) - P (dif V) / (dif t) $

    体積の変化は、もう $epsilon$ の1次です。そこで、右辺の $P$ は $P_0$ としてかまいません。$T = T_0 (1 + theta)$ と $V = V_0 (1 + epsilon cos omega t)$ を入れます。
    $ C_V T_0 (dif theta) / (dif t) = -k T_0 theta - P_0 V_0 epsilon (dif) / (dif t) cos omega t $
    理想気体では $P_0 V_0 = n R T_0$ で、マイヤーの関係式から $n R = C_P - C_V = (gamma - 1) C_V$ です。両辺を $C_V T_0$ で割ると、$tau = C_V \/ k$ を使って、次のようになります。
    $ (dif theta) / (dif t) + theta / tau = -(gamma - 1) epsilon (dif) / (dif t) cos omega t $

    #strong[十分に時間がたったあと]　この方程式の一般解は、右辺を0にした方程式の解 $ee^(-t \/ tau)$ の定数倍と、角振動数 $omega$ でゆれる解の和です。前のほうは、時間がたつと消えます。ゆれる解を、$cos omega t = op("Re") ee^(-ii omega t)$、$theta = op("Re") [Theta ee^(-ii omega t)]$ とおいて求めます。時刻での微分は、$-ii omega$ をかけることです。
    $ (-ii omega + 1 / tau) Theta = ii omega (gamma - 1) epsilon, quad Theta = (gamma - 1) epsilon (ii omega tau) / (1 - ii omega tau) $

    分母と分子に $1 + ii omega tau$ をかけて、実部と虚部に分けます。
    $ Theta = (gamma - 1) epsilon (-omega^2 tau^2 + ii omega tau) / (1 + omega^2 tau^2) $
    $ee^(-ii omega t) = cos omega t - ii sin omega t$ をかけて実部をとると、温度のずれが求まります。
    $ theta = (gamma - 1) epsilon (-omega^2 tau^2 cos omega t + omega tau sin omega t) / (1 + omega^2 tau^2) $

    #strong[圧力]　状態方程式から、圧力は温度に比例し、体積に反比例します。$epsilon$ の1次までで
    $ P = P_0 (1 + theta) / (1 + epsilon cos omega t) approx P_0 (1 + theta - epsilon cos omega t) $
    です。$theta$ を入れて、$cos omega t$ と $sin omega t$ の項にまとめます。
    $ P - P_0 = -P_0 epsilon (a cos omega t - b sin omega t) $
    $ a = 1 + (gamma - 1) (omega^2 tau^2) / (1 + omega^2 tau^2), quad b = (gamma - 1) (omega tau) / (1 + omega^2 tau^2) $

    #strong[ばね定数]　ピストンのずれを $x$ とすると、$A x = V - V_0 = V_0 epsilon cos omega t$ です。気体がピストンを押す力の変化は $A (P - P_0)$ です。
    - ゆっくり（$omega tau << 1$）：$a -> 1$、$b -> 0$ なので、力の変化は $-P_0 A epsilon cos omega t = -(P_0 A^2 \/ V_0) x$ です。ばね定数は $P_0 A^2 \/ V_0$ で、$P V$ が一定の、等温の変化にあたります。
    - 速い（$omega tau >> 1$）：$a -> gamma$、$b -> 0$ なので、ばね定数は $gamma P_0 A^2 \/ V_0$ です。$P V^gamma$ が一定の、断熱の変化にあたります。

    #kotae[$P - P_0 = -P_0 epsilon (a cos omega t - b sin omega t)$、\ $a = 1 + (gamma - 1) omega^2 tau^2 \/ (1 + omega^2 tau^2)$、$b = (gamma - 1) omega tau \/ (1 + omega^2 tau^2)$。\ ばね定数は、ゆっくりなら $P_0 A^2 \/ V_0$、速ければ $gamma P_0 A^2 \/ V_0$。]

    #strong[(2)]　#strong[たどる道]　$b = 0$ なら、$P - P_0$ は $V - V_0$ に比例し、道は1本の線分です。同じ線分を行ったり来たりします。傾きは、ゆっくりなら $-P_0 \/ V_0$（等温線の傾き）、速ければ $-gamma P_0 \/ V_0$（断熱線の傾き）です。

    $b != 0$ なら、道はだ円になります。$omega tau = 1$、$gamma = 1.4$ では $a = 1.2$、$b = 0.2$ です。右の端（体積が最大、$t = 0$）から縮みはじめると、$sin omega t > 0$ なので、圧力は $P - P_0 = -P_0 epsilon a cos omega t$ の線より高くなります。ふくらむときは低くなります。だから、だ円を反時計回りにたどります（図1(a)）。

    #zu([1], fig1, [(a) $gamma = 1.4$ のとき、気体がたどる道。ゆっくり（青の実線）と速い（橙の破線）では線分、$omega tau = 1$（緑）ではだ円。2本の軸は、$V = V_0$、$P = P_0$ の点で交わる。(b) 1周期にピストンが気体にする正味の仕事。横軸は、10倍ごとに等しい間隔をとった目盛り。])

    #strong[正味の仕事]　ピストンが気体にする仕事は $-integral P dif V$ です。1周期で体積は元に戻るので、$P_0$ の部分は0になります。$dif V \/ upright(d) t = -V_0 epsilon omega sin omega t$ を使います。
    $ W &= -integral_0^(2 pi \/ omega) (P - P_0) (dif V) / (dif t) dif t \
      &= P_0 V_0 epsilon^2 omega integral_0^(2 pi \/ omega) (-a cos omega t sin omega t + b sin^2 omega t) dif t $
    1周期の積分は、$cos omega t sin omega t$ が0、$sin^2 omega t$ が $pi \/ omega$ です。残るのは、足並みのずれた部分の $b$ だけです。
    $ W = pi b P_0 V_0 epsilon^2 = pi (gamma - 1) P_0 V_0 epsilon^2 (omega tau) / (1 + omega^2 tau^2) $

    圧力は1次までしか求めていませんが、$W$ の $epsilon^2$ の項は、これで正しく出ています。体積の変化が1次なので、圧力の2次の項は、仕事では $epsilon^3$ になるからです。

    #strong[最大]　$omega tau \/ (1 + omega^2 tau^2)$ の分母と分子を $omega tau$ で割ると、$1 \/ (omega tau + 1 \/ omega tau)$ です。足した2つの数は、かけると1なので、和がいちばん小さいのは、2つが等しい $omega tau = 1$ のときで、和は2です。
    $ omega = 1 / tau = k / C_V, quad W_"max" = pi / 2 (gamma - 1) P_0 V_0 epsilon^2 $

    #strong[数値]　$P_0 V_0 = 100$~J なので、$P_0 V_0 epsilon^2 = 1.0$~J です。
    $ W_"max" = pi / 2 times 0.4 times 1.0 "J" approx 0.63 "J" $
    そのときの角振動数は $1 \/ 0.10 = 10$~rad/s、振動数は $10 \/ (2 pi) approx 1.6$~Hz です。$omega tau = 0.10$ では $0.10 \/ 1.01 approx 0.099$、$omega tau = 10$ では $10 \/ 101 approx 0.099$ で、どちらも最大の値 0.5 の約 20% です（図1(b)）。

    #kotae[ゆっくりと速いときは線分、$omega tau = 1$ ではだ円（図1）。$W = pi (gamma - 1) P_0 V_0 epsilon^2 omega tau \/ (1 + omega^2 tau^2)$ で、$omega = 1 \/ tau$ のとき最大。\ 数値では、1.6 Hz で 0.63 J。$omega tau = 0.10$ と $10$ では、どちらも約 20%。]

    #strong[(3)]　#strong[1秒あたりに増えるエントロピー]　壁から気体へ入る熱は、1秒あたり $-k T_0 theta$ です。気体は、この熱を温度 $T_0 (1 + theta)$ で受け取り、壁は温度 $T_0$ で失います。気体の中の圧力と温度はそろっているので、気体のエントロピーの増加は（入る熱）÷（気体の温度）です。気体と壁を合わせると、1秒あたりの増加は、次のようになります。
    $ -k T_0 theta [1 / (T_0 (1 + theta)) - 1 / T_0] = k theta^2 / (1 + theta) approx k theta^2 $
    $theta$ の符号によらず、正です。熱が入るときも出るときも、エントロピーは増えています。

    #strong[1周期で足す]　$theta$ は、振幅 $abs(Theta)$ で振動します。$theta^2$ の1周期の平均は $abs(Theta)^2 \/ 2$ で、時間 $2 pi \/ omega$ をかけます。
    $ Delta S = k dot abs(Theta)^2 / 2 dot (2 pi) / omega = (pi k) / omega (gamma - 1)^2 epsilon^2 (omega^2 tau^2) / (1 + omega^2 tau^2) $
    最後の分数は、$ii omega tau \/ (1 - ii omega tau)$ の絶対値の2乗です。$tau$ の決め方から $k = C_V \/ tau$ なので、まず $k$ を消します。次に、マイヤーの関係式と状態方程式から、$(gamma - 1) C_V = n R = P_0 V_0 \/ T_0$ を使います。
    $ Delta S = pi (gamma - 1)^2 C_V epsilon^2 (omega tau) / (1 + omega^2 tau^2) = pi (gamma - 1) (P_0 V_0) / T_0 epsilon^2 (omega tau) / (1 + omega^2 tau^2) = W / T_0 $

    #strong[仕事の行き先]　気体は1周期で元の状態に戻るので、内部エネルギーは変わりません。ピストンのした仕事 $W$ は、すべて熱として、温度 $T_0$ の壁へ出ていきます。壁のエントロピーは $W \/ T_0$ だけ増え、気体のエントロピーは元に戻るので、上の計算と合います。1つの熱源に熱を渡しただけなので、この仕事は取り戻せません。

    #strong[あいだだけが不可逆な理由]　エントロピーは、温度の差があるところを、熱が流れるときに生まれます。両方がそろわないと、生まれません。
    - とてもゆっくり：たくさんの熱が流れますが、気体の温度は壁とほとんど同じで、温度の差がありません。
    - とても速い：温度の差は大きくなりますが、1往復の時間が短く、熱がほとんど流れません。
    - $omega tau = 1$ のころ：温度の差も、流れる熱も、どちらもほどほどに大きくなります。

    式でも確かめられます。温度の差の振幅 $T_0 abs(Theta)$ は $omega tau \/ sqrt(1 + omega^2 tau^2)$ に比例します。1往復で流れる熱は、（流れる速さ）×（時間）なので $k T_0 abs(Theta) \/ omega$ の数倍で、$1 \/ sqrt(1 + omega^2 tau^2)$ に比例します。2つをかけたものが、$omega tau \/ (1 + omega^2 tau^2)$ です。

    #kotae[1周期に $Delta S = W \/ T_0$ 増える。仕事はすべて熱になり、壁へ出ていく。\ ゆっくりでは温度の差がなく、速いと熱の流れる時間がない。$omega tau$ が1のころは両方がそろうので、不可逆になる。]
  ]
  #verify(
    unit: [$omega tau$ には単位がなく、$a$ と $b$ にも単位がありません。$P_0 V_0$ は Pa·m³ $=$ J なので、$W$ は J です。$P_0 A^2 \/ V_0$ は (N/m²)·m⁴/m³ $=$ N/m で、ばね定数の単位です。],
    limit: [$gamma -> 1$（とても温めにくい気体）では、気体の温度がほとんど変わらず、$W -> 0$ で、ばね定数は速さによりません。$k -> 0$（断熱壁）では $tau -> infinity$ で、どんな速さでも断熱になり、やはり $W -> 0$ です。],
    number: [壁の温度を 300 K として、(2) の数値で、$omega tau = 1$ のときの値を計算します。$C_V$ は約 0.83 J/K なので、$k$ は約 8.3 W/K、周期は 0.63 s です。温度のゆれの振幅は、約 8.5 K になります。
      $ abs(Theta)^2 &= (0.4^2 times 0.10^2) / 2 = 8.0 times 10^(-4) \
        Delta S &= 8.3 times (8.0 times 10^(-4)) / 2 times 0.63 "J/K" approx 2.1 times 10^(-3) "J/K" $
      (2) の仕事を 300 K で割った $0.63 \/ 300$ も、約 $2.1 times 10^(-3)$~J/K です。],
  )
  #pitfall[
    #slip([$P$-$V$ 図のだ円を時計回りと読み、正味の仕事を $-0.63$~J とする], [縮むときの圧力のほうが、ふくらむときより高くなります。], [温度 $T_0$ の壁1つから熱をもらって、外に仕事をする機械になります。トムソンの原理に反します。])
    #slip([速く動かすほど、失う仕事は大きいと考えて、$W = pi (gamma - 1) P_0 V_0 epsilon^2 omega tau$ のままにする], [ゆっくりのときの近似です。速いと、熱が流れる時間がなくなります。], [$omega tau = 10$ で 13 J となり、最大の 0.63 J の20倍です。速い極限では道が1本の線分になり、囲む面積が0になることと合いません。])
    #slip([(3) で、気体の温度も $T_0$ とみなす], [熱が流れるのは、気体と壁の温度が違うからです。], [どんな速さでも、増えるエントロピーが0になります。(2) で仕事が失われていることと合いません。])
  ]
  #further[
    空気の中を伝わる音では、1回のゆれのあいだに熱が伝わる距離が、縮んだ部分とふくらんだ部分の間隔よりずっと短いので、熱はほとんど流れません。そのため、音の速さは断熱のばねの強さで決まります。これは第59巻第12節「音波」で扱います。逆に、機械のゆれを止める空気のばねでは、$omega tau$ を1に近づけると、ゆれのエネルギーを熱に変えられます。
  ]
]
