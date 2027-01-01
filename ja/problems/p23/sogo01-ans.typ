#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：紫外線と赤外線に共鳴をもつローレンツ模型の n（青）と κ（橙の破線）。ε = 1 + Σ f/(ω_j² − ω² − iγ_jω)。
// 横軸は赤外線の共鳴を1とした角振動数（だいたいの形を見るための数：ω_i = 1、ω_u = 8、f_i = 0.9、f_u = 70、γ_i = 0.12、γ_u = 1.1）
#let lor(w) = {
  let re = 1.0
  let im = 0.0
  for (w0, f, g) in ((1.0, 0.9, 0.12), (8.0, 70.0, 1.1)) {
    let a = w0 * w0 - w * w
    let b = g * w
    let d = a * a + b * b
    re += f * a / d
    im += f * b / d
  }
  let r = calc.sqrt(re * re + im * im)
  (calc.sqrt((r + re) / 2), calc.sqrt(calc.max(0, (r - re) / 2)))
}
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.72
  let sy = 0.95
  rect((2.0 * sx, 0), (4.6 * sx, 3.35 * sy), fill: c.green-l, stroke: none)
  line((-0.15, 0), (11.4 * sx, 0), stroke: 0.6pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.45))
  line((0, -0.12), (0, 3.6 * sy), stroke: 0.6pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.45))
  content((11.45 * sx, 0), anchor: "west", lab(size: 8pt)[$omega$])
  line((-0.06, sy), (0.06, sy), stroke: 0.6pt + c.ink)
  content((-0.12, sy), anchor: "east", lab(size: 8pt)[1])
  content((-0.18, 0), anchor: "east", lab(size: 8pt)[0])
  line((0, sy), (11 * sx, sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  for (x, dx, t) in ((1.0, 0.45, [赤外線の共鳴]), (8.0, 0, [紫外線の共鳴])) {
    line((x * sx, -0.06), (x * sx, 0.06), stroke: 0.6pt + c.ink)
    content((x * sx + dx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
  }
  curve(w => (w * sx, lor(w).at(0) * sy), 0.02, 11, n: 500, stroke: (paint: c.blue, thickness: 1.2pt))
  curve(w => (w * sx, lor(w).at(1) * sy), 0.02, 11, n: 500, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  content((5.6 * sx, 1.98 * sy), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$n$])
  content((9.0 * sx, 2.55 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$kappa$])
  content((3.3 * sx, 2.75 * sy), anchor: "center", lab(size: 8pt, fill: c.green)[透き通る])
  line((3.0 * sx, 0), (3.0 * sx, lor(3.0).at(0) * sy), stroke: (paint: c.red, thickness: 0.8pt, dash: "dotted"))
  content((3.0 * sx + 0.06, 0.45 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[1.55 μm])
})

#solution([1], level: "sogo", title: [海の底を渡る光：大陸を結ぶ光ファイバー], aim: [物質の中の光の速さ・強度・偏光・吸収・群速度・広がりを、1本のケーブルの設計としてつなぎ、$n$、$kappa$、$n_"g"$、$upright(d) n_"g" \/ upright(d) lambda$ の役割を区別すること。], fuda: "23", back: [第1・2・5節の波動方程式と平面電磁波、第3・4節の偏光と強度、第6節の複素屈折率とローレンツ模型、第7節の群屈折率とパルスの広がり])[
  #plan[
    (1)〜(3) は、ある場所での光のようす（場の形、強さ、偏光）を調べます。(4) と (5) は、進むにつれて弱まる理由と量です。(6) と (7) は、いつ届き、どれだけ広がるかです。

    どの小問でも、使う量を取り違えないことが大切です。場の形と波長は $n$、弱まり方は $kappa$、届く時刻は $n_"g"$、広がりは $n_"g"$ の波長による変わり方で決まります。(8) で、この4つを並べ直します。
  ]
  #solve[
    #strong[(1)]　自由な電荷も電流もない一様なガラスでは、$mu_upright(r) = 1$ なので、物質中のマクスウェル方程式は、真空の $1 \/ c^2$ を $epsilon_upright(r) \/ c^2 = n^2 \/ c^2$ に置きかえた形です。
    $ op("div") bold(E) = 0, quad op("div") bold(B) = 0, quad op("rot") bold(E) = -(partial bold(B)) / (partial t), quad op("rot") bold(B) = n^2 / c^2 (partial bold(E)) / (partial t) $

    $E_x$ は $x$ によらないので、$op("div") bold(E) = 0$ です。ファラデーの法則の $y$ 成分は
    $ (partial B_y) / (partial t) = -(partial E_x) / (partial z) = k E_0 sin(k z - omega t) $
    で、時刻で積分すると、時間によらない部分を除いて $B_y = (k \/ omega) E_0 cos(k z - omega t)$ です。$B_y$ は $y$ によらないので、$op("div") bold(B) = 0$ です。

    アンペール-マクスウェルの法則の $x$ 成分の左辺と右辺は
    $ -(partial B_y) / (partial z) = k^2 / omega E_0 sin(k z - omega t), quad n^2 / c^2 (partial E_x) / (partial t) = (n^2 omega) / c^2 E_0 sin(k z - omega t) $
    です。いつでもどこでも等しいのは $k^2 = n^2 omega^2 \/ c^2$、つまり $k = n omega \/ c$ のときです。このとき $B_y = (k \/ omega) E_x = n E_x \/ c$ です。

    振動数は、真空の中の波長から決まり、ガラスの中でも変わりません。ガラスの中の波長は $2 pi \/ k = lambda_0 \/ n$ です。
    $ f = c / lambda_0 = (3.00 times 10^8) / (1.55 times 10^(-6)) approx 1.9 times 10^14 "Hz", quad lambda_0 / n = 1.55 / 1.444 approx 1.07 "μm" $

    #kotae[アンペール-マクスウェルの法則が成り立つのは $k = n omega \/ c$ のときで、$B_y = n E_x \/ c$。振動数 $1.9 times 10^14$~Hz、ガラスの中の波長 1.07 μm。]

    #strong[(2)]　出力を芯の断面積で割ります。断面積は $pi times (5.0 times 10^(-6))^2 approx 7.85 times 10^(-11) space "m"^2$ なので
    $ I = (2.0 times 10^(-3)) / (7.85 times 10^(-11)) approx 2.55 times 10^7 space "W/m"^2 $
    です。物質の中の強度は $I = n c epsilon_0 E_0^2 \/ 2$ なので、$E_0$ について解くと
    $ E_0 = sqrt((2 I) / (n c epsilon_0)) = sqrt((2 times 2.55 times 10^7) / (1.444 times 3.00 times 10^8 times 8.85 times 10^(-12))) approx 1.15 times 10^5 "V/m" $
    です。磁場の振幅は $B_0 = n E_0 \/ c = 1.444 times 1.15 times 10^5 \/ (3.00 times 10^8) approx 5.5 times 10^(-4)$~T です。

    光の電場は、原子の中の電場の $1.15 times 10^5 \/ (5 times 10^11) approx 2 times 10^(-7)$ 倍しかありません。電子は、原子の大きさに比べてごくわずかしかずれません。ずれが小さいあいだは、引きもどす力はずれに比例するとみなせるので、ずれも、分極も、光の電場に比例します。

    #kotae[$I approx 2.55 times 10^7 space "W/m"^2$、$E_0 approx 1.15 times 10^5$~V/m、$B_0 approx 5.5 times 10^(-4)$~T。光の電場は原子の中の電場の $2 times 10^(-7)$ 倍で、電子のずれが小さいので、分極は電場に比例する。]

    #strong[(3)]　エルミート内積では、左のベクトルの成分の共役をとってから、成分ごとにかけて足します。$sin eta ee^(ii delta)$ の共役は $sin eta ee^(-ii delta)$ なので
    $ cos eta dot (-sin eta ee^(-ii delta)) + sin eta ee^(-ii delta) dot cos eta = 0 $
    で、2つは直交しています。

    透明な板をうまく選んで、1つ目を $x$ の向きの直線偏光に戻します。複素振幅は $(1, 0)$ に比例します。板はエルミート内積を変えないので、板を通ったあとの2つ目 $(u, v)$ も、1つ目と直交したままです。$(1, 0)$ と $(u, v)$ の内積は $u$ なので、$u = 0$ です。つまり、2つ目は $y$ の向きの直線偏光になります。

    あとは、透過軸が $x$ の向きの偏光板と、$y$ の向きの偏光板で、別々に取り出せます。ファイバーの中で偏光の形がくずれても、2つの偏光が直交していることは変わらないので、信号は混ざらないのです。

    #strong[偏光板のずれ]　$x$ の向きの信号を取り出す偏光板の透過軸が、$x$ 軸から $theta$ だけずれているとします。$y$ の向きの信号の、透過軸にそった成分は $sin theta$ 倍なので、強度は $sin^2 theta$ 倍だけ混ざります。$sin^2 theta <= 0.01$ から $sin theta <= 0.10$、つまり $theta <= 5.7 degree$ です。

    #kotae[内積は0で、直交している。1つ目を $x$ の向きに戻すと、2つ目は $y$ の向きになるので、偏光板で分けられる。\
    混ざる割合は $sin^2 theta$ で、1%以下にするには $theta <= 5.7 degree$。]

    #strong[(4)]　強度が $1 \/ ee$ になる距離を $L_1$ とすると、強度は距離 $z$ で $ee^(-z \/ L_1)$ 倍です。100 km で 1/100 倍なので、$100 "km" \/ L_1 = ln 100 approx 4.61$ から
    $ L_1 = (100 "km") / 4.61 approx 21.7 "km" $
    で、約 22 km です。

    次に、$kappa$ を求めます。振幅が $ee^(-kappa k_0 z)$（$k_0 = 2 pi \/ lambda_0$）で減ると、強度は $ee^(-2 kappa k_0 z)$ で減ります。$L_1 = 1 \/ (2 kappa k_0) = lambda_0 \/ (4 pi kappa)$ なので、$kappa$ は次のようになります。
    $ kappa = lambda_0 / (4 pi L_1) = (1.55 times 10^(-6)) / (4 pi times 2.17 times 10^4) approx 5.7 times 10^(-12) $

    80 km では、強度は $(1 \/ 100)^0.8 = 10^(-1.6)$ 倍です。もとに戻すには、その逆数の
    $ 10^1.6 = 10^2 / 10^0.4 approx 100 / 2.5 = 40 $
    倍に強めます。80 km ごとに 1/40、つまり 2.5% まで弱まるので、そのたびに 40 倍にするのです。強めずに 6000 km 進むと $10^(-120)$ 倍になり、信号は届きません。

    #kotae[$1 \/ ee$ になる距離は約 22 km、$kappa approx 5.7 times 10^(-12)$。80 km ごとに 40 倍に強める。]

    #strong[(5)]　共鳴が2つあるときは、それぞれの応答を足して
    $ epsilon_upright(r)(omega) = 1 + sum_j f_j / (omega_j^2 - omega^2 - ii gamma_j omega), quad n + ii kappa = sqrt(epsilon_upright(r)(omega)) $
    と考えます（$j$ は共鳴の番号で、$f_j$ は、それぞれの応答の強さを表す正の定数）。赤外線の共鳴は、重いイオンが動く応答、紫外線の共鳴は、軽い電子が動く応答です。

    それぞれの共鳴の近くでは、$kappa$ に山ができ、$n$ は急に下がって、共鳴のすぐ上でいったん1より小さくなります。共鳴のあいだでは、$n$ は $omega$ とともにゆるやかに増えます（図1）。

    赤外線の共鳴をこえるとイオンはついていけなくなり、紫外線の共鳴をこえると電子もついていけなくなります。図1の右の端よりずっと高い振動数では、$n$ は下から1に近づきます。

    #zu([1], fig1, [紫外線と赤外線に共鳴を1つずつもつローレンツ模型の $n$（青）と $kappa$（橙の破線）のだいたいの形。2つの共鳴のあいだ（緑）では $kappa$ がとても小さい。共鳴の位置の比や幅は、見やすいように選んだもので、実際のガラスとは違う。])

    波長 1.55 μm の光は、2つの共鳴のあいだにあり、どちらからも離れています。そこでは $gamma_j omega$ が $abs(omega_j^2 - omega^2)$ よりずっと小さく、電子もイオンも、電場とほとんど同じ位相か、逆の位相で振動します。1周期で平均すると、電場はほとんど仕事をしないので、光は吸収されず、よく透き通ります。

    #kotae[図1。$kappa$ は2つの共鳴で山をつくり、あいだではほとんど0。1.55 μm は、どちらの共鳴からも離れているので、よく透き通る。]

    #strong[(6)]　パルスは群速度 $c \/ n_"g"$ で進みます。6000 km $= 6.0 times 10^6$~m を進む時間は
    $ t = (L n_"g") / c = (6.0 times 10^6 times 1.461) / (3.00 times 10^8) approx 2.92 times 10^(-2) "s" $
    で、約 29 ms です。途中を走っているのは、この時間に送り出したパルスなので
    $ 1.0 times 10^10 times 2.92 times 10^(-2) approx 2.9 times 10^8 $
    個です。最初の1個が着いたとき、すでに約3億個が海の底を走っています。

    衛星を経由する電波は、上りと下りで $2 times 3.6 times 10^7$~m を、速さ $c$ で進みます。時間は $7.2 times 10^7 \/ (3.00 times 10^8) = 0.24$~s です。ガラスの中の光は $c$ より遅いのに、道のりがずっと短いので、ファイバーのほうが約8倍早く届きます。

    #kotae[$L n_"g" \/ c approx 29$~ms。途中のパルスは約 $2.9 times 10^8$ 個。衛星を経由する電波は 0.24 s で、約8倍の時間がかかる。]

    #strong[(7)]　1秒に $1.0 times 10^10$ 個送るときの、パルスの間隔は 100 ps です。80 km で広がる 128 ps は、この間隔をこえています。となりのパルスと重なって、読み取れなくなります。

    次に、ずれの向きが逆のファイバーを $x$~km つなぎます。到着時刻のずれは、距離にも、波長の広がりにも比例します。128 ps も、$16 times 80 times 0.10$ から出た値です。波長の広がりは同じなので、2つのずれが打ち消し合うのは $16 times 80 = 160 x$ のとき、つまり $x = 8.0$ のときです。

    #kotae[広がりがパルスの間隔 100 ps をこえ、となりと重なって読み取れない。逆向きのファイバーを、80 km ごとに 8.0 km つなぐ。]

    #strong[(8)]　4つの量の役割は、次のとおりです。
    - $n$：場の形を決めます。波長は 1.07 μm、磁場の振幅は電場の $n \/ c$ 倍で、出力と断面積から電場の振幅 $1.15 times 10^5$~V/m が決まります。
    - $kappa$：弱まり方を決めます。$5.7 times 10^(-12)$ なので、強度は 22 km で $1 \/ ee$ になり、80 km ごとに 40 倍に強め直します。
    - $n_"g"$：届く時刻を決めます。1.461 なので、6000 km 先に 29 ms で届きます。
    - $upright(d) n_"g" \/ upright(d) lambda$：パルスの広がりを決めます。80 km で 128 ps 広がるので、逆向きのファイバー 8.0 km で打ち消します。

    #kotae[$n$ は場の形（波長と振幅）、$kappa$ は弱まり方、$n_"g"$ は届く時刻、$upright(d) n_"g" \/ upright(d) lambda$ はパルスの広がりを決める。]
  ]
  #verify(
    unit: [$2 I \/ (n c epsilon_0)$ の単位は (W/m²) ÷ ((m/s) × C²/(N·m²)) = N²/C² で、平方根をとると N/C = V/m です。$lambda_0 \/ L_1$ は m ÷ m で、$kappa$ に単位はありません。],
    limit: [(1) で $n = 1$ とすると、$k = omega \/ c$、$B_y = E_x \/ c$ で、真空の平面電磁波に戻ります。(3) で $theta = 0$ なら混ざらず、$theta = 90 degree$ ならもう一方の信号だけが通ります。],
    number: [ファイバーの中のパルスの間隔は、$c \/ n_"g" approx 2.05 times 10^8$~m/s に 100 ps をかけた約 2.05 cm です。6000 km をこれで割ると $2.9 times 10^8$ 個で、(6) と一致します。また、(7) の広がりを打ち消さずに 6000 km 進むと 9.6 ns で、パルスの間隔の 96 倍になります。],
  )
  #pitfall[
    #slip([(2) で、真空の式 $I = c epsilon_0 E_0^2 \/ 2$ を使う], [ガラスの中では、同じ振幅でも、運ぶエネルギーが $n$ 倍です。], [$E_0$ が約 $1.4 times 10^5$~V/m と 1.2 倍になります。その値をガラスの中の強度の式に入れ直すと、出力が 2.0 mW ではなく 2.9 mW になってしまいます。])
    #slip([(4) で、強度が振幅と同じ $ee^(-kappa k_0 z)$ で減るとする], [強度は振幅の2乗に比例するので、減り方の指数は2倍です。], [$kappa$ が2倍の $1.1 times 10^(-11)$ になります。$ee^(-2 kappa k_0 z)$ に 100 km を入れると、1/100 ではなく 1/10000 になることで気づけます。])
    #slip([(6) で、$n_"g"$ のかわりに $n$ を使う], [パルスが進むのは群速度で、位相速度ではありません。], [どちらの時間も、有効数字2けたでは 29 ms になるので、答えの数からは気づけません。差は 0.34 ms で、パルスにして 340 万個ぶんのずれになります。])
  ]
  #further[
    逆向きのファイバーは、8.0 km つなぐごとに道のりをのばし、光もその分だけ弱まります。それでも使われるのは、広がりが、強め直しても元に戻らないからです。光が芯の中に閉じこめられるしくみは、第24巻第3節「ブルースター角と全反射」で説明します。
  ]
]
