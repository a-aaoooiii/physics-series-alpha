#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：(a) 原点で時刻0に一瞬だけ光った源からの波は、半径 ct の球面の上にだけある（3つの時刻の断面）。
// (b) 長さ τ だけ続く点の源からの波（確認問題7.3）の、ある時刻 t の形 ψ(r)。厚さ cτ の殻で、高さは 1/r に比例する。
#let fig71a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let rs = (0.69, 1.39, 2.09)
  let cols = (c.blue, c.green, c.orange)
  for (i, rr) in rs.enumerate() {
    circle((0, 0), radius: rr, stroke: (paint: cols.at(i), thickness: 1.1pt))
  }
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((0, -0.15), anchor: "north", lab(size: 8pt)[源])
  content((0.73, 0.73), anchor: "center", lab(size: 8pt, fill: c.blue)[$t_1$])
  content((1.23, 1.23), anchor: "center", lab(size: 8pt, fill: c.green)[$t_2$])
  content((1.53, 1.53), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$t_3$])
  arr((0, 0), (-2.09, 0), color: c.sub, w: 0.6pt)
  content((-1.03, 0.08), anchor: "south", lab(size: 8pt, fill: c.sub)[$c t_3$])
})
#let fig71b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.55
  let sy = 1.1
  xy-axes(x0: 0, x1: 9, y0: 0, y1: 1.6, sx: sx, sy: sy, xt: (2, 4, 6, 8), yt: (), xl: [$r$], yl: [$psi$])
  // 時刻 t1：殻 2〜3、時刻 t2：殻 5.5〜6.5。高さは 3/r
  let shells = ((2.0, 3.0, c.blue), (5.5, 6.5, c.orange))
  for (r0, r1, col) in shells {
    let pts = ((r0 * sx, 0),) + range(0, 21).map(i => {
      let rr = r0 + (r1 - r0) * i / 20
      (rr * sx, 3 / rr * sy)
    }) + ((r1 * sx, 0),)
    line(..pts, close: true, fill: col.transparentize(70%), stroke: 1.1pt + col)
  }
  content((2.5 * sx, 1.5 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.blue)[時刻 $t_1$])
  content((6.0 * sx, 0.55 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.orange)[時刻 $t_2$])
  content((6.0 * sx, -0.5), anchor: "north", lab(size: 8pt)[厚さ $c tau$])
})
#let fig71 = grid(columns: (1fr, 1.4fr), column-gutter: 8pt, row-gutter: 6pt, align: center + bottom,
  fig71a, fig71b,
  lab(size: 8pt)[(a) 一瞬だけ光った源（$t_1 < t_2 < t_3$）], lab(size: 8pt)[(b) 時間 $tau$ だけ続いた源],
)

#opener(no: 7, title: [波動方程式のグリーン関数], subtitle: [一瞬光った点からの波は、速さ $c$ で広がる球面の上にだけ届く])

