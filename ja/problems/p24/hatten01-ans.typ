#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：α = 8.0×10³ /m のときの光の道 x = (sinφ0/α) sin(αz/cosφ0)。φ0 = 0.20（青の実線）、0.10（橙の破線）、0（灰）。横は mm、縦は μm（縦を大きくのばした）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 5.6
  let sy = 0.042
  let al = 8.0 // 1/mm
  let path(ph) = z => 1000 * calc.sin(ph * 1rad) / al * calc.sin(al * z / calc.cos(ph * 1rad) * 1rad)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (1.72 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -30 * sy), (0, 34 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.72 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$（mm）])
  content((0, 34 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$（μm）])
  for k in (-25, 25) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  fplot(path(0.20), 0, 1.62, sx: sx, sy: sy, n: 200, stroke: (paint: c.blue, thickness: 1.2pt))
  fplot(path(0.10), 0, 1.62, sx: sx, sy: sy, n: 200, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  let half = calc.pi / al
  for i in (1, 2, 3, 4) {
    circle((i * half * sx, 0), radius: 0.06, fill: c.ink, stroke: none)
  }
  content((1 * half * sx + 0.08, 0.07), anchor: "south-west", lab(size: 8pt)[$pi \/ alpha = 0.39$])
  content((0.5 * half * sx, 25.6 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[$phi_0 = 0.20$])
  content((0.5 * half * sx, 5.6 * sy), anchor: "center", lab(size: 8pt, fill: c.orange)[$0.10$])
})

