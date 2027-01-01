#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：κ = 1（Ω = ω₀）の傾いたつり合い（θ₁ = 49.98°、θ₂ = 58.25°）と、おもりにはたらく力。矢印の長さは力に比例（mg = 0.7 cm）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let l = 2.9
  let a = 49.983deg
  let b = 58.254deg
  let f = 0.7
  let P = (l * calc.sin(a), -l * calc.cos(a))
  let Q = (P.at(0) + l * calc.sin(b), P.at(1) - l * calc.cos(b))
  let dash = (paint: c.sub, thickness: 0.5pt, dash: "dashed")
  line((0, 0.45), (0, -3.5), stroke: dash)
  line((0, 0.45), (0, 0), stroke: (paint: c.sub.darken(30%), thickness: 2pt))
  line((0, 0), P, stroke: (paint: c.sub, thickness: 0.8pt))
  line(P, Q, stroke: (paint: c.sub, thickness: 0.8pt))
  arc((0, 0), start: -90deg, stop: -90deg + a, radius: 0.7, anchor: "origin", stroke: (paint: c.orange, thickness: 0.7pt))
  content((0.42, -0.92), anchor: "center", lab(size: 8pt, fill: c.orange)[$50 degree$])
  line(P, (P.at(0), P.at(1) - 1.75), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  arc(P, start: -90deg, stop: -90deg + b, radius: 0.95, anchor: "origin", stroke: (paint: c.orange, thickness: 0.7pt))
  content((P.at(0) + 0.6, P.at(1) - 1.0), anchor: "center", lab(size: 8pt, fill: c.orange)[$58 degree$])
  let n1 = 2 / calc.cos(a)
  let n2 = 1 / calc.cos(b)
  let u1 = (-calc.sin(a), calc.cos(a))
  let u2 = (-calc.sin(b), calc.cos(b))
  let F(p, vx, vy, col) = arr(p, (p.at(0) + vx * f, p.at(1) + vy * f), color: col, w: 1.4pt)
  F(P, u1.at(0) * n1, u1.at(1) * n1, c.red)
  F(P, -u2.at(0) * n2, -u2.at(1) * n2, c.red)
  F(P, 0, -1, c.ink)
  F(P, calc.sin(a), 0, c.green)
  F(Q, u2.at(0) * n2, u2.at(1) * n2, c.red)
  F(Q, 0, -1, c.ink)
  F(Q, calc.sin(a) + calc.sin(b), 0, c.green)
  circle((0, 0), radius: 0.06, fill: white, stroke: 0.8pt + c.ink)
  circle(P, radius: 0.11, fill: c.blue, stroke: none)
  circle(Q, radius: 0.11, fill: c.blue, stroke: none)
  content((1.2, -0.75), anchor: "south-west", lab(size: 8.5pt, fill: c.red)[$2 m g \/ cos theta_1$])
  content((3.95, -2.55), anchor: "south-west", lab(size: 8.5pt, fill: c.red)[$m g \/ cos theta_2$])
  content((P.at(0) - 0.14, P.at(1) - 0.45), anchor: "east", lab(size: 8.5pt)[$m g$])
  content((Q.at(0) - 0.14, Q.at(1) - 0.52), anchor: "east", lab(size: 8.5pt)[$m g$])
  content((P.at(0) + 0.6, P.at(1) + 0.02), anchor: "west", lab(size: 8.5pt, fill: c.green)[$m Omega^2 x_1$])
  content((Q.at(0) + 1.2, Q.at(1)), anchor: "west", lab(size: 8.5pt, fill: c.green)[$m Omega^2 x_2$])
})