#goals(time: [90〜110分],
  [#strong[3次元のフーリエ変換]を使って、源のある波動方程式を、波数ごとの振動子の式にできる],
  [留数定理で波数ごとの応答を求め、3次元に戻して、#strong[波動方程式の遅延グリーン関数] $delta(t - r \/ c) \/ (4 pi r)$ を導ける],
  [遅延グリーン関数を重ね合わせて、源から遅れて届く解を書き、振動数ごとの成分が外へ向かう球面波 $ee^(ii k r) \/ (4 pi r)$ になることを確かめられる],
)

#prereq[第25巻第10・12節（留数定理、遅延グリーン関数）、第10巻第5・6・8・10節（フーリエ変換とその性質、デルタ関数と階段関数、時間の変換）、第11巻第10節（3次元の波動方程式と球面波）、第6節（ポアソン方程式のグリーン関数）]

#part[なぜこれが必要？]

時間とともに変わる電荷や電流は、電磁波を出します。そのとき、ローレンツゲージのポテンシャルは、源のある波動方程式を満たします（第21巻第7節）。

音を出すスピーカーの空気の振動も同じです。この節では、源のある波動方程式
$ nabla^2 psi - 1 / c^2 (partial^2 psi) / (partial t^2) = -f(bold(r), t) $
のグリーン関数を求めます。$c$ は波の速さで、電磁波なら光の速さです。

答えは、「時刻0に原点で一瞬だけ光った源からの波は、時刻 $t$ には半径 $c t$ の薄い球面の上にだけある」という、わかりやすい形になります。

それを、第25巻の遅延グリーン関数と留数定理を使って、きちんと導きます。

#recall(src: [第25巻第10・12節、第10巻第5・6・8・10節、第11巻第10節、第6節])[
  - フーリエ変換（第10巻第5・6・10節）：空間と時間で、次の約束です。$f''$ の変換は $-k^2 tilde(f)$ です。
    $ tilde(f)(k) = integral f(x) ee^(-ii k x) dif x, quad f(x) = integral tilde(f)(k) ee^(ii k x) (dif k) / (2 pi), quad tilde(f)(omega) = integral f(t) ee^(ii omega t) dif t $
  - デルタ関数（第10巻第8節）：$integral_(-infinity)^infinity ee^(ii k x) dif k = 2 pi delta(x)$、$delta(c x) = delta(x) \/ abs(c)$ です。階段関数 $theta(t)$ は $t > 0$ で1、$t < 0$ で0です。
  - 留数定理と遅延グリーン関数（第25巻第10・12節）：閉じた曲線（反時計回り）に沿った積分は、内側の留数の和の $2 pi ii$ 倍です。$m (dot.double(x) + gamma dot(x) + omega_0^2 x) = F$ の振動子では、応答関数の極が下半分にあるので、インパルス応答は $t < 0$ で0で、$t > 0$ では、下の半円で閉じて留数から求めました。
  - 球面波（第11巻第10節）：$f(r - c t) \/ r$ の形の関数は、原点の外で3次元の波動方程式を満たします。
  - ポアソン方程式のグリーン関数（第6節）：$nabla^2 G_0 = -delta^3 (bold(r))$ の、遠くで0になる解は $G_0 = 1 \/ (4 pi r)$ です。
]

#part[3次元のフーリエ変換]

#definition(title: [定義　3次元のフーリエ変換])[
  空間の関数 $f(bold(r))$ について
  $ tilde(f)(bold(k)) = integral f(bold(r)) ee^(-ii bold(k) dot bold(r)) dif V, quad f(bold(r)) = integral tilde(f)(bold(k)) ee^(ii bold(k) dot bold(r)) (dif^3 k) / (2 pi)^3 $
  を、#strong[3次元のフーリエ変換]（three-dimensional Fourier transform）とその逆変換と呼びます。

  $dif^3 k$ は $k_x$、$k_y$、$k_z$ の3つについての積分を表します。
]

$ee^(-ii bold(k) dot bold(r)) = ee^(-ii k_x x) ee^(-ii k_y y) ee^(-ii k_z z)$ なので、これは $x$、$y$、$z$ のそれぞれについて、第10巻第5節の変換をしたものです。$partial^2 \/ partial x^2$ の変換は $-k_x^2$ 倍なので、$k = abs(bold(k))$ として
$ nabla^2 f quad "の変換は" quad -(k_x^2 + k_y^2 + k_z^2) tilde(f) = -k^2 tilde(f) $
です。$delta^3 (bold(r)) = delta(x) delta(y) delta(z)$ の変換は1です。

#part[波数ごとの振動子]

#step(1, [空間について変換する])[
  原点で時刻0に一瞬だけ光る源 $f = delta^3 (bold(r)) delta(t)$ への応答を $G(bold(r), t)$ とします。
  $ nabla^2 G - 1 / c^2 (partial^2 G) / (partial t^2) = -delta^3 (bold(r)) delta(t), quad G = 0 quad (t < 0) $
  これを空間について3次元のフーリエ変換すると、$tilde(G)(bold(k), t)$ は
  $ 1 / c^2 ((partial^2 tilde(G)) / (partial t^2) + c^2 k^2 tilde(G)) = delta(t) $
  を満たします。これは、質量 $1 \/ c^2$、角振動数 $omega_0 = c k$ の、減衰のない振動子が、時刻0にたたかれる式です。

  波数 $bold(k)$ の成分のそれぞれが、1つの振動子なのです。
]

