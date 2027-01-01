#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// ベッセル関数 J_m (x) を級数で計算する（x ≤ 15 で十分な精度）。
#let besj(m, xv) = {
  let s = 0.0
  let term = if m == 0 { 1.0 } else { calc.pow(xv / 2, m) / calc.fact(m) }
  for k in range(0, 60) {
    s += term
    term = -term * (xv / 2) * (xv / 2) / ((k + 1) * (k + 1 + m))
  }
  s
}
// 図3.1：J_0、J_1、J_2（0 ≤ x ≤ 14）と、J_0 の零点
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.43
  let sy = 1.7
  xy-axes(x0: 0, x1: 14, y0: -0.3, y1: 1.05, sx: sx, sy: sy, xt: (), yt: (0.5, 1), xl: [$x$], yl: [])
  // 横軸の数字は、曲線と重ならないように、いちばん下の曲線（J_0 の −0.40）より下に並べる
  for xv in (0, 2, 4, 6, 8, 10, 12, 14) {
    line((xv * sx, -0.06), (xv * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((xv * sx, -0.3 * sy - 0.34), anchor: "north", lab(size: 8pt, fill: c.sub)[$#xv$])
  }
  fplot(xx => besj(0, xx), 0, 14, sx: sx, sy: sy, n: 160, stroke: 1.2pt + c.blue)
  fplot(xx => besj(1, xx), 0, 14, sx: sx, sy: sy, n: 160, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  fplot(xx => besj(2, xx), 0, 14, sx: sx, sy: sy, n: 160, stroke: (paint: c.green, thickness: 1.1pt, dash: "dotted"))
  for z0 in (2.405, 5.520, 8.654, 11.792) {
    circle((z0 * sx, 0), radius: 0.05, fill: c.blue, stroke: none)
  }
  // 2.405 は軸の下（x < 2.405 ではどの曲線も正）、5.520 は曲線のあいだの上に置き、細い線で点とつなぐ
  content((2.33 * sx, -0.17), anchor: "north-east", lab(size: 8pt, fill: c.blue)[$2.405$])
  line((5.520 * sx, 0.08), (5.520 * sx, 0.38 * sy), stroke: (paint: c.blue, thickness: 0.4pt))
  content((5.52 * sx, 0.43 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[$5.520$])
  content((0.9 * sx, 0.98 * sy), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$J_0$])
  content((1.9 * sx, 0.66 * sy), anchor: "south", lab(size: 8pt, fill: c.orange)[$J_1$])
  content((3.1 * sx, 0.57 * sy), anchor: "south-west", lab(size: 8pt, fill: c.green)[$J_2$])
})
// 図3.2：円い膜の振動のモード (m, n) の形。青が上、橙が下にずれた部分。黒い線は動かない線（節）。
#let drum(m, nod, R: 0.62) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let radii = (1.0,) + nod.rev()
  let nb = radii.len()
  let nsec = if m == 0 { 1 } else { 2 * m }
  for (bi, rr) in radii.enumerate() {
    let j = nb - 1 - bi
    let rs = calc.pow(-1, j)
    for si in range(nsec) {
      let p0 = if m == 0 { 0 } else { -calc.pi / (2 * m) + si * calc.pi / m }
      let p1 = if m == 0 { 2 * calc.pi } else { p0 + calc.pi / m }
      let ss = if m == 0 { 1 } else { calc.pow(-1, si) }
      let col = if rs * ss > 0 { c.blue-l } else { c.orange-l }
      let pts = range(0, 41).map(i => {
        let pp = p0 + (p1 - p0) * i / 40
        (R * rr * calc.cos(pp), R * rr * calc.sin(pp))
      })
      if m == 0 { line(..pts, close: true, fill: col, stroke: none) } else { line((0, 0), ..pts, close: true, fill: col, stroke: none) }
      // 白黒でも上下がわかるように、それぞれの部分に + と − の印を置く
      let rin = if bi + 1 < nb { radii.at(bi + 1) } else { 0 }
      let rm = if rin > 0 { (rr + rin) / 2 } else if m == 0 { 0 } else { 0.55 * rr }
      let pm = if m == 0 { calc.pi / 2 } else if rin > 0 { (p0 + p1) / 2 + calc.pi / (4 * m) } else { (p0 + p1) / 2 }
      content((R * rm * calc.cos(pm), R * rm * calc.sin(pm)), lab(size: 7pt, fill: c.ink, if rs * ss > 0 [$+$] else [$-$]))
    }
  }
  for rr in nod { circle((0, 0), radius: R * rr, stroke: 0.8pt + c.ink) }
  if m > 0 {
    for kk in range(m) {
      let pp = calc.pi / (2 * m) + kk * calc.pi / m
      line((R * calc.cos(pp), R * calc.sin(pp)), (-R * calc.cos(pp), -R * calc.sin(pp)), stroke: 0.8pt + c.ink)
    }
  }
  circle((0, 0), radius: R, stroke: 1pt + c.ink)
})
#let fig32 = grid(columns: (1fr, 1fr, 1fr, 1fr, 1fr), column-gutter: 4pt, row-gutter: 4pt, align: center,
  drum(0, ()), drum(1, ()), drum(2, ()), drum(0, (0.4357,)), drum(1, (0.5462,)),
  lab(size: 8pt)[$(0, 1)$　1], lab(size: 8pt)[$(1, 1)$　1.59], lab(size: 8pt)[$(2, 1)$　2.14], lab(size: 8pt)[$(0, 2)$　2.30], lab(size: 8pt)[$(1, 2)$　2.92],
)

