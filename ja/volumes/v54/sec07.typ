#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：クーパーの問題（波数の空間の断面）。灰の円の中はうまったフェルミの海、橙の輪は ε_F < ε < ε_F + ℏω_D の殻で、
// 引力はこの殻の中だけではたらく。2つの電子は、殻の中の k と −k を組で占める。
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let kF = 1.3
  let k2 = 1.62
  circle((0, 0), radius: k2, fill: c.orange-l, stroke: 0.6pt + c.orange)
  circle((0, 0), radius: kF, fill: c.gray-l, stroke: 0.8pt + c.sub)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-2.1, 0), (2.2, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.8), (0, 1.9), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.2 + 0.05, 0), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$k_x$])
  content((0, 1.9 + 0.05), anchor: "south", lab(size: 7.5pt, fill: c.sub)[$k_y$])
  let ang = 35deg
  let kk = 1.46
  arr((0, 0), (kk * calc.cos(ang), kk * calc.sin(ang)), color: c.blue, w: 1.0pt, s: 0.5)
  arr((0, 0), (-kk * calc.cos(ang), -kk * calc.sin(ang)), color: c.blue, w: 1.0pt, s: 0.5)
  content((kk * calc.cos(ang) + 0.16, kk * calc.sin(ang) + 0.2), anchor: "south-west", lab(size: 7.5pt, fill: c.blue)[$bold(k)$])
  content((-kk * calc.cos(ang) - 0.16, -kk * calc.sin(ang) - 0.2), anchor: "north-east", lab(size: 7.5pt, fill: c.blue)[$-bold(k)$])
  content((-1.5, 1.42), anchor: "east", lab(size: 7pt, fill: c.sub)[フェルミの海])
  line((-1.45, 1.36), (-0.72, 0.72), stroke: (paint: c.sub, thickness: 0.4pt))
  content((1.75, -1.55), anchor: "west", lab(size: 7pt, fill: c.orange)[$epsilon_"F" < epsilon < epsilon_"F" + ℏ omega_"D"$])
  line((1.25, -1.05), (1.72, -1.5), stroke: (paint: c.orange, thickness: 0.4pt))
})

// 図7.2：厚い超伝導体の輪を斜めから見たところ。輪の穴を通る磁束 Φ。電流と磁場は表面から λ ほどの層だけにあり、
// 輪の中の奥を通る閉じた道 C（破線）の上では J_s = 0。緑の線は、輪の手前の部分（画面の下側）の後ろでだけ隠れる
// （穴から上は、輪の奥の部分より手前を通るので見える）。
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  circle((0, 0), radius: (2.1, 1.1), fill: c.blue-l, stroke: 0.8pt + c.blue)
  circle((0, 0), radius: (1.0, 0.5), fill: white, stroke: 0.8pt + c.blue)
  circle((0, 0), radius: (1.55, 0.8), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  for x in (-0.45, 0, 0.45) {
    let yo = 1.1 * calc.sqrt(1 - calc.pow(x / 2.1, 2))
    let yi = 0.5 * calc.sqrt(1 - calc.pow(x / 1.0, 2))
    line((x, -1.6), (x, -yo), stroke: 0.6pt + c.green)
    line((x, -yi), (x, 1.6), stroke: 0.6pt + c.green, mark: (end: "stealth", fill: c.green, scale: 0.35))
  }
  content((1.55 * calc.cos(-40deg) + 0.08, 0.8 * calc.sin(-40deg) - 0.05), anchor: "north-west", lab(size: 7.5pt, fill: c.orange)[$C$])
  content((0.5, 1.6), anchor: "south-west", lab(size: 7.5pt, fill: c.green)[磁束$Phi$])
  content((2.2, 0.6), anchor: "west", lab(size: 7pt, fill: c.blue)[超伝導体（輪）])
})

