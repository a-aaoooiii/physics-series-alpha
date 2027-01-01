#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

#let mark-out(p, r: 0.1, col: c.green) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
  circle(p, radius: r * 0.28, fill: col, stroke: none)
}
#let mark-in(p, r: 0.1, col: c.blue) = {
  import cetz.draw: *
  let (x, y) = p
  let e = r * 0.68
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
  line((x - e, y - e), (x + e, y + e), stroke: (paint: col, thickness: 0.8pt))
  line((x - e, y + e), (x + e, y - e), stroke: (paint: col, thickness: 0.8pt))
}

// 図2：横から見た図。正の帯を囲む曲線 C（2つの点）と、平らな面 S1、先頭の先まで伸びる袋の面 S2
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 1.7
  let L = 8.6
  let f = 5.4
  let z0 = 2.0
  rect((0, 0), (f, d), fill: c.blue-l, stroke: none)
  line((0, 0), (L, 0), stroke: (paint: c.ink, thickness: 2.2pt))
  line((0, d), (L, d), stroke: (paint: c.ink, thickness: 2.2pt))
  rect((-0.22, 0), (0, d), fill: c.orange-l, stroke: (paint: c.orange, thickness: 1pt))
  line((f, -0.12), (f, d + 0.12), stroke: (paint: c.purple, thickness: 1pt, dash: "dashed"))
  content((f, d + 0.16), anchor: "south", lab(size: 8.5pt, fill: c.purple)[先頭 $z = v t$])
  // 電流
  arr((0.35, 0.16), (1.25, 0.16), color: c.orange, w: 1.1pt, s: 0.45)
  content((0.8, 0.22), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$I$])
  // 電場
  for x in (2.7, 3.5, 4.3, 5.0) {
    arr((x, 0.1), (x, d - 0.1), color: c.blue, w: 0.9pt, s: 0.4)
  }
  content((3.58, 1.32), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$bold(E)$])
  // S1
  line((z0, -0.75), (z0, 0.8), stroke: (paint: c.green, thickness: 1.6pt))
  content((z0 - 0.1, -0.45), anchor: "east", lab(size: 8.5pt, fill: c.green)[$S_1$])
  // S2
  line((z0, 0.8), (6.5, 0.8), stroke: (paint: c.red, thickness: 1.3pt, dash: "dashed"))
  arc((6.5, 0.8), start: 90deg, stop: -90deg, radius: 0.775, stroke: (paint: c.red, thickness: 1.3pt, dash: "dashed"))
  line((z0, -0.75), (6.5, -0.75), stroke: (paint: c.red, thickness: 1.3pt, dash: "dashed"))
  content((6.5, 0.87), anchor: "south", lab(size: 8.5pt, fill: c.red)[$S_2$])
  circle((z0, 0.8), radius: 0.075, fill: c.ink, stroke: none)
  circle((z0, -0.75), radius: 0.075, fill: c.ink, stroke: none)
  content((z0 - 0.1, 0.86), anchor: "south-east", lab(size: 8.5pt)[$C$])
  content((z0 - 0.1, -0.82), anchor: "north-east", lab(size: 8.5pt)[$C$])
  content((0.0, -0.14), anchor: "north-west", lab(size: 8.5pt)[正の帯])
  content((L, -0.14), anchor: "north-east", lab(size: 8.5pt)[電流0])
})

