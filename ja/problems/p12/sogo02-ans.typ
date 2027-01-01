#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：縄の小さな部分にはたらく力。両端の張力（赤）と遠心力（緑）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let thin = (paint: c.sub, thickness: 0.5pt)
  // 縄の曲線：y = 1.9 cos(0.5 x)。小さな部分は x = −2.0 〜 −1.0
  let Y(x) = 1.9 * calc.cos(0.5 * x)
  let S(x) = -0.95 * calc.sin(0.5 * x)
  line((-3.5, 0), (1.3, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.36, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$x$])
  curve(Y0 => (Y0, Y(Y0)), -3.0, 0.9, n: 80, stroke: (paint: c.sub, thickness: 0.9pt))
  let x1 = -2.0
  let x2 = -1.0
  curve(q => (q, Y(q)), x1, x2, n: 40, stroke: (paint: c.blue, thickness: 3pt))
  let T(x, sg, len) = {
    let s = S(x)
    let n = calc.sqrt(1 + s * s)
    arr((x, Y(x)), (x + sg * len / n, Y(x) + sg * len * s / n), color: c.red, w: 1.4pt)
  }
  T(x1, -1, 1.35)
  T(x2, 1, 1.25)
  let xm = (x1 + x2) / 2
  arr((xm, Y(xm)), (xm, Y(xm) + 1.0), color: c.green, w: 1.4pt)
  content((xm - 0.1, Y(xm) + 1.02), anchor: "south", lab(size: 8.5pt, fill: c.green)[遠心力 $rho Omega^2 y dif s$])
  content((-3.15, 0.62), anchor: "east", lab(size: 8.5pt, fill: c.red)[張力 $N$])
  content((0.2, 2.12), anchor: "west", lab(size: 8.5pt, fill: c.red)[張力 $N + upright(d) N$])
  line((xm, 0), (xm, Y(xm) - 0.08), stroke: thin, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((xm + 0.08, 0.6), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$y$])
  // 傾きの角 ψ（左端）
  line((x1, Y(x1)), (x1 - 0.95, Y(x1)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  arc((x1, Y(x1)), start: 180deg, stop: 180deg + calc.atan(S(x1)), radius: 0.62, anchor: "origin", stroke: (paint: c.orange, thickness: 0.7pt))
  content((x1 - 0.82, Y(x1) - 0.24), anchor: "center", lab(size: 8.5pt, fill: c.orange)[$psi$])
})