#opener(no: 3, title: [ベッセル関数], subtitle: [円い膜の振動を分けると現れる関数。太鼓の音が整数倍の音に並ばない理由])

#goals(time: [90〜110分],
  [円の中の $nabla^2 u + k^2 u = 0$ を極座標で分け、#strong[ベッセル関数] $J_nu$ を、ガンマ関数を使った級数で求められる],
  [ベッセル関数の零点から円い膜の振動数を求め、重み $r$ での直交性を使って、膜の形をモードに分けられる],
  [球座標で現れる#strong[球ベッセル関数] $j_l$ を初等関数で書き、遠くでのふるまいを確かめられる],
)

#prereq[第26巻第5〜7節（極座標と球座標の変数分離、級数解法）、第10巻第7節（ガンマ関数）、第11巻第10節（膜の波動方程式と球面波）、第2巻第5節（比の判定）、第1節（球面調和関数）、第2節（スツルム-リウヴィル問題）]

#part[なぜこれが必要？]

弦をはじくと、基本の音の2倍、3倍、…の振動数の音が重なって聞こえ、音の高さがはっきりします。

ところが太鼓の膜をたたいた音は、音の高さがはっきりしません。膜の振動の振動数が、整数倍に並んでいないからです。

円い膜の振動を変数分離すると、$r$ の式は、第26巻第5節のラプラス方程式の $r$ の式に、$k^2$（$k$ は波数）の項が加わった形になります。

その解が#strong[ベッセル関数]です。円い導波管の中の電磁波や、円い穴での光の回折（第24巻）にも、同じ関数が現れます。

#recall(src: [第26巻第5〜7節、第10巻第7節、第11巻第10節、第2節])[
  - 膜の波動方程式（第11巻第10節）：張力 $S$（N/m）、面積あたりの質量 $rho$（kg/m²）の膜のずれ $u$ は、$partial^2 u \/ partial t^2 = v^2 nabla^2 u$（$v = sqrt(S \/ rho)$）を満たします。$nabla^2$ は $x$、$y$ の2つの向きの2階微分の和です。
  - 極座標の変数分離（第26巻第5節）：平面のラプラシアンは次の式です。方位角の部分は $ee^(ii m phi)$（$m$ は整数）です。
    $ nabla^2 u = (partial^2 u) / (partial r^2) + 1 / r (partial u) / (partial r) + 1 / r^2 (partial^2 u) / (partial phi^2) $
  - 級数解法（第26巻第7節）：解を $sum a_k x^k$ とおき、各べきの係数を0とおいた漸化式で係数を決めます。
  - ガンマ関数（第10巻第7節）：$s > 0$ について、次の左の式で決めた関数で、右の性質があります。
    $ Gamma(s) = integral_0^infinity x^(s - 1) ee^(-x) dif x, quad Gamma(s + 1) = s Gamma(s), quad Gamma(n + 1) = n!, quad Gamma(1 / 2) = sqrt(pi) $
  - スツルム-リウヴィル問題（第2節）：$(p y')' + q y + lambda w y = 0$ の違う固有値の固有関数は、端の項が消えれば、重み $w$ つきで直交します。
]

#part[円の中で変数分離する]

#step(1, [膜の振動を、$r$ の式にする])[
  膜が角振動数 $omega$ で振動するとして、$u = U(x, y) cos omega t$ とおくと、$-omega^2 U = v^2 nabla^2 U$、つまり
  $ nabla^2 U + k^2 U = 0, quad k = omega / v $
  です。$U = R(r) ee^(ii m phi)$ を入れて $ee^(ii m phi)$ で割ると、$R'' + R' \/ r + (k^2 - m^2 \/ r^2) R = 0$ です。$x = k r$ とおくと、$dif \/ upright(d) r = k dif \/ upright(d) x$ なので、$k^2$ で割って $x^2$ をかけると
  $ x^2 y'' + x y' + (x^2 - m^2) y = 0 $
  です（$y(x) = R(x \/ k)$、「′」は $x$ での微分）。$k = 0$ なら第26巻第5節の式で、解は $r^(plus.minus m)$ でした。$m$ を一般の数 $nu$ にしたもの $x^2 y'' + x y' + (x^2 - nu^2) y = 0$ を、#strong[ベッセルの方程式]（Bessel's equation）と呼びます。
]