#step(2, [時間について変換し、留数で戻す])[
  時間についても変換すると、$partial^2 \/ partial t^2$ は $-omega^2$ 倍、$delta(t)$ は1になるので
  $ tilde(G)(bold(k), omega) = c^2 / (c^2 k^2 - omega^2) $
  です。極は実軸の上の $omega = plus.minus c k$ にあり、このままでは戻す積分が決まりません。第25巻第12節の振動子ではわずかな減衰 $gamma$ が極を下半分にずらしました。

  そこで、減衰を限りなく小さくした極限として、$omega$ を $omega + ii epsilon$（$epsilon -> +0$）に置きかえ、極を $omega_(plus.minus) = plus.minus c k - ii epsilon$ に置きます。
  $ tilde(G)(bold(k), t) = integral_(-infinity)^infinity (c^2 ee^(-ii omega t)) / (c^2 k^2 - (omega + ii epsilon)^2) (dif omega) / (2 pi) $
  $t < 0$ では、上の半円で閉じると、内側に極がないので0です。$t > 0$ では、下の半円で閉じ（時計回り）、2つの極の留数を足します。被積分関数は
  $ -(c^2 ee^(-ii omega t)) / ((omega - omega_+)(omega - omega_-)) $
  なので、$epsilon -> 0$ で
  $ op("Res")(omega_+) + op("Res")(omega_-) = -(c^2 ee^(-ii c k t)) / (2 c k) + (c^2 ee^(ii c k t)) / (2 c k) = ii c (sin c k t) / k $
  です。時計回りの $-2 pi ii$ と $1 \/ (2 pi)$ を合わせて $-ii$ をかけると
  $ tilde(G)(bold(k), t) = theta(t) thin c (sin c k t) / k $
  です。第25巻第12節の $G = theta(t) ee^(-gamma t \/ 2) sin(omega_1 t) \/ (m omega_1)$ で、$m = 1 \/ c^2$、$gamma -> 0$（$omega_1 -> omega_0 = c k$）としたものと同じです。
]

#part[3次元に戻す]

#step(3, [向きについて積分する])[
  逆変換で $G(bold(r), t) = integral tilde(G) ee^(ii bold(k) dot bold(r)) dif^3 k \/ (2 pi)^3$ です。$tilde(G)$ は $bold(k)$ の大きさ $k$ だけによるので、$bold(k)$ の空間で、$bold(r)$ の向きを軸にした球座標 $(k, alpha, beta)$ を使います。

  $bold(k) dot bold(r) = k r cos alpha$、$dif^3 k = k^2 sin alpha dif k dif alpha dif beta$ で、向きの積分は（$u = cos alpha$）
  $ integral_0^(2 pi) dif beta integral_0^pi ee^(ii k r cos alpha) sin alpha dif alpha = 2 pi integral_(-1)^1 ee^(ii k r u) dif u = 2 pi (ee^(ii k r) - ee^(-ii k r)) / (ii k r) = 4 pi (sin k r) / (k r) $
  です。したがって、$t > 0$ で
  $ G(bold(r), t) = 1 / (2 pi)^3 integral_0^infinity k^2 times 4 pi (sin k r) / (k r) times c (sin c k t) / k dif k = c / (2 pi^2 r) integral_0^infinity sin k r sin c k t dif k $
  です。
]

#step(4, [残りの積分は、デルタ関数])[
  $sin A sin B = (cos(A - B) - cos(A + B)) \/ 2$ を使います。$integral_(-infinity)^infinity ee^(ii k a) dif k = 2 pi delta(a)$ の実部は $cos k a$ の積分で、$cos$ は偶関数なので、$integral_0^infinity cos k a dif k = pi delta(a)$ です。したがって
  $ integral_0^infinity sin k r sin c k t dif k = pi / 2 (delta(r - c t) - delta(r + c t)) $
  です。$r > 0$、$t > 0$ では、$r + c t > 0$ なので、2つ目は0です。$delta(c x) = delta(x) \/ abs(c)$ から
  $ delta(r - c t) = delta(-c (t - r \/ c)) = (delta(t - r \/ c)) / c $
  を使うと
  $ G(bold(r), t) = c / (2 pi^2 r) times pi / 2 times (delta(t - r \/ c)) / c = (delta(t - r \/ c)) / (4 pi r) $
  です。
]

