#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：t = 0（電場だけ）と4分の1周期後（磁場だけ）のエネルギー密度。横軸 kx、縦軸 ky（−π〜π）。
// 色の濃さは u/(ε0E0²/2)。左 cos²(kx)cos²(ky)、右 (cos²(kx)sin²(ky) + sin²(kx)cos²(ky))/2。右の矢印は磁場 (cos kx sin ky, −sin kx cos ky)
#let fig-cells = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.95
  let N = 36
  let h = 2 * R / N
  let ang(p) = p / R * calc.pi * 1rad
  let panel(ox, col, f, title) = {
    for i in range(N) {
      for j in range(N) {
        let x = -R + (i + 0.5) * h
        let y = -R + (j + 0.5) * h
        let u = f(ang(x), ang(y))
        let fc = col.lighten((1 - 0.85 * u) * 100%)
        rect((ox + x - h / 2, y - h / 2), (ox + x + h / 2, y + h / 2), fill: fc, stroke: (paint: fc, thickness: 0.3pt))
      }
    }
    // 格子の線（kx、ky が π の整数倍）
    for q in (-1, 0, 1) {
      line((ox + q * R, -R), (ox + q * R, R), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
      line((ox - R, q * R), (ox + R, q * R), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    }
    for (q, tx) in ((-1, $-pi \/ k$), (0, $0$), (1, $pi \/ k$)) {
      content((ox + q * R, -R - 0.22), anchor: "north", lab(size: 8pt, fill: c.sub)[#tx])
      content((ox - R - 0.22, q * R), anchor: "east", lab(size: 8pt, fill: c.sub)[#tx])
    }
    content((ox + R + 0.45, -R - 0.22), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$x$])
    content((ox - R - 0.1, R + 0.25), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$y$])
    content((ox, R + 0.3), anchor: "south", lab(size: 8.5pt)[#title])
  }
  let sq(v) = v * v
  panel(0, c.blue, (a, b) => sq(calc.cos(a)) * sq(calc.cos(b)), [$t = 0$（電場だけ）])
  // 電場の向き（手前 ⊙・奥 ⊗）
  for i in (-1, 0, 1) {
    for j in (-1, 0, 1) {
      let p = (i * R, j * R)
      let fr = calc.rem(calc.abs(i) + calc.abs(j), 2) == 0
      circle(p, radius: 0.12, fill: white, stroke: (paint: c.blue, thickness: 0.8pt))
      if fr { circle(p, radius: 0.04, fill: c.blue, stroke: none) } else {
        let d = 0.085
        line((p.at(0) - d, p.at(1) - d), (p.at(0) + d, p.at(1) + d), stroke: (paint: c.blue, thickness: 0.8pt))
        line((p.at(0) - d, p.at(1) + d), (p.at(0) + d, p.at(1) - d), stroke: (paint: c.blue, thickness: 0.8pt))
      }
    }
  }
  let ox = 6.6
  panel(ox, c.green, (a, b) => (sq(calc.cos(a)) * sq(calc.sin(b)) + sq(calc.sin(a)) * sq(calc.cos(b))) / 2, [$t = pi \/ (2 omega)$（磁場だけ）])
  for i in range(-4, 5) {
    for j in range(-4, 5) {
      let (x, y) = (i * R / 4, j * R / 4)
      let bx = calc.cos(ang(x)) * calc.sin(ang(y))
      let by = -calc.sin(ang(x)) * calc.cos(ang(y))
      let m = calc.sqrt(bx * bx + by * by)
      if m > 0.2 {
        let s = 0.17
        arr((ox + x - s * bx, y - s * by), (ox + x + s * bx, y + s * by), color: c.green.darken(25%), w: 0.8pt, s: 0.35)
      }
    }
  }
})

#solution([1], level: "hyojun", title: [格子の形に脈打つ電場], aim: [2つの向きに波打つ場をマクスウェル方程式から解き、斜めに進む平面電磁波の重ね合わせとして読み直すこと。電場と磁場のあいだを行き来するエネルギーを、図に表すこと。], fuda: "23-1, 23-2", back: [第1節の「マクスウェル方程式を満たす波」の例題、第2節の平面電磁波の磁場 $bold(B) = hat(bold(k)) times bold(E) \/ c$、第11巻第5節の定在波、第11巻第10節の平面波と波数ベクトル])[
  #plan[
    電場は $z$ 成分だけで、場所では $x$ と $y$ だけで決まります。波動方程式で $omega$ を決めたら、電場の回転の式で磁場を求めます。波動方程式を満たすだけではマクスウェル方程式の解とは言えないので、残りの法則も確かめます。

    (3) では、三角関数の積を和に直して、斜めに進む波を取り出します。同じ磁場が別の道から出てくれば、(2) の確かめにもなります。(4) では、$t = 0$ で磁場が0、4分の1周期後に電場が0になることを使います。
  ]
  #solve[
    #strong[(1)]　$bold(E)$ は $z$ 成分 $E_z$ だけをもち、$E_z$ は $z$ によりません。そのため $op("div") bold(E) = partial E_z \/ partial z = 0$ です。

    波動方程式に入れます。$cos k x$ を $x$ で2回微分すると $-k^2 cos k x$、$cos k y$ を $y$ で2回微分すると $-k^2 cos k y$ なので
    $ nabla^2 E_z = (partial^2 E_z) / (partial x^2) + (partial^2 E_z) / (partial y^2) = -2 k^2 E_z $
    #par(justify: false)[です。時刻で2回微分すると $partial^2 E_z \/ partial t^2 = -omega^2 E_z$ なので、波動方程式は $-omega^2 E_z = -2 c^2 k^2 E_z$ となります。$omega$ は正なので]
    $ omega = sqrt(2) c k $
    のとき成り立ちます。
    #kotae[$E_z$ が $z$ によらないので $op("div") bold(E) = 0$。$omega = sqrt(2) c k$。]

    #strong[(2)]　電場が $z$ 成分だけのとき、回転は $op("rot") bold(E) = (partial E_z \/ partial y, thin -partial E_z \/ partial x, thin 0)$ です。微分して、電場の回転の式に入れると
    $ (partial bold(B)) / (partial t) = -op("rot") bold(E) = k E_0 cos omega t thin (cos k x sin k y, thin -sin k x cos k y, thin 0) $
    です。これを時刻で積分します。$cos omega t$ の積分は $(1 \/ omega) sin omega t$ で、(1) から $k \/ omega = 1 \/ (sqrt(2) c)$ なので、磁場は次のようになります。
    $ bold(B) = E_0 / (sqrt(2) c) sin omega t thin (cos k x sin k y, thin -sin k x cos k y, thin 0) $

    残りの2つの法則を確かめます。発散は、$partial B_x \/ partial x$ が $-k sin k x sin k y$ に、$partial B_y \/ partial y$ が $+k sin k x sin k y$ に比例し、比例の係数は同じなので、足すと0です。

    磁場の回転は $z$ 成分だけで
    $ (op("rot") bold(B))_z = (partial B_y) / (partial x) - (partial B_x) / (partial y) = -(2 k E_0) / (sqrt(2) c) sin omega t cos k x cos k y $
    です。一方、電場の時刻での微分から
    $ 1 / c^2 (partial E_z) / (partial t) = -(omega E_0) / c^2 sin omega t cos k x cos k y $
    です。$omega = sqrt(2) c k$ を入れると、$omega \/ c^2 = sqrt(2) k \/ c$ です。上の式の係数も $2 k \/ (sqrt(2) c) = sqrt(2) k \/ c$ なので、2つは等しくなります。
    #kotae[$bold(B) = (E_0 \/ (sqrt(2) c)) sin omega t thin (cos k x sin k y, thin -sin k x cos k y, thin 0)$。\ $op("div") bold(B) = 0$ と磁場の回転の式も満たす。]

    #strong[(3)]　積を和に直す公式 $cos alpha cos beta = (1 \/ 2) [cos(alpha - beta) + cos(alpha + beta)]$ を2回使います。1回目は $cos k x cos k y$ に使って
    $ cos k x cos k y = 1 / 2 [cos(k x + k y) + cos(k x - k y)] $
    とします。2回目は、それぞれの項と $cos omega t$ の積に使います。
    $ E_z = E_0 / 4 [C_1 + C_2 + C_3 + C_4] $
    $ C_1 = cos(k x + k y - omega t), quad C_2 = cos(k x + k y + omega t) $
    $ C_3 = cos(k x - k y - omega t), quad C_4 = cos(k x - k y + omega t) $

    $cos$ は、中身の符号を変えても同じ値です。$C_2$ と $C_4$ の中身の符号を変えて、$-omega t$ の形にそろえます。
    $ C_2 = cos(-k x - k y - omega t), quad C_4 = cos(-k x + k y - omega t) $
    これで、4つとも $cos(bold(k) dot bold(r) - omega t)$ の形になりました。波数ベクトルと、磁場の向きを決める $hat(bold(k)) times bold(e)_z$ は、次のとおりです。

    #align(center, table(columns: 4, align: (center, center, center, center), inset: (x: 9pt, y: 5pt), stroke: 0.5pt + c.sub,
      [波], [波数ベクトル], [進む向き（$x$ 軸からの角）], [$sqrt(2) thin hat(bold(k)) times bold(e)_z$],
      [$C_1$], [$(k, k, 0)$], [$45 degree$], [$(1, -1, 0)$],
      [$C_2$], [$(-k, -k, 0)$], [$-135 degree$], [$(-1, 1, 0)$],
      [$C_3$], [$(k, -k, 0)$], [$-45 degree$], [$(-1, -1, 0)$],
      [$C_4$], [$(-k, k, 0)$], [$135 degree$], [$(1, 1, 0)$],
    ))

    4つの波は、どれも振幅 $E_0 \/ 4$ で、電場は進む向きに垂直な $z$ の向きです。波数ベクトルの大きさは $sqrt(k^2 + k^2) = sqrt(2) k$ です。真空の平面電磁波の角振動数は、$c$ と波数ベクトルの大きさの積なので、$omega = c times sqrt(2) k$ です。$k$ は、斜めに進む波の波数ベクトルの $x$ 成分や $y$ 成分にすぎないので、$omega$ は $c k$ にはなりません。

    次に、4つの磁場を足します。表の右の列から、$x$ 成分と $y$ 成分は
    $ B_x = E_0 / (4 sqrt(2) c) [(C_1 - C_2) - (C_3 - C_4)], quad B_y = -E_0 / (4 sqrt(2) c) [(C_1 - C_2) + (C_3 - C_4)] $
    です。$cos(alpha - beta) - cos(alpha + beta) = 2 sin alpha sin beta$ を使うと
    $ C_1 - C_2 = 2 sin(k x + k y) sin omega t, quad C_3 - C_4 = 2 sin(k x - k y) sin omega t $
    です。さらに、加法定理から
    $ sin(k x + k y) - sin(k x - k y) &= 2 cos k x sin k y \
      sin(k x + k y) + sin(k x - k y) &= 2 sin k x cos k y $
    なので、$B_x = (E_0 \/ (sqrt(2) c)) sin omega t cos k x sin k y$、$B_y = -(E_0 \/ (sqrt(2) c)) sin omega t sin k x cos k y$ となり、(2) と一致します。
    #kotae[$x$ 軸から $plus.minus 45 degree$、$plus.minus 135 degree$ の向きに進む、振幅 $E_0 \/ 4$ の4つの波。波数ベクトルの大きさが $sqrt(2) k$ なので $omega = sqrt(2) c k$。磁場の和は (2) と一致する。]

    #strong[(4)]　$t = 0$ では $sin omega t = 0$ なので、磁場はどこでも0です。エネルギーは電場だけにあり
    $ u = (epsilon_0 E_0^2) / 2 cos^2 k x cos^2 k y $
    です。いちばん大きいのは、$x$ と $y$ がどちらも $pi \/ k$ の整数倍の点（格子点と呼びます）で、値は $epsilon_0 E_0^2 \/ 2$ です。

    4分の1周期後は $cos omega t = 0$、$sin omega t = 1$ で、電場がどこでも0です。磁場のエネルギーは、$1 \/ (mu_0 c^2) = epsilon_0$ を使うと、次のように書けます。
    $ u = B^2 / (2 mu_0) = (epsilon_0 E_0^2) / 4 (cos^2 k x sin^2 k y + sin^2 k x cos^2 k y) $

    かっこの中がいちばん大きくなる場所を調べます。$p = cos^2 k x$、$q = cos^2 k y$ とおくと、かっこの中は $p (1 - q) + (1 - p) q$ です。$p$ は0以上1以下なので、これは $1 - q$ と $q$ を、合わせて1になる重み $p$、$1 - p$ で混ぜた値で、1をこえません。1になるのは、$p$ と $q$ の一方が1、もう一方が0のときです。これは、となり合う格子点を結ぶ辺のまん中です。

    升目のまん中（$k x$ と $k y$ がどちらも $pi \/ 2$ の奇数倍の点）では、$cos k x = cos k y = 0$ なので、電場も磁場も、いつも0です。3つの場所の値を並べます（単位は $epsilon_0 E_0^2$）。
    #align(center, table(columns: 4, align: (left, center, center, center), inset: (x: 9pt, y: 5pt), stroke: 0.5pt + c.sub,
      [時刻], [格子点], [辺のまん中], [升目のまん中],
      [$t = 0$（電場）], [$1 \/ 2$], [0], [0],
      [$t = pi \/ (2 omega)$（磁場）], [0], [$1 \/ 4$], [0],
    ))
    図に描くと、図1のようになります。エネルギーは、格子点と、辺のまん中のあいだを行き来しています。

    場所についての平均をとります。$cos^2$ と $sin^2$ の平均は $1 \/ 2$ で、$x$ と $y$ は別々に平均できるので、$cos^2 k x cos^2 k y$ などの平均は、どれも $1 \/ 4$ です。したがって
    $ t = 0 "のとき" quad (epsilon_0 E_0^2) / 2 times 1 / 4 = (epsilon_0 E_0^2) / 8, quad 4 med "分の" 1 med "周期後" quad (epsilon_0 E_0^2) / 4 times (1 / 4 + 1 / 4) = (epsilon_0 E_0^2) / 8 $
    で、等しくなります。エネルギーは場所を変えるだけで、全体の量は変わりません。
    #kotae[$t = 0$ では電場だけで、格子点に集まる。4分の1周期後は磁場だけで、辺のまん中に集まる。\ 平均は、どちらも $epsilon_0 E_0^2 \/ 8$。]

    #zu([1], fig-cells, [エネルギー密度（濃いほど大きい。2つの図の濃さの目盛りは同じ）。左：$t = 0$。$dot.o$ と $times.o$ は、電場が手前向きか奥向きかを表す。右：4分の1周期後。矢印は磁場で、格子点のまわりを回る。点線の交わるところが格子点。])
  ]
  #verify(
    unit: [$c k$ は（m/s）×（1/m）で 1/s、$E_0 \/ (sqrt(2) c)$ は（V/m）÷（m/s）で T です。$epsilon_0 E_0^2$ は J/m³ で、エネルギー密度の単位です。],
    limit: [$cos k y$ を $cos q y$ に変えると、同じ計算で $omega = c sqrt(k^2 + q^2)$ となります。$q -> 0$ とすると、電場は $x$ の向きだけの定在波になり、角振動数も、よく知っている $omega = c k$ に戻ります。],
    number: [波数ベクトルの大きさは $sqrt(2) k = 2 pi \/ lambda$ なので、格子点の間隔は $pi \/ k = lambda \/ sqrt(2)$ です。波長 3.0 cm の電波なら約 2.1 cm で、手で測れる大きさの模様になります。],
  )
  #pitfall[
    #slip([$omega = c k$ とおく], [$c k$ は、波数ベクトルの大きさが $k$ の波の角振動数です。この場は、$x$ と $y$ の両方の向きに波打つので、2回微分すると $-k^2$ が2つ出ます。], [エネルギーの平均を比べると気づけます。$omega = c k$ のまま (2) を解くと、磁場の振幅が $E_0 \/ c$ となり、4分の1周期後の平均は $epsilon_0 E_0^2 \/ 4$ です。$t = 0$ の $epsilon_0 E_0^2 \/ 8$ の2倍で、エネルギーが保存しません。])
    #slip([重ねた電場に、そのまま $bold(B) = hat(bold(k)) times bold(E) \/ c$ を使う], [この関係は、1つの向きに進む平面電磁波だけのものです。4つの波は $hat(bold(k))$ が違うので、1つずつ磁場を作ってから足します。], [重ねた電場に使うと、磁場も $cos omega t$ に比例し、$t = pi \/ (2 omega)$ で電場も磁場も0になります。エネルギーが消える瞬間ができてしまいます。])
  ]
  #further[
    電場は、$x = plus.minus pi \/ (2 k)$ と $y = plus.minus pi \/ (2 k)$ の面の上で、いつも0です。そこに金属の壁を立てても、この場は変わりません。壁で囲んだ四角い管の中を波が進むようすは、第24巻第8節「導波管」で扱います。
  ]
]