#solution([1], level: "sogo", title: [回る軸につるした2重振り子], aim: [回る装置のラグランジアンを1つ書き、そこから、小さな振動・不安定になる境・傾いたつり合い・棒の張力・モーターのトルクを、順に取り出すこと。運動エネルギーと遠心力の項が同じ形になることの意味を読むこと。], fuda: "12", back: [第9節の回る輪のビーズ、第10節の2重振り子のラグランジアンと基準振動、第8節の拘束に乗数をかけて足す方法、第7節の一般化運動量])[
  #plan[
    回る平面の中の速度は、回さない2重振り子と同じです。平面に垂直な速度は「角速度×軸からの距離」です。2つは垂直なので、速さの2乗は足し算になります。

    (2)〜(4) は、小さな振れの2次までのラグランジアンを使います。運動エネルギーの項と $Omega^2$ の項が同じ形なので、回さないときの計算が、文字の置きかえだけで使えます。

    (5)(6) は、すべての速度を0にした方程式、つまり $L$ の偏微分だけを見ます。(7) は、$phi$ を座標に加えて、角運動量の変わる速さからトルクを読みます。
  ]
  #solve[
    #strong[(1)]　おもりの、軸からの距離を $x_1$、$x_2$、棒をつないだ点から測った高さを $y_1$、$y_2$ とします。
    $ x_1 = ell sin theta_1, quad x_2 = ell (sin theta_1 + sin theta_2) $
    $ y_1 = -ell cos theta_1, quad y_2 = -ell (cos theta_1 + cos theta_2) $

    #strong[平面の中の速度]は、$x_j$ と $y_j$ を時刻で微分して求めます。上のおもりの速さの2乗は $ell^2 dot(theta)_1^2$ です。下のおもりでは
    $ dot(x)_2 = ell (dot(theta)_1 cos theta_1 + dot(theta)_2 cos theta_2), quad dot(y)_2 = ell (dot(theta)_1 sin theta_1 + dot(theta)_2 sin theta_2) $
    です。2乗して足し、$cos theta_1 cos theta_2 + sin theta_1 sin theta_2 = cos(theta_1 - theta_2)$ を使います。
    $ dot(x)_2^2 + dot(y)_2^2 = ell^2 (dot(theta)_1^2 + dot(theta)_2^2 + 2 dot(theta)_1 dot(theta)_2 cos(theta_1 - theta_2)) $

    #strong[平面に垂直な速度]は、軸のまわりに回る速さ $Omega x_1$、$Omega x_2$ です。平面の中の速度と垂直なので、速さの2乗はそのまま足せます。
    $ T = 1 / 2 m (ell^2 dot(theta)_1^2 + dot(x)_2^2 + dot(y)_2^2) + 1 / 2 m Omega^2 (x_1^2 + x_2^2) $
    平面の中の $dot(theta)_1^2$ の項は、2つのおもりの分を合わせて $m ell^2 dot(theta)_1^2$ になります。

    ポテンシャルエネルギーは $U = m g (y_1 + y_2) = -m g ell (2 cos theta_1 + cos theta_2)$ です。$x_1$、$x_2$ を入れて $L = T - U$ を作ると、問題の式になります。平面に垂直な力は、ちょうつがいが受けます。$theta_1$、$theta_2$ をずらすときに仕事をしないので、方程式には入りません。

    #kotae[問題の式になる。決め手は、平面に垂直な速さ $Omega x_1$、$Omega x_2$ の2乗が、そのまま運動エネルギーに加わること。]

    #strong[(2)]　運動エネルギーの $dot(theta)_1 dot(theta)_2$ は、すでに2次なので、$cos(theta_1 - theta_2) approx 1$ とします。$Omega^2$ の項では $sin theta approx theta$ を使います。
    $ 1 / 2 m ell^2 Omega^2 (theta_1^2 + (theta_1 + theta_2)^2) = m ell^2 Omega^2 (theta_1^2 + 1 / 2 theta_2^2 + theta_1 theta_2) $
    重力の項は $cos theta approx 1 - theta^2 \/ 2$ です。定数を除き、$g = ell omega_0^2$ で書きかえてまとめます。
    $ L approx m ell^2 ((dot(theta)_1^2 + 1 / 2 dot(theta)_2^2 + dot(theta)_1 dot(theta)_2) + Omega^2 (theta_1^2 + 1 / 2 theta_2^2 + theta_1 theta_2) - omega_0^2 (theta_1^2 + 1 / 2 theta_2^2)) $
    1つ目と2つ目のかっこは、$dot(theta)_1$、$dot(theta)_2$ と $theta_1$、$theta_2$ が入れかわっただけの、同じ形です。

    #strong[理由]。小さな振れでは、おもりはほとんど水平に動くので、平面の中の運動エネルギーは $(1 \/ 2) m (dot(x)_1^2 + dot(x)_2^2)$ です。いっぽう、回る速さの分は $(1 \/ 2) m Omega^2 (x_1^2 + x_2^2)$ です。$x_1 = ell theta_1$ と $x_2 = ell (theta_1 + theta_2)$ は、角の1次の式なので、$dot(x)_1$、$dot(x)_2$ も、角速度の同じ1次の式です。同じ2乗の和に同じ式を入れるので、同じ形になります。

    #kotae[$Omega^2$ の項は $m ell^2 Omega^2 (theta_1^2 + theta_2^2 \/ 2 + theta_1 theta_2)$ で、運動エネルギーの項と同じ形。\ 水平な位置 $x_j$ が角の1次の式で、一方は $dot(x)_j^2$、もう一方は $Omega^2 x_j^2$ の和だから。]

    #strong[(3)]　(2) の $L$ から、ラグランジュ方程式を出します。
    $ 2 dot.double(theta)_1 + dot.double(theta)_2 - Omega^2 (2 theta_1 + theta_2) + 2 omega_0^2 theta_1 = 0 $
    $ dot.double(theta)_1 + dot.double(theta)_2 - Omega^2 (theta_1 + theta_2) + omega_0^2 theta_2 = 0 $
    $theta_1 = a_1 cos(omega t - alpha)$、$theta_2 = a_2 cos(omega t - alpha)$ とおくと、2階微分は $-omega^2$ 倍です。すると $-omega^2$ と $-Omega^2$ が、同じ組み合わせ $2 a_1 + a_2$、$a_1 + a_2$ にかかります。そこで $Lambda = omega^2 + Omega^2$ とおいて、まとめます。
    $ 2 (omega_0^2 - Lambda) a_1 - Lambda a_2 = 0, quad -Lambda a_1 + (omega_0^2 - Lambda) a_2 = 0 $

    これは、回さないとき（$Omega = 0$）の式の $omega^2$ を、$Lambda$ におきかえたものです。したがって、形 $a_2 \/ a_1$ と $Lambda$ の値は、回さないときの形と角振動数の2乗に、そのまま等しくなります。$omega^2 = Lambda - Omega^2$ なので、角振動数の2乗は $Omega^2$ だけ小さくなります。

    値を求めます。$a_1 = a_2 = 0$ 以外の解があるのは、行列式が0のときです。
    $ 2 (omega_0^2 - Lambda)^2 - Lambda^2 = 0, quad "つまり" quad sqrt(2) (omega_0^2 - Lambda) = plus.minus Lambda $
    $Lambda$ について解き、分母を有理化すると $Lambda = (2 minus.plus sqrt(2)) omega_0^2$ です。形は、2本目の式から $a_2 \/ a_1 = Lambda \/ (omega_0^2 - Lambda) = plus.minus sqrt(2)$ です。

    #kotae[$omega^2 = (2 minus.plus sqrt(2)) omega_0^2 - Omega^2$、形は $a_2 \/ a_1 = plus.minus sqrt(2)$（複号同順）。\ 回さないときの $omega^2$ が、$omega^2 + Omega^2$ におきかわるだけなので、形は変わらない。]

    #strong[(4)]　$Omega$ を大きくしていくと、先に0になるのは、ゆっくりの振動の $omega^2 = (2 - sqrt(2)) omega_0^2 - Omega^2$ です。これが負になると、この形のずれは振動せず、時間とともに大きくなるので、まっすぐ下がった位置は不安定です。境は
    $ Omega_"c" = sqrt(2 - sqrt(2)) thin omega_0 approx 0.765 omega_0 $
    です。$ell = 0.50$~m では $omega_0 = sqrt(9.8 \/ 0.50) = sqrt(19.6) approx 4.43$~rad/s なので
    $ Omega_"c" approx 0.765 times 4.43 approx 3.39 "rad/s", quad (3.39 times 60) / (2 times 3.14) approx 32 "（" 1 med "分あたりの回転）" $
    です。境を少しこえたとき、速い振動のほうの $omega^2$ はまだ正で、その形のずれは大きくなりません。開いていくのは、ゆっくりの振動の形、つまり2本の棒が同じ側へ、下の角が上の角の $sqrt(2)$ 倍になる形です。

    #kotae[$Omega_"c" = sqrt(2 - sqrt(2)) thin omega_0 approx 0.765 omega_0$。$ell = 0.50$~m では 3.4 rad/s、1分に約32回転。\ 2本とも同じ側へ、下の角が上の角の約 1.4 倍の形で開き始める。]

    #strong[(5)]　平面の中で止まっているので、角速度も角加速度も0です。このとき、ラグランジュ方程式は $partial L \/ partial theta_1 = 0$、$partial L \/ partial theta_2 = 0$ になります。(1) の $L$ を偏微分します。
    $ m ell^2 Omega^2 cos theta_1 (2 sin theta_1 + sin theta_2) - 2 m g ell sin theta_1 = 0 $
    $ m ell^2 Omega^2 cos theta_2 (sin theta_1 + sin theta_2) - m g ell sin theta_2 = 0 $
    1本目を $m g ell cos theta_1$ で、2本目を $m g ell cos theta_2$ で割り、$ell Omega^2 \/ g = Omega^2 \/ omega_0^2 = kappa$ を使うと、問題の2つの式になります。

    #strong[$theta_2 > theta_1$ を示します]。1本目の式を2で割って、2本目から引きます。
    $ tan theta_2 - tan theta_1 = kappa (sin theta_1 + sin theta_2) - kappa (sin theta_1 + 1 / 2 sin theta_2) = kappa / 2 sin theta_2 $
    同じ側へ開くとき、$sin theta_2 > 0$ なので、右辺は正です。$tan$ は0°から90°までで増え続けるので、$theta_2 > theta_1$ です。

    #strong[境のすぐ上]では、角がまだ小さいので、$sin theta$ も $tan theta$ も $theta$ で近似できます。すると、1本目の式は次の形になります。
    $ 2 theta_1 = kappa (2 theta_1 + theta_2) $
    これを $theta_2 \/ theta_1$ について解き、境の値 $kappa = 2 - sqrt(2)$ を入れます。
    $ theta_2 / theta_1 = (2 (1 - kappa)) / kappa = (2 (sqrt(2) - 1)) / (2 - sqrt(2)) = (2 (sqrt(2) - 1)) / (sqrt(2) (sqrt(2) - 1)) = sqrt(2) $
    (4) の、開き始める形と同じです。

    #kotae[2つの式は $partial L \/ partial theta_1 = partial L \/ partial theta_2 = 0$ から出る。\ $tan theta_2 - tan theta_1 = (kappa \/ 2) sin theta_2 > 0$ なので $theta_2 > theta_1$。境のすぐ上では $theta_2 \/ theta_1 -> sqrt(2)$ で、(4) と一致する。]

    #strong[(6)]　棒の長さを $r_1$、$r_2$ とすると、軸からの距離と高さは次のとおりです。
    $ x_1 = r_1 sin theta_1, quad x_2 = r_1 sin theta_1 + r_2 sin theta_2 $
    $ y_1 = -r_1 cos theta_1, quad y_2 = -r_1 cos theta_1 - r_2 cos theta_2 $
    乗数を $lambda_1$、$lambda_2$ として、次の $L'$ を考えます（「′」は微分の印ではありません）。
    $ L' = L + lambda_1 (r_1 - ell) + lambda_2 (r_2 - ell) $

    つり合いでは、すべての速度が0のままなので、$r_1$、$r_2$ のラグランジュ方程式は $partial L \/ partial r_j + lambda_j = 0$ です。$L$ のうち速度をふくまない部分は、次のとおりです。
    $ 1 / 2 m Omega^2 (x_1^2 + x_2^2) + m g (2 r_1 cos theta_1 + r_2 cos theta_2) $
    これを偏微分します。$r_1$ をのばすと $x_1$ と $x_2$ の両方が $sin theta_1$ の割合で増え、$r_2$ をのばすと $x_2$ だけが $sin theta_2$ の割合で増えます。
    $ -lambda_1 &= m Omega^2 (x_1 + x_2) sin theta_1 + 2 m g cos theta_1 \
      -lambda_2 &= m Omega^2 x_2 sin theta_2 + m g cos theta_2 $

    右辺の遠心力の項を、(5) の2つの式で書きかえます。$kappa = ell Omega^2 \/ g$ なので、(5) の両辺に $m g$ をかけると、右辺の $m g kappa sin theta_1$ などは $m Omega^2 ell sin theta_1$ になり、軸からの距離 $x_1$、$x_2$ にまとまります。
    $ m Omega^2 (x_1 + x_2) = 2 m g tan theta_1, quad m Omega^2 x_2 = m g tan theta_2 $
    これを入れ、$sin^2 theta + cos^2 theta = 1$ を使います。
    $ -lambda_1 &= 2 m g ((sin^2 theta_1) / (cos theta_1) + cos theta_1) = (2 m g) / (cos theta_1) \
      -lambda_2 &= m g ((sin^2 theta_2) / (cos theta_2) + cos theta_2) = (m g) / (cos theta_2) $

    $lambda_j$ は、$r_j$ が増える向き、つまり棒がのびる向きの力です。どちらも負なので、棒はおもりを引いていて、張力の大きさは $-lambda_j$ です（図2）。

    #zu([2], fig2, [$kappa = 1$（$Omega = omega_0$）のつり合い（$theta_1 approx 50 degree$、$theta_2 approx 58 degree$）。回る平面から見て、おもりにはたらく張力（赤）、重力（黒）、遠心力（緑）がつり合う。矢印の長さは力の大きさに比例。])

    #kotae[上の棒は $2 m g \/ cos theta_1$、下の棒は $m g \/ cos theta_2$。乗数が負なので、どちらも引く力。]

    #strong[(7)]　$phi$ も座標にすると、$Omega$ のかわりに $dot(phi)$ が入り、おもり以外の運動エネルギー $(1 \/ 2) I dot(phi)^2$ が加わります。$dot(phi)$ をふくむ項は、次のようにまとまります。
    $ 1 / 2 (I + m x_1^2 + m x_2^2) dot(phi)^2, quad p_phi = (partial L) / (partial dot(phi)) = (I + m x_1^2 + m x_2^2) dot(phi) $
    $p_phi$ は、軸のまわりの全体の角運動量です。

    モーターのトルクは、$p_phi$ の変わる速さに等しくなります。$dot(phi) = Omega$ が一定なので、変わるのは $x_1$ と $x_2$ だけです。
    $ (dif p_phi) / (dif t) = Omega upright(d) / (upright(d) t) (I + m x_1^2 + m x_2^2) = 2 m Omega (x_1 dot(x)_1 + x_2 dot(x)_2) $

    #strong[意味]。回る平面から見ると、軸から遠ざかる向きに速さ $dot(x)_j$ で動くおもりには、大きさ $2 m Omega dot(x)_j$ のコリオリ力が、平面に垂直に、回る向きと逆にはたらきます。この力は、棒とちょうつがいを通して、軸を遅くするトルク $x_j times 2 m Omega dot(x)_j$ になります。角速度を保つには、モーターが、2つのおもりの分の和と同じ大きさのトルクで、軸を押し続けなければなりません。棒が閉じるときは $dot(x)_j < 0$ で、モーターはブレーキの役をします。

    #strong[モーターを切り離す]と、軸のまわりのトルクがなくなります。$L$ に $phi$ が入っていないので、$p_phi$ は一定です。$p_phi$ の式のかっこの中は、棒が開いて $x_1$、$x_2$ が大きくなると増えるので、$dot(phi)$ は減ります。軸は、棒が開くほど遅くなります。

    #kotae[$p_phi = (I + m x_1^2 + m x_2^2) dot(phi)$。\ モーターのトルクは $dif p_phi \/ upright(d) t = 2 m Omega (x_1 dot(x)_1 + x_2 dot(x)_2)$ で、コリオリ力が軸を遅くするトルクを打ち消す。\ 切り離すと $p_phi$ が一定になり、棒が開くにつれて、軸は遅くなる。]
  ]
  #verify(
    unit: [$kappa$ は $Omega^2 \/ omega_0^2$ で単位がなく、(5) の両辺とも単位のない数です。(7) の $m Omega x_j dot(x)_j$ の単位は $"kg" dot "s"^(-1) dot "m" dot "m/s" = "kg" dot "m"^2"/s"^2 = "N" dot "m"$ で、トルクの単位です。],
    limit: [$Omega -> 0$ では、(3) の角振動数は回さない2重振り子のものに、(6) の張力は $theta_1 = theta_2 = 0$ で $2 m g$ と $m g$ に戻ります。$Omega$ を限りなく大きくすると、(5) から $tan theta_1$、$tan theta_2$ も限りなく大きくなり、2本の棒は水平に近づきます。],
    number: [$kappa = 1$ のとき、(5) の式を満たす角は $theta_1 approx 50.0 degree$、$theta_2 approx 58.3 degree$ です。張力は、上が約 $3.1 m g$、下が約 $1.9 m g$ です。下のおもりでは、張力の鉛直成分が $m g$、水平成分が $m g tan theta_2 approx 1.6 m g$ で、遠心力 $m Omega^2 x_2$ とつり合っています。],
  )
  #pitfall[
    #slip([下のおもりの、平面に垂直な速さを $Omega ell sin theta_2$ とする], [軸からの距離は、上のおもりからではなく、軸から測ります。正しくは $ell (sin theta_1 + sin theta_2)$ です。], [境の角速度が $omega_0$、$ell = 0.50$~m なら1分に約42回転になります。棒をまっすぐにして傾けたとき（$theta_1 = theta_2$）、下のおもりの距離が上の2倍になるかを確かめると気づけます。])
    #slip([$Omega^2$ の項を、ポテンシャルエネルギーにそのまま足す], [運動エネルギーの一部なので、$L = T - U$ では正です。ポテンシャルエネルギーと見るなら、負の符号がつきます。], [$omega^2 = (2 minus.plus sqrt(2)) omega_0^2 + Omega^2$ となり、速く回すほど、まっすぐな位置が安定になってしまいます。遠心力が外へ引くことと合いません。])
    #slip([(6) で、下の棒の張力を $m g cos theta_2$ とする], [これは、回さない振り子が、振れきって止まった瞬間の式です。ここでは、遠心力の棒に沿った成分も加わります。], [$kappa = 1$ では約 $0.53 m g$ です。この力の鉛直成分は約 $0.28 m g$ しかなく、下のおもりの重さを支えられないことで気づけます。])
  ]
  #further[
    もっと速く回すと、2本の棒が逆向きに折れ曲がる形も、開くようになるでしょうか。答えは「なる」です。速い振動のほうの $omega^2$ も、$Omega^2 > (2 + sqrt(2)) omega_0^2$ になると負になるからです。角速度でいうと、$omega_0$ の約 1.85 倍をこえたときです。形ごとに、開き始める角速度が1つずつあり、それは、回さないときの基準振動の角振動数と同じ値です。
  ]
]