#definition(title: [定義　波動方程式の遅延グリーン関数])[
  $ G(bold(r), t) = (delta(t - r \/ c)) / (4 pi r) $
  を、#strong[波動方程式の遅延グリーン関数]（retarded Green's function）と呼びます。

  $t < 0$ では、$t - r \/ c < 0$ なので0です。源が点 $bold(r)'$、時刻 $t'$ にあるときは、$G(bold(r) - bold(r)', t - t')$ です。
]

#readeq[
  - #strong[意味]：時刻0に原点で一瞬光った源の影響は、距離 $r$ の点に、ちょうど時刻 $r \/ c$ にだけ届きます。波は厚さのない球面として、速さ $c$ で広がります（図7.1 (a)）。
  - #strong[符号]：方程式の右辺を $-f$ と書いたので $G >= 0$ で、正の源は正の $psi$ をつくります。第6節の $G_0 = 1 \/ (4 pi r) > 0$ と同じ約束です。
  - #strong[確かめ]：ステップ4の $delta(t - r \/ c) = c delta(r - c t)$ を使うと、$G$ は次の形で、第11巻第10節の球面波 $f(r - c t) \/ r$ です。振れ幅は $1 \/ r$ で小さくなります。
    $ G = c / (4 pi) (delta(r - c t)) / r $
  - #strong[確かめ]：時刻について積分すると、$integral G dif t = 1 \/ (4 pi r)$ で、第6節の $G_0$ です。ずっと続く一定の源は、時間に依存しない点電荷のポテンシャルをつくります。
  - #strong[単位]：$delta^3 (bold(r)) delta(t)$ の単位は 1/(m³·s) で、左辺の $nabla^2 G$ の単位は、$G$ の単位を m² で割ったものです。$G$ の単位は 1/(m·s) で、$delta(t) \/ r$ と合っています。
]

#part[遅れて届く解]

