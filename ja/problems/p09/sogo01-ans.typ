#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

#let r2 = calc.sqrt(2)
#let q1(t) = t / 4
#let q2(t) = calc.sin(t * 1rad) / 2
#let q3(t) = calc.sin(r2 * t * 1rad) / (4 * r2)

// 図2：突かれたあとの3両の位置（長さは v0/ω0、時間は 1/ω0 を1とする）。破線は重心 v0 t/4
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.72
  let sy = 0.85
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (12.6 * sx + 0.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.3), (0, 3.6 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((12.6 * sx + 0.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$omega_0 t$])
  content((0, 3.6 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[ずれ])
  for k in (4, 8, 12) { line((k * sx, -0.06), (k * sx, 0.06), stroke: st); content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$]) }
  for (k, tx) in ((1, [$v_0 \/ omega_0$]), (2, [$2 v_0 \/ omega_0$]), (3, [$3 v_0 \/ omega_0$])) { line((-0.06, k * sy), (0.06, k * sy), stroke: st); content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, tx)) }
  fplot(q1, 0, 12.6, sx: sx, sy: sy, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  fplot(t => q1(t) + q2(t) + q3(t), 0, 12.6, sx: sx, sy: sy, n: 200, stroke: (paint: c.blue, thickness: 1.2pt))
  fplot(t => q1(t) - q3(t), 0, 12.6, sx: sx, sy: sy, n: 200, stroke: (paint: c.orange, thickness: 1.8pt))
  fplot(t => q1(t) - q2(t) + q3(t), 0, 12.6, sx: sx, sy: sy, n: 200, stroke: (paint: c.green, thickness: 1.2pt, dash: "dash-dotted"))
  content((1.35 * sx, 1.08 * sy), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$x_1$])
  content((7.15 * sx, 2.32 * sy), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$x_2$（太線）])
  line((7.3 * sx, 2.3 * sy), (7.75 * sx, 2.22 * sy), stroke: (paint: c.orange, thickness: 0.4pt))
  content((4.9 * sx, 1.98 * sy), anchor: "south", lab(size: 8.5pt, fill: c.green)[$x_3$（一点鎖線）])
})

