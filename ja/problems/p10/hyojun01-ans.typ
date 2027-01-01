#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：上は T = 10τ、下は T = 0.5τ の v(t)/V（青）。灰色は F/F0
#let fig-two = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 3.0
  let vv(s, r) = { // s = t/T、r = T/τ
    let u = s
    let sg = 1
    if u >= 1 { u = u - 1; sg = -1 }
    sg * (1 - 2 * calc.exp(-u * r) / (1 + calc.exp(-r)))
  }
  for (y0, sy, r, lbl, top) in ((2.45, 0.72, 10, [$T = 10 tau$], [$V$]), (0, 2.6, 0.5, [$T = 0.5 tau$], [$0.24 V$])) {
    line((-0.15, y0), (2.2 * sx, y0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, y0 - 0.95), (0, y0 + 1.1), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((2.2 * sx + 0.06, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
    content((0.1, y0 + 1.08), anchor: "west", lab(size: 8pt, fill: c.sub)[$v(t)$])
    let m = vv(0.999999, r)
    curve(s => (s * sx, y0 + sy * vv(s, r)), 0, 0.9999, n: 160, stroke: (paint: c.blue, thickness: 1.3pt))
    curve(s => (s * sx, y0 + sy * vv(s, r)), 1, 1.9999, n: 160, stroke: (paint: c.blue, thickness: 1.3pt))
    line((-0.06, y0 + sy * m), (0.06, y0 + sy * m), stroke: st)
    content((-0.12, y0 + sy * m), anchor: "east", lab(size: 8pt, fill: c.blue, top))
    line((sx, y0 - 0.06), (sx, y0 + 0.06), stroke: st)
    line((2 * sx, y0 - 0.06), (2 * sx, y0 + 0.06), stroke: st)
    content((sx - 0.06, y0 - 0.1), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$T$])
    content((2 * sx, y0 - 0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$2 T$])
    content((1.52 * sx, y0 + 0.7), anchor: "center", lab(fill: c.ink, lbl))
  }
})