#step(5, [重ね合わせる])[
  一般の源 $f(bold(r)', t')$ を、点と時刻ごとの一瞬の源に分けて重ね合わせると
  $ psi(bold(r), t) = integral dif V' integral dif t' thin (delta(t - t' - abs(bold(r) - bold(r)') \/ c)) / (4 pi abs(bold(r) - bold(r)')) f(bold(r)', t') = integral (f(bold(r)', t - abs(bold(r) - bold(r)') \/ c)) / (4 pi abs(bold(r) - bold(r)')) dif V' $
  です。$t'$ の積分で、デルタ関数が $t' = t - abs(bold(r) - bold(r)') \/ c$ を取り出しました。点 $bold(r)$ の時刻 $t$ の値を決めるのは、それぞれの源の点の、距離を進むのにかかる時間だけ前の値です。

  この時刻 $t - abs(bold(r) - bold(r)') \/ c$ を、遅れた時刻と呼びます。
]

#step(6, [振動数ごとの成分：外へ向かう球面波])[
  源が一定の角振動数で振動している場合、$f(bold(r)', t') = f_omega (bold(r)') ee^(-ii omega t')$ を入れると、遅れた時刻の値は $f_omega ee^(-ii omega t) ee^(ii omega abs(bold(r) - bold(r)') \/ c)$ なので、$k = omega \/ c$ として
  $ psi(bold(r), t) = ee^(-ii omega t) integral (ee^(ii k abs(bold(r) - bold(r)'))) / (4 pi abs(bold(r) - bold(r)')) f_omega (bold(r)') dif V' $
  です。点の源の成分は $ee^(ii k r) \/ (4 pi r)$ で、$ee^(-ii omega t)$ をかけると $ee^(ii (k r - omega t))$ なので、外へ向かう球面波です。確かめると、$r > 0$ では、原点のまわりで向きによらない関数のラプラシアンは $(1 \/ r) (r psi)''$（「′」は $r$ での微分、第11巻第10節）なので、$psi = ee^(ii k r) \/ r$ では $(1 \/ r) (ee^(ii k r))'' = -k^2 psi$ で、$nabla^2 psi + k^2 psi = 0$ です。

  原点の近くでは $1 \/ r$ と同じなので、$(nabla^2 med + med k^2) (ee^(ii k r) \/ (4 pi r)) = -delta^3 (bold(r))$ です。
]

#zu("7.1", fig71, [(a) 原点で一瞬だけ光った源の波は半径 $c t$ の球面にだけ届きます。3つの時刻の断面を示します。(b) 源が時刻0から $tau$ まで続くと、厚さ $c tau$ の殻が外へ進みます。高さは $1 \/ r$ に比例し、殻の内側には何も残りません。])

#stuck[
  #qa(
    [なぜ、$omega$ に $ii epsilon$ を足すのですか。足さないと、どうなりますか。],
    [極が実軸の上にあると、積分は決まりません。ごく小さな減衰を仮定すると、極は下半分に移ります（第25巻第12節）。極を下に置くと、$t < 0$ で0になる、原因のあとにだけ応答する解が選ばれます。逆に極を上に置くと、$t > 0$ で0になる解（先に応答が来て、源の時刻に消える解）が出ます。これも方程式の解ですが、原因より前に結果が出るので、ここでは使いません。],
  )
  #qa(
    [$integral_0^infinity cos k a dif k = pi delta(a)$ は、ふつうの積分ではありませんね。],
    [はい。ほかの関数をかけて積分したときに成り立つ等式です。$a$ でなめらかな関数をかけて積分すると、$a = 0$ の値の $pi$ 倍になります。第10巻第8節の $integral ee^(ii k x) dif k = 2 pi delta(x)$ の実部の、$k > 0$ の半分です。],
  )
]

#misread[
  「波は、届いたあともしばらく尾を引いて残る」は、波動方程式に従う3次元の波では誤りです。グリーン関数は時刻 $r \/ c$ のデルタ関数なので、一瞬の源の影響は一瞬だけ通りすぎ、そのあとには何も残りません（図7.1 (b) の殻の内側）。

  拡散方程式の熱核（第26巻第3節）が、すべての点にすぐ届いてなだらかに残るのとは違います。

  なお、2次元の波では尾が残ることが知られています（深追い注意）。
]

#summary[遅延グリーン関数は $G = delta(t - r \/ c) \/ (4 pi r)$ で、波は球面の上にだけ届きます。\ 解は遅れた時刻の源の重ね合わせで、振動数ごとには $ee^(ii k r) \/ (4 pi r)$ です。]

#exercise("E7-0", [同じ音が2つの点に届く時刻],kind:[例題])[
広い空間で1点から一瞬だけ出た音を、源を始点とする半直線上の2つの点で観測しました。遠い点は近い点から17~m先にあり、到着時刻は近い点で0.120~s、遠い点で0.170~sです。

距離 $r$ での遅延グリーン関数は $delta(t-r \/ c) \/ (4 pi r)$ です。近い点での応答を時間で積分した値は、遠い点の3倍でした。

音の速さ $c$ と、音が出た時刻を求めてください。
]

#part[確認問題]

#exercise("s7.1", [7.1])[
  $sigma>0$ とします。変換は $tilde(f)=integral f ee^(-ii bold(k) dot bold(r)) dif V$、$k=abs(bold(k))$ とします。1次元では $ee^(-x^2 \/ (2 sigma^2))$ の変換は $sigma sqrt(2 pi) ee^(-sigma^2 k^2 \/ 2)$ です。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$f(bold(r)) = ee^(-r^2 \/ (2 sigma^2))$ の変換が $(2 pi)^(3 \/ 2) sigma^3 ee^(-sigma^2 k^2 \/ 2)$ であることを、$x$、$y$、$z$ の積に分けて、1次元の式から示しなさい。],
    [(2)　(1) の $f$ について、$nabla^2 f$ の変換が $-k^2 tilde(f)$ になることを、$bold(k) = (k, 0, 0)$ の場合に確かめなさい。次の積分を使ってかまいません。
    $ integral_(-infinity)^infinity x^2 ee^(-x^2 \/ (2 sigma^2)) ee^(-ii k x) dif x = sigma^3 sqrt(2 pi) (1 - sigma^2 k^2) ee^(-sigma^2 k^2 \/ 2) $],
  )
]