#step(2, [$x^nu$ をかけた級数で探す])[
  $x$ が小さいところでは $x^2 y$ の項は小さく、式は $x^2 y'' + x y' - nu^2 y approx 0$ です。$y = x^s$ を入れると $s(s - 1) + s - nu^2 = s^2 - nu^2 = 0$ なので、解は $x^nu$ と $x^(-nu)$ のようにふるまいます。

  そこで、ふつうのべき級数に $x^nu$ をかけた形
  $ y = sum_(j = 0)^infinity a_j x^(j + nu) quad (a_0 != 0, thin nu >= 0) $
  で探します。各項を入れると、$x^2 y'' + x y' - nu^2 y$ の $x^(j + nu)$ の係数は
  $ a_j ((j + nu)(j + nu - 1) + (j + nu) - nu^2) = a_j ((j + nu)^2 - nu^2) = a_j j (j + 2 nu) $
  です。$x^2 y = sum a_j x^(j + nu + 2)$ の $x^(j + nu)$ の係数は $a_(j - 2)$ なので、各べきの係数を0とおくと
  $ j (j + 2 nu) a_j + a_(j - 2) = 0 $
  です。$j = 0$ では $a_(-2) = 0$ と読むと $0 = 0$ で、$a_0$ は自由に選べます。$j = 1$ では $(1 + 2 nu) a_1 = 0$ なので $a_1 = 0$ で、奇数の番号の係数はすべて0です。
]

#step(3, [係数をガンマ関数で書く])[
  $j = 2 k$ とおくと、$a_(2 k) = -a_(2 k - 2) \/ (2 k (2 k + 2 nu)) = -a_(2 k - 2) \/ (4 k (k + nu))$ です。これを $k$ 回くり返すと
  $ a_(2 k) = ((-1)^k a_0) / (4^k k! (nu + 1)(nu + 2) dots.c (nu + k)) $
  です。$Gamma(s + 1) = s Gamma(s)$ をくり返し使うと、$Gamma(nu + k + 1) = (nu + k) dots.c (nu + 1) Gamma(nu + 1)$ なので、分母の積は $Gamma(nu + k + 1) \/ Gamma(nu + 1)$ です。$a_0 = 1 \/ (2^nu Gamma(nu + 1))$ と選ぶと、$Gamma(nu + 1)$ が消えて、$a_(2 k) = (-1)^k \/ (2^(2 k + nu) k! thin Gamma(k + nu + 1))$ になります。
]

