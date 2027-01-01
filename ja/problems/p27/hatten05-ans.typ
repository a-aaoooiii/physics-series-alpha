#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：横は ct/a、縦は r/a。外へ向かう殻（＋、青の実線）r = ct − 2ja と、中心へ集まる殻（−、橙の破線）r = 2(j+1)a − ct
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.35
  let sy = 1.7
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (6.5 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.12), (0, 1.35 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.5 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((0, 1.35 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$r$])
  line((0, sy), (6.3 * sx, sy), stroke: (paint: c.ink, thickness: 1pt))
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$a$])
  content((6.3 * sx, sy + 0.05), anchor: "south-east", lab(size: 8pt)[球面（$psi = 0$）])
  for (k, tx) in ((2, [$2 a \/ c$]), (4, [$4 a \/ c$]), (6, [$6 a \/ c$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
  }
  for j in range(3) {
    line((2 * j * sx, 0), ((2 * j + 1) * sx, sy), stroke: (paint: c.blue, thickness: 1.3pt))
    line(((2 * j + 1) * sx, sy), ((2 * j + 2) * sx, 0), stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
    content(((2 * j + 0.42) * sx, 0.55 * sy), anchor: "east", lab(size: 9pt, fill: c.blue)[$+$])
    content(((2 * j + 1.6) * sx, 0.55 * sy), anchor: "west", lab(size: 9pt, fill: c.orange)[$-$])
  }
})

#solution([5], level: "hatten", title: [球の中のこだまと共鳴は、同じもの], aim: [1つのグリーン関数を、等比級数に開けば「はね返る波の列」、固有関数で分ければ「共鳴の和」になると確かめること。], fuda: "27-6, 27-7, 27-8, 25-12", back: [第7節の、減衰を入れて極を下へずらす方法と球面波、第8節の固有関数展開・完全性の関係と共鳴、第6節の球のグリーン関数、第25巻の極の位置と因果律])[
  #plan[
    中心の源がつくる波は、向きによりません。$r psi$ を考えると、式は弦の式と同じになります。(1) は、源の強さと球面の条件から、係数を決めます。

    (2) では、$1 \/ sin k a$ を等比級数に開くと、$ee^(ii k dot "距離")$ の和になり、時間に戻すと1つずつがデルタ関数になります。級数が収束するように、先に減衰を入れておきます。(3) は、同じ応答をモードごとの振動子の和で書き、弦の完全性の関係で、和をデルタ関数に直します。
  ]
  #solve[
    #strong[(1)]　$r > 0$ では源がないので、$(nabla^2 med + med k^2) G_k = 0$ です。向きによらない関数のラプラシアンは $(1 \/ r)(r G_k)''$（′ は $r$ での微分）なので、$chi = r G_k$ とおくと、$chi'' + k^2 chi = 0$ となり、弦の式と同じです。

    球面で0になる解は $chi = A sin k(a - r)$ です。中心のすぐ近くでは、点の源のポテンシャル $1 \/ (4 pi r)$ と同じ大きくなり方をするので、$r -> 0$ で $chi -> 1 \/ (4 pi)$ です。$A sin k a = 1 \/ (4 pi)$ から $A$ が決まります。
    $ G_k (r) = (sin k(a - r)) / (4 pi r sin k a) $

    分母は、$k a = n pi$（$n = 1, 2, 3, dots$）で0になります。これらの $k$ で、応答は限りなく大きくなります（共鳴）。$k -> 0$ では、$sin k(a - r) \/ sin k a -> (a - r) \/ a$ なので、次の形になります。
    $ G_k -> 1 / (4 pi) (1 / r - 1 / a) $
    これは、半径 $a$ の接地した導体の球殻の中心に、電荷 $epsilon_0$ を置いたときのポテンシャル、つまり、球の中のグリーン関数で源を中心に置いたものです。

    #kotae[$G_k (r) = sin k(a - r) \/ (4 pi r sin k a)$。$k a = n pi$ で限りなく大きくなる。$k -> 0$ では、接地した球殻の中心に点電荷 $epsilon_0$ を置いたポテンシャル $(1 \/ (4 pi)) (1 \/ r - 1 \/ a)$。]

    #strong[(2)]　$delta(t)$ は、すべての $omega$ の $ee^(-ii omega t)$ を同じ重みで足したものです。したがって、応答は $G_k$ を同じように足した、次の積分です。
    $ psi(r, t) = integral_(-infinity)^infinity G_k (r) ee^(-ii omega t) (dif omega) / (2 pi), quad k = omega / c $
    $G_k$ の極は、実軸の上の $k = n pi \/ a$ にあります。$t < 0$ で0になる応答を選ぶため、限りなく小さい減衰を入れて、$omega$ を $omega + ii epsilon$（$epsilon -> +0$）に置きかえ、極を下半分へずらします。

    すると、$k$ は小さな正の虚部をもつので、$abs(ee^(2 ii k a)) < 1$ です。$sin$ を指数関数で書き、分子と分母に $ee^(ii k a)$ をかけて整理します。
    $ (sin k(a - r)) / (sin k a) = (ee^(-ii k (a - r)) - ee^(ii k(a - r))) / (ee^(-ii k a) - ee^(ii k a)) = (ee^(ii k r) - ee^(ii k(2 a - r))) / (1 - ee^(2 ii k a)) $
    ここで等比級数 $1 \/ (1 - w) = sum_(j = 0)^infinity w^j$ を $w = ee^(2 ii k a)$ で使うと、指数関数の和になります。
    $ G_k (r) = 1 / (4 pi r) sum_(j = 0)^infinity (ee^(ii k (r + 2 j a)) - ee^(ii k(2 (j + 1) a - r))) $

    距離を $ell$ と書いて、1つの項 $ee^(ii k ell)$ を時間に戻します。$k = omega \/ c$ なので、指数は $-ii omega (t - ell \/ c)$ にまとまり、デルタ関数になります。
    $ integral_(-infinity)^infinity ee^(-ii omega (t - ell \/ c)) (dif omega) / (2 pi) = delta(t - ell / c) $
    すべての項をこの式で直すと、応答が決まります。
    $ psi(r, t) = 1 / (4 pi r) sum_(j = 0)^infinity [delta(t - (r + 2 j a) / c) - delta(t - (2 (j + 1) a - r) / c)] $

    #strong[読みとる]　1つ目の項は、時刻 $2 j a \/ c$ に中心を出て、外へ向かう球の殻です。2つ目の項は、半径 $r = 2 (j + 1) a - c t$ が時間とともに小さくなるので、球面ではね返って、中心へ集まる殻です（図1）。

    #zu([1], fig1, [殻の半径の時間変化。青の実線は外へ向かう殻（符号は $+$）、橙の破線は中心へ集まる殻（符号は $-$）。])

    符号は、2か所で入れかわります。球面では、いつも $psi = 0$ なので、届いた殻と、はね返った殻が打ち消し合います。だから、はね返った殻の符号は逆です。中心では、鳴り終わったあとは源がなく、$psi$ は有限なので、$r psi = 0$ です。固定した端と同じ条件なので、中心を通りぬけるときにも符号が入れかわり、$+$ に戻ります。

    #kotae[$psi = (1 \/ (4 pi r)) sum_(j = 0)^infinity [delta(t - (r + 2 j a) \/ c) - delta(t - (2 (j + 1) a - r) \/ c)]$。\ $+$ の項は中心を出た殻、$-$ の項は球面ではね返って中心へ集まる殻。球面では $psi = 0$、中心では $r psi = 0$ なので、そのたびに符号が逆になる。]

    #strong[(3)]　#strong[固有関数]　中心の源が動かすのは、中心で0でない形だけです。$l >= 1$ の $j_l (k r)$ は中心で0なので、残るのは $l = 0$ の形 $sin(k r) \/ r$ です。球面で0になる条件から、$k_n = n pi \/ a$ です。
    $ phi_n = 1 / r sin (n pi r) / a, quad phi_n (0) = (n pi) / a, quad N_n = integral_0^a phi_n^2 dot 4 pi r^2 dif r = 4 pi dot a / 2 = 2 pi a $

    $psi = sum b_n (t) phi_n (r)$ とおくと、$nabla^2 phi_n = -k_n^2 phi_n$ です。もとの式に $phi_n$ をかけて球全体で積分すると、直交性で、$n$ ごとの式に分かれます（$omega_n = c k_n$）。
    $ N_n / c^2 ((dif^2 b_n) / (dif t^2) + omega_n^2 b_n) = phi_n (0) delta(t) $
    止まっていた振動子が時刻0にたたかれて、速さ $c^2 phi_n (0) \/ N_n$ をもらいます。$t > 0$ では、次のように振動します。
    $ b_n = (c^2 phi_n (0)) / (N_n omega_n) sin omega_n t = c / (2 pi a) sin omega_n t $
    $phi_n (0) = k_n$ と $omega_n = c k_n$ が約分されて、どのモードも同じ振幅になりました。
    $ psi(r, t) = c / (2 pi a r) sum_(n = 1)^infinity sin (n pi r) / a sin (n pi c t) / a $

    #strong[(2) と比べる]　$x = r$、$x' = c t$ とおくと、完全性の関係の左辺と同じ和です。ただし $c t$ は $a$ をこえて増えていきます。和は $x'$ の奇関数で、周期 $2 a$ なので、右辺も、奇関数として周期 $2 a$ でくり返したものになります。
    $ sum_(n = 1)^infinity sin (n pi r) / a sin (n pi c t) / a = a / 2 sum_(j = 0)^infinity [delta(c t - r - 2 j a) - delta(c t + r - 2 (j + 1) a)] quad (t > 0) $
    $c \/ (2 pi a r)$ をかけ、$delta(c t - ell) = delta(t - ell \/ c) \/ c$ を使うと、係数は $1 \/ (4 pi r)$ になり、(2) の答えと1項ずつ一致します。

    #strong[こだまと共鳴]　中心へ戻る間隔は、球を往復する時間 $2 a \/ c$ です。いちばん低い共鳴の振動数は、$k_1 = pi \/ a$ から $f_1 = c k_1 \/ (2 pi) = c \/ (2 a)$ で、ちょうど逆数です。水の球では、次の値になります。
    $ (2 a) / c = 0.30 / 1500 = 2.0 times 10^(-4) "s" = 0.20 "ms", quad f_1 = 1500 / 0.30 = 5.0 times 10^3 "Hz" $
    ほかの共鳴の振動数は $f_1$ の整数倍なので、時間 $2 a \/ c$ がたつと、どのモードもちょうど整数回だけ振動し、そろって、はじめの状態に戻ります。

    #strong[円い膜]　中心をたたいて鳴るのは、$J_0 (alpha_n r \/ a)$ の形のモードだけです（$alpha_n$ は $J_0$ の $n$ 番目の零点）。角振動数は $c alpha_n \/ a$ なので、時間 $2 a \/ c$ のあいだに振動する回数は $alpha_n \/ pi$ です。
    $ 2.405 / pi approx 0.766, quad 5.520 / pi approx 1.757, quad 8.654 / pi approx 2.755 $
    どのモードも、整数回に約 $1 \/ 4$ 回足りないので、時間 $2 a \/ c$ では、はじめの状態に戻りません。

    時間 $4 a \/ c$ では、回数は2倍の 1.531、3.514、5.509 で、どれも整数回より約 $1 \/ 2$ 回多くなります。半回多い振動は、もとの振動の符号を逆にしたものなので、膜は、上下を逆にした、はじめに近い状態になります。ただし、ちょうど $1 \/ 2$ 回ではないので、球のようにぴったりとは戻らず、くり返すたびに、ずれがたまっていきます。

    #kotae[$psi = (c \/ (2 pi a r)) sum_(n = 1)^infinity sin(n pi r \/ a) sin(n pi c t \/ a)$。\ 戻る間隔 $2 a \/ c$ と、いちばん低い振動数 $c \/ (2 a)$ は互いに逆数で、水の球では 0.20 ms と $5.0 times 10^3$~Hz。\ 円い膜は、$2 a \/ c$ では、どのモードも約 $1 \/ 4$ 回足りず、戻らない。$4 a \/ c$ では、約 $1 \/ 2$ 回多いので、上下を逆にした、はじめに近い状態になる（ぴったりではない）。]
  ]
  #verify(
    unit: [$G_k$ は 1/m で、$delta^3$（1/m³）を $nabla^2$（1/m²）で割った単位です。(2) は $delta(t) \/ r$ で 1/(m·s)、(3) は $c \/ (a r)$ で (m/s)/m² $=$ 1/(m·s) となり、そろっています。],
    limit: [$a -> infinity$ とすると、はね返った殻が戻るまでの時間が限りなく長くなり、(2) に残るのは $j = 0$ の1つ目の項 $delta(t - r \/ c) \/ (4 pi r)$ だけです。境界のない空間の遅延グリーン関数に戻ります。],
    number: [共鳴のすぐ近く $k approx k_n$ で、(1) を固有関数の和と比べます。分母は $sin k a approx (-1)^n (k - k_n) a$、分子は $-(-1)^n sin k_n r$ です。
      $ G_k approx -(sin k_n r) / (4 pi r a (k - k_n)) $
      和の $n$ 番目の項 $phi_n (0) phi_n (r) \/ (N_n (k_n^2 - k^2))$ も、$k_n^2 - k^2 approx -2 k_n (k - k_n)$ を入れると、同じ値です。],
  )
  #pitfall[
    #slip([(2) で、減衰を入れずに $1 \/ (1 - ee^(2 ii k a))$ を級数に開く], [$k$ が実数なら $abs(ee^(2 ii k a)) = 1$ で、等比級数は収束しません。], [逆に $ee^(-2 ii k a)$ のべきでも開けてしまい、そちらでは、音が鳴る前（$t < 0$）に殻が現れます。])
    #slip([はね返った殻の符号を $+$ のままにする], [球面では、いつも $psi = 0$ でなければなりません。], [$r = a$ で2つの殻が重なる時刻に、$psi$ が0にならず2倍になります。])
    #slip([(3) で、完全性の関係の右辺を、$t$ がいくら大きくても $delta(r - c t)$ だけとする], [右辺の式は、$x$ も $x'$ も0と $a$ のあいだにあるときのものです。], [$t > a \/ c$ で波がすべて消えてしまいます。左辺の和は周期 $2 a \/ c$ でくり返すので、合いません。])
  ]
  #further[
    球の中に閉じこめた量子力学の粒子でも、外へもれる道があると、共鳴は鋭い山から幅のある山にかわり、その幅が、もれるまでの時間の逆数で決まります（第44巻第10節「光学定理と共鳴」）。
  ]
]