#solution([2], level: "sogo", title: [回る縄の形：形の問題と運動の問題が重なる], aim: [長さの条件つきの変分で縄の形を決め、乗数と第一積分の意味を、力のつり合いから読むこと。小さな傾きの式が、単振動の作用や弦の振動と同じ形になることを、対応をつけて説明すること。], fuda: "12", back: [第8節の懸垂線（長さの条件と乗数）、第4節の第一積分、第9節の遠心力のポテンシャルエネルギー、第5節の「停留であって最小とは限らない」例、第11巻第5節の弦の基準振動])[
  #plan[
    縄のつり合いは、「長さを決めたまま、遠心力のポテンシャルエネルギーを停留させる」問題です。長さの条件は1本なので、乗数を1つ使います。$f$ は $x$ を含まないので、第一積分が使えます。

    (3) では、同じ縄を力のつり合いで見直し、乗数と第一積分が何だったのかを読みます。

    (4) からは、$f$ を2次まで残します。すると、$N_0$ が質量、$rho Omega^2$ がばねの役をする、単振動と同じ形の式になります。(5)(7) は、この対応を、エネルギーと振動のそれぞれで確かめます。
  ]
  #solve[
    #strong[(1)]　$dif x$ の幅にある縄の長さは $dif s = sqrt(1 + y'^2) dif x$、質量は $rho dif s$ です。遠心力のポテンシャルエネルギーと長さを、縄全体で足します。
    $ V[y] = -1 / 2 rho Omega^2 integral_(-a)^a y^2 sqrt(1 + y'^2) dif x, quad ell[y] = integral_(-a)^a sqrt(1 + y'^2) dif x $

    決まった長さを $ell_0$ とします。条件 $ell[y] - ell_0 = 0$ に乗数 $-N_0$ をかけて引くと
    $ V - (-N_0)(ell - ell_0) = integral_(-a)^a (N_0 - 1 / 2 rho Omega^2 y^2) sqrt(1 + y'^2) dif x - N_0 ell_0 $
    です。最後の定数は、停留の条件に影響しません。停留させる積分の中身は、問題の $f$ です。

    縄の長さの条件は、縄全体についての1本の式です。場所ごとに条件があるわけではないので、乗数も、場所によらない1つの定数で足ります。

    #kotae[$V = -(rho Omega^2 \/ 2) integral y^2 sqrt(1 + y'^2) dif x$、$ell = integral sqrt(1 + y'^2) dif x$。$V + N_0 ell$ の中身が $f$。\ 条件が縄全体についての1本なので、乗数は1つの定数で足りる。]

    #strong[(2)]　$f$ は $x$ を含まないので、第一積分が使えます。停留させる形の上では、$y' (partial f \/ partial y') - f$ が一定です。$W(y) = N_0 - rho Omega^2 y^2 \/ 2$ と書くと、$f = W sqrt(1 + y'^2)$ なので
    $ y' (partial f) / (partial y') - f = (W y'^2) / sqrt(1 + y'^2) - W sqrt(1 + y'^2) = -W / sqrt(1 + y'^2) $
    です（2つ目の項の分母をそろえると、$W y'^2$ が打ち消し合います）。これが一定なので、$W \/ sqrt(1 + y'^2)$ も一定です。

    #kotae[$f$ が $x$ を含まないので第一積分が一定で、それは $-(N_0 - rho Omega^2 y^2 \/ 2) \/ sqrt(1 + y'^2)$。]

    #strong[(3)]　長さ $dif s$ の小さな部分にはたらく力は、両端の張力と、軸から遠ざかる向きの遠心力 $rho Omega^2 y dif s$ です（図2）。縄が軸の向きとなす角を $psi$ とします。

    #zu([2], fig2, [縄の小さな部分（青の太線）にはたらく力。両端の張力（赤）は縄に沿った向き、遠心力（緑）は軸から遠ざかる向き。])

    #strong[縄に沿った向き]のつり合いを書きます。両端の張力の差は $upright(d) N$ です（両端で向きが少し違うことの効果は、2次の小さな量です）。遠心力の、縄に沿った成分は $rho Omega^2 y dif s sin psi$ で、$dif s sin psi$ は $y$ の増え $dif y$ にあたります。
    $ upright(d) N + rho Omega^2 y dif y = 0 $
    軸の上（$y = 0$）での張力を $C$ として積分すると、$N = C - rho Omega^2 y^2 \/ 2$ です。

    #strong[軸に平行な向き]では、遠心力の成分がないので、両端の張力の成分だけがつり合います。つまり、$N cos psi$ は縄のどこでも同じです。$tan psi = y'$ から $cos psi = 1 \/ sqrt(1 + y'^2)$ なので、次のように書けます。
    $ (C - rho Omega^2 y^2 \/ 2) / sqrt(1 + y'^2) = "一定" $

    これと (2) の式を、同じ縄について引き算すると、$(C - N_0) \/ sqrt(1 + y'^2)$ も一定です。縄は曲がっていて、$y'$ が場所で変わるので、一定になるのは $C = N_0$ のときだけです。したがって $N = N_0 - rho Omega^2 y^2 \/ 2$ で、乗数の $N_0$ は、軸のところの張力でした。

    (2) の一定の値は、張力の、軸に平行な成分です。張力は $y$ が大きいほど小さいので、いちばん大きいのは、軸に留めた両端です。軸に平行な成分はどこでも同じですが、軸に垂直な成分は、その場所からまん中までの縄が受ける遠心力を支えていて、端でいちばん大きくなるからです。

    #kotae[力の図は図2。$N = N_0 - rho Omega^2 y^2 \/ 2$ で、$N_0$ は軸のところの張力。\ (2) の一定の値は、張力の軸に平行な成分。張力がいちばん大きいのは両端。]

    #strong[(4)]　$y'$ が小さいとき $sqrt(1 + y'^2) approx 1 + y'^2 \/ 2$ です。$f$ に入れてかけ算し、$y$ と $y'$ について2次まで残します。$y^2 y'^2$ の項は4次なので落とします。
    $ f approx N_0 + 1 / 2 N_0 y'^2 - 1 / 2 rho Omega^2 y^2 $
    この $f$ のオイラー-ラグランジュ方程式は、$partial f \/ partial y' = N_0 y'$、$partial f \/ partial y = -rho Omega^2 y$ から
    $ N_0 y'' + rho Omega^2 y = 0 $
    です。$q = Omega sqrt(rho \/ N_0)$ とおくと、解は $y = A cos q x + B sin q x$（$A$、$B$ は定数）です。

    両端の条件 $y(a) = y(-a) = 0$ を足し引きすると、$A cos q a = 0$ と $B sin q a = 0$ です。$A$ と $B$ がどちらも0なら、縄はまっすぐになってしまいます。$B != 0$ なら $sin q a = 0$ で、$cos q a != 0$ なので $A = 0$ です。このとき $y = B sin q x$ は、軸の両側に出てしまい、$y >= 0$ に合いません。

    したがって $B = 0$、$cos q a = 0$ です。山が1つで $y >= 0$ なのは、$q a$ がいちばん小さい $pi \/ 2$ のときだけです。まん中の値を $h$ とすると $A = h$ で、形が決まります。張力は、$q^2 = rho Omega^2 \/ N_0 = (pi \/ (2 a))^2$ から求まります。
    $ y = h cos (pi x) / (2 a), quad N_0 = rho Omega^2 ((2 a) / pi)^2 $

    #kotae[$f approx N_0 + N_0 y'^2 \/ 2 - rho Omega^2 y^2 \/ 2$ から $N_0 y'' = -rho Omega^2 y$。\ 両端で0、$y >= 0$ なので $q a = pi \/ 2$ に決まり、問題の形と $N_0$ になる。]

    #strong[(5)]　増えるエネルギーは、2つの部分の和です。

    1つ目は、引く力に逆らう仕事です。縄をずらすと、2つの端のあいだにある縄は、まっすぐなときの $2 a$ より長くなります。
    $ integral_(-a)^a (sqrt(1 + y'^2) - 1) dif x approx integral_(-a)^a 1 / 2 y'^2 dif x $
    この長さだけ、縄が穴から引きこまれます。一定の力 $N_0$ に逆らうので、エネルギーは、この長さに $N_0$ をかけた分だけ増えます。

    2つ目は、遠心力のポテンシャルエネルギー $-(rho Omega^2 \/ 2) integral y^2 dif x$ です。合わせると、(4) の $f$ から定数を除いたものの積分になります。
    $ Delta E = integral_(-a)^a (1 / 2 N_0 y'^2 - 1 / 2 rho Omega^2 y^2) dif x $

    $y = epsilon cos (pi x \/ (2 a))$ では、$y' = -epsilon (pi \/ (2 a)) sin (pi x \/ (2 a))$ です。$-a$ から $a$ までの $sin^2$ と $cos^2$ の積分は、どちらも $a$ なので、問題の式になります。
    $ Delta E = (a epsilon^2) / 2 (N_0 (pi / (2 a))^2 - rho Omega^2) $

    かっこの中が正なら、ずらすとエネルギーが増えるので、縄はまっすぐに戻ります。負なら、ずらすほどエネルギーが減り、縄はふくらんでいきます。境は $Omega = (pi \/ (2 a)) sqrt(N_0 \/ rho)$ で、ちょうどこのとき (4) の式が成り立ちます。山の数が多い形では、傾きが急になって $N_0$ の項が大きくなるので、いちばん先にふくらむのは、山が1つのこの形です。

    #strong[単振動との対応]を調べます。止まった動き $x = 0$ を $eta(t)$ だけずらすと、作用は次の値だけ増えます。
    $ integral_0^(t_2) (1 / 2 m dot(eta)^2 - 1 / 2 m omega^2 eta^2) dif t $
    $Delta E$ の式と、文字が違うだけの同じ形です。対応は次のとおりです（$t_2$ は、はじめから終わりまでの時間）。

    #table(
      columns: (auto, auto, auto, auto, auto),
      stroke: none,
      inset: (x: 8pt, y: 5pt),
      fill: (x, _) => if x == 0 { c.gray-l } else { none },
      [回る縄], [位置 $x$], [軸からの距離 $y$], [$N_0$、$rho Omega^2$], [区間の長さ $2 a$],
      [単振動], [時刻 $t$], [ずれ $eta$], [$m$、$m omega^2$], [全体の時間 $t_2$],
    )

    縄がふくらむ条件は $2 a > pi \/ (Omega sqrt(rho \/ N_0))$ と書けます。対応させると $t_2 > pi \/ omega$、つまり「半周期より長い時間をとる」ことです。長い時間の単振動で作用が最小でなくなることと、速く回した縄がまっすぐでいられなくなることは、同じ計算でした。

    #kotae[エネルギーの増えは $integral (N_0 y'^2 - rho Omega^2 y^2) \/ 2 dif x$ で、問題の式になる。\ ふくらみ始めるのは $Omega > (pi \/ (2 a)) sqrt(N_0 \/ rho)$ のとき。\ $x arrow.l.r t$、$y arrow.l.r eta$、$N_0 arrow.l.r m$、$rho Omega^2 arrow.l.r m omega^2$、$2 a arrow.l.r t_2$。]

    #strong[(6)]　余分な長さは、(5) と同じく $integral (y'^2 \/ 2) dif x$ です。
    $ e approx 1 / 2 h^2 (pi / (2 a))^2 integral_(-a)^a sin^2 (pi x) / (2 a) dif x = 1 / 2 h^2 dot pi^2 / (4 a^2) dot a = (pi^2 h^2) / (8 a) $
    $h$ について解いて、数値を入れます。
    $ h = sqrt(8 a e) / pi = sqrt(8 times 1.0 times 0.050) / pi = 0.632 / 3.14 approx 0.20 "m" $
    1秒に4回転なので $Omega = 8 pi approx 25$~rad/s です。$N_0$ の式では $pi$ が約されます。
    $ N_0 = 0.10 times (8 pi)^2 times (2.0 / pi)^2 = 0.10 times 256 approx 26 "N" $

    #strong[重力]と比べます。まん中での遠心力は、1 kg あたり
    $ Omega^2 h approx (8 times 3.14)^2 times 0.20 approx 1.3 times 10^2 "N" $
    で、重力 9.8 N の約13倍です。軸の近くでは遠心力も小さくなるので、縄全体の合計でも比べます。遠心力は $rho Omega^2 integral y dif x = 4 rho Omega^2 a h \/ pi approx 16$~N、重さは $0.10 times 2.05 times 9.8 approx 2.0$~N で、約8倍です。どちらで見ても、重力を無視してかまいません。

    #kotae[$h approx 0.20$~m、$N_0 approx 26$~N。遠心力は、まん中で重力の約13倍、縄全体でも約8倍なので、重力は無視してよい。]

    #strong[(7)]　(4) の $N_0 = rho Omega^2 (2 a \/ pi)^2$ を $Omega$ について解くと
    $ Omega = pi / (2 a) sqrt(N_0 / rho) $
    で、弦の基本振動の角振動数と一致します。

    #strong[理由]。外の止まった場所から見ると、縄の各点は、半径 $y(x)$ の円を角速度 $Omega$ で回ります。軸に垂直な2つの方向を、たがいに垂直にとると、そのずれは次のとおりです。
    $ y(x) cos Omega t = h cos (pi x) / (2 a) cos Omega t, quad y(x) sin Omega t = h cos (pi x) / (2 a) sin Omega t $
    どちらも、決まった形 $cos (pi x \/ (2 a))$ のまま、角振動数 $Omega$ で単振動しています。これは、両端を留めた弦の基本振動です。

    小さな傾きでは、2つの方向の振動は、たがいに影響しません。回る縄は、同じ振れ幅の基本振動を、垂直な2つの方向に、4分の1周期ずらして重ねたものです。だから、縄の回る角速度は、弦の基本振動の角振動数と同じになります。

    #kotae[(4) から $Omega = (pi \/ (2 a)) sqrt(N_0 \/ rho)$ で、一致する。\ 回る縄は、垂直な2つの方向の基本振動を、4分の1周期ずらして重ねたもの。]
  ]
  #verify(
    unit: [$rho Omega^2 y^2$ の単位は $("kg/m") dot "s"^(-2) dot "m"^2 = "kg" dot "m/s"^2 = "N"$ で、$N_0$ と足し引きできます。$Delta E$ は $"m" dot "m"^2 dot "N/m"^2 = "N" dot "m" = "J"$ です。],
    limit: [$Omega -> 0$ では $N_0 -> 0$ で、回さない縄に張力がいらないことと合います。(5) で $Omega = 0$ とすると、エネルギーの増えはいつも正です。引っ張っただけの縄は、まっすぐがいちばん安定です。],
    number: [(3) の「軸に平行な成分が一定」を、(6) の値で確かめます。まん中では傾きが0なので、成分は張力そのもので $25.6 - 0.10 times (8 pi)^2 times 0.20^2 \/ 2 approx 24.3$~N です。端では傾きが $pi h \/ (2 a) approx 0.32$ なので、成分は $25.6 \/ sqrt(1 + 0.32^2) approx 24.4$~N です。小さなずれは、傾きを小さいとした近似のためです。近似しない式を数値で解くと、同じ長さの縄で $N_0 approx 27$~N で、近似の値より約6%大きくなります。],
  )
  #pitfall[
    #slip([遠心力のポテンシャルエネルギーを、$+(1 \/ 2) M Omega^2 y^2$ と書く], [遠心力は外向きなので、軸から離れるほど、エネルギーは下がります。], [小さな傾きの方程式が $N_0 y'' = +rho Omega^2 y$ になります。$y > 0$ で $y'' > 0$ なので、両端で0になる山の形が作れません。])
    #slip([縄の質量を $rho dif s$ でなく $rho dif x$ とし、$V$ の $sqrt(1 + y'^2)$ を落とす], [傾いたところでは、同じ $dif x$ の中に、より長い縄が入っています。], [2次までの近似では違いが出ないので、(4)(6) の答えは変わらず、気づけません。(2) の一定の量が $N_0 \/ sqrt(1 + y'^2) - rho Omega^2 y^2 \/ 2$ に変わり、(3) の力のつり合いと合わなくなることで気づけます。])
    #slip([(5) で、引く力に逆らう仕事を忘れる], [縄をずらすと、その分だけ縄が穴から引きこまれ、力 $N_0$ に逆らいます。], [エネルギーの増えが $-(a epsilon^2 \/ 2) rho Omega^2$ で、いつも負になります。どんなに強く引いても、縄がふくらむことになってしまいます。])
  ]
  #further[
    縄の「形」を決める計算が、物体の「運動」を決める計算と同じ形になりました。場所と時刻の両方で変わる弦の振動も、作用を停留させて導けます。その方法は、第31巻第8節「場のラグランジアン密度」で学びます。
  ]
]