#definition(title: [定義　ベッセル関数])[
  $nu >= 0$ について
  $ J_nu (x) = sum_(k = 0)^infinity (-1)^k / (k! thin Gamma(k + nu + 1)) (x / 2)^(2 k + nu) $
  を、$nu$ 次の#strong[ベッセル関数]（Bessel function）と呼びます。

  $m$ が整数なら、$Gamma(k + m + 1) = (k + m)!$ なので、次の形です。
  $ J_m (x) = sum_(k = 0)^infinity ((-1)^k) / (k! thin (k + m)!) (x / 2)^(2 k + m) $
]

いくつか項を書くと、次のようになります（$J_0$ は $k = 0, 1, 2$ で分母が $1$、$1$、$2! times 2! = 4$）。
$ J_0 (x) = 1 - x^2 / 4 + x^4 / 64 - dots, quad J_1 (x) = x / 2 - x^3 / 16 + x^5 / 384 - dots $

#readeq[
  - #strong[意味]：$J_m (k r)$ は、円の中心で有限な、膜の振動の $r$ の部分です。
  - #strong[確かめ]：$x$ が小さいと、最初の項だけが残り $J_m approx (x \/ 2)^m \/ m!$ です。$r^m$ に比例し、第26巻第5節の $k = 0$ の解 $r^m$ と合っています。中心では $J_0 (0) = 1$、$m >= 1$ なら $J_m (0) = 0$ です。
  - #strong[収束]：となりの項の比の大きさは $(x \/ 2)^2 \/ ((k + 1)(k + 1 + nu))$ で、どんな $x$ でも $k -> infinity$ で0に近づくので、比の判定（第2巻第5節）から、すべての $x$ で収束します。
]

もう1つの解（$x^(-nu)$ から始まるもの）は、$nu = 0$ では $ln x$ のように、$nu > 0$ では $x^(-nu)$ のように、$x = 0$ で発散します。

これを第2種のベッセル関数またはノイマン関数と呼び、$N_nu (x)$ と書きます。

中心を含む膜では使いません。第26巻第5節で、円の中の解から $ln r$ と $r^(-m)$ を除いたのと同じです。

#zu("3.1", fig31, [青の実線は $J_0$、橙の破線は $J_1$、緑の点線は $J_2$ です。振れ幅は遠くで $1 \/ sqrt(x)$ に比例します。点は $J_0$ の零点で、間隔は $pi$ に近づきます。])

図3.1 のように、$J_m$ は振動しながら小さくなります。$x$ が大きいところでは
$ J_m (x) approx sqrt(2 / (pi x)) cos(x - (m pi) / 2 - pi / 4) $
となることが知られています。たとえば $x = 10$ では、$J_0 (10) = -0.2459$ に対して、右辺は $sqrt(2 \/ (10 pi)) cos(10 - pi \/ 4) = -0.2468$ です。振れ幅が $1 \/ sqrt(x)$ で小さくなるのは、振れ幅の2乗に比例する波のエネルギーが、長さ $2 pi r$ の円周に分かれるからです。

#part[円い膜の振動]