// 図3：先頭をまたぐ2つの長方形。左 横から見た図（右が z、上が x、手前が y）。右 x の負の側から見た図（右が z、上が y、向こうが x）
#let fig3 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let rot-arrow(a, b, col) = line(a, b, stroke: (paint: col, thickness: 1.3pt), mark: (end: "stealth", fill: col, scale: 0.5))
  // 左
  let d = 1.6
  let f = 2.5
  let L = 4.3
  rect((0, 0), (f, d), fill: c.blue-l, stroke: none)
  line((0, 0), (L, 0), stroke: (paint: c.ink, thickness: 2pt))
  line((0, d), (L, d), stroke: (paint: c.ink, thickness: 2pt))
  line((f, -0.12), (f, d + 0.12), stroke: (paint: c.purple, thickness: 1pt, dash: "dashed"))
  for x in (0.45,) { arr((x, 0.12), (x, d - 0.12), color: c.blue, w: 1pt, s: 0.45) }
  content((0.38, d / 2), anchor: "east", lab(size: 8.5pt, fill: c.blue)[$bold(E)$])
  mark-out((1.75, d / 2))
  content((1.88, d / 2), anchor: "west", lab(size: 8.5pt, fill: c.green)[$bold(B)$])
  rot-arrow((1.0, 0.1), (3.6, 0.1), c.red)
  rot-arrow((3.6, 0.1), (3.6, d - 0.1), c.red)
  rot-arrow((3.6, d - 0.1), (1.0, d - 0.1), c.red)
  rot-arrow((1.0, d - 0.1), (1.0, 0.1), c.red)
  content((f, d + 0.16), anchor: "south", lab(size: 8.5pt, fill: c.purple)[先頭])
  content((1.0, -0.12), anchor: "north", lab(size: 8.5pt)[$z_1$])
  content((3.6, -0.12), anchor: "north", lab(size: 8.5pt)[$z_2$])
  content((L / 2, -0.6), anchor: "north", lab(size: 8.5pt)[横から見た図（ファラデーの法則）])
  // 右
  let ox = 6.2
  let w = 2.0
  let y0 = -0.2
  rect((ox, y0), (ox + f, y0 + w), fill: c.blue-l, stroke: none)
  rect((ox, y0), (ox + L, y0 + w), stroke: (paint: c.ink, thickness: 1.2pt))
  line((ox + f, y0 - 0.12), (ox + f, y0 + w + 0.12), stroke: (paint: c.purple, thickness: 1pt, dash: "dashed"))
  arr((ox + 0.45, y0 + 0.35), (ox + 0.45, y0 + w - 0.35), color: c.green, w: 1pt, s: 0.45)
  content((ox + 0.38, y0 + w / 2), anchor: "east", lab(size: 8.5pt, fill: c.green)[$bold(B)$])
  mark-in((ox + 1.75, y0 + w / 2))
  content((ox + 1.88, y0 + w / 2), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$bold(E)$])
  rot-arrow((ox + 1.0, y0 + 0.35), (ox + 1.0, y0 + w - 0.35), c.red)
  rot-arrow((ox + 1.0, y0 + w - 0.35), (ox + 3.6, y0 + w - 0.35), c.red)
  rot-arrow((ox + 3.6, y0 + w - 0.35), (ox + 3.6, y0 + 0.35), c.red)
  rot-arrow((ox + 3.6, y0 + 0.35), (ox + 1.0, y0 + 0.35), c.red)
  line((ox + 3.85, y0 + 0.35), (ox + 3.85, y0 + w - 0.35), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((ox + 3.9, y0 + w / 2), anchor: "west", lab(size: 8.5pt)[$h$])
  content((ox + f, y0 + w + 0.12), anchor: "south", lab(size: 8.5pt, fill: c.purple)[先頭])
  content((ox + 1.0, y0 + 0.3), anchor: "north", lab(size: 8.5pt)[$z_1$])
  content((ox + 3.6, y0 + 0.3), anchor: "north", lab(size: 8.5pt)[$z_2$])
  content((ox + L / 2, -0.6), anchor: "north", lab(size: 8.5pt)[正の帯の側から見た図\ （アンペール-マクスウェルの法則）])
})