// 図7.3：輪を磁場の中で冷やしたあとに残る磁束（模式図）。冷やしたときの外の磁場の強さ（横軸）を少しずつ変えると、
// 残る磁束は連続には変わらず、Φ_0 = h/(2e) を単位に段になる。破線は、量子化がないときの直線。
#let fig73 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.0
  let sy = 0.55
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (4.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 4.6 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.6 * sx + 0.06, 0), anchor: "west", lab(size: 7.5pt, fill: c.sub)[冷やしたときの外の磁場])
  content((0, 4.6 * sy + 0.06), anchor: "south", lab(size: 7.5pt, fill: c.sub)[残る磁束])
  line((0, 0), (4.3 * sx, 4.3 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  let pts = ()
  for n in range(0, 5) {
    let x0 = calc.max(0, n - 0.5)
    let x1 = calc.min(4.3, n + 0.5)
    line((x0 * sx, n * sy), (x1 * sx, n * sy), stroke: 1.2pt + c.blue)
    if n < 4 { line((x1 * sx, n * sy), (x1 * sx, (n + 1) * sy), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dotted")) }
  }
  for n in (1, 2, 3, 4) {
    line((-0.05, n * sy), (0.05, n * sy), stroke: st)
  }
  content((-0.1, sy), anchor: "east", lab(size: 7pt, fill: c.sub)[$Phi_0$])
  content((-0.1, 2 * sy), anchor: "east", lab(size: 7pt, fill: c.sub)[$2 Phi_0$])
  content((-0.1, 3 * sy), anchor: "east", lab(size: 7pt, fill: c.sub)[$3 Phi_0$])
  content((0, -0.1), anchor: "north", lab(size: 7pt, fill: c.sub)[0])
})

#opener(no: 7, title: [クーパー対と磁束の量子化], subtitle: [電子は対を作り、対の波動関数が磁束を数える])

#goals(time: [90〜110分],
  [格子振動を通して電子どうしが弱く引き合うしくみを説明し、フェルミの海の上の2~つの電子に弱い引力がはたらくと、どんなに弱くても束縛された#strong[クーパー対]ができることを導ける],
  [クーパー対の大きさを見積もり、ボース-アインシュタイン凝縮にたとえるときの限界を説明できる],
  [秩序変数の位相が1周でもとにもどることから、輪を通る磁束が$h slash (2 e)$ごとに決まる#strong[磁束量子化]を導ける],
)

#prereq[#box[第45巻第3・4節]（状態密度、縮退フェルミ気体）、#box[第52巻第6節]（フォノン）、#box[第45巻第11節]（デバイ模型）、#box[第42巻第5節]（1~重項）、#box[第4〜6節]（エネルギーのすき間、侵入長、ギンツブルグ-ランダウ理論）、#box[第21巻第7節]（ゲージ変換）、#box[第16巻第3節]（ストークスの定理）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第4節]で、超伝導に格子振動が関わること（同位体効果）と、電子の対を思わせるエネルギーのすき間$2 Delta$を見ました。

#box[第6節]では、秩序変数$psi$の電荷を$-2 e$としましたが、その理由はまだ示していません。電子はたがいにクーロン力で反発し合うのに、なぜ対を作れるのでしょうか。

この節では、クーパー（1956~年）にならい、フェルミの海（Fermi sea。温度0でフェルミエネルギーまでうまった電子の状態の集まり）の上の2~つの電子が、格子振動を通した弱い引力で束縛されることを導きます。

さらに、対の波動関数が輪を1周して元の値に戻る条件から、厚い輪を通る磁束の値を求めます。実験で測った刻み幅$h slash (2 e)$から、対の電荷の大きさが分かります。

#recall(src: [#box[第45巻第3・4・11節]、#box[第52巻第6節]、#box[第6節]、#box[第21巻第7節]、#box[第16巻第3節]])[
  - 縮退フェルミ気体（#box[第45巻第3・4節]）：温度0では、電子はフェルミエネルギー$epsilon_"F"$までの状態を、パウリの排他原理で1~つずつうめます。体積$Omega$の箱で、波数の点は$(2 pi)^3 slash Omega$ごとに1~つあり、状態密度（体積あたり、両方の向きのスピン）は、伝導電子の数密度を$n$として$g(epsilon_"F") = 3 n slash (2 epsilon_"F")$です。
  - フォノンとデバイ模型（#box[第52巻第6節]、#box[第45巻第11節]）：格子振動の量子がフォノンです。デバイ模型では、その角振動数に上限$omega_"D"$があり、$theta_"D" = ℏ omega_"D" slash k_"B"$をデバイ温度と呼びました。$ℏ omega_"D"$は数十meVで、$epsilon_"F"$（数eV）よりずっと小さい値です。
  - ギンツブルグ-ランダウ理論（#box[第6節]）：秩序変数$psi = abs(psi) ee^(ii theta)$、電荷$q^*$、質量$m^*$の電流密度は$bold(J)_"s" = (q^* abs(psi)^2 slash m^*)(ℏ nabla theta - q^* bold(A))$でした。
  - ゲージ変換（#box[第21巻第7節]）：$bold(A) -> bold(A) + nabla chi$と同時に、電荷$q$の波動関数の位相は$q chi slash ℏ$だけ変わります（#box[第41巻第9節]）。
  - ストークスの定理（#box[第16巻第3節]）：閉じた道$C$に沿った$bold(A)$の線積分は、$C$を縁とする面を通る$nabla times bold(A) = bold(B)$の流束、つまり磁束$Phi$に等しくなります。
]

#part[電子どうしの引力とクーパー対]

#step(1, [格子を通した引力])[
  負の電荷の電子が結晶の中を進むと、まわりの正のイオンが少し引き寄せられ、正の電荷が少し多いところができます。

  イオンは重く、動くのにかかる時間（$1 slash omega_"D"$ほど）は、電子がそばを通り過ぎる時間（$ℏ slash epsilon_"F"$ほど）よりずっと長くなります。

  そのため、正の電荷の多いところは、電子が通り過ぎたあとも残り、そこへ別の電子が引き寄せられます。

  こうして、格子のひずみ（フォノン）を通して、電子どうしのあいだに弱い引力がはたらきます。この引力が生じるのは、電子がやりとりするエネルギーが$ℏ omega_"D"$程度までのときに限られます。引力が遮蔽されたクーロン力による反発を上回ると、超伝導になります。

  格子振動の角振動数は原子核の質量によって変わるので、同位体効果（#box[第4節]）とも合います。
]

#step(2, [クーパーの問題を立てる])[
  温度0のフェルミの海の上に、2~つの電子を加えます（図7.1）。2~つの電子は、運動量の合計が0の組（$bold(k)$と$-bold(k)$）で、スピンは逆向きの1~重項（合成したスピンが0。#box[第42巻第5節]）とします。

  相対座標$bold(r) = bold(r)_1 - bold(r)_2$の波動関数を、箱の平面波で
  $ phi(bold(r)) = sum_(bold(k)) g_(bold(k)) ee^(ii bold(k) dot bold(r)) $
  と展開します。パウリの排他原理から、フェルミの海の中の状態は使えないので、$epsilon_(bold(k)) < epsilon_"F"$では$g_(bold(k)) = 0$です。

  2~つの電子の運動エネルギーは$epsilon_(bold(k)) + epsilon_(-bold(k)) = 2 epsilon_(bold(k))$なので、シュレディンガー方程式に$ee^(-ii bold(k) dot bold(r))$をかけて箱の中で積分し、$Omega$で割ると
  $ (2 epsilon_(bold(k)) - E) g_(bold(k)) = -sum_(bold(k')) U_(bold(k) bold(k')) g_(bold(k')), quad U_(bold(k) bold(k')) = 1 / Omega integral U(bold(r)) ee^(-ii (bold(k) - bold(k')) dot bold(r)) dif^3 r $
  になります。$U$は電子どうしのポテンシャルエネルギーで、$U_(bold(k) bold(k'))$は電子の組を$bold(k')$から$bold(k)$へ移す引力の行列要素です。

  クーパーは簡単な形として、$bold(k)$と$bold(k')$の両方が殻$epsilon_"F" < epsilon < epsilon_"F" + ℏ omega_"D"$にあるとき$U_(bold(k) bold(k')) = -V slash Omega$（$V > 0$）、ほかは0としました。
]

#zu("7.1", fig71, [クーパーの問題（波数の空間の断面）。灰の円の中はうまったフェルミの海、橙の輪は引力がはたらく殻$epsilon_"F" < epsilon < epsilon_"F" + ℏ omega_"D"$。2~つの電子は、殻の中の$bold(k)$と$-bold(k)$を組で占める。])

#step(3, [どんなに弱い引力でも束縛される])[
  殻の中の和を$sum'$と書きます。$I = sum'_(bold(k')) g_(bold(k'))$とおくと、ステップ2の式は
  $ (2 epsilon_(bold(k)) - E) g_(bold(k)) = V / Omega I $
  です。$g_(bold(k)) = (V slash Omega) I slash (2 epsilon_(bold(k)) - E)$を殻の中で足すと、左辺は$I$そのものなので
  $ I = V / Omega I sum'_(bold(k)) 1 / (2 epsilon_(bold(k)) - E) $
  です。$I != 0$（$I = 0$なら$g_(bold(k))$がすべて0）なので
  $ 1 = V / Omega sum'_(bold(k)) 1 / (2 epsilon_(bold(k)) - E) $
  です。$(1 slash Omega) sum_(bold(k))$を、片方の向きのスピンの状態密度$g(epsilon) slash 2$の積分にかえます。殻は薄いので、$g(epsilon) slash 2$はフェルミ面での値$N_0 = g(epsilon_"F") slash 2$でおきかえられます。

  束縛のエネルギーを$Delta_"b"$として$E = 2 epsilon_"F" - Delta_"b"$とおき、$x = epsilon - epsilon_"F"$とすると
  $ 1 = N_0 V integral_0^(ℏ omega_"D") (dif x) / (2 x + Delta_"b") = (N_0 V) / 2 ln((2 ℏ omega_"D" + Delta_"b") / Delta_"b") $
  です。これを$Delta_"b"$について解くと
  $ Delta_"b" = (2 ℏ omega_"D") / (ee^(2 slash (N_0 V)) - 1) approx 2 ℏ omega_"D" ee^(-2 slash (N_0 V)) quad (N_0 V << 1) $
  です。$Delta_"b" -> 0$で積分は限りなく大きくなるので、$V > 0$なら、どんなに小さくても解があります。
]

#definition(title: [定義　クーパー対])[
  フェルミの海の上で、運動量が逆向き（$bold(k)$と$-bold(k)$）で、スピンも逆向きの2~つの電子が、格子振動を通した弱い引力で束縛された組を、#strong[クーパー対]（Cooper pair）と呼びます。

  束縛のエネルギーは、弱い引力のとき$2 ℏ omega_"D" ee^(-2 slash (N_0 V))$ほどです。
]

#readeq[
  - #strong[どんなに弱くても]：何もない3~次元の空間では、短い距離だけではたらく引力は、ある強さをこえないと2~つの粒子を束縛しません（#box[第41巻]の到達テスト4の球の井戸）。フェルミの海があると、使える状態がフェルミ面のすぐ上から始まり、状態密度$N_0$が0でないので、積分が対数で大きくなり、どんな弱い引力でも束縛されます。
  - #strong[小さなエネルギー]：$ee^(-2 slash (N_0 V))$は、$V$のどんなべきよりも速く0に近づくので、$V$についての展開（摂動論）では、何次まで計算しても見つかりません。
  - #strong[単位]：$N_0$は1/(#box[J·m]³)、$V$は#box[J·m]³で、$N_0 V$は単位のない数です。
]