#step(4, [ふちを止めて、振動数を決める])[
  半径 $a$ の膜のふちを止めると、$r = a$ で $u = 0$ なので、$J_m (k a) = 0$ です。$J_m$ の $n$ 番目の正の零点を $alpha_(m n)$ と書くと、$k = alpha_(m n) \/ a$ で
  $ omega_(m n) = (v alpha_(m n)) / a $
  です。零点の値は、次のとおりです。
  $ alpha_(0 1) = 2.405, quad alpha_(0 2) = 5.520, quad alpha_(1 1) = 3.832, quad alpha_(1 2) = 7.016, quad alpha_(2 1) = 5.136 $
  いちばん低い $omega_(0 1)$ との比は
  $ (alpha_(1 1)) / (alpha_(0 1)) = 1.59, quad (alpha_(2 1)) / (alpha_(0 1)) = 2.14, quad (alpha_(0 2)) / (alpha_(0 1)) = 2.30, quad (alpha_(1 2)) / (alpha_(0 1)) = 2.92 $
  で、弦の1、2、3、…のような整数の比になりません。太鼓の音の高さがはっきりしないのは、このためです（モードの形は図3.2）。
]

#zu("3.2", fig32, [円い膜のモード $(m,n)$ を上から見た図です。方位角の部分を $cos m phi$ としました。青は上、橙は下へのずれを示します。黒い線は節で、直径が $m$ 本、ふち以外の円が $n-1$ 個です。数字は最低の振動数に対する比です。])

#example("read-5",split:false,title: [太鼓の膜の振動数])[
  半径 $a = 0.30$~m の膜を張ります。張力は $S = 2.0 times 10^3$~N/m、膜の面積あたりの質量は $rho = 0.20$~kg/m² です。波の速さは
  $ v = sqrt(S / rho) = sqrt((2.0 times 10^3) / 0.20) "m/s" = 1.0 times 10^2 "m/s" $
  です。いちばん低いモードの振動数は
  $ f_(0 1) = omega_(0 1) / (2 pi) = (v alpha_(0 1)) / (2 pi a) = (1.0 times 10^2 times 2.405) / (2 pi times 0.30) "Hz" approx 1.3 times 10^2 "Hz" $
  です。次のモードは、$1.59$ 倍の約 $2.0 times 10^2$~Hz、$2.14$ 倍の約 $2.7 times 10^2$~Hz と続きます。
]

