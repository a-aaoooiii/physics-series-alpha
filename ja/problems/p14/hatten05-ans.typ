#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：q0 = 1 から出発する単振動 q = cos ωt + b sin ωt（b = p0/(mω)）。b = −1.2、−0.4、0.4、1.2、2.0。
// ωt = π で、どれも −q0 を通る。横は ωt、縦は q/q0
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.0
  let sy = 0.95
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (4.0 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.75 * sy), (0, 2.45 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.0 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$omega t$])
  content((0, 2.45 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[位置])
  let cols = ((-1.2, c.green, "dashed"), (-0.4, c.green, "solid"), (0.4, c.blue, "solid"), (1.2, c.blue, "dashed"), (2.0, c.purple, "solid"))
  for (b, col, ds) in cols {
    curve(u => (u * sx, (calc.cos(u) + b * calc.sin(u)) * sy), 0, 3.75, n: 110, stroke: (paint: col, thickness: 1.1pt, dash: ds))
  }
  line((calc.pi * sx, 0), (calc.pi * sx, -sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((0, -sy), (calc.pi * sx, -sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((calc.pi * sx, -0.06), (calc.pi * sx, 0.06), stroke: st)
  content((calc.pi * sx + 0.05, 0.1), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$pi$])
  circle((0, sy), radius: 0.075, fill: c.orange, stroke: none)
  circle((calc.pi * sx, -sy), radius: 0.075, fill: c.orange, stroke: none)
  content((-0.12, sy), anchor: "east", lab(size: 8.5pt, fill: c.orange)[$q_0$])
  content((-0.12, -sy), anchor: "east", lab(size: 8.5pt, fill: c.orange)[$-q_0$])
  content((1.2 * sx, 2.3 * sy), anchor: "south", lab(size: 8pt, fill: c.purple)[$p_0$ が大きい])
  content((2.2 * sx, -1.72 * sy), anchor: "north", lab(size: 8pt, fill: c.green)[$p_0 < 0$])
})

#solution([5], level: "hatten", title: [作用は、時間を進める変換の母関数], display: [作用は、時間を進める\ 変換の母関数], aim: [実際の運動にそった作用を、両端の位置と時間の関数として求め、それが時間の進みを表す正準変換の母関数であること、つなぎ目での停留が「運動がなめらかにつながること」であることをつかむこと。], fuda: "14-5, 14-6, 14-7, 12-5", back: [第7節のハミルトン-ヤコビ方程式と主関数の意味、第5節の母関数 $F(q, Q, t)$、第6節のリウヴィルの定理、第12巻第5節の作用])[
  #plan[
    (1) は、運動を両端の位置で書いて積分してもよいのですが、$dot(q)^2$ の積分を部分積分すると、運動方程式のおかげで、両端の値だけが残ります。あとは、両端の速度を $q$ と $q_0$ で表します。

    (2) は、母関数の式 $p = partial F \/ partial q$、$P = -partial F \/ partial Q$、$K = H + partial F \/ partial t$ に入れて、出てきた量が、運動のどの瞬間の何かを読み取ります。

    (3) は、$S$ を終わりの位置で微分すると着いたときの運動量、はじめの位置で微分すると出発の運動量に負の符号をつけたものになることを使います。$omega t = pi$ では、$q_1$ の2次の項が消えることに注目します。
  ]
  #solve[
    #strong[(1)]　積分の変数を $t'$ と書きます（$'$ は微分ではありません）。$dot(q)^2 = dot(q) dot dot(q)$ とみて部分積分し、運動方程式 $dot.double(q) = -omega^2 q$ を入れると
    $ integral_0^t dot(q)^2 dif t' = [q dot(q)]_0^t - integral_0^t q dot.double(q) dif t' = [q dot(q)]_0^t + omega^2 integral_0^t q^2 dif t' $
    です。右辺の最後の積分は、$L$ の中のポテンシャルエネルギーの項と打ち消し合い、両端の値だけが残ります。
    $ S = integral_0^t (1 / 2 m dot(q)^2 - 1 / 2 m omega^2 q^2) dif t' = m / 2 [q dot(q)]_0^t $

    次に、両端の速度を求めます。時刻0に $q_0$ を通る単振動は $q_0 cos omega t' + B sin omega t'$ です。時刻 $t$ に $q$ を通ることから $B = (q - q_0 cos omega t) \/ sin omega t$ と決まります。$0 < omega t < pi$ なので、分母は0ではありません。速度は、これを微分して
    $ dot(q)(0) = omega B = (omega (q - q_0 cos omega t)) / (sin omega t), quad dot(q)(t) = -omega q_0 sin omega t + omega B cos omega t = (omega (q cos omega t - q_0)) / (sin omega t) $
    です。$dot(q)(t)$ では、$q_0$ の2つの項を、$sin^2 omega t + cos^2 omega t = 1$ でまとめました。2つの速度を、両端の値の差 $q dot(q)(t) - q_0 dot(q)(0)$ に入れると、作用が求まります。
    $ S(q, q_0, t) = (m omega) / (2 sin omega t) ((q^2 + q_0^2) cos omega t - 2 q q_0) $

    #kotae[$S = (m omega \/ (2 sin omega t)) [(q^2 + q_0^2) cos omega t - 2 q q_0]$]

    #strong[(2)]　#strong[ハミルトン-ヤコビ方程式。]　確かめる式は、$H$ の $p$ を $partial S \/ partial q$ に置きかえた
    $ 1 / (2 m) ((partial S) / (partial q))^2 + 1 / 2 m omega^2 q^2 + (partial S) / (partial t) = 0 $
    です。まず、$q$ での微分は
    $ (partial S) / (partial q) = (m omega (q cos omega t - q_0)) / (sin omega t) $
    です。はじめの2つの項を足すと、$q^2 cos^2 omega t + q^2 sin^2 omega t = q^2$ なので、次のようにまとまります。
    $ (m omega^2) / (2 sin^2 omega t) ((q cos omega t - q_0)^2 + q^2 sin^2 omega t) = (m omega^2) / (2 sin^2 omega t) (q^2 + q_0^2 - 2 q q_0 cos omega t) $

    次に、$q$ と $q_0$ を止めて、$t$ で微分します。$cos omega t \/ sin omega t$ の微分は $-omega \/ sin^2 omega t$、$1 \/ sin omega t$ の微分は $-omega cos omega t \/ sin^2 omega t$ なので
    $ (partial S) / (partial t) = -(m omega^2) / (2 sin^2 omega t) (q^2 + q_0^2 - 2 q q_0 cos omega t) $
    です。2つはちょうど打ち消し合い、ハミルトン-ヤコビ方程式が成り立ちます。

    #strong[母関数とみる。]　$Q = q_0$ として、母関数の式に入れます。古い運動量は $p = partial S \/ partial q$ で、(1) の $m dot(q)(t)$ と同じ、時刻 $t$ の運動量です。新しい運動量は
    $ P = -(partial S) / (partial q_0) = (m omega (q - q_0 cos omega t)) / (sin omega t) = m dot(q)(0) $
    で、時刻0の運動量 $p_0$ です。新しいハミルトニアンは、ハミルトン-ヤコビ方程式から $K = H + partial S \/ partial t = 0$ です。

    つまりこの変換は、時刻 $t$ の状態 $(q, p)$ を、その運動の、時刻0の状態 $(q_0, p_0)$ に戻します。はじめの状態は、時間がたっても変わらないので、$K = 0$ になるのです。$P = p_0$ の式を $q$ について解き、$p$ の式に入れると、よく知っている単振動の式に戻ります。
    $ q = q_0 cos omega t + p_0 / (m omega) sin omega t, quad p = -m omega q_0 sin omega t + p_0 cos omega t $

    #strong[リウヴィルの定理。]　正準変換のヤコビアンは1なので、$(q, p) -> (q_0, p_0)$ で、点の集まりの面積は変わりません。逆に、時刻0の状態を時刻 $t$ の状態へ進める変換でも、面積は同じです。これは、リウヴィルの定理が言っていることです。

    ここまでは $omega t < pi$ の話です。それより長い時間でも、$pi \/ omega$ より短い時間に分けて、この変換をくり返せばよいので、面積は変わりません。

    この話は、単振動に限りません。実際の運動の両端を少しずらすと、$S$ の変わり方は、部分積分の端の項だけが残って $p thin delta q - p_0 thin delta q_0$ です。両端の位置で運動がただ1つに決まるなら、どんな $H$ でも、同じように $S$ が時間の進みの母関数になります。

    #kotae[$P = p_0$（時刻0の運動量）、$K = 0$。時刻 $t$ の状態を、時刻0の状態に戻す変換。\ 時間を進めることが正準変換なので、そのヤコビアンは1で、点の集まりの面積が保たれる。]

    #strong[(3)]　#strong[停留の条件。]　$q_1$ は、前の区間では終わりの位置、後の区間でははじめの位置です。(2) で見たように、$S$ を終わりの位置で微分すると着いたときの運動量、はじめの位置で微分すると、出発の運動量に負の符号をつけたものになります。前の区間の終わりの運動量を $p_-$、後の区間のはじめの運動量を $p_+$ と書くと
    $ (dif Sigma) / (dif q_1) = p_- - p_+ $
    です。停留するのは $p_- = p_+$ のとき、つまり、つなぎ目で速度がとばないときです。位置も速度もつながるので、2つの区間は、$q_0$ から $q$ までの1つの実際の運動になります。

    式でも確かめます。$theta_1 = omega t_1$、$theta_2 = omega (t - t_1)$ とおくと、(1) から
    $ (dif Sigma) / (dif q_1) = m omega (((cos theta_1) / (sin theta_1) + (cos theta_2) / (sin theta_2)) q_1 - q_0 / (sin theta_1) - q / (sin theta_2)) $
    です。$q_1$ の係数を通分すると、分子は加法定理で $sin(theta_1 + theta_2) = sin omega t$ にまとまります。
    $ (cos theta_1) / (sin theta_1) + (cos theta_2) / (sin theta_2) = (sin omega t) / (sin theta_1 sin theta_2) $
    $0 < omega t < pi$ なら、これは正です。$Sigma$ は $q_1$ の下に凸な2次関数で、停留する $q_1$ はただ1つです。

    #strong[$omega t = pi$ のとき。]　$theta_2 = pi - theta_1$ なので、$sin theta_2 = sin theta_1$、$cos theta_2 = -cos theta_1$ です。$q_1$ の係数は0になり
    $ (dif Sigma) / (dif q_1) = -(m omega (q + q_0)) / (sin theta_1) $
    と、$q_1$ によらない値になります。

    - $q = -q_0$ の場合：どの $q_1$ でも、傾きは0です。$Sigma$ は $q_1$ によらず一定で、どの $q_1$ も停留の条件を満たします。
    - $q != -q_0$ の場合：傾きは0でない一定の値です。$Sigma$ は $q_1$ の1次関数で、停留する $q_1$ はありません。

    運動のようすで言いかえます。$omega t = pi$ は、ちょうど半周期です。(2) の最後の式に入れると、$q = -q_0$ となり、$p_0$ が消えます。$q_0$ から出た運動は、はじめの運動量がいくらでも、半周期後には、みな $-q_0$ に集まるのです（図1）。

    #zu([1], fig1, [位置 $q_0$ から、いろいろな運動量 $p_0$ で出発した単振動。途中で通る位置 $q_1$ は違っても、$omega t = pi$ で、みな $-q_0$ を通る。])

    だから、終わりの位置を $-q_0$ に選ぶと、両端を通る運動は限りなくたくさんあり、ほかの位置に選ぶと、1つもありません。両端の位置から運動がただ1つに決まることが、$S(q, q_0, t)$ を作る前提でした。その前提がくずれるので、(1) の式は分母が0になって使えません。

    時間を進める変換そのものは、このときも $(q_0, p_0) -> (-q_0, -p_0)$ と決まっていて、ヤコビアンは1です。使えなくなるのは、$q$ と $q_0$ を独立な変数とみる、$S$ という書き表し方だけです。

    #kotae[停留は $p_- = p_+$ のときで、$q_0$ から $q$ までの1つの実際の運動にあたる。\ $omega t = pi$ では、$q = -q_0$ なら $Sigma$ は $q_1$ によらず一定、$q != -q_0$ なら1次関数で停留しない。半周期後には、どの $p_0$ の運動も $-q_0$ に集まり、両端で運動が決まらないから。]
  ]
  #verify(
    unit: [$m omega q^2$ の単位は kg·(1/s)·m² $=$ J·s で、作用の単位です。$partial S \/ partial q$ は J·s ÷ m $=$ kg·m/s で、運動量になります。],
    limit: [$omega -> 0$ では、$cos omega t -> 1$、$sin omega t approx omega t$ なので、$S -> m (q - q_0)^2 \/ (2 t)$ です。速さ $(q - q_0) \/ t$ の等速運動の、運動エネルギーと時間の積と同じで、自由な物体の作用に戻ります。],
    number: [$omega t = pi \/ 2$（$1 \/ 4$ 周期）では、$S = -m omega q q_0$ です。$m = omega = 1$、$q_0 = q = 1$ の運動は $cos t + sin t$ で、$L = -sin 2 t$ となり、0から $pi \/ 2$ まで積分すると $-1$ です。$-q q_0 = -1$ と一致します。],
  )
  #pitfall[
    - (2) で、$partial S \/ partial t$ の代わりに、運動にそった変わり方 $upright(d) S \/ upright(d) t = L$ を入れる誤り：$H + L = m dot(q)^2$ となり、0になりません。自由な物体の $S = m (q - q_0)^2 \/ (2 t)$ で試すと、$q$ を止めた微分は $-m (q - q_0)^2 \/ (2 t^2)$ で負、$L$ は正です。符号が合わないことで気づけます。
    - 新しい運動量を $P = +partial S \/ partial q_0$ とする誤り：$P = -p_0$ になり、${Q, P} = -1$ で正準変換ではありません。自由な物体で、右へ動く（$q > q_0$）のに $P$ が負になることで気づけます。
    - (3) で、実際の運動では $Sigma$ がいつも最小だとする誤り：最小なのは $omega t < pi$ のときです。たとえば $theta_1 = theta_2 = 120 degree$ では、$q_1$ の係数が負で、停留の点は最大になります。係数 $sin omega t \/ (sin theta_1 sin theta_2)$ の符号を調べると気づけます。
  ]
  #further[
    時間をもっと細かく分けて、すべてのつなぎ目で停留させると、作用を停留させる運動を選ぶことになります。量子力学では、停留する $q_1$ だけを選ぶのではなく、すべての $q_1$ について、$S$ で決まる位相をもつ波を足し合わせます（第51巻第7節「経路積分」）。
  ]
]