#solution([1], level: "sogo", title: [長い2枚の帯に、電池をつないだ瞬間から], aim: [仮定した形の場を、マクスウェル方程式の積分の形で1つずつ確かめ、そこから出た場を、電流・エネルギー・運動量・ポテンシャルの4つの目で読み直すこと。], fuda: "21", back: [第1節の2つの面、第2節の変位電流、第3節の積分の形のマクスウェル方程式、第4節のポインティングの定理、第5節の運動量の密度、第6節のポテンシャルで書いた場、第7節のゲージ変換と2つのゲージの条件])[
  #plan[
    場は、先頭の手前で一様、先で0なので、動く先頭をまたぐ面や長方形をとると、「流束の変わる割合」は、先頭が1秒に掃く面積から出ます。(1)〜(3) は、どれもこの1つの考え方です。

    $v = c$ と決まれば、(4)〜(6) は、一様な場の密度に、場のある部分が1秒に増える体積 $w d c$ をかけるだけです。(7) はゲージ変換の式どおりに計算し、(8) は、先頭が端に着いたあとも、同じ一様な場が4つの法則と抵抗の式を満たすことを確かめます。
  ]
  #solve[
    #strong[(1)]　#strong[電流]　先頭の手前の正の帯には、電場 $E$ のもとになる電荷があります。帯の表面を薄くはさむ閉じた面にガウスの法則を使うと、外側の電場は0なので、面積あたりの電荷は $epsilon_0 E$ です。帯の長さあたりでは
    $ lambda = epsilon_0 E w = (epsilon_0 V w) / d $
    です。先頭は1秒に $v$ だけ進むので、正の帯の電荷は、1秒に $lambda v$ ずつ増えます。この電荷は、電池から、帯を通って運ばれてきます。先頭の手前では、どこでも $lambda$ は変わらず、途中で電荷がたまることはないので、電流は、先頭の手前のどこでも同じ
    $ I = lambda v = (epsilon_0 V w v) / d $
    です。先頭の先では0です。

    #strong[2つの面]　図2のように、$z = z_0$（$z_0 < v t$）で正の帯だけを囲む曲線 $C$ をとります。$C$ を縁とする平らな面 $S_1$ は、帯が通り抜けるので、電流 $I$ が通ります。もう1つの面 $S_2$ は、正の帯を包む袋の形で、先頭をこえたところまで伸ばします。$S_2$ が帯と交わるのは先頭の先なので、$S_2$ を通る電流は0です。

    #zu([2], fig2, [正の帯を囲む曲線 $C$（黒い点の2か所で紙面を横切る）と、それを縁とする2つの面。平らな面 $S_1$（緑）は電流 $I$ が通る。袋の面 $S_2$（赤の破線）は、電流は通らず、帯のあいだで電場（青）を横切る。])

    変位電流のないアンペールの法則では、同じ $C$ にそった磁場の線積分が、$S_1$ で数えると $mu_0 I$、$S_2$ で数えると0になり、食い違います。$S_1$ と $S_2$ を合わせた閉じた面の中で、先頭が進む分だけ、帯の電荷が増えているからです。

    #kotae[長さあたりの電荷 $epsilon_0 V w \/ d$ が、1秒に長さ $v$ ずつ増えるので、$I = epsilon_0 V w v \/ d$。\ 右辺は、$S_1$ では $mu_0 I$、$S_2$ では0となり、食い違う。]

    #strong[(2)]　$S_2$ の、帯のあいだにある部分は、帯に平行で、幅は $w$ です。電場はこの面を垂直に、袋の内側から外側へ（$S_1$ の法線を $+z$ の向きにとったとき、これと合う向きへ）通り抜けます。電場があるのは $z_0 < z < v t$ の部分だけなので、流束は $E w (v t - z_0)$ です。正の帯の外側（下）では場は0です。$S_2$ を通る変位電流は
    $ epsilon_0 (upright(d)) / (upright(d) t) (E w (v t - z_0)) = epsilon_0 E w v = (epsilon_0 V w v) / d = I $
    です。帯の電流は先頭で途切れますが、先頭が進むことで生まれる変位電流が、ちょうど $I$ だけ、正の帯から負の帯へ渡っています。負の帯では、同じ大きさの電流が電池へ戻ります。

    #kotae[$S_2$ を通る電場の流束は $E w (v t - z_0)$。その変わる割合の $epsilon_0$ 倍が $epsilon_0 E w v = I$。]

    #strong[(3)]　#strong[ファラデーの法則]　図3の左のように、帯のあいだに、$z_1 < v t < z_2$ で先頭をまたぐ、高さ $d$ の長方形をとります。法線は $+y$（手前）の向きにとり、右手の関係に、$z_1$ の辺を $-x$ の向きへ、$z_2$ の辺を $+x$ の向きへまわります。帯は抵抗0なので、帯にそった電場は0で、$z_2$ の辺では場が0です。線積分が残るのは $z_1$ の辺だけで、$-E d$ です。磁場の流束は $B d (v t - z_1)$ なので、1つめの関係は次のとおりです。
    $ -E d = -(upright(d)) / (upright(d) t) (B d (v t - z_1)) = -B d v quad "より" quad E = v B $

    #zu([3], fig3, [先頭をまたぐ2つの長方形（赤。矢印はまわる向き）。左：横から見た図。磁場の流束が増える。右：正の帯の側から、$x$ の向きに見た図。電場の流束が増える。])

    #strong[アンペール-マクスウェルの法則]　図3の右のように、帯に平行な面の中に、$y$ の向きの長さが $h$ で、先頭をまたぐ長方形をとります。法線は $+x$ の向きで、$z_1$ の辺を $+y$ の向きへまわります。磁場は $y$ の向きなので、$z$ の向きの2辺では線積分が消え、$z_2$ の辺では場が0です。線積分は $B h$ です。この面を通る電流はなく、電場の流束は $E h (v t - z_1)$ なので、2つめの関係は次のとおりです。
    $ B h = mu_0 epsilon_0 (upright(d)) / (upright(d) t) (E h (v t - z_1)) = mu_0 epsilon_0 E h v quad "より" quad B = mu_0 epsilon_0 v E $

    2つを合わせると $E = v B = mu_0 epsilon_0 v^2 E$ です。$E$ は0ではないので、$mu_0 epsilon_0 v^2 = 1$ で、$v > 0$ から
    $ v = 1 / sqrt(mu_0 epsilon_0) = c $
    です。残りのガウスの法則と $op("div") bold(B) = 0$ も、電場の $x$ 成分が $x$ によらず、磁場の $y$ 成分が $y$ によらないので、帯のあいだのどこでも満たされています。

    #kotae[$E = v B$、$B = mu_0 epsilon_0 v E$ から $mu_0 epsilon_0 v^2 = 1$ で、$v = c$。先頭は光の速さで進む。]

    #strong[(4)]　(1) の $I = epsilon_0 V w v \/ d$ に $v = c = 1 \/ sqrt(mu_0 epsilon_0)$ を入れると
    $ V / I = d / (epsilon_0 w c) = d / w dot sqrt(mu_0 epsilon_0) / epsilon_0 = d / w sqrt(mu_0 / epsilon_0) $
    です。$d \/ w = 0.10$ なので、値は次のとおりです。
    $ V / I = 0.10 times 377 = 37.7 approx 38 thin Omega, quad I = 12 / 37.7 approx 0.32 "A" $

    右辺には、帯の形（$d$ と $w$）しか出てきません。先頭がまだ着いていない場所には、電場も磁場も電流もなく、そこに何がつながっていても、手前の場には、まだ何の違いも出ません。電流は、先頭が1秒に進む長さの帯に、どれだけ電荷を置いていくかだけで決まるからです。電池は、帯の先に何があるかを「知らない」まま、0.32 A を流しはじめます。

    #kotae[$V \/ I = (d \/ w) sqrt(mu_0 \/ epsilon_0) approx 38 thin Omega$、$I approx 0.32$~A。先頭が着くまで、先にあるものの影響は何も届かない。]

    #strong[(5)]　$B = E \/ c$ なので、磁場のエネルギー密度は
    $ B^2 / (2 mu_0) = E^2 / (2 mu_0 c^2) = (epsilon_0 E^2) / 2 $
    で、電場のエネルギー密度と同じです（$1 \/ (mu_0 c^2) = epsilon_0$ を使いました）。2つを合わせた密度は $epsilon_0 E^2$ です。

    電場の大きさは、12 V を 2.0 mm で割って、$6.0 times 10^3$~V/m です。帯のあいだの断面積 $w d$ は $4.0 times 10^(-5) space "m"^2$ なので、長さあたりのエネルギーは次の値です。
    $ epsilon_0 E^2 w d = 8.85 times 10^(-12) times (6.0 times 10^3)^2 times 4.0 times 10^(-5) approx 1.3 times 10^(-8) "J/m" $

    場のある部分は、1秒に長さ $c$ だけ増えるので、エネルギーの増える割合は、これに $c$ をかけたものです。$E = V \/ d$ と (1) の式を使うと
    $ epsilon_0 E^2 w d times c = epsilon_0 V / d E w d c = V times (epsilon_0 V w c) / d = V I $
    で、電池の仕事率に等しくなります。値は $12 times 0.318 approx 3.8$~W です。帯に抵抗はないので、電池の仕事は、すべて新しくできる場のエネルギーになります。

    #kotae[どちらも $epsilon_0 E^2 \/ 2$。長さあたり $1.3 times 10^(-8)$~J/m。1秒に増える量は $epsilon_0 E^2 w d c = V I approx 3.8$~W。]

    #strong[(6)]　運動量の密度は $epsilon_0 bold(E) times bold(B)$ で、$bold(e)_x times bold(e)_y = bold(e)_z$ から $+z$ の向き、大きさは $epsilon_0 E B = epsilon_0 E^2 \/ c$ です。場のある部分は、1秒に体積 $w d c$ だけ増えるので、場の運動量の増える割合は
    $ (epsilon_0 E^2) / c times w d c = (V I) / c = 3.8 / (3.0 times 10^8) approx 1.3 times 10^(-8) "N" $
    です（$epsilon_0 E^2 w d c = V I$ を使いました）。

    遠くの面では場が0なので、電荷をもつ物体（電池と帯）が場から受ける力の合計と、場の運動量の増える割合の和は0です。場の運動量が $+z$ の向きに増える分だけ、電池と帯は、逆の $-z$ の向きの力を受けます。その大きさは $V I \/ c approx 1.3 times 10^(-8)$~N です。

    #kotae[増える割合は $V I \/ c approx 1.3 times 10^(-8)$~N（1秒に $1.3 times 10^(-8)$~N·s）。電池と帯は、合計で $-z$ の向きに同じ大きさの力を受ける。]

    #strong[(7)]　電場は $bold(E) = -nabla phi - partial bold(A) \/ partial t$ です。$phi = 0$ で、$A_x = -E (t - z \/ c)$ なので、電場の $x$ 成分は $-partial A_x \/ partial t = E$、ほかは0です。磁場 $bold(B) = op("rot") bold(A)$ は、$A_x$ が $z$ だけで変わるので、$y$ 成分だけが残り
    $ B_y = (partial A_x) / (partial z) - (partial A_z) / (partial x) = E / c $
    です。どちらも、先頭の手前の場と一致します。先頭 $z = c t$ では $A_x = 0$ で、先の $bold(A) = bold(0)$ につながります。

    ゲージの条件は、$A_x$ が $x$ によらないので $op("div") bold(A) = partial A_x \/ partial x = 0$、$phi = 0$ なので $partial phi \/ partial t = 0$ です。クーロンゲージの条件も、ローレンツゲージの条件 $op("div") bold(A) + (1 \/ c^2) partial phi \/ partial t = 0$ も満たします。

    次に、$chi = E x (t - z \/ c)$ でゲージ変換します。
    $ phi' = phi - (partial chi) / (partial t) = -E x $
    $ nabla chi = (E (t - z / c), 0, -(E x) / c), quad bold(A)' = bold(A) + nabla chi = (0, 0, -(E x) / c) $
    $phi'$ は、正の帯（$x = 0$）で0、負の帯（$x = d$）で $-E d = -V$ となる、見慣れた一様な電場のポテンシャルです。$bold(A)'$ は帯にそった向きで、$bold(A)' = (0, 0, phi' \/ c)$ です。確かめると、$B_y = -partial A'_z \/ partial x = E \/ c$ で、磁場も変わっていません。

    #kotae[$-partial A_x \/ partial t = E$、$partial A_x \/ partial z = E \/ c$。$op("div") bold(A) = 0$、$partial phi \/ partial t = 0$ で、両方の条件を満たす。\ $phi' = -E x$、$bold(A)' = (0, 0, -E x \/ c) = (0, 0, phi' \/ c)$。]

    #strong[(8)]　先頭が端に着く時刻は
    $ 3.0 / (3.0 times 10^8) = 1.0 times 10^(-8) "s" = 10 "ns" $
    です。抵抗の値を $R$ とします。着いた瞬間、抵抗には電圧 $V$ がかかり、流れる電流は $V \/ R$ です。$R$ は $V \/ I$ と同じ値なので、この電流は $I$ で、帯を流れてきた電流とちょうど同じです。帯の端に電荷がたまることも、足りなくなることもありません。

    そこで、$0 < z < 3.0$~m の全体が一様な $E$ と $B$ で満たされ、電流 $I$ が、正の帯、抵抗、負の帯、電池と1周する状態を考えます。場は時間によらず、変位電流は0です。正の帯を囲む曲線では、磁場の線積分が $B w = mu_0 I$ で、アンペールの法則を満たします（$B = mu_0 epsilon_0 c E$ と $I = epsilon_0 E w c$ から）。ほかの3つの法則も満たすので、先頭が着いたあとの場は、この状態のまま変わりません。

    このとき、電池の仕事 $V I approx 3.8$~W は、もう新しい場をつくるのには使われません。帯のあいだを $bold(S) = bold(E) times bold(B) \/ mu_0$ の流れで運ばれ、すべて抵抗の熱になります。

    #kotae[10 ns 後。抵抗に流れる電流 $V \/ R$ が、帯を流れてきた $I$ とちょうど同じなので、同じ一様な場と電流が、そのまま4つの法則を満たし続ける。]
  ]
  #verify(
    unit: [$epsilon_0$ の単位は C/(V·m) とも書けます。$w \/ d$ は単位のない数なので、$epsilon_0 V w v \/ d$ は $"C/(V·m)" times "V" times "m/s" = "C/s" = "A"$ です。$V I \/ c$ は $"W/(m/s)" = "N"$ です。],
    limit: [$d \/ w -> 0$（間隔のせまい、幅の広い帯）では $V \/ I -> 0$ で、同じ電圧で大きな電流が流れます。同じ長さでも、多くの電荷を置いていかなければならないからです。$V -> 0$ では、場も電流も力も0になります。],
    number: [磁場は $B = E \/ c = 2.0 times 10^(-5)$~T です。帯を、幅あたりの電流が $I \/ w = 15.9$~A/m の面電流と見ると、2枚の帯のあいだの磁場 $mu_0 I \/ w$ も $2.0 times 10^(-5)$~T で、一致します。3.0 m の帯の場のエネルギーは $3.8 times 10^(-8)$~J で、電池が 10 ns にした仕事と同じです。],
  )
  #pitfall[
    - (3) で、帯のあいだの磁場を、帯1枚の分の $mu_0 I \/ (2 w)$ だけとする誤り：$I$ に (1) の式を入れ、$E = v B$ と合わせると $v = sqrt(2) c approx 4.2 times 10^8$~m/s になります。2枚の帯の電流は逆向きで、あいだでは2つの磁場が足し合わさります。光の速さをこえることと、長方形で出した $B = mu_0 epsilon_0 v E$ と合わないことで気づけます。
    - (4) の 38 Ω を、帯の抵抗と考えて、熱が出るとする誤り：帯の抵抗は0です。$V \/ I$ は電圧と電流の比で、電池の仕事 3.8 W は、熱ではなく、新しくできる場のエネルギーになっています。(5) のエネルギーの勘定が、熱を入れると合わなくなることで気づけます。
    - (6) で、場の運動量が $+z$ の向きに増えるから、電池と帯も $+z$ の向きに押されるとする誤り：どちらも同じ向きに増えると、運動量の和が保存しません。はじめの和が0だったことを思い出すと気づけます。
  ]
  #further[
    端の抵抗が 38 Ω と違うと、端の電流が合わず、差の分だけの場が、電池のほうへ光の速さで戻っていきます。光が物質の境目ではね返る割合も、同じように、電場と磁場の比の違いから決まります（第24巻第2節「フレネルの式」）。
  ]
]