#step(5, [重み $r$ で直交する])[
  $r$ の式を $(p R')' + q R + lambda w R = 0$ の形にします。$R'' + R' \/ r + (k^2 - m^2 \/ r^2) R = 0$ に $r$ をかけると、$r R'' + R' = (r R')'$ なので
  $ (r R')' - m^2 / r R + k^2 r R = 0 $
  です。$p = r$、$q = -m^2 \/ r$、$w = r$、$lambda = k^2$ のスツルム-リウヴィル問題です。$r = 0$ では $p = 0$ なので「有限」が条件になり、$r = a$ では値が0です。

  どちらの端でも端の項は消えるので、第2節の定理から、同じ $m$ で違う $n$ のモードは
  $ integral_0^a J_m ((alpha_(m n) r) / a) J_m ((alpha_(m n') r) / a) r dif r = 0 quad (n != n') $
  を満たします。重み $r$ は、半径 $r$ の細い輪の面積 $2 pi r dif r$ から来ています。$n = n'$ の値は $(a^2 \/ 2) J_(m + 1) (alpha_(m n))^2$ であることが知られています。
]

#part[球ベッセル関数]

#step(6, [球座標で分けると])[
  $nabla^2 u + k^2 u = 0$ を、球座標で $u = R(r) Y_(l m)$ と分けると、角の部分は第1節の球面調和関数で、$r$ の式は第26巻第6節のラプラス方程式の $r$ の式に $k^2$ の項が加わった
  $ 1 / r^2 (dif) / (dif r) (r^2 (dif R) / (dif r)) + (k^2 - (l(l + 1)) / r^2) R = 0 $
  です。$x = k r$ とおくと、$x^2 y'' + 2 x y' + (x^2 - l(l + 1)) y = 0$ です。

  $l = 0$ の式は $(x^2 y')' + x^2 y = 0$ と書けます。$y = v \/ x$ とおくと、$x^2 y' = x v' - v$、$(x^2 y')' = x v''$ なので、$x v'' + x v = 0$、つまり $v'' + v = 0$ です。$v = sin x$ と $cos x$ なので、$y = sin x \/ x$（$x = 0$ で有限）と $cos x \/ x$ です。
]

#step(7, [ベッセル関数とのつながり])[
  一般の $l$ では、$y = x^(-1 \/ 2) v$ とおきます。$y = x^p v$ とおくと $x v'$ の係数は $2 p + 2$ になり、$p = -1 \/ 2$ でベッセルの方程式と同じ1になるからです。積の微分で
  $ y' = x^(-1 \/ 2) v' - 1 / 2 x^(-3 \/ 2) v, quad y'' = x^(-1 \/ 2) v'' - x^(-3 \/ 2) v' + 3 / 4 x^(-5 \/ 2) v $
  です。これらを入れて整理すると
  $ x^2 y'' + 2 x y' + (x^2 - l(l + 1)) y = x^(-1 \/ 2) (x^2 v'' + x v' + (x^2 - (l + 1 \/ 2)^2) v) $
  です（$v$ の係数は $3 \/ 4 - 1 + x^2 - l(l + 1) = x^2 - (l^2 + l + 1 \/ 4)$）。$v$ は $nu = l + 1 \/ 2$ のベッセルの方程式を満たすので、$x = 0$ で有限な解は $v = J_(l + 1 \/ 2) (x)$ です。
]

#definition(title: [定義　球ベッセル関数])[
  $l = 0, 1, 2, dots$ について
  $ j_l (x) = sqrt(pi / (2 x)) J_(l + 1 \/ 2) (x) $
  を、#strong[球ベッセル関数]（spherical Bessel function）と呼びます。初めのいくつかは、次の初等関数です。
  $ j_0 (x) = (sin x) / x, quad j_1 (x) = (sin x) / x^2 - (cos x) / x, quad j_2 (x) = (3 / x^3 - 1 / x) sin x - (3 cos x) / x^2 $
]

#example("read-6",split:false,title: [$J_(1 \/ 2)$ を級数から求める])[
  定義の級数で $nu = 1 \/ 2$ とおきます。$Gamma(k + 3 \/ 2)$ は、$Gamma(s + 1) = s Gamma(s)$ と $Gamma(1 \/ 2) = sqrt(pi)$ から
  $ Gamma(k + 3 / 2) = (k + 1 / 2)(k - 1 / 2) dots.c 1 / 2 thin sqrt(pi) = ((2 k + 1)(2 k - 1) dots.c 1) / 2^(k + 1) sqrt(pi) $
  です。$1$ から $2 k + 1$ までの積 $(2 k + 1)!$ を、偶数の積と奇数の積に分けます。偶数の積は $2 k (2 k - 2) dots.c 2 = 2^k k!$ なので
  $ (2 k + 1)(2 k - 1) dots.c 1 = ((2 k + 1)!) / (2^k k!), quad k! thin Gamma(k + 3 / 2) = ((2 k + 1)! sqrt(pi)) / 2^(2 k + 1) $
  です。これを入れると
  $ J_(1 \/ 2) (x) = sum_(k = 0)^infinity ((-1)^k 2^(2 k + 1)) / ((2 k + 1)! sqrt(pi)) (x / 2)^(2 k + 1 \/ 2) $
  です。ここで、$x$ と2のべきを次のように整理します。
  $ (x / 2)^(2 k + 1 \/ 2) = 2^(-(2 k + 1 \/ 2)) x^(-1 \/ 2) x^(2 k + 1), quad 2^(2 k + 1) times 2^(-(2 k + 1 \/ 2)) = 2^(1 \/ 2) $
  すると、残る和は $sin x$ のテイラー級数で
  $ J_(1 \/ 2) (x) = sqrt(2 / (pi x)) sum_(k = 0)^infinity ((-1)^k x^(2 k + 1)) / ((2 k + 1)!) = sqrt(2 / (pi x)) sin x, quad j_0 (x) = sqrt(pi / (2 x)) J_(1 \/ 2) (x) = (sin x) / x $
  となり、ステップ6と合っています。
]

#readeq[
  - #strong[意味]：$j_l (k r) Y_(l m)$ は、球の中で有限な定在波の形です。
  - #strong[確かめ]：$x$ が大きいと、定義の式で $1 \/ x$ の項だけが残ります。
    $ j_1 approx -(cos x) / x = sin(x - pi \/ 2) / x, quad j_2 approx -(sin x) / x = sin(x - pi) / x $
    で、一般に $j_l (x) approx sin(x - l pi \/ 2) \/ x$ です。振れ幅は $1 \/ x$ で、第11巻第10節の球面波の振れ幅 $1 \/ r$ と合っています。$l$ を1だけ大きくするごとに、位相が $pi \/ 2$ だけ遅れます。
  - #strong[確かめ]：$x$ が小さいと、$j_0 approx 1$、$j_1 approx x \/ 3$ です。$sin x approx x - x^3 \/ 6$、$cos x approx 1 - x^2 \/ 2$ を入れると、$j_1$ の $1 \/ x$ の項は打ち消し合います。中心の近くでは $x^l$ に比例し、ラプラス方程式の $r^l$ と合っています。
]