#solution([1], level: "hatten", title: [遠まわりしても遅れない光], aim: [屈折率が少しずつ変わるところを薄い層に分け、層ごとのスネルの法則から光の道の微分方程式を作って解き、道にそって時間を足すこと。], fuda: "24-1, 24-3, 3-5", back: [第1節のスネルの法則、第3節の臨界角、第3巻の単振動の式とその解])[
  #plan[
    芯が一様なら、斜めの光は軸の向きの速さが遅くなるだけです。屈折率が場所で変わるときは、芯を、軸に平行なごく薄い層に分けます。層の境目ごとにスネルの法則が成り立つので、光が進んでも変わらない量が1つ見つかります。

    その量から、道の傾き $upright(d) x \/ upright(d) z$ が $x$ の式で書けます。もう1回微分すると、よく知っている微分方程式になります。時間は、道の小さな部分ごとに「長さ÷速さ」を作り、道にそって足します。
  ]
  #solve[
    #strong[(1)]　芯の中の光の速さは $c \/ n_0$ で、軸の向きの成分は $(c \/ n_0) cos phi$ です。反射しても、軸となす角の大きさは変わりません。長さ $L$ を進む時間 $T_1 (phi)$ は、$L$ を軸の向きの成分で割ったものです。
    $ T_1 (phi) = (n_0 L) / (c cos phi) $
    まっすぐ進む光（$phi = 0$）の時間は $T_0 = n_0 L \/ c$ です。$1 \/ cos phi approx 1 + phi^2 \/ 2$ を使うと、時間の差は次のようになります。
    $ T_1 (phi) - T_0 = T_0 (1 / (cos phi) - 1) approx T_0 phi^2 / 2 $

    問題文の 0.20 rad は、全反射の条件 $1.50 sin(pi \/ 2 - phi) >= 1.47$、つまり $cos phi >= 0.980$ から出る値です。

    #kotae[時間は $n_0 L \/ (c cos phi)$、まっすぐ進む光との差は $(n_0 L \/ c) phi^2 \/ 2$。]

    #strong[(2)]　芯を、軸に平行な薄い層に分け、1つの層の中では屈折率が一定とみます。層の境目の法線は $x$ の向きなので、軸となす角が $phi$ の光の入射角は $pi \/ 2 - phi$ です。スネルの法則から、となりあう層で $n sin(pi \/ 2 - phi) = n cos phi$ が等しくなります。

    これがどの境目でも成り立つので、$n cos phi$ は、光の道の上のどこでも同じ値です。軸の上（$x = 0$）では屈折率が $n_0$、角が $phi_0$ なので、次の式が成り立ちます。
    $ n(x) cos phi = n_0 cos phi_0 $

    つぎに、道の傾き $upright(d) x \/ upright(d) z = tan phi$ を $x$ で表します。そのために、$tan^2 phi = 1 \/ cos^2 phi - 1$ を使い、上の式から出る $cos phi = n_0 cos phi_0 \/ n(x)$ を入れます。
    $ ((dif x) / (dif z))^2 &= n(x)^2 / (n_0^2 cos^2 phi_0) - 1 \
      &= (1 - alpha^2 x^2) / (cos^2 phi_0) - 1 \
      &= (sin^2 phi_0 - alpha^2 x^2) / (cos^2 phi_0) $
    右辺は負になれないので、光は $abs(x) <= sin phi_0 \/ alpha$ の範囲から出ません。

    平方根を開くと符号の場合分けが要るので、そのかわりに両辺を $z$ で微分します。
    $ 2 (dif x) / (dif z) (dif^2 x) / (dif z^2) = -(2 alpha^2 x) / (cos^2 phi_0) (dif x) / (dif z) $
    両辺を $2 (upright(d) x \/ upright(d) z)$ で割ると、単振動の式になります。時刻のかわりが $z$、角振動数のかわりが $alpha \/ cos phi_0$ です。
    $ (dif^2 x) / (dif z^2) = -(alpha / (cos phi_0))^2 x $

    割れないのは、傾きが0になる、軸からいちばん離れた点だけです。その点でも、光が軸に平行に進みつづけることはありません。軸から遠い側ほど屈折率が小さく、光が速いので、波面の遠い側が先に進み、向きが軸のほうへ傾くからです。この式は、その点でも成り立ちます。

    単振動の式の解は、$A$、$B$ を定数として次の形です。
    $ x(z) = A cos (alpha z) / (cos phi_0) + B sin (alpha z) / (cos phi_0) $
    $x(0) = 0$ から $A = 0$ です。$z = 0$ での傾きは $tan phi_0$ なので、$B alpha \/ cos phi_0 = tan phi_0$ から $B = sin phi_0 \/ alpha$ です。光の道は、次のように決まります。
    $ x(z) = (sin phi_0) / alpha sin((alpha z) / (cos phi_0)) $

    #zu([2], fig2, [$alpha = 8.0 times 10^3 "/m"$ のときの光の道（縦を大きくのばした）。角が違っても、軸を横切る点（黒い点）は、ほとんど同じ。])

    軸からいちばん離れる距離は、$sin$ の前の係数です。軸を横切るのは $alpha z \/ cos phi_0$ が $pi$ 増えるごとです。それぞれに数値を入れます。
    $ (sin phi_0) / alpha = 0.199 / (8.0 times 10^3) approx 2.5 times 10^(-5) "m", quad (pi cos phi_0) / alpha = (3.14 times 0.980) / (8.0 times 10^3) approx 3.8 times 10^(-4) "m" $

    角が小さければ $cos phi_0 approx 1$ なので、軸を横切る間隔は、角によらずほぼ $pi \/ alpha$ です。軸の上の1点から出た光は、いったん離れても、$pi \/ alpha$ 進むごとに、ほぼ同じ点に集まります（図2）。

    #kotae[$x(z) = (sin phi_0 \/ alpha) sin(alpha z \/ cos phi_0)$。いちばん離れる距離は 25 μm、軸を横切る間隔は 0.38 mm。1点から小さい角で出た光は、$pi \/ alpha$ 進むごとに、ほぼ1点に集まる。]

    #strong[(3)]　$z$ が $upright(d) z$ 進むあいだの道の長さは $upright(d) z \/ cos phi$、そこでの速さは $c \/ n$ です。長さを速さで割り、$cos phi = n_0 cos phi_0 \/ n$ を入れます。
    $ dif t = (n dif z) / (c cos phi) = (n(x)^2 dif z) / (c n_0 cos phi_0) = n_0 / (c cos phi_0) (1 - alpha^2 x^2) dif z $
    これを $z = 0$ から $L$ まで足します。(2) の道では $alpha^2 x^2 = sin^2 phi_0 sin^2 (alpha z \/ cos phi_0)$ です。$L$ は軸を横切る間隔よりずっと長いので、後ろの $sin^2$ は、その平均の $1 \/ 2$ でおきかえられます。最後に $sin^2 phi_0 = 1 - cos^2 phi_0$ を使います。
    $ T_2 (phi_0) = (n_0 L) / (c cos phi_0) (1 - (sin^2 phi_0) / 2) = (n_0 L) / c dot (1 + cos^2 phi_0) / (2 cos phi_0) $

    まっすぐ進む光との差は、通分すると2乗の形にまとまります。角が小さいとき、$1 - cos phi_0 approx phi_0^2 \/ 2$ で、分母はほぼ2です。
    $ T_2 (phi_0) - T_0 = T_0 (1 - cos phi_0)^2 / (2 cos phi_0) approx T_0 phi_0^4 / 8 $
    差は、$phi_0$ の2乗ではなく、4乗でしか増えません。

    パルスの広がりは、いちばん早い光（角0）と、いちばん遅い光（角 0.20）の、着く時刻の差です。まっすぐ進む光の時間は $T_0 = 1.50 times 1.0 times 10^3 \/ (3.00 times 10^8) = 5.0 times 10^(-6)$~s です。(1) と (2) のファイバーの広がりは、順に
    $ 5.0 times 10^(-6) times 0.20^2 / 2 = 1.0 times 10^(-7) "s", quad 5.0 times 10^(-6) times 0.20^4 / 8 = 1.0 times 10^(-9) "s" $
    となり、屈折率を場所で変えると、広がりは100分の1になります。

    遅れない理由を、2つの変化に分けて見ます。角が小さいとき、道の長さは、軸の長さの $1 \/ cos phi approx 1 + phi^2 \/ 2$ 倍です。(2) の道では $phi^2$ の平均が $phi_0^2 \/ 2$ なので、道の長さは、平均で割合 $phi_0^2 \/ 4$ だけ長くなります。

    一方、軸から離れたところでは屈折率が小さく、光は速く進みます。$n \/ n_0 approx 1 - alpha^2 x^2 \/ 2$ で、$alpha^2 x^2$ の平均も $phi_0^2 \/ 2$ です。同じ長さにかかる時間は、割合で $phi_0^2 \/ 4$ だけ短くなります。遠まわりの分と、速いところを通る分が、$phi_0^2$ の項まで、ちょうど打ち消し合うのです。

    #kotae[時間は $(n_0 L \/ c)(1 + cos^2 phi_0) \/ (2 cos phi_0)$、まっすぐ進む光との差は $(n_0 L \/ c) phi_0^4 \/ 8$。広がりは (1) が 0.10 μs、(2) が 1.0 ns。遠まわりをする光ほど、軸から離れた、屈折率の小さい（速い）ところを通るから。]
  ]
  #verify(
    unit: [$alpha x$ に単位がないので、$alpha$ は 1/m です。$sin phi_0 \/ alpha$ は長さ、$n_0 L \/ c$ は m ÷ (m/s) $=$ s で、そろっています。],
    limit: [$alpha -> 0$ とすると、芯は一様になります。$sin(alpha z \/ cos phi_0) approx alpha z \/ cos phi_0$ なので、(2) の道は $x = z tan phi_0$ で、まっすぐな光に戻ります。また、$phi_0 -> 0$ では $T_2 -> n_0 L \/ c$ です。],
    number: [軸からいちばん離れた点では、光は軸に平行（$cos phi = 1$）なので、そこの屈折率は $n_0 cos phi_0 = 1.50 times 0.980 = 1.47$ です。(1) の外側の屈折率と同じで、2つのファイバーは、同じ大きさの屈折率の差で、同じ角までの光を閉じこめています。],
  )
  #pitfall[
    #slip([(2) で、軸となす角のまま $n sin phi = n_0 sin phi_0$ とする], [スネルの法則の角は、境目の法線から測ります。ここでは法線が軸に垂直なので、$sin$ は $cos phi$ に変わります。], [屈折率が 1.47 のところで $sin phi = 0.199 times 1.50 \/ 1.47 approx 0.203$ となり、軸から離れるほど傾きが大きくなります。光は軸へもどれず、ファイバーになりません。])
    #slip([(3) で、道の長さだけを数え、速さを $c \/ n_0$ のままにする], [軸から離れたところでは、光は $c \/ n_0$ より速く進みます。], [差が割合で $phi_0^2 \/ 4 = 0.010$、広がりが約 50 ns となり、正しい値の50倍になります。速さの式に $n(x)$ を使ったかを見直すと気づけます。])
    #slip([(3) で、$alpha^2 x^2$ を、いちばん大きな値 $sin^2 phi_0$ でおきかえる], [$sin^2$ の平均は1ではなく $1 \/ 2$ です。], [時間が $(n_0 L \/ c) cos phi_0$ となり、まっすぐ進む光より約 $0.10$~μs 早く着くことになります。いつも軸からいちばん遠い、いちばん速いところを、軸に平行に進む光の時間になっています。])
  ]
  #further[
    屈折率を $n(x) = n_0 \/ cosh alpha x$ とすると、この計算の範囲では、どの角の光も、軸をまっすぐ進む光とまったく同じ時間で着きます。小さい $x$ では $n^2 approx n_0^2 (1 - alpha^2 x^2)$ で、(2) の形に戻ります。少しずつ変わるところを層に分けて波を追う見方は、第43巻第9節「WKB近似と接続公式」で、粒子の波に使います。
  ]
]