#example("read-9",split:false,title: [束縛のエネルギーの大きさ])[
  $ℏ omega_"D" = 20$~meV（デバイ温度にすると約230~K）、$N_0 V = 0.25$とすると
  $ Delta_"b" = (2 times 20 "meV") / (ee^8 - 1) = (40 "meV") / 2980 approx 0.013 "meV" $
  です。$epsilon_"F"$（数eV）の10万分の1にも満たない、とても弱い束縛です。
]

#step(4, [クーパー対の大きさ])[
  $g_(bold(k)) prop 1 slash (2 (epsilon_(bold(k)) - epsilon_"F") + Delta_"b")$は、$epsilon_(bold(k)) - epsilon_"F"$が$Delta_"b"$ほどまでのところで大きく、波数の広がりは$delta k approx Delta_"b" slash (ℏ v_"F")$です（$dif epsilon slash upright(d) k = ℏ v_"F"$、$v_"F"$はフェルミ面での電子の速さ）。波動関数の広がりは、その逆数の
  $ xi approx (ℏ v_"F") / Delta_"b" $
  ほどです。$xi = (ℏ v_"F" slash epsilon_"F") (epsilon_"F" slash Delta_"b")$で、$ℏ v_"F" slash epsilon_"F"$は0.1〜0.3~nm、$epsilon_"F" slash Delta_"b"$はとても大きいので、対の大きさは、電子どうしの間隔（0.2~nmほど）よりずっと大きくなります（確認問題7.2）。

  この$xi$は、#box[第6節]のコヒーレンス長とは別のものです。
]