#stuck[
  #qa(
    [なぜ $x^nu$ をかけるのですか。第26巻第7節では、ふつうのべき級数でした。],
    [ベッセルの方程式を $x^2$ で割ると、$y'$ と $y$ の係数に $1 \/ x$ と $nu^2 \/ x^2$ が現れ、$x = 0$ で無限大になります。このような点のまわりでは、解は $x^nu$ のように、整数でないべきや負のべきでふるまうことがあり、ふつうのべき級数には書けません。ルジャンドル方程式の $x = 0$ は、そのような点ではありませんでした。],
  )
  #qa(
    [$m$ が整数のとき、$J_(-m)$ をもう1つの解に使えませんか。],
    [使えません。$Gamma(s) = Gamma(s + 1) \/ s$ で $Gamma$ を負の数にも広げると、$s = 0, -1, -2, dots$ では限りなく大きくなるので、$1 \/ Gamma(k - m + 1)$ は $k < m$ で0になり、$J_(-m) = (-1)^m J_m$ と、同じ関数に戻ることが知られています。そのため、整数の次数では、もう1つの解としてノイマン関数 $N_m$ を使います。],
  )
]

#misread[
  「ベッセル関数の零点は、$sin$ のように等しい間隔で並ぶ」は誤りです。$J_0$ の零点の間隔は、$5.520 - 2.405 = 3.115$、$8.654 - 5.520 = 3.134$、$11.792 - 8.654 = 3.138$ と少しずつ変わり、先へ行くほど $pi$ に近づくだけです。

  膜の振動数が整数倍に並ばないのは、間隔のせいではなく、零点が最初の零点の整数倍の位置にないためです。
]

#summary[円の中の解の $r$ の部分は $J_m (k r)$ で、振動数は零点で決まり、重み $r$ で直交します。\ 球座標では $j_l (k r)$ で、遠くでは $sin(k r - l pi \/ 2) \/ (k r)$ です。]

#exercise("E3-0", [膜の内側で動かない円],kind:[例題])[
半径 $a$ の円い膜のふちを止めます。中心で有限な軸対称のモード $J_0 (k r)$ で、ふち以外に動かない円が1つあります。

$x=k r$ とし、$J_0 (x)$ の初めの2つの正の零点は2.405と5.520です。内側の円の半径と、膜の波の速さが $v$ のときの振動数を求めてください。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  ベッセル関数の級数 $J_nu (x)=sum_(j=0)^infinity (-1)^j (x \/ 2)^(2j+nu) \/ (j! Gamma(j+nu+1))$ と $Gamma(s+1)=s Gamma(s)$ を使います。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$J'_0 = -J_1$ と、$nu >= 1$ での $(x^nu J_nu)' = x^nu J_(nu - 1)$ を、級数を項ごとに微分して示しなさい。],
    [(2)　(1) を使って、$integral_0^a J_0 (alpha r \/ a) r dif r = (a^2 \/ alpha) J_1 (alpha)$ を示しなさい。$alpha>0$ は定数です。],
  )
]

