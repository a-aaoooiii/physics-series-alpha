#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：(3) のゆれ。数値の場合（Ω = 0.0126 1/s、周期 498 s）で、時刻0に回転だけが1%速いとき。
// 回転のずれ w/ω_c = cos Ωt（%）、電流のずれ i/I0 = (R/(LΩ)) sin Ωt = 3.96 sin Ωt（%）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let om = 0.012616
  let amp = 3.963
  let sx = 0.0105
  let sy = 0.3
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.25, 0), (9.2, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -4.6 * sy), (0, 5.2 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((9.27, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$（s）])
  content((0, 5.2 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[ずれ（%）])
  for k in (-4, -2, 2, 4) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for t in (200, 400, 600, 800) {
    line((t * sx, -4.6 * sy), (t * sx, 0.06), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
    line((t * sx, -0.06), (t * sx, 0.06), stroke: st)
    content((t * sx, -4.7 * sy), anchor: "north", lab(size: 8pt, fill: c.sub)[$#t$])
  }
  fplot(t => amp * calc.sin(om * t), 0, 840, sx: sx, sy: sy, n: 160, stroke: (paint: c.orange, thickness: 1.4pt))
  fplot(t => calc.cos(om * t), 0, 840, sx: sx, sy: sy, n: 160, stroke: (paint: c.blue, thickness: 1.2pt, dash: "dashed"))
  content((165 * sx, 4.0 * sy), anchor: "west", lab(size: 8.5pt, fill: c.orange)[電流のずれ $i \/ I_0$])
  content((395 * sx, 2.0 * sy), anchor: "center", lab(size: 8.5pt, fill: c.blue)[回転のずれ $w \/ omega_upright(c)$])
})

#solution([1], level: "hatten", title: [自分で磁場を育てる発電機], aim: [動く導体の起電力を線積分で求めて回路の式に入れ、電流が育つかどうかの境目を読むこと。電流と回転がたがいに影響し合う2つの式を、変わらない状態のまわりで1次までに直して解くこと。], fuda: "20-1, 20-5, 20-6, 3-11", back: [第1節の運動起電力と、導線が受ける力、第5節の自己インダクタンスと回路の方程式、第6節のコイルのエネルギー、第3巻第11節の平衡点のまわりの展開])[
  #plan[
    円板の中の電荷は、円板といっしょに動くので $bold(v) times bold(B)$ で押されます。まず、これを軸から縁まで積分して起電力を出します。導体が回路の線を横切って動くので、磁束の変わり方からではなく、線積分から求めます。

    起電力が電流に比例するので、回路の式は「電流の増える割合が、電流に比例する」形になり、比例の定数の符号が、育つか消えるかを決めます。(2) では、回路の式と回転の式の2つを並べ、どちらの変化も0とおきます。(3) は、そこからのずれを入れて1次の項だけを残します。
  ]
  #solve[
    #strong[(1)]　#strong[起電力]。円板の中で、軸から距離 $s$ のところにある電荷は、円板といっしょに速さ $omega s$ で円をえがきます。図1の回る向きを $bold(e)_phi$、軸から遠ざかる向きを $bold(e)_s$、上向きを $bold(e)_z$ とすると、$bold(e)_phi times bold(e)_z = bold(e)_s$ です。そこで、磁場の上向きの成分 $B_z$ から受ける力は、単位電荷あたり
    $ omega s bold(e)_phi times B_z bold(e)_z = omega s B_z bold(e)_s $
    で、軸から縁へ向かいます。磁場には $bold(e)_s$ の向きの成分もありますが、それが電荷を押す向きは円板に垂直なので、起電力には影響しません。

    軸から縁まで足し合わせると、円板が回ることによる起電力は
    $ cal(E)_upright(d) = integral_0^a omega s B_z dif s = omega integral_0^a s B_z dif s $
    です。いっぽう、円板を通る磁束は、半径 $s$、幅 $dif s$ の輪（面積 $2 pi s dif s$）に分けて足すと
    $ M I = integral_0^a B_z times 2 pi s dif s = 2 pi integral_0^a s B_z dif s $
    です。2つの式には、同じ積分 $integral_0^a s B_z dif s$ が入っています。これを消すと
    $ cal(E)_upright(d) = omega / (2 pi) M I $
    です。磁場が円板の上でどう分布していても、起電力は、円板を通る磁束と $omega$ だけで決まります。

    #strong[回路の式]。回路を電流の向きに1周したときの起電力は、円板の分 $cal(E)_upright(d)$ と、自己誘導の分 $-L thin upright(d) I \/ upright(d) t$ の和です。これが、抵抗の中の線積分 $R I$ に等しいので
    $ (omega M) / (2 pi) I - L (dif I) / (dif t) = R I, quad "つまり" quad (dif I) / (dif t) = 1 / L ((omega M) / (2 pi) - R) I $
    です。電流の増える割合が、電流に比例しています。$omega$ が一定なら、解は
    $ I(t) = I(0) ee^(lambda t), quad lambda = 1 / L ((omega M) / (2 pi) - R) $
    です。電流が育つのは $lambda > 0$ のとき、つまり
    $ omega > omega_upright(c), quad omega_upright(c) = (2 pi R) / M $
    のときです。これより遅いと、抵抗で失う分のほうが大きく、電流は消えていきます。

    数値を入れます。1秒あたりの回転の数は $omega_upright(c) \/ (2 pi) = R \/ M = 10$ なので、境目は毎秒10回転です。角速度では $omega_upright(c) = 62.8$~rad/s です。

    $omega = 2 omega_upright(c)$ に保つときは、$omega M \/ (2 pi) = 2 R$ なので
    $ lambda = (2 R - R) / L = R / L = (1.0 times 10^(-3)) / (2.0 times 10^(-2)) = 1 / (20 "s") $
    です。1.0 mA から 100 A までは $10^5$ 倍です。$ee^(lambda t) = 10^5$ の両辺の対数をとると、かかる時間は
    $ t = 1 / lambda ln 10^5 = 20 times 5 times 2.30 = 230 "s" $
    で、4分ほどです。

    #kotae[起電力は $omega M I \/ (2 pi)$ で、磁場の分布によらない。電流が育つのは $omega > 2 pi R \/ M$ のとき。\ 境目は毎秒10回転、その2倍の速さでは 230 s。]

    #strong[(2)]　#strong[円板が電流から受けるトルク]。円板の中を軸から縁へ流れる電流を、中心のまわりの小さな角 $dif phi$ ごとの扇形に分けます。電流は軸のまわりに対称なので、1つの扇形には $I dif phi \/ (2 pi)$ が流れます。

    扇形の中の長さ $dif s$ の部分が $B_z$ から受ける力は
    $ (I dif phi) / (2 pi) dif s thin bold(e)_s times B_z bold(e)_z = -(I dif phi) / (2 pi) B_z dif s thin bold(e)_phi $
    です（$bold(e)_s times bold(e)_z = -bold(e)_phi$）。回転と逆向きで、軸のまわりのトルクは、これに腕の長さ $s$ をかけたものです。角を1周分足すと $dif phi$ は $2 pi$ になり、(1) と同じ積分が出て
    $ -I integral_0^a s B_z dif s = -I times (M I) / (2 pi) = -(M I^2) / (2 pi) $
    です。電流は、円板にブレーキをかけています。

    #strong[2つの式]。回路の式と、円板の回転の運動方程式を並べます。
    $ L (dif I) / (dif t) = ((omega M) / (2 pi) - R) I, quad J (dif omega) / (dif t) = T - (M I^2) / (2 pi) $
    どちらの左辺も0になるのが、変わらずにいられる状態です。$I > 0$ なので、1つ目から $omega M \/ (2 pi) = R$、2つ目から $M I^2 \/ (2 pi) = T$ で
    $ omega = (2 pi R) / M = omega_upright(c), quad I = I_0 = sqrt((2 pi T) / M) $
    です。回転の速さは、トルクをいくら大きくしても境目の値のままで、大きくなるのは電流のほうです。

    #strong[エネルギー]。1つ目の式に $I$ を、2つ目の式に $omega$ をかけて足すと、左辺は求めたい量の時間微分になります（$L I^2 \/ 2$ の時間微分は $L I thin upright(d) I \/ upright(d) t$、$J omega^2 \/ 2$ の時間微分は $J omega thin upright(d) omega \/ upright(d) t$ だからです）。右辺では $omega M I^2 \/ (2 pi)$ が打ち消し合い
    $ (dif) / (dif t) (1 / 2 L I^2 + 1 / 2 J omega^2) = T omega - R I^2 $
    です。$T omega$ は、外からのトルクが1秒あたりにする仕事で、$R I^2$ は1秒あたりに出る熱です。外からの仕事のうち、熱にならなかった分が、コイルの磁場と円板の回転のエネルギーになります。打ち消し合った $omega M I^2 \/ (2 pi)$ は、円板の回転から回路へ渡される分です。

    数値では
    $ I_0 = sqrt((2 pi times 1.0) / (1.0 times 10^(-4))) = sqrt(6.28 times 10^4) approx 2.5 times 10^2 "A" $
    です。この状態では $L I^2 \/ 2 + J omega^2 \/ 2$ が変わらないので、1秒あたりに出る熱は、外からの仕事に等しくなります。
    $ R I_0^2 = T omega_upright(c) = 1.0 times 62.8 approx 63 "W" $

    #kotae[$omega = 2 pi R \/ M$、$I = sqrt(2 pi T \/ M)$。$T = 1.0$~N·m なら $2.5 times 10^2$~A 、熱は1秒あたり 63 J。\ $(1 \/ 2) L I^2 + (1 \/ 2) J omega^2$ は1秒あたり $T omega - R I^2$（外からの仕事から熱を引いた分）だけ変わる。]

    #strong[(3)]　$I = I_0 + i$、$omega = omega_upright(c) + w$ とおき、$i$ と $w$ は小さいとして、2つの式に入れます。

    回路の式では、かっこの中が $(omega_upright(c) + w) M \/ (2 pi) - R = w M \/ (2 pi)$ になります。これに $I_0 + i$ をかけると、$w i$ の項はずれの2次なので落とせます。回転の式では $(I_0 + i)^2 approx I_0^2 + 2 I_0 i$ とし、$M I_0^2 \/ (2 pi) = T$ を使うと $T$ が消えます。
    $ L (dif i) / (dif t) = (M I_0) / (2 pi) w, quad J (dif w) / (dif t) = -(M I_0) / pi i $

    回転のずれ $w$ が電流のずれ $i$ を変え、$i$ が $w$ を変えます。1つ目をもう1回微分して、2つ目を入れます。
    $ (dif^2 i) / (dif t^2) = (M I_0) / (2 pi L) (dif w) / (dif t) = -(M I_0) / (2 pi L) times (M I_0) / (pi J) i = -(M^2 I_0^2) / (2 pi^2 L J) i $
    $I_0^2 = 2 pi T \/ M$ を入れると
    $ (dif^2 i) / (dif t^2) = -Omega^2 i, quad Omega = sqrt((M T) / (pi L J)) $
    です。これは単振動の式です。$w$ も $i$ の時間微分に比例するので、同じ角振動数で振動します。数値では
    $ Omega^2 = (1.0 times 10^(-4) times 1.0) / (pi times 2.0 times 10^(-2) times 10) approx 1.59 times 10^(-4) space "rad"^2\/"s"^2, quad Omega approx 0.0126 "rad/s" $
    で、周期は $2 pi \/ Omega approx 5.0 times 10^2$~s（約8分）です。

    #zu([2], fig2, [数値の場合のゆれ。時刻0に、回転だけを1%速くした。回転がいちばん速い時刻と、電流がいちばん大きい時刻は、4分の1周期ずれている。])

    #strong[理由]。回転が $omega_upright(c)$ より速いあいだは、電流が育ちます。電流が $I_0$ を超えるとブレーキが $T$ より強くなり、回転は遅くなっていきます。それでも、回転がまだ $omega_upright(c)$ より速ければ、電流は育ち続けます。

    回転が $omega_upright(c)$ に戻ったとき、電流はいちばん大きく、ブレーキもいちばん強いので、回転は $omega_upright(c)$ を通りこして遅くなります。すると今度は電流が減り、ブレーキが弱まって、また速くなります。こうして、電流は回転より4分の1周期だけ遅れてゆれます（図2）。

    この近似では、ゆれの幅は変わりません。(2) の状態の近くにはとどまりますが、そこへ自然に近づいていくわけではありません。

    #kotae[電流と回転は、角振動数 $sqrt(M T \/ (pi L J)) approx 0.013$~rad/s（周期約 $5.0 times 10^2$~s）の単振動をする。電流は回転より4分の1周期遅れ、幅は変わらない。]
  ]
  #verify(
    unit: [H は V·s/A なので、$R \/ M$ の単位は (V/A) ÷ (V·s/A) $=$ 1/s で、$omega_upright(c)$ は角速度の単位をもちます。$Omega^2 = M T \/ (pi L J)$ では、$M \/ L$ に単位がなく、$T \/ J$ は N·m ÷ (kg·m²) $=$ 1/s² なので、$Omega$ の単位も 1/s です。],
    limit: [$omega = 0$（円板を止める）とすると $lambda = -R \/ L$ で、電流は時定数 $L \/ R = 20$~s で消える、ふつうの抵抗とコイルの回路に戻ります。$M -> 0$（コイルを遠ざける）では $omega_upright(c) -> infinity$ で、どんなに速く回しても電流は育ちません。],
    number: [変わらない状態の起電力は $omega_upright(c) M I_0 \/ (2 pi) = R I_0 approx 0.25$~V で、これに 250 A をかけると 63 W です。トルクから求めた $T omega_upright(c)$ と一致します。(2) のもとの2つの式を、電流だけ1%大きいところから細かい時間の刻みで追っても、498 s 後にほぼもとの値に戻ります。],
  )
  #pitfall[
    #slip([一定の電流では円板を通る磁束が変わらないので、起電力は0とする], [磁束の変わり方が使えるのは、導線の各点とともに動く閉じた曲線についてです。ここでは円板の導体が、回路の線（軸から接点まで）を横切って動いています。], [起電力が0だと、(2) の変わらない状態で、熱が1秒あたり 63 J 出続けることの説明がつきません。])
    #slip([起電力を $omega M I$ とする（$2 pi$ で割らない）], [磁束 $M I$ をちょうど1回掃くのにかかる時間は、$1 \/ omega$ ではなく、1周の時間 $2 pi \/ omega$ です。], [境目が毎秒約1.6回転になります。一様な磁場 $B$ なら起電力は $omega B a^2 \/ 2$ で、磁束 $pi a^2 B$ の $omega \/ (2 pi)$ 倍であることと比べると気づけます。])
    #slip([(3) で $(I_0 + i)^2$ のずれを $I_0 i$ とする], [2乗を展開すると、1次の項は $2 I_0 i$ です。], [周期が $sqrt(2)$ 倍の約 $7.0 times 10^2$~s になります。電流を1%増やすと $I^2$ は 1.0201 倍で、約2%増えることを確かめると気づけます。])
  ]
  #further[
    ずれが小さくないときは、$y = ln (I \/ I_0)$ とおくと、2つの式から次の式が出ます。
    $ (dif^2 y) / (dif t^2) = (M T) / (2 pi L J) (1 - ee^(2 y)) $
    右辺は $y$ だけで決まり、位置で決まる力を受ける物体と同じ形です。大きなゆれも、弱まらずに続きます。
  ]
]