#step(5, [たくさんの対がそろう])[
  実際の金属では、フェルミ面の近くのたくさんの電子が、いっせいに対を作ります。バーディーン、クーパー、シュリーファー（1957~年。BCS理論）は、すべての対が同じ対の状態にある多体の基底状態を作り、超伝導の性質を導きました。

  対を1~つ壊して2~つの電子にするにはエネルギー$2 Delta$が要り（#box[第4節]のすき間。温度0での値を$Delta(0)$と書きます）、弱い引力のとき$2 Delta(0) approx 3.53 k_"B" T_"c"$、$k_"B" T_"c" approx 1.13 ℏ omega_"D" ee^(-1 slash (N_0 V))$になります（この巻では導きません。指数が、1~つの対の$2 slash (N_0 V)$から$1 slash (N_0 V)$にかわるのは、たくさんの対がいっしょに作られると、フェルミ面の下の状態も対に加わり、使える状態が倍になるためです）。

  すべての対が共通にもつ対の波動関数が、#box[第6節]の秩序変数$psi$で、その電荷は$q^* = -2 e$、質量は$m^* = 2 m$です。
]

#part[磁束の量子化]

#step(6, [位相は1周でもとにもどる])[
  秩序変数$psi = abs(psi) ee^(ii theta)$は、場所ごとにただ1~つの値をもつので、超伝導体の中の閉じた道を1周してもとの点にもどると、$psi$ももとの値にもどります。

  $abs(psi)$が同じでも、位相$theta$は$2 pi$の整数倍だけ変わってかまわないので
  $ integral.cont_C nabla theta dot dif bold(r) = 2 pi n quad (n = 0, plus.minus 1, plus.minus 2, dots) $
  です。
]

