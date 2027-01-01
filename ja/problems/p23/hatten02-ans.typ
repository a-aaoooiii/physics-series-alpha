#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 円偏光にゆさぶられて円を描く電子。電場 60°、力（電子の電荷は負）240°、位置 190°、速度 280°。力と速度の角 40°、位置から力への角 50°
// 右 板の中で変わる位相の差 δ(z) と、トルクの向き（cos δ の符号）：円偏光 δ = π/2 から始めて、直線偏光（π）、逆向きの円偏光（3π/2）へ
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let pt(a, r) = (r * calc.cos(a * 1deg), r * calc.sin(a * 1deg))
  let R = 1.15
  line((-1.9, 0), (2.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.75), (0, 1.85), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.9), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  circle((0, 0), radius: R, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  arr((0, 0), pt(60, 1.6), color: c.orange, w: 1.2pt, s: 0.5)
  content(pt(60, 1.68), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$bold(E)$])
  let e = pt(190, R)
  line((0, 0), e, stroke: (paint: c.ink, thickness: 0.9pt))
  content((-0.62, 0.05), anchor: "south", lab(size: 8pt)[$bold(r)$])
  circle(e, radius: 0.09, fill: c.blue, stroke: none)
  let f = (e.at(0) + pt(240, 1.05).at(0), e.at(1) + pt(240, 1.05).at(1))
  let v = (e.at(0) + pt(280, 1.05).at(0), e.at(1) + pt(280, 1.05).at(1))
  arr(e, f, color: c.red, w: 1.2pt, s: 0.5)
  arr(e, v, color: c.blue, w: 1.2pt, s: 0.5)
  content((f.at(0) - 0.05, f.at(1) - 0.02), anchor: "north-east", lab(size: 8pt, fill: c.red)[力 $-e bold(E)$])
  content((v.at(0) + 0.08, v.at(1)), anchor: "north-west", lab(size: 8pt, fill: c.blue)[速度 $bold(v)$])
  content((-1.3, 0.16), anchor: "south-east", lab(size: 8pt, fill: c.blue)[電子])
})