#exercise("s7.2", [7.2])[
  $theta(t)$ は階段関数です。波数の大きさを $k$ とし、時間の逆変換では $c^2 \/ (c^2 k^2-omega^2)$ に $ee^(-ii omega t) \/ (2 pi)$ をかけ、極をずらして実軸上で積分します。$epsilon>0$ は最後に0に近づけます。
  遅延グリーン関数 $G = delta(t - r \/ c) \/ (4 pi r)$ について、次の問いに答えなさい。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　空間について変換した $tilde(G)(bold(k), t) = theta(t) c sin(c k t) \/ k$ について、$t -> +0$ で $tilde(G) -> 0$、$partial tilde(G) \/ partial t -> c^2$ を確かめ、振動子が力積でたたかれたときの速さの飛びと結びつけて説明しなさい。],
    [(2)　$t>0$ とします。$k -> 0$ で $tilde(G)(bold(k), t) -> c^2 t$ です。これは $integral G(bold(r), t) dif V$ に等しいはずです。デルタ関数を使って、$integral G dif V$ を直接計算して確かめなさい。],
    [(3)　$omega$ を $omega - ii epsilon$ に置きかえて極を上半分に置くと、$tilde(G)$ は $t > 0$ で0、$t < 0$ で $-c sin(c k t) \/ k$ になることを、留数定理で示しなさい。],
  )
]

#exercise("s7.3", [7.3])[
  $nabla^2 psi-(1 \/ c^2) partial^2 psi \/ partial t^2=-f$ を遅延グリーン関数で解きます。$s=abs(bold(r)-bold(r)')$ として $psi=integral f(bold(r)',t-s \/ c) \/ (4 pi s) dif V'$ です。
  原点に置いた点の源が、時間とともに $f = q delta^3 (bold(r)) g(t)$ と変わります（$q$ は定数）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　この積分から、$psi(bold(r), t) = q g(t - r \/ c) \/ (4 pi r)$ を示しなさい。],
    [(2)　$g(t)$ が $0 < t < tau$ で1、ほかで0なら、距離 $r$ の点で $psi != 0$ の時間を答えなさい。],
    [(3)　空気の中の音（$c = 340$~m/s）で、$tau = 1.0$~ms とします。$r = 34$~m の点に音が届き始める時刻と終わる時刻、殻の厚さ $c tau$ を求めなさい。],
  )
]

#deepdive[
  電磁気では、電荷と電流からポテンシャルを、ステップ5の遅れた時刻の積分で求めます。これを遅延ポテンシャルと呼び、動く電荷が電磁波を出すしくみの出発点になります（第28巻第1節「遅延ポテンシャル」）。

  ステップ6の $ee^(ii k r) \/ (4 pi r)$ は、量子力学の散乱の計算で、外へ出ていく球面波のグリーン関数として使います（第44巻第8節「ボルン近似」）。

  回折の式も、この関数から導けます（第24巻第5節「回折」）。2次元の波動方程式のグリーン関数は、$t > r \/ c$ のあいだずっと0でない形になり、一瞬の源のあとにも尾を引きます。

  広い膜の1点を一瞬たたくと、波の先頭が通りすぎたあとも、膜はすぐには平らに戻りません。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([3次元のフーリエ変換で、波動方程式を波数ごとの振動子の式にできる], [定義（3⁠次⁠元のフーリエ変換）、ステップ1、確認問題7.1]),
  ([留数定理と向きの積分で、遅延グリーン関数 $delta(t - r \/ c) \/ (4 pi r)$ を導ける], [ステップ2〜4、定義、式を読む、手が止まりやすいところ、確認問題7.2]),
  ([遅れた時刻の積分で解を書き、振動数ごとの成分が外へ向かう球面波になることを確かめられる], [ステップ5・6、図7.1、よくある誤解、確認問題7.3]),
)

#nextsec([第8節　固有関数展開])[
  最後の節では、グリーン関数を、スツルム-リウヴィル問題の固有関数の和で書きます。固有関数の組が「足りている」ことを使うと、源のある問題が、係数ごとの簡単な式に分かれます。
]
]