#solution([1], level: "hyojun", title: [向きが入れかわる力で押される物体], aim: [くり返す力への応答を、区間ごとに解いてつなぐ方法と、成分ごとに解いて足す方法の2通りで求めること。2つの答えの比べ合いから、級数の和の式を取り出すこと。], fuda: "10-2, 10-3, 10-4, 3-4", back: [第2節の奇関数のフーリエ級数、第3節の微分と係数の関係、第4節の係数の小さくなり方、第3巻第4節の1階線形微分方程式])[
  #plan[
    (1) では、力が一定の区間で運動方程式を解きます。残る定数1つは、くり返す条件 $v(T) = -v(0)$ で決めます。

    (2) では、$v$ のフーリエ級数の係数を未知数にします。微分しても部品は同じ $omega_n$ の $cos$ と $sin$ のままなので、運動方程式は、部品ごとの連立方程式に分かれます。同じ $v$ を2通りに書いたので、(3) では、値の計算しやすい時刻で2つを等しいとおきます。
  ]
  #solve[
    #strong[(1)]　運動方程式の両辺を $b$ で割ると、$0 < t < T$ では
    $ tau v' + v = V $
    です。$v = V$（一定）は、この方程式の1つの解です。右辺を0にした $tau v' + v = 0$ の解は $C upright(e)^(-t \/ tau)$ なので、一般解はその和で
    $ v(t) = V + C upright(e)^(-t \/ tau) $
    です。$C$ を決めるのは、はじめの速度ではなく、くり返す条件 $v(T) = -v(0)$ です。
    $ V + C upright(e)^(-T \/ tau) = -(V + C) quad "より" quad C = -(2 V) / (1 + upright(e)^(-T \/ tau)) $
    したがって、次のようになります。
    $ v(t) = V [1 - (2 upright(e)^(-t \/ tau)) / (1 + upright(e)^(-T \/ tau))] $

    $t = T$ を入れて通分し、分子と分母に $upright(e)^(T \/ (2 tau))$ をかけると、双曲線関数の形になります。
    $ v(T) = V (1 - upright(e)^(-T \/ tau)) / (1 + upright(e)^(-T \/ tau)) = V (upright(e)^(T \/ (2 tau)) - upright(e)^(-T \/ (2 tau))) / (upright(e)^(T \/ (2 tau)) + upright(e)^(-T \/ (2 tau))) = V tanh T / (2 tau) $
    #kotae[$v(t) = V [1 - 2 upright(e)^(-t \/ tau) \/ (1 + upright(e)^(-T \/ tau))]$、$v(T) = V tanh (T \/ (2 tau))$。]

    #strong[(2)]　$F(t)$ は、値が $plus.minus F_0$ の奇関数なので、$sin omega_n t$ だけの級数になります。周期が $2 T$ なので、係数は
    $ 2 / T integral_0^T F_0 sin omega_n t dif t = (2 F_0) / T times (1 - cos n pi) / omega_n = (2 F_0) / (n pi) [1 - (-1)^n] $
    で、偶数の $n$ では0、奇数の $n$ では $4 F_0 \/ (n pi)$ です。
    $ F(t) = (4 F_0) / pi sum_(n "は奇数") (sin omega_n t) / n $

    次に、$v$ の級数を、係数を未知数にして書きます。$v(t + T) = -v(t)$ から $v$ の1周期の平均は0なので、定数の項はありません。
    $ v(t) = sum_(n = 1)^infinity (alpha_n cos omega_n t + beta_n sin omega_n t) $
    力の大きさは有限なので、$v$ の値は飛びません。連続で、導関数が区分的になめらかな関数では、導関数の級数は、もとの級数を項ごとに微分したものになります。
    $ v'(t) = sum_(n = 1)^infinity (-omega_n alpha_n sin omega_n t + omega_n beta_n cos omega_n t) $

    これらを $tau v' + v = F \/ b$ に入れて、$n$ ごとに $cos$ の係数と $sin$ の係数を比べます。$F \/ b$ の $sin omega_n t$ の係数を $f_n$ と書くと、奇数の $n$ では $f_n = 4 V \/ (n pi)$、偶数の $n$ では $f_n = 0$ です。
    $ omega_n tau beta_n + alpha_n = 0, quad -omega_n tau alpha_n + beta_n = f_n $
    1つ目から $alpha_n = -omega_n tau beta_n$ で、これを2つ目に入れると
    $ beta_n = f_n / (1 + omega_n^2 tau^2), quad alpha_n = -(omega_n tau f_n) / (1 + omega_n^2 tau^2) $
    です。偶数の $n$ では、どちらも0です。
    #kotae[$v(t) = (4 V \/ pi) sum_(n "は奇数") (sin omega_n t - omega_n tau cos omega_n t) \/ [n (1 + omega_n^2 tau^2)]$。]

    #strong[(3)]　$v$ は連続なので、$t = T$ でも級数の値は $v(T)$ に等しくなります。奇数の $n$ では $sin omega_n T = sin n pi = 0$、$cos omega_n T = cos n pi = -1$ なので、残るのは $cos$ の項だけです。
    $ v(T) = (4 V) / pi sum_(n "は奇数") (omega_n tau) / (n (1 + omega_n^2 tau^2)) $
    $z = T \/ (2 tau)$ とおくと、$omega_n tau = n pi tau \/ T = n pi \/ (2 z)$ です。1つの項を、分子と分母に $4 z^2$ をかけて整理すると
    $ (omega_n tau) / (n (1 + omega_n^2 tau^2)) = pi / (2 z) times 1 / (1 + n^2 pi^2 \/ (4 z^2)) = (2 pi z) / (n^2 pi^2 + 4 z^2) $
    です。(1) の $v(T) = V tanh z$ と等しいとおいて、$V$ で割ると
    $ tanh z = sum_(n "は奇数") (8 z) / (n^2 pi^2 + 4 z^2) $
    となります。$T$ と $tau$ は自由に選べるので、この式は、どんな $z > 0$ でも成り立ちます。

    $z = 0$ をそのまま入れると $0 = 0$ になるので、先に両辺を $z$ で割ってから、$z$ を0に近づけます。左辺は、$z$ が小さいとき $tanh z approx z$ なので、1に近づきます。右辺の各項は $8 \/ (n^2 pi^2)$ に近づきます。
    $ 1 = 8 / pi^2 sum_(n "は奇数") 1 / n^2 $
    項が限りなく多くても、和の極限をこう求めてよいのは、各項と $8 \/ (n^2 pi^2)$ の差が、次のように小さいからです。
    $ 8 / (n^2 pi^2) - 8 / (n^2 pi^2 + 4 z^2) = (32 z^2) / (n^2 pi^2 (n^2 pi^2 + 4 z^2)) <= (32 z^2) / (n^4 pi^4) $
    この差を全部足しても $z^2$ の定数倍より小さく、$z -> 0$ で0に近づきます。
    #kotae[$tanh z = sum_(n "は奇数") 8 z \/ (n^2 pi^2 + 4 z^2)$、$1 + 1 \/ 3^2 + 1 \/ 5^2 + dots.c = pi^2 \/ 8$。]

    #strong[(4)]　$T$ が $tau$ よりずっと長いときは、力が入れかわってから $tau$ の数倍の時間がたつと、$upright(e)^(-t \/ tau)$ の項が消えて $v approx V$ になります。物体は、$-V$ から $V$ へすばやく変わり、次に力が入れかわるまで $V$ のまま進みます。グラフは、立ち上がりの丸まった四角い波です（図2の上）。最大の値は $V tanh (T \/ (2 tau)) approx V$ です。

    $T$ が $tau$ よりずっと短いときは、$t \/ tau$ も $T \/ tau$ も小さいので、1次の近似 $upright(e)^(-t \/ tau) approx 1 - t \/ tau$ が使えます。(1) の式は、$t \/ tau$ と $T \/ tau$ の1次までで
    $ v(t) approx V [1 - (1 - t / tau) (1 + T / (2 tau))] approx V / tau (t - T / 2) = F_0 / m (t - T / 2) $
    です。抵抗力が大きくなる前に力の向きが変わるので、一定の加速度 $plus.minus F_0 \/ m$ で行き来するのです。グラフは三角形の波で（図2の下）、最大の値は $V T \/ (2 tau) = F_0 T \/ (2 m)$ です。

    #zu([2], fig-two, [(1) の $v(t)$ の1周期。上は $T = 10 tau$ で、最大の値はほぼ $V$。下は $T = 0.5 tau$ で、最大の値は $V tanh 0.25 approx 0.24 V$。上と下では、縦軸の縮尺が違う。])

    係数を比べます。$F$ の係数 $4 F_0 \/ (n pi)$ は $1 \/ n$ で小さくなります。これは、値が飛ぶ形の小さくなり方です。$v$ の $n$ 番目の成分の大きさは
    $ sqrt(alpha_n^2 + beta_n^2) = f_n / sqrt(1 + omega_n^2 tau^2) $
    で、$omega_n tau$ が1よりずっと大きい $n$ では、およそ $f_n \/ (omega_n tau)$ です。$f_n$ の $1 \/ n$ に、$1 \/ omega_n$ の $1 \/ n$ がもう1つかかるので、$1 \/ n^2$ で小さくなります。これは、値がつながっていて、傾きだけが飛ぶ形の小さくなり方です。力の向きが変わる瞬間に飛ぶのは、加速度だけです。
    #kotae[長いとき：立ち上がりの丸い四角い波で、最大は $V = F_0 \/ b$。\ 短いとき：三角形の波で、最大は $F_0 T \/ (2 m)$。\ $F$ の係数は $1 \/ n$、$v$ の係数は $1 \/ n^2$ で小さくなるので、$v$ の値は飛ばない。]
  ]
  #verify(
    unit: [$tau = m \/ b$ は kg ÷（kg/s）で s、$omega_n$ は 1/s なので、$omega_n tau$ と $z = T \/ (2 tau)$ には単位がありません。(1) も (2) も、$V$（m/s）に単位のない数をかけた形です。],
    limit: [抵抗を0に近づける（$tau -> infinity$）と、$v(T) -> V T \/ (2 tau) = F_0 T \/ (2 m)$ です。抵抗のない物体は、時間 $T$ のあいだに速度が $F_0 T \/ m$ だけ増えるので、$-F_0 T \/ (2 m)$ から $F_0 T \/ (2 m)$ まで変わることと合います。],
    number: [(3) の式で $z = 1$ とすると、左辺は $tanh 1 approx 0.762$ です。右辺は、はじめの3項の和が $0.577 + 0.086 + 0.032 = 0.695$ です。$n = 7$ からあとの項は、$4 z^2$ を無視して $8 \/ (n^2 pi^2)$ とみなすと、合わせて約 0.067 です。全部で 0.762 になります。],
  )
  #pitfall[
    #slip([(1) で、$v(0) = 0$ として $v = V (1 - upright(e)^(-t \/ tau))$ とする。], [それは、止まっている物体を押し始めた最初の区間の速度です。くり返すようになった速度は、力の向きが変わる瞬間には、まだ逆向きに残っています。], [$T = tau$ では $v(T) = 0.63 V$ となりますが、$-v(0)$ は0で、くり返す条件に合いません。正しくは $v(T) approx 0.46 V$、$v(0) approx -0.46 V$ です。])
    #slip([(2) で、力の成分を $b$ で割っただけの $f_n sin omega_n t$ を、そのまま速度の成分とする。], [$m v'$ の項を落としています。これは、いつも抵抗力と力がつり合っている、質量0の物体の速度です。], [足すと四角い波になって、力が入れかわる瞬間に速度が飛びます。有限の力では、速度は飛べません。])
  ]
  #further[
    (3) の式を $z$ で積分すると、$cosh z = (1 + 4 z^2 \/ pi^2)(1 + 4 z^2 \/ (9 pi^2))(1 + 4 z^2 \/ (25 pi^2)) dots.c$ という、限りなく続くかけ算の式になります（項ごとに積分してよいことは、ここでは認めます）。$z = 1$ では、左辺が $1.54$、右辺を3つまでかけると $1.49$ で、かける数を増やすと左辺に近づきます。
  ]
]