#step(7, [輪を通る磁束は、とびとびの値をとる])[
  侵入長$lambda$よりずっと厚い超伝導体の輪を考えます（図7.2）。電流と磁場は表面から$lambda$ほどの層だけにあるので、輪の中の奥を通る閉じた道$C$の上では$bold(J)_"s" = bold(0)$です。#box[第6節]の電流の式から
  $ ℏ nabla theta - q^* bold(A) = bold(0) $
  で、これを$C$に沿って1周積分すると、左の項は$ℏ times 2 pi n$、右の項はストークスの定理から$-q^* Phi$（$Phi$は$C$を縁とする面を通る磁束）です。

  よって$2 pi ℏ n = q^* Phi$で
  $ Phi = (2 pi ℏ n) / q^* = -n h / (2 e) $
  です。$n$は正にも負にもなる整数なので、#h(1.2pt)$-n$をあらためて$n$と書くと$Phi = n h slash (2 e)$です。ゲージ変換で$theta$は$q^* chi slash ℏ$、$bold(A)$は$nabla chi$だけ変わりますが、$ℏ nabla theta - q^* bold(A)$は変わらないので、この結果はゲージによりません。
]

#zu("7.2", fig72, [厚い超伝導体の輪を斜めから見たところ。輪の穴を通る磁束$Phi$（緑）。電流と磁場は表面から$lambda$ほどの層だけにあり、輪の中の奥を通る閉じた道$C$（橙の破線）の上では$bold(J)_"s" = bold(0)$。])

#definition(title: [定義　磁束量子化])[
  厚い超伝導体の輪を通る磁束が、磁束量子（flux quantum）
  $ Phi_0 = h / (2 e) approx 2.07 times 10^(-15) "Wb" $
  の整数倍に限られることを、#strong[磁束量子化]（flux quantization）と呼びます。
]