#solution([2], level: "hatten", title: [円偏光は、板を回す], aim: [光が物を回すはたらきを、電子にする仕事と、分極が受けるトルクの2つの道で求め、光が角運動量を運ぶことを読み取ること。], fuda: "5-4, 23-3, 23-4, 23-5", back: [第5巻第4節のトルクと角運動量、第23巻第3節の円偏光と複素振幅のベクトル、第4節の電磁波の強度、第5節の物質の中の強度])[
  #plan[
    (1) は、円運動の速度を $bold(v) = omega bold(e)_z times bold(r)$ と書くのが鍵です。仕事率 $bold(F) dot bold(v)$ が、そのままトルク $bold(r) times bold(F)$ の $z$ 成分の $omega$ 倍になります。電子の角運動量は増えないので、受けたトルクは板へ渡ります。

    (2) では、吸収がないので仕事率を使えません。かわりに、板の中の電場と分極を成分ごとに書き、$bold(P) times bold(E)$ を厚さで積分します。

    山場は、板の中の振幅を、強度が変わらないことから決めるところです。(3) は、(2) のトルクを使う回転の運動方程式です。
  ]
  #solve[
    #strong[(1)]　電子は、原子の中心のまわりの $x y$ 平面の円の上を、$x$ から $y$ へ向かう向きに角速度 $omega$ で回ります。中心から電子へ向かう位置ベクトルを $bold(r)$ とすると、速度は
    $ bold(v) = omega bold(e)_z times bold(r) $
    と書けます（大きさは $omega r$ で、向きは $bold(r)$ を $x$ から $y$ への向きに $90 degree$ 回したものです）。電場の力 $bold(F) = -e bold(E)$ がする仕事率は、スカラー三重積の順番を回して
    $ bold(F) dot bold(v) = omega bold(F) dot (bold(e)_z times bold(r)) = omega bold(e)_z dot (bold(r) times bold(F)) = omega N_z $
    です。$N_z$ は、電場の力が電子に及ぼす、原子の中心のまわりのトルクの $z$ 成分です。仕事率は、トルクの $omega$ 倍になっています（図1）。

    次に、このトルクが板に渡ることを確かめます。電子は同じ円運動を続けているので、角運動量は変わりません。電場から受けるトルクと、原子やまわりの物質から受けるトルクの和は0です。ばねの力は中心を向くのでトルクをもたず、残りの抵抗の力が、電場と逆向きのトルクを電子に及ぼします。

    #zu([1], fig1, [$+z$ の側（光が向かってくる側）から見た、円偏光の中の電子。電場 $bold(E)$ は $x$ から $y$ へ回り、電子も同じ角速度で回る。抵抗のために電子は力より遅れて回るので、力は速度の向きの成分をもち（仕事をする）、中心のまわりのトルクももつ。])

    作用と反作用から、電子は板に、電場から受けたのと同じ $N_z$ のトルクを及ぼします。電子は、受けとった角運動量を、ためずに板へ渡し続けるのです。なお、一様な電場の中では、原子核と電子が受ける力の和は0なので、原子ごとのトルクは、どの点のまわりで測っても同じです。

    板の中の電子すべてについて足すと、仕事率の合計が、板が1秒あたりに吸収するエネルギー $P$ です。したがって、板が受けるトルクの大きさは
    $ N = P / omega $
    で、向きは $+z$、つまり、板を電場と同じ $x$ から $y$ への向きに回そうとする向きです。

    #kotae[仕事率は、トルクの $z$ 成分の $omega$ 倍。板のトルクは大きさ $P \/ omega$ で、向きは $+z$（電場が回る向きに、板を回そうとする）。]

    #strong[(2)]　板の表面を $z = 0$ とします。$x$ 成分は屈折率 $n_1$、$y$ 成分は屈折率 $n_2$ の波として、別々に進みます。まず、板の中の振幅を決めます。

    #strong[板の中の振幅]　反射も吸収もないので、強度は板の中でも変わりません。屈折率 $n_1$ の物質の中の強度は $n_1 c epsilon_0 (text("振幅"))^2 \/ 2$ なので、$x$ 成分の振幅を $a'$ とすると
    $ 1 / 2 n_1 c epsilon_0 a'^2 = 1 / 2 c epsilon_0 a^2, quad "つまり" quad a' = a / sqrt(n_1) $
    です。同じように、$y$ 成分の振幅は $b \/ sqrt(n_2)$ です。

    #strong[位相の差]　$k_0 = omega \/ c$ とすると、板の中の波数は $n_1 k_0$ と $n_2 k_0$ です。深さ $z$ での2つの成分の位相の差は
    $ delta(z) = delta_1 + (n_2 - n_1) k_0 z $
    で、板の出口で $delta_2$ になります。

    #strong[トルクの密度]　屈折率と電気感受率の関係 $n^2 = 1 + chi_upright(e)$ から、分極は $P_x = epsilon_0 (n_1^2 - 1) E_x$、$P_y = epsilon_0 (n_2^2 - 1) E_y$ です。向きによって係数が違うので、$bold(P)$ と $bold(E)$ は平行ではありません。外積の $z$ 成分は、次のようになります。
    $ P_x E_y - P_y E_x = epsilon_0 (n_1^2 - 1) E_x E_y - epsilon_0 (n_2^2 - 1) E_y E_x = epsilon_0 (n_1^2 - n_2^2) E_x E_y $

    $E_x$ と $E_y$ は、振幅が $a \/ sqrt(n_1)$、$b \/ sqrt(n_2)$ で、位相が $delta(z)$ だけ違う振動です。積の時間平均は、振幅の積の半分に位相の差の $cos$ をかけたものなので、トルクの密度の平均は、次のようになります。
    $ epsilon_0 (n_1^2 - n_2^2) (a b) / (2 sqrt(n_1 n_2)) cos delta(z) $

    #strong[厚さで積分する]　板の厚さを $d$ とします。面積 1 m² あたりのトルクは、これを $z$ で0から $d$ まで積分したものです。$upright(d) delta = (n_2 - n_1) k_0 dif z$ と置きかえると
    $ integral_0^d cos delta(z) dif z = 1 / ((n_2 - n_1) k_0) integral_(delta_1)^(delta_2) cos delta dif delta = (sin delta_2 - sin delta_1) / ((n_2 - n_1) k_0) $
    です。前の係数の $n_1^2 - n_2^2$ を $-(n_2 - n_1)(n_1 + n_2)$ と書くと、$n_2 - n_1$ が約分されて
    $ epsilon_0 (n_1^2 - n_2^2) (a b) / (2 sqrt(n_1 n_2)) dot (sin delta_2 - sin delta_1) / ((n_2 - n_1) k_0) = (n_1 + n_2) / (2 sqrt(n_1 n_2)) dot (epsilon_0 a b) / k_0 (sin delta_1 - sin delta_2) $
    です。$n_1$ と $n_2$ の差は小さいので、はじめの分数は1とみなせます。$1 \/ k_0 = c \/ omega$ を入れると、示す式になります。

    #strong[角運動量の流れとして読む]　式は、（入るときの $delta_1$ だけの量）$-$（出るときの $delta_2$ だけの量）の形です。板が1秒に受けとる角運動量がトルクなので、位相の差が $delta$ の光は、1秒に 1 m² あたり、$z$ 成分が
    $ (c epsilon_0 a b) / omega sin delta $
    の角運動量を運ぶと読めます。直線偏光（$sin delta = 0$）は、どちら向きにも回らないので0です。

    円偏光では $a = b$、$delta = plus.minus pi \/ 2$ で、強度は $I = c epsilon_0 (a^2 + a^2) \/ 2 = c epsilon_0 a^2$ です。$x$ から $y$ へ回る円偏光は $+I \/ omega$、逆向きの円偏光は $-I \/ omega$ の角運動量を運びます。板が受けるトルクは、1 m² あたり、次のとおりです。
    - 直線偏光に変える板：$I \/ omega - 0 = I \/ omega$
    - 逆向きの円偏光に変える板：$I \/ omega - (-I \/ omega) = 2 I \/ omega$

    (1) の板は、円偏光をすべて吸収すると、1秒に受けとるエネルギーの $1 \/ omega$ 倍のトルクを受けました。1 m² あたりでは $I \/ omega$ で、円偏光が運ぶ角運動量をそのまま受けとったことになり、(2) の読み方と合います。逆向きに変える板が2倍なのは、鏡が、吸収する板の2倍の力で押されるのと同じ理由です。

    #kotae[トルクの密度を厚さで積分すると、示す式になる。1 m² あたり、直線偏光に変える板は $I \/ omega$、逆向きの円偏光に変える板は $2 I \/ omega$。円偏光は、1秒に 1 m² あたり $plus.minus I \/ omega$ の角運動量を運ぶ。]

    #strong[(3)]　逆向きの円偏光に変えるので、1 m² あたりのトルクは $2 I \/ omega$ です。光の当たる面積をかけると、強度 $I$ は出力 $P = 1.0$~W になるので、円板のトルクは
    $ N = (2 P) / omega = (2 times 1.0) / (1.8 times 10^15) approx 1.1 times 10^(-15) "N·m" $
    です。質量 $M$、半径 $R$ の一様な円板の、中心の軸のまわりの慣性モーメントは $M R^2 \/ 2$ なので、角加速度は次のとおりです。
    $ N / (M R^2 \/ 2) = (1.11 times 10^(-15)) / (0.5 times 1.2 times 10^(-5) times (5.0 times 10^(-3))^2) = (1.11 times 10^(-15)) / (1.5 times 10^(-10)) approx 7.4 times 10^(-6) space "rad/s"^2 $

    円偏光は、板がどの向きに回っていても同じ形なので、トルクは板が回っても変わりません。角加速度は一定です。1回転（$2 pi$~rad）にかかる時間 $t$ は、$2 pi = (1 \/ 2) times 7.4 times 10^(-6) times t^2$ から
    $ t = sqrt((4 pi) / (7.4 times 10^(-6))) approx 1.3 times 10^3 "s" $
    で、約 22 分です。

    #kotae[トルク $1.1 times 10^(-15)$~N·m、角加速度 $7.4 times 10^(-6) space "rad/s"^2$、1回転まで約 $1.3 times 10^3$~s（約 22 分）。]
  ]
  #verify(
    unit: [$c epsilon_0 a b \/ omega$ は、強度の単位 W/m² を 1/s で割ったもので J/m²、つまり (N·m)/m² です。面積 1 m² あたりのトルクになっています。],
    limit: [板の厚さを0にすると $delta_2 = delta_1$ で、トルクは0です。$n_1 = n_2$ でも、位相の差は変わらず、$bold(P)$ と $bold(E)$ が平行になるので、トルクは0です。],
    number: [$n_1 = 1.544$、$n_2 = 1.553$ なら、1とみなした分数 $(n_1 + n_2) \/ (2 sqrt(n_1 n_2))$ と1の差は $4 times 10^(-6)$ です。このとき円偏光を逆向きに変える厚さ（$(n_2 - n_1) k_0 d = pi$）は 58 μm で、(3) の円板の密度は $2.6 times 10^3 space "kg/m"^3$ になります。透明な石の薄い板として、ありうる大きさです。],
  )
  #pitfall[
    #slip([(1) で、トルクの大きさを（力）×（半径）$= e E r$ とする], [トルクになるのは、力のうち、円の接線の向きの成分だけです。], [抵抗がないときは、電子は電場とちょうど同じ側か逆の側で回り、仕事率は0です。それなのに $e E r$ は0になりません。])
    #slip([(2) で、板の中の振幅を $a$、$b$ のままにする], [反射も吸収もないときに変わらないのは、振幅ではなく強度です。], [トルクが $sqrt(n_1 n_2)$ 倍になります。$n_1$、$n_2$ が 1.5 くらいなら、直線偏光に変える板のトルクが $1.5 I \/ omega$ で、(1) から決まる、円偏光が運んできた角運動量 $I \/ omega$ をこえてしまいます。])
    #slip([(3) で、トルクを $P \/ omega$ とする], [出ていく光も、逆向きの角運動量 $-P \/ omega$ を持ち去ります。板が受けとるのは差の $2 P \/ omega$ です。], [トルクが $5.6 times 10^(-16)$~N·m、1回転の時間が約 $1.8 times 10^3$~s になります。この値は、光が直線偏光になって出ていくときのものです。])
  ]
  #further[
    1936年にベスは、細い糸でつるした板に円偏光を通し、板が回されることを実験で確かめました。また、光を粒の集まりとみると、粒1つのエネルギーは角振動数に比例します（第30巻第6節「光子とコンプトン散乱」）。エネルギーと角運動量の比はいつも $omega$ なので、円偏光の粒1つが運ぶ角運動量は、振動数によらない決まった大きさになります。
  ]
]