#exercise("s3.2", [3.2])[
  半径 $a$ の膜のふちを止め、初めに膜全体を同じ高さ $u_0$ だけずらした形 $u_0$（$r < a$）を、$m = 0$ のモード $J_0 (alpha_(0 n) r \/ a)$ の和で書きます。$alpha_(0 n)$ は $J_0 (x)$ の $n$ 番目の正の零点で、初めの2つは2.405と5.520です。$x=k r$ とし、モードを $u_n$ と書くと、重み $r$ で次の式が成り立ちます。
  $ integral_0^a u_n u_j r dif r=delta_(n j) a^2/2 J_1 (alpha_(0 n))^2, quad integral_0^a u_n r dif r=a^2/alpha_(0 n) J_1 (alpha_(0 n)) $
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　2つの積分から、係数が $c_n = 2 u_0 \/ (alpha_(0 n) J_1 (alpha_(0 n)))$ になることを示しなさい。],
    [(2)　$J_1 (alpha_(0 1)) = 0.5191$、$J_1 (alpha_(0 2)) = -0.3403$ を使って、$c_1$ と $c_2$ を求めなさい。],
  )
]

#exercise("s3.3", [3.3])[
  $x=k r$ とし、球ベッセル関数 $j_0 (x)=sin x \/ x$ と $j_1 (x) = sin x \/ x^2 - cos x \/ x$ について、次の問いに答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$j_1 = -j'_0$ を確かめなさい。],
    [(2)　$j_1$ が、$l = 1$ の式 $x^2 y'' + 2 x y' + (x^2 - 2) y = 0$ を満たすことを示しなさい。],
    [(3)　半径 $a$ の球の中の音で、球面で圧力の変化が0になるとします。$l = 0$ と $l = 1$ のいちばん低いモードで、$k a$ はそれぞれいくらですか。$l = 1$ は、$tan x = x$ のいちばん小さい正の解 $x = 4.493$ を使い、遠くでの形 $sin(x - l pi \/ 2) \/ x$ の零点から見積もった値とも比べなさい。],
  )
]

#deepdive[
  円い穴（直径 $D$）による光の回折の明るさは、$q = (pi D \/ lambda) sin theta$ として $(2 J_1 (q) \/ q)^2$ の形になり、最初の暗い輪の条件 $sin theta = 1.22 lambda \/ D$ の $1.22$ は、$J_1$ の最初の零点 $3.832$ を $pi$ で割った値です（第24巻第6節「回折格子」）。

  断面が円い導波管の電磁波も、断面の形がベッセル関数で決まり、遮断振動数が零点（または導関数の零点）で決まります（第24巻第8節「導波管」）。

  球ベッセル関数は量子力学の散乱で、入ってくる平面波を $l$ ごとの球面波に分けるときに使います（第44巻第9節「部分波展開」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([膜の振動を変数分離してベッセルの方程式を導き、$J_nu$ の級数をガンマ関数で書ける], [ステップ1〜3、定義、式を読む、手が止まりやすいところ、確認問題3.1]),
  ([零点から膜の振動数を求め、重み $r$ の直交性でモードに分けられる], [ステップ4・5、図3.1・3.2、#study-ref("read-5")[解説例「太鼓の膜の振動数」]、よくある誤解、確認問題3.2]),
  ([球ベッセル関数を初等関数で書き、近くと遠くでのふるまいを確かめられる], [ステップ6・7、定義、#study-ref("read-6")[解説例「$J_(1 \/ 2)$ を級数から求める」]、式を読む、確認問題3.3]),
)

#nextsec([第4節　エルミート多項式])[
  区間が $-infinity < x < infinity$ と限りないときにも、級数を途中で止める条件から、固有値と多項式が決まります。量子力学の調和振動子に現れるエルミート多項式です。
]
]