#step(8, [実験は$2 e$を示した])[
  1961~年、ディーバーとフェアバンク、ドルとネーバウアーは、それぞれ、細い超伝導体の円筒を磁場の中で冷やし、外の磁場を切ったあとに残る磁束を測りました。

  残る磁束は、冷やしたときの磁場によって連続には変わらず、$h slash (2 e)$を単位にとびとびの値をとりました（図7.3）。

  F.ロンドンは電子1つの波動関数から$h slash e$を予想しました。実験で測った磁束量子はその半分です。したがって、超電流を運ぶ粒子の電荷の大きさは$2 e$で、電子2つからなる対の電荷の大きさと一致します。

  第2種の超伝導体の渦糸も、1~本が1~つの磁束量子$Phi_0$を運びます。#box[第6節]の上部臨界磁場も、コヒーレンス長$xi$（#box[第6節]）で$mu_0 H_"c2" = ℏ slash (2 e xi^2) = Phi_0 slash (2 pi xi^2)$と書けます。
]

#zu("7.3", fig73, [輪を磁場の中で冷やしたあとに残る磁束（模式図）。冷やしたときの外の磁場を少しずつ変えても、残る磁束は連続には変わらず、$Phi_0 = h slash (2 e)$を単位に段になる。破線は、量子化がないときの直線。])

#theorem(title: [定理　クーパー対と磁束量子化])[
  フェルミの海の上の2~つの電子は、殻の中で弱い引力$V > 0$がはたらくと、どんなに弱くても束縛され、その束縛のエネルギーは$Delta_"b" approx 2 ℏ omega_"D" ee^(-2 slash (N_0 V))$です。

  対の波動関数（秩序変数）の位相が1周で$2 pi$の整数倍しか変われないことから、厚い超伝導体の輪を通る磁束は$Phi_0 = h slash (2 e)$の整数倍に限られます。
]

#stuck[
  #qa(
    [クーパー対は、2~つの電子がくっついた小さな粒子ですか。],
    [違います。対の大きさ（BCS理論の$xi_0$）は、金属によって数十nmから数μmで、電子どうしの間隔（0.2~nmほど）よりずっと大きいです。1~つの対が広がる範囲には、ほかの対が数百万以上も重なり合っています（確認問題7.2）。対は、運動量が逆向きの2~つの電子の、波数の空間での組と考える方が近い姿です。],
  )
  #qa(
    [クーパー対の凝縮は、ボース-アインシュタイン凝縮と同じですか。],
    [たとえとしては似ています。スピンが0の対はボース粒子のようにふるまい、たくさんの対が同じ状態に入る点は、#box[第45巻第7節]の凝縮と同じです。ただし、たとえの限界があります。対は重なり合っていてたがいに独立な粒子ではなく、対ができることと、対がそろうことは、$T_"c"$で同時に起こります。ボース-アインシュタイン凝縮のように、先にできた小さなボース粒子が低温でそろうのとは違います。],
  )
]

#misread[
  「超伝導では、電子どうしのクーロン力の反発が消えている」というのは誤りです。反発は、遮蔽されて弱まってはいますが残っています。

  格子振動を通した引力が、フェルミ面の近くの狭いエネルギーの範囲で反発に打ち勝つと、対ができます。

  フェルミの海があるので、その差がどんなに小さくても束縛されます。
]

#summary[フェルミ面の近くでは、格子振動による引力が反発を上回ると、低温では弱い引力でもクーパー対ができます。\ 厚い輪の内部で電流が0の道を1周すると、位相の変化は$2 pi$の整数倍です。そのため磁束は$h slash (2 e)$の整数倍になります。]

#exercise("E7-0", [輪を1周したときの位相の変化],kind:[例題])[
厚い超伝導の輪の内部で電流が0の道を1周すると、秩序変数の位相が$-6pi$だけ変化しました。道を進む向きに右手の指を巻いたとき、親指が指す向きを磁束の正の向きとします。

対の電荷が$-2e$で$e>0$のとき、磁束を$h$と$e$で表してください。
]

#part[確認問題]