// 図3：1本目のばねの縮み (sin τ + sin(√2 τ)/√2)/2 と、上下の値 0.80、0.86（v0/ω0 を1とする）
#let fig3 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.72
  let sy = 1.2
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (12.6 * sx + 0.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.95 * sy), (0, 1.12 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((12.6 * sx + 0.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$omega_0 t$])
  content((0, 1.12 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[縮み $x_1 - x_2$])
  for k in (4, 8, 12) { line((k * sx, -0.06), (k * sx, 0.06), stroke: st); content((k * sx, if k == 8 { -0.14 } else { 0.12 }), anchor: if k == 8 { "north" } else { "south" }, lab(size: 8pt, fill: c.sub)[$#k$]) }
  line((0, 0.86 * sy), (12.6 * sx, 0.86 * sy), stroke: (paint: c.red, thickness: 0.8pt, dash: "dashed"))
  line((0, 0.8 * sy), (12.6 * sx, 0.8 * sy), stroke: (paint: c.red, thickness: 0.8pt, dash: "dotted"))
  content((12.6 * sx + 0.1, 0.87 * sy), anchor: "south-west", lab(size: 8pt, fill: c.red)[$0.86 v_0 \/ omega_0$])
  content((12.6 * sx + 0.1, 0.79 * sy), anchor: "north-west", lab(size: 8pt, fill: c.red)[$0.80 v_0 \/ omega_0$])
  fplot(t => q2(t) + 2 * q3(t), 0, 12.6, sx: sx, sy: sy, n: 220, stroke: (paint: c.blue, thickness: 1.2pt))
  let tl = calc.pi / (2 * r2)
  circle((tl * sx, (q2(tl) + 2 * q3(tl)) * sy), radius: 0.06, fill: c.red, stroke: none)
})

#solution([1], level: "sogo", title: [3両の列車：ぶつかる、しずまる、ゆさぶられる], aim: [からみ合った3両の動きを、3つの基準振動に分けておけば、突く・しずめる・ゆさぶるのどの問いにも、同じ分け方のまま答えられると知ること。], fuda: "9", back: [第5節の2次形式と正定値、第8節の質量をかけた内積・基準座標とエネルギー、第6節の固有値と増減、第10節の力と形の内積、第9節の分散関係])[
  #plan[
    (2) の3つの形が、全体の鍵です。質量が違うので、3つの形に分けるときは、質量をかけた内積を使います。一度分けてしまえば、突かれたあとの動き、エネルギー、抵抗、ゆさぶりのどれもが、1つの変数の問題になります。

    角振動数0の形 $(1, 1, 1)$ は、列車全体が進む動きで、重心の運動そのものです。(8) は、同じ考えを、おもりの列の分散関係につなげます。
  ]
  #solve[
    #strong[(1)]　2本のばねの伸びは $x_2 - x_1$ と $x_3 - x_2$ なので
    $ U = 1 / 2 k [(x_2 - x_1)^2 + (x_3 - x_2)^2] = 1 / 2 k (x_1^2 - 2 x_1 x_2 + 2 x_2^2 - 2 x_2 x_3 + x_3^2) $
    です。$x_1 x_2$ と $x_2 x_3$ の係数を、対称になるように半分ずつ分けると、$K$ の成分が決まります。
    $ K = k mat(1, -1, 0; -1, 2, -1; 0, -1, 1) $

    どの行も、成分の和は0です。この和は、$K$ を $(1, 1, 1)$ にかけたときの、その行の値です。$-K bold(x)$ はばねの力を並べたものなので、$-K (1, 1, 1)$ は、3両をそろって同じだけずらしたときに、それぞれの車両にはたらく力です。このとき、ばねは伸び縮みしないので、どの力も0です。

    $U$ は2乗の和なので、負になりません。しかし、$x_1 = x_2 = x_3$ なら、0でないずれでも $U = 0$ です。正定値は「零ベクトルでないすべての $bold(x)$ で正」という条件なので、$U$ は正定値ではありません。$(1, 1, 1)$ の向きは、ばねを伸び縮みさせずに、列車全体がそろって進む動きです。壁につながっていないので、もどす力がないのです。

    #kotae[$K$ は上の行列。そろってずらしても、ばねの力は出ないので、どの行の和も0。\ $U$ は、$(1, 1, 1)$（全体がそろって進む動き）で0になるので、正定値ではない。]

    #strong[(2)]　基準振動の条件は $K bold(v) = omega^2 M bold(v)$ です。形を1つずつ入れて、左辺が $M bold(v)$ の何倍になるかを見ます。
    $ K (1, 1, 1) &= (0, 0, 0), quad && M (1, 1, 1) = m (1, 2, 1) \
      K (1, 0, -1) &= k (1, 0, -1), quad && M (1, 0, -1) = m (1, 0, -1) \
      K (1, -1, 1) &= k (2, -4, 2), quad && M (1, -1, 1) = m (1, -2, 1) $
    左右を見比べると、$omega^2$ は順に $0$、$k \/ m = omega_0^2$、$2 k \/ m = 2 omega_0^2$ です。

    質量をかけた内積は、真ん中の成分だけ $2 m$ をかけます。
    $ (1, 1, 1) "と" (1, 0, -1) "：" quad & m + 0 - m = 0 \
      (1, 1, 1) "と" (1, -1, 1) "：" quad & m - 2 m + m = 0 \
      (1, 0, -1) "と" (1, -1, 1) "：" quad & m + 0 - m = 0 $
    ふつうの内積では、$(1, 1, 1)$ と $(1, -1, 1)$ が $1 - 1 + 1 = 1$ で、直交しません。

    #kotae[$K bold(v) = omega^2 M bold(v)$ が、$omega^2 = 0$、$omega_0^2$、$2 omega_0^2$ で成り立つ。質量をかけた内積はどれも0。\ ふつうの内積では $(1, 1, 1)$ と $(1, -1, 1)$ が1で、直交しない。]

    #strong[(3)]　3つの形を、順に $bold(v)_1$、$bold(v)_2$、$bold(v)_3$ とし、$bold(x) = q_1 bold(v)_1 + q_2 bold(v)_2 + q_3 bold(v)_3$ と表します。基準座標 $q_i$ は、$bold(v)_i$ との質量をかけた内積を、$bold(v)_i$ 自身との内積 $M_i$ で割ったものです。はじめに $M_i$ を求めます。
    $ M_1 = m + 2 m + m = 4 m, quad M_2 = m + m = 2 m, quad M_3 = m + 2 m + m = 4 m $

    突かれた直後の速度は $(v_0, 0, 0)$ です。どの形も1番目の成分が1なので、内積はどれも $m v_0$ で
    $ q'_1 (0) = (m v_0) / (4 m) = v_0 / 4, quad q'_2 (0) = (m v_0) / (2 m) = v_0 / 2, quad q'_3 (0) = (m v_0) / (4 m) = v_0 / 4 $
    となります。位置ははじめ0なので、$q_i (0) = 0$ です。

    $q_1$ は $q''_1 = 0$ なので等速、$q_2$ と $q_3$ は角振動数 $omega_0$、$sqrt(2) omega_0$ の単振動です。位置0から速度 $u$ で始まる単振動は $(u \/ omega) sin omega t$ なので
    $ q_1 = v_0 / 4 t, quad q_2 = v_0 / (2 omega_0) sin omega_0 t, quad q_3 = v_0 / (4 sqrt(2) omega_0) sin sqrt(2) omega_0 t $
    です。形の成分を読むと、$x_1 = q_1 + q_2 + q_3$、$x_2 = q_1 - q_3$、$x_3 = q_1 - q_2 + q_3$ で、示したい式になります（図2）。

    #zu([2], fig2, [突かれたあとの3両のずれ。破線は重心のずれ $v_0 t \/ 4$。ゆれながら、3両とも平均の速さ $v_0 \/ 4$ で進む。])

    #kotae[基準座標の速度 $v_0 \/ 4$、$v_0 \/ 2$、$v_0 \/ 4$ から $q_1$、$q_2$、$q_3$ を求め、$x_1 = q_1 + q_2 + q_3$、$x_2 = q_1 - q_3$、$x_3 = q_1 - q_2 + q_3$ に入れると、示したい式になる。]

    #strong[(4)]　基準座標ごとのエネルギーは一定なので、突かれた直後で計算します。$q_i (0) = 0$ なので、運動エネルギー $M_i q'_i (0)^2 \/ 2$ だけです。
    $ E_1 = (4 m) / 2 (v_0 / 4)^2 = (m v_0^2) / 8, quad E_2 = (2 m) / 2 (v_0 / 2)^2 = (m v_0^2) / 4, quad E_3 = (4 m) / 2 (v_0 / 4)^2 = (m v_0^2) / 8 $
    $m v_0^2 \/ 2$ で割ると、$1 \/ 4$、$1 \/ 2$、$1 \/ 4$ です。

    重心から確かめます。突かれたあと、列車には外から水平な力がはたらかないので、運動量 $m v_0$ は変わりません。全体の質量は $4 m$ なので、重心の速度は $v_0 \/ 4$ です。全体がそろって進む分の運動エネルギーは
    $ 1 / 2 dot 4 m dot (v_0 / 4)^2 = 1 / 4 dot 1 / 2 m v_0^2 $
    で、残りの $3 \/ 4$ が、重心から見た車両どうしのゆれです。$E_2 + E_3$ と一致します。

    #kotae[割合は、この順に $1 \/ 4$、$1 \/ 2$、$1 \/ 4$。\ 重心は速度 $v_0 \/ 4$ で進み、そのエネルギーは $1 \/ 4$ なので、ゆれは $3 \/ 4$。]

    #strong[(5)]　(3) の式を引くと、$q_1$ の項が消えて $x_1 - x_2 = q_2 + 2 q_3$ となります。
    $ x_1 - x_2 = v_0 / (2 omega_0) (sin omega_0 t + 1 / sqrt(2) sin sqrt(2) omega_0 t) $

    #strong[上から]。どちらの $sin$ も1をこえないので、どの時刻でも、次の値をこえません。
    $ x_1 - x_2 <= v_0 / (2 omega_0) (1 + 1 / sqrt(2)) = 0.8535 dots v_0 / omega_0 < 0.86 v_0 / omega_0 $

    #strong[下から]。最大値は、どの時刻の値よりも小さくなりません。そこで、大きそうな時刻を1つ選びます。2つ目の $sin$ がはじめて1になるのは $omega_0 t = pi \/ (2 sqrt(2))$ のときです。このとき1つ目の $sin$ は0.896 なので
    $ x_1 - x_2 = v_0 / (2 omega_0) (0.896 + 0.7071) = 0.8015 dots v_0 / omega_0 > 0.80 v_0 / omega_0 $
    です。最大の縮みは $0.80 v_0 \/ omega_0$ と $0.86 v_0 \/ omega_0$ のあいだにあります（図3）。

    #zu([3], fig3, [1本目のばねの縮み。赤い点は、下の値を出すために選んだ時刻。最大の縮みは、点線と破線のあいだにある。])

    #strong[数値]。$omega_0 = sqrt(2.0 times 10^6 \/ (2.0 times 10^4)) = 10$~rad/s、$v_0 \/ omega_0 = 0.050$~m です。縮みの最大は、$0.80 times 0.050 = 0.040$~m と $0.86 times 0.050 = 0.043$~m のあいだです。ばねの力は $k$ をかけて、$8.0 times 10^4$~N と $8.6 times 10^4$~N のあいだです。

    #kotae[$0.80 v_0 \/ omega_0$ と $0.86 v_0 \/ omega_0$ のあいだ。数値では、縮みの最大は 4.0〜4.3 cm、\ ばねの力の最大は $8.0 times 10^4$〜$8.6 times 10^4$~N。]

    #strong[(6)]　#strong[抵抗を行列で書く]。車両1は、車両2との速度の差から $-c (x'_1 - x'_2)$ の抵抗を受けます。ばねの力 $-k (x_1 - x_2)$ の $k$ を $c$ に、ずれを速度に替えた形です。車両2と3でも同じなので、抵抗の組は $-(c \/ k) K bold(x)'$ と書けます。これを運動方程式に加えます。
    $ M bold(x)'' = -K bold(x) - c / k K bold(x)' $

    #strong[分ける]。$bold(x) = q_1 bold(v)_1 + q_2 bold(v)_2 + q_3 bold(v)_3$ を入れ、$K bold(v)_j = omega_j^2 M bold(v)_j$ を使います。左から $bold(v)_i^upright(T)$ をかけると、質量をかけた内積の直交から $i$ 番目だけが残り、$M_i$ で割って
    $ q''_i + gamma_i q'_i + omega_i^2 q_i = 0, quad gamma_i = c / k omega_i^2 $
    となります。$omega_i^2 = 0$、$k \/ m$、$2 k \/ m$ を入れると、減衰係数は $0$、$c \/ m$、$2 c \/ m$ です。

    #strong[臨界減衰]。臨界減衰は、減衰係数が角振動数の2倍のときです。$2 c \/ m = 2 sqrt(2) omega_0$ から
    $ c = sqrt(2) m omega_0 = sqrt(2 k m) $
    です。このとき、$omega_0$ のほうの減衰係数は $c \/ m = sqrt(2) omega_0$ で、$2 omega_0$ より小さいので、臨界減衰には届きません。振動しながら、だんだん小さくなります。

    #strong[最後のようす]。$q_3$ は振動せずに、$q_2$ は振動しながら、どちらも0に近づきます。$q_1$ には抵抗がかからないので、$q_1 = v_0 t \/ 4$ のままです。最後には $x_1 = x_2 = x_3 = v_0 t \/ 4$ となり、ばねは自然の長さにもどって、3両がそろって速さ $v_0 \/ 4$ で進みます。はじめのエネルギーの $3 \/ 4$ は、抵抗で失われます。

    #kotae[$q''_i + (c \/ k) omega_i^2 q'_i + omega_i^2 q_i = 0$ に分かれる。$c = sqrt(2 k m)$。\ $(1, -1, 1)$ のゆれは振動せずに、$(1, 0, -1)$ のゆれは振動しながら消え、最後は3両とも速さ $v_0 \/ 4$ で進む。]

    #strong[(7)]　力を並べると $bold(F) = (0, F_0, 0)$ で、運動方程式は $M bold(x)'' = -K bold(x) + bold(F) cos Omega t$ です。左から $bold(v)_i^upright(T)$ をかけると
    $ M_i q''_i = -M_i omega_i^2 q_i + (bold(v)_i dot bold(F)) cos Omega t $
    となります。力と形の内積は、2番目の成分に $F_0$ をかけたもので、順に $F_0$、$0$、$-F_0$ です。$q_i = Q_i cos Omega t$ を入れて解くと
    $ Q_1 = -F_0 / (4 m Omega^2), quad Q_2 = 0, quad Q_3 = -F_0 / (4 m (2 omega_0^2 - Omega^2)) $
    です。$X_1 = X_3 = Q_1 + Q_3$、$X_2 = Q_1 - Q_3$ を、分母をそろえて計算します。
    $ X_1 = X_3 &= -F_0 / (4 m) dot ((2 omega_0^2 - Omega^2) + Omega^2) / (Omega^2 (2 omega_0^2 - Omega^2)) = -F_0 / (2 m) dot omega_0^2 / (Omega^2 (2 omega_0^2 - Omega^2)) \
      X_2 &= -F_0 / (4 m) dot ((2 omega_0^2 - Omega^2) - Omega^2) / (Omega^2 (2 omega_0^2 - Omega^2)) = F_0 / (2 m) dot (Omega^2 - omega_0^2) / (Omega^2 (2 omega_0^2 - Omega^2)) $

    #strong[共鳴の違い]。角振動数 $omega_0$ の形 $(1, 0, -1)$ では、機関車は動きません。そこを押しても仕事ができず、力との内積は0で、$Q_2 = 0$ です。共鳴するのは $Omega = sqrt(2) omega_0$ だけです。一方、車両1を押すと、内積は $F_0$ です。$Q_2$ は $F_0 \/ [2 m (omega_0^2 - Omega^2)]$ となり、$Omega$ が $omega_0$ に近づくと、限りなく大きくなります。

    #strong[機関車が動かない理由]。$Omega = omega_0$ を入れると、残った2つの振幅が等しくなります。
    $ Q_1 = Q_3 = -F_0 / (4 m omega_0^2), quad X_2 = Q_1 - Q_3 = 0, quad X_1 = X_3 = Q_1 + Q_3 = -F_0 / (2 m omega_0^2) = -F_0 / (2 k) $
    機関車の位置で、2つの基準振動がちょうど打ち消し合っています。

    力でも確かめます。機関車が止まっているとき、前後の車両が2本のばねで機関車を引く力は
    $ k x_1 + k x_3 = 2 k X_1 cos Omega t = -F_0 cos Omega t $
    です。これが、加えた力 $F_0 cos Omega t$ をいつもちょうど打ち消すので、機関車は止まったままです。

    #kotae[$X_1 = X_3 = -F_0 omega_0^2 \/ [2 m Omega^2 (2 omega_0^2 - Omega^2)]$、$X_2 = F_0 (Omega^2 - omega_0^2) \/ [2 m Omega^2 (2 omega_0^2 - Omega^2)]$。\ $(1, 0, -1)$ と力の内積は、機関車を押すと0、車両1を押すと $F_0$。\ $Omega = omega_0$ では、前後の車両のばねの力が、機関車に加えた力を打ち消す。]

    #strong[(8)]　両端でない車両は、両どなりのばねから力を受けます。
    $ m x''_n = k (x_(n + 1) - 2 x_n + x_(n - 1)) $
    $x_n$ に $cos (n - 1 \/ 2) theta$ を入れます。加法定理から $x_(n + 1) + x_(n - 1) = 2 cos theta dot x_n$ となるので、右辺は
    $ -2 k (1 - cos theta) x_n = -4 k sin^2 theta / 2 dot x_n $
    です。左辺は $-m omega^2 x_n$ なので、$omega = 2 omega_0 sin (theta \/ 2)$ です。$j = 0$ は $omega = 0$（全体が進む動き）で、0でないいちばん小さいものは、$j = 1$、$theta = pi \/ N$ のときです。
    $ omega = 2 omega_0 sin pi / (2 N) $

    $N = 30$、$omega_0 = 10$~rad/s では、角 $pi \/ 60$ が小さいので、$sin (pi \/ 60) approx pi \/ 60$ と近似します。
    $ omega approx 2 times 10 times pi / 60 approx 1.05 "rad/s", quad (2 pi) / omega approx (2 N) / omega_0 = 60 / 10 = 6.0 "s" $

    形は $cos (n - 1 \/ 2) pi \/ N$ で、いちばんうしろの車両から前へ向かって、正の値から負の値へ、1回だけ符号が変わります。列車の前半分とうしろ半分が、逆向きに動いて、列車全体が1本の長いばねのように伸び縮みする動きです。周期はほぼ $2 N \/ omega_0$ で、車両の数に比例します。長い列車ほど、ゆっくりした、全体にわたるゆれが起こります。

    #kotae[$2 omega_0 sin (pi \/ (2 N))$。$N = 30$ では約 1.05 rad/s、周期は約 6.0 s。\ 前半分とうしろ半分が逆向きに動く伸び縮み。周期は車両の数にほぼ比例。]
  ]
  #verify(
    unit: [$v_0 \/ omega_0$ は m です。(6) の $sqrt(2 k m)$ は、(N/m)·kg $=$ (kg/s)² の平方根で kg/s となり、速度をかけると力になります。(7) の $F_0 \/ (m Omega^2)$ は m です。],
    limit: [(7) で $Omega$ がとても大きいと、$X_2$ はほぼ $-F_0 \/ (2 m Omega^2)$ で、質量 $2 m$ の機関車だけが動きます。$Omega$ がとても小さいと、3両ともほぼ $-F_0 \/ (4 m Omega^2)$ で、質量 $4 m$ の1つの物体と同じです。],
    number: [(3) を微分して $t = 0$ とすると、$v_0$ にかかる数は、車両1で $1 \/ 4 + 1 \/ 2 + 1 \/ 4 = 1$、車両2で $1 \/ 4 - 1 \/ 4 = 0$、車両3で $1 \/ 4 - 1 \/ 2 + 1 \/ 4 = 0$ となり、はじめの速度に合います。(5) の縮みを細かく計算すると、はじめの山の高さは $0.823 v_0 \/ omega_0$ で、はさんだ範囲に入ります。],
  )
  #pitfall[
    #slip([(3) で、ふつうの内積を使って分け、$q'_1 (0) = v_0 \/ 3$ とする], [質量が違うときに直交するのは、質量をかけた内積です。], [運動量が $4 m dot v_0 \/ 3$ となり、はじめの $m v_0$ と合いません。])
    #slip([(5) で、はじめのエネルギーが全部、1本目のばねにたまるとする], [縮みは $v_0 \/ omega_0 = 5.0$~cm になりますが、$1 \/ 4$ は列車全体が進む分です。], [ゆれの分 $3 \/ 4$ がすべてたまっても $sqrt(3 \/ 4) v_0 \/ omega_0 approx 4.3$~cm で、届きません。])
    #slip([(7) で、角振動数0の $(1, 1, 1)$ は振動しないからと、$Q_1$ を落とす], [もどす力がなくても、周期的な力で押されれば、同じ周期でゆれます。], [$Omega = omega_0$ で $X_2 = F_0 \/ (4 k)$ となり、「機関車が動かない」と合いません。])
  ]
  #further[
    (8) の周期 $2 N \/ omega_0$ は、「押された」という知らせが、1両あたり $1 \/ omega_0$ の時間でとなりへ伝わり、列車を往復する時間と読めます。車両を細かく分けた極限で、これが一定の速さで伝わる波になることは、第11巻第1節「格子から弦へ」で導きます。
  ]
]