#exercise("s7.1", [7.1])[
  クーパー対を作る引力と、束縛のエネルギーを調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ3の積分を計算し、$Delta_"b" = 2 ℏ omega_"D" slash (ee^(2 slash (N_0 V)) - 1)$を導きなさい。],
    [(2)　 $ℏ omega_"D" = 20$~meVで、$N_0 V = 0.2$と$0.3$のときの$Delta_"b"$を求めなさい。$V$を1.5~倍にすると、$Delta_"b"$は何倍になりますか。],
    [(3)　電子どうしに格子を通した引力がはたらくしくみを、イオンと電子の動きの速さの違いに触れて説明しなさい。],
  )
]

#exercise("s7.2", [7.2])[
  クーパー対の大きさを調べます。BCS理論では、ステップ4の$Delta_"b"$のかわりに$Delta(0)$が入り、対の大きさ（コヒーレンス長）は$xi_0 = ℏ v_"F" slash (pi Delta(0))$です。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　アルミニウム（$v_"F" = 2.0 times 10^6$~#box[m/s]、$Delta(0) = 0.18$~meV）の$xi_0$を求めなさい。],
    [(2)　半径$xi_0$の球の中にある伝導電子の数を、$n = 1.81 times 10^29 space "m"^(-3)$として求めなさい。],
    [(3)　$2 Delta(0) approx 3.53 k_"B" T_"c"$から、アルミニウムの$T_"c"$を見積もりなさい（測った値は1.2~K）。],
    [(4)　(2)の数を使って、クーパー対の集まりをボース-アインシュタイン凝縮にたとえるときの限界を説明しなさい。],
  )
]

#exercise("s7.3", [7.3])[
  磁束量子を調べます。輪では穴を貫く磁場を一様とみなし、渦糸が並ぶ場合の$B$は、渦糸に垂直な面で平均した磁束密度とします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$Phi_0 = h slash (2 e)$の値を求めなさい。半径10~μmの輪で、磁束量子1~つにあたる磁場の大きさはいくらですか。],
    [(2)　第2種の超伝導体に$B = 1$~Tをかけたとき、面積あたりの渦糸の数を求めなさい。渦糸が正三角形の格子に並ぶとき、となりとの間隔はいくらですか。],
    [(3)　厚い輪を通る磁束が$h slash abs(q^*)$の整数倍になることを、ステップ6・7の順に導きなさい。超電流を運ぶのが電子1~つ（$q^* = -e$）なら、磁束量子はいくらですか。],
  )
]

#deepdive[
  クーパーの計算（1956~年）とBCS理論（1957~年）で、金属の超伝導のしくみが説明されました（3人は1972~年にノーベル賞を受けています）。

  輪が薄くて道の上の電流が0でないときは、磁束そのものではなく、磁束に電流の項を足した量（フラクソイド）が量子化されます。

  2~つの超伝導体を薄い絶縁体でへだてると、対が通り抜けて、位相の差で決まる電流が流れます（ジョセフソン効果、1962~年）。

  これを使ったSQUIDは、磁束量子よりずっと小さな磁束の変化を測れます。冷たい原子の気体では、引力の強さを変えて、大きなクーパー対から小さな分子のボース-アインシュタイン凝縮へなめらかに移るようすが調べられています。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([格子を通した引力のしくみを説明し、弱い引力でもクーパー対ができることを導ける], [ステップ1〜3、よくある誤解、図7.1、定義（クーパー対）、式を読む、#study-ref("read-9")[解説例「束縛のエネルギーの大きさ」]、確認問題7.1]),
  ([クーパー対の大きさを見積もり、凝縮のたとえの限界を説明できる], [ステップ4・5、手が止まりやすいところ、確認問題7.2]),
  ([磁束量子化を導ける], [ステップ6〜8、図7.2・7.3、定義（磁束量子化）、定理、確認問題7.3]),
)

#nextsec([第55巻　原子・分子・光の物理])[
  この巻では、電子のスピンがそろう磁性と、電子が対を作って抵抗なく流れる超伝導を、量子力学と相転移の道具で入口まで調べました。

  次の巻では、水素原子の先へ進み、原子・分子の準位の細かい構造と、光の吸収・放出・誘導放出を量子力学で扱い、レーザーとレーザー冷却までを理解します。
]
]
