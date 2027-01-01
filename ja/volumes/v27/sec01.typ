#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：Re Y_lm の符号の地図。横が φ（0〜2π）、縦が θ（上が0、下が π）。
// 符号は (−1)^m・P_l^m (cos θ)・cos mφ の符号。P_l^m の θ の零点と cos mφ の零点で、領域は長方形に分かれる。
#let sgnmap(m, pfun, tz, pz, first: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 2.7
  let H = 1.35
  let tb = (0,) + tz + (180,)
  let pb = (0,) + pz + (360,)
  for i in range(tb.len() - 1) {
    for j in range(pb.len() - 1) {
      let t0 = tb.at(i)
      let t1 = tb.at(i + 1)
      let p0 = pb.at(j)
      let p1 = pb.at(j + 1)
      let tc = (t0 + t1) / 2
      let pc = (p0 + p1) / 2
      let v = calc.pow(-1, m) * pfun(calc.cos(tc * 1deg)) * calc.cos(m * pc * 1deg)
      let col = if v > 0 { c.blue-l } else { c.orange-l }
      let y0 = H * (1 - t0 / 180)
      let y1 = H * (1 - t1 / 180)
      let x0 = W * p0 / 360
      let x1 = W * p1 / 360
      rect((x0, y1), (x1, y0), fill: col, stroke: none)
      content(((x0 + x1) / 2, (y0 + y1) / 2), lab(size: 8pt)[#if v > 0 [$+$] else [$-$]])
    }
  }
  for t in tz { line((0, H * (1 - t / 180)), (W, H * (1 - t / 180)), stroke: 0.9pt + c.ink) }
  for p in pz { line((W * p / 360, 0), (W * p / 360, H), stroke: 0.9pt + c.ink) }
  rect((0, 0), (W, H), stroke: 0.6pt + c.ink)
  content((0, -0.30), anchor: "base", lab(size: 8pt)[$0$])
  content((W / 2, -0.30), anchor: "base", lab(size: 8pt)[$pi$])
  content((W, -0.30), anchor: "base", lab(size: 8pt)[$2 pi$])
  content((W / 2, -0.46), anchor: "north", lab(size: 8pt)[$phi$])
  if first {
    content((-0.08, H / 2), anchor: "east", lab(size: 8pt)[$theta$])
  }
})
#let fig11 = grid(columns: (1fr, 1fr, 1fr, 1fr), column-gutter: 4pt, row-gutter: 3pt, align: center,
  sgnmap(0, xx => (3 * xx * xx - 1) / 2, (54.74, 125.26), (), first: true),
  sgnmap(1, xx => 3 * xx * calc.sqrt(1 - xx * xx), (90,), (90, 270)),
  sgnmap(2, xx => 3 * (1 - xx * xx), (), (45, 135, 225, 315)),
  sgnmap(1, xx => 1.5 * (5 * xx * xx - 1) * calc.sqrt(1 - xx * xx), (63.43, 116.57), (90, 270)),
  lab(size: 8pt)[$l = 2$, $m = 0$], lab(size: 8pt)[$l = 2$, $m = 1$], lab(size: 8pt)[$l = 2$, $m = 2$], lab(size: 8pt)[$l = 3$, $m = 1$],
)

#opener(no: 1, title: [球面調和関数], subtitle: [球面の上の関数を、方位角の向きの変化まで含めて分ける])

#goals(time: [90〜110分],
  [方位角によって変わる場合の $theta$ の式を、ルジャンドル方程式を微分して解き、#strong[ルジャンドル陪関数] $P_l^m$ を作れる],
  [#strong[球面調和関数] $Y_(l m)$ を $theta$ と $phi$ の関数の積で書き、直交性を使って球面の上の関数を展開し、球の内と外のラプラス方程式を解ける],
  [球面調和関数の加法定理を使って、方位角にもよる電荷の分布のポテンシャルを、多重極モーメント $q_(l m)$ で書ける],
)

#prereq[第26巻第6〜8節（球座標の変数分離、ルジャンドル多項式とその直交性）、第26巻第10節（多重極展開）、第8巻第10節（関数の内積）]

#part[なぜこれが必要？]

第26巻では、$z$ 軸のまわりに回しても変わらない（軸対称な）場合だけを解きました。けれども、電荷がいつも1本の軸の上に並んでいるとは限りません。

正方形の頂点に置いた電荷のポテンシャルや、水素原子の電子の、$x$ の向きにのびた雲（深追い注意）は、方位角 $phi$ によって変わります。

この節では、第26巻第6節で後回しにした $m != 0$ の場合の $theta$ の式を解き、方位角の部分と合わせた#strong[球面調和関数]を作ります。

球面の上のどんな関数も、球面調和関数の重ね合わせで書けます。円周の上の関数をフーリエ級数に分けたことの、球面版です。

#recall(src: [第26巻第6〜8節、第26巻第10節、第8巻第10節])[
  - 球座標の変数分離（第26巻第6節）：ラプラス方程式の解を $R(r) Y(theta, phi)$ とおくと、$r$ の解は $r^l$ と $r^(-(l + 1))$ で、角の部分 $Y$ は次の式を満たします。
    $ 1 / (sin theta) (partial) / (partial theta) (sin theta (partial Y) / (partial theta)) + 1 / (sin^2 theta) (partial^2 Y) / (partial phi^2) = -l(l + 1) Y $
    $Y = Theta(theta) Phi(phi)$ と分けると、$dif^2 Phi \/ upright(d) phi^2 = -m^2 Phi$ と、$theta$ の式
    $ 1 / (sin theta) (dif) / (dif theta) (sin theta (dif Theta) / (dif theta)) + (l(l + 1) - m^2 / (sin^2 theta)) Theta = 0 $
    になります。$m = 0$ なら、$x = cos theta$ とおくと、次のルジャンドル方程式です（「′」は $x$ での微分）。
    $ (1 - x^2) Theta'' - 2 x Theta' + l(l + 1) Theta = 0 $
  - ルジャンドル多項式（第26巻第7・8節）：$l = 0, 1, 2, dots$ のとき、ルジャンドル方程式の、$x = plus.minus 1$ でも有限な解は多項式 $P_l (x)$ です（$P_l (1) = 1$）。$P_0 = 1$、$P_1 = x$、$P_2 = (3 x^2 - 1) \/ 2$、$P_3 = (5 x^3 - 3 x) \/ 2$ で、$P_l$ は $-1 < x < 1$ に $l$ 個の零点をもちます。$integral_(-1)^1 P_l P_n dif x$ は、$l != n$ で0、$l = n$ で $2 \/ (2 l + 1)$ です。
  - 多重極展開（第26巻第10節）：$r > r'$ のとき、$bold(r)$ と $bold(r)'$ のなす角を $gamma$ として
    $ 1 / abs(bold(r) - bold(r)') = sum_(l = 0)^infinity (r'^l) / (r^(l + 1)) P_l (cos gamma) $
  - 複素数の値をとる関数の内積（第8巻第10節）：左の関数の共役をとって、$chevron.l f, g chevron.r = integral overline(f) g$ とします。
]

#part[方位角の部分を、複素数で書く]

#step(1, [$Phi = ee^(ii m phi)$ と、$m$ の範囲])[
  $dif^2 Phi \/ upright(d) phi^2 = -m^2 Phi$ の解は、$cos m phi$ と $sin m phi$ でした。オイラーの公式で組み合わせると、$ee^(ii m phi) = cos m phi + ii sin m phi$ と $ee^(-ii m phi)$ も解です。そこで、$m$ に負の値も許して
  $ Phi(phi) = ee^(ii m phi) $
  と書くことにします。$phi$ と $phi + 2 pi$ は同じ点なので、$Phi(phi + 2 pi) = Phi(phi)$ でなければなりません。$ee^(2 pi ii m) = 1$ から、$m$ は整数（$m = 0, plus.minus 1, plus.minus 2, dots$）です。

  $theta$ の式には $m$ が $m^2$ の形でしか入らないので、$m$ と $-m$ の $Theta$ は同じものです。
]

#part[ルジャンドル陪関数]

#step(2, [$theta$ の式を $x = cos theta$ で書く])[
  第26巻第6節と同じく、$x = cos theta$ とおきます。直交座標の $x$ ではありません。そこで示したとおり、$theta$ の式の最初の項は $(1 - x^2) Theta'' - 2 x Theta'$ になります。

  残りの項は、$sin^2 theta = 1 - x^2$ で書きかえるだけなので
  $ (1 - x^2) Theta'' - 2 x Theta' + (l(l + 1) - m^2 / (1 - x^2)) Theta = 0 $
  です。この式をルジャンドル陪方程式と呼びます。「陪」は「つき従う」という意味で、ルジャンドル方程式に $m^2$ の項がついた形です。$m = 0$ なら、ルジャンドル方程式に戻ります。
]

#step(3, [ルジャンドル方程式を、1回ずつ微分する])[
  $m >= 1$ の解を、ルジャンドル多項式から作ります。まず、$y = P_l$ が満たすルジャンドル方程式を、$x$ で1回微分します。

  積の微分で $((1 - x^2) y'')' = (1 - x^2) y''' - 2 x y''$、$(-2 x y')' = -2 y' - 2 x y''$ なので
  $ (1 - x^2) y''' - 4 x y'' + (l(l + 1) - 2) y' = 0 $
  です。$v_1 = y'$ と書くと、これは $(1 - x^2) v''_1 - 2 dot 2 x v'_1 + (l(l + 1) - 1 dot 2) v_1 = 0$ の形です。

  一般に、$k$ 回微分した $v_k = upright(d)^k y \/ upright(d) x^k$ が
  $ (1 - x^2) v''_k - 2(k + 1) x v'_k + (l(l + 1) - k(k + 1)) v_k = 0 $
  を満たしたとします。これをもう1回微分すると、$v'_k = v_(k + 1)$ なので
  $ (1 - x^2) v''_(k + 1) - 2 x v'_(k + 1) - 2(k + 1) x v'_(k + 1) \
  - 2(k + 1) v_(k + 1) + (l(l + 1) - k(k + 1)) v_(k + 1) = 0 $
  です。$v'_(k + 1)$ の係数は $-2(k + 2) x$ で、$v_(k + 1)$ の係数は
  $ l(l + 1) - k(k + 1) - 2(k + 1) = l(l + 1) - (k + 1)(k + 2) $
  です。どちらも、$k$ を $k + 1$ にした同じ形です。$k = 0$（ルジャンドル方程式そのもの）から始めると、何回微分しても、この形が成り立ちます。
]

#step(4, [$(1 - x^2)^(m \/ 2)$ をかける])[
  $m$ 回微分した $v = upright(d)^m P_l \/ upright(d) x^m$ を使って、$Theta = (1 - x^2)^(m \/ 2) v$ とおきます。$s = 1 - x^2$ と書くと、$dif s^(m \/ 2) \/ upright(d) x = (m \/ 2) s^(m \/ 2 - 1) (-2 x) = -m x s^(m \/ 2 - 1)$ なので
  $ Theta' = s^(m \/ 2) (v' - (m x) / s v) $
  $ Theta'' = s^(m \/ 2) (v'' - (2 m x) / s v' - m / s v + (m(m - 2) x^2) / s^2 v) $
  です。2つ目は、1つ目をもう1回、積の微分で微分して整理しました。陪方程式の3つの項に入れて、$s^(m \/ 2)$ でくくります。
  $ s Theta'' &= s^(m \/ 2) (s v'' - 2 m x v' - m v + (m(m - 2) x^2) / s v) \
  -2 x Theta' &= s^(m \/ 2) (-2 x v' + (2 m x^2) / s v) \
  (l(l + 1) - m^2 / s) Theta &= s^(m \/ 2) (l(l + 1) v - m^2 / s v) $
  足すと、$v'$ の係数は $-2(m + 1) x$ です。$v$ の係数は、$x^2 - 1 = -s$ を使って
  $ l(l + 1) - m + (m(m - 2) x^2 + 2 m x^2 - m^2) / s = l(l + 1) - m + (m^2 (x^2 - 1)) / s $
  $ = l(l + 1) - m - m^2 = l(l + 1) - m(m + 1) $
  です。したがって、陪方程式の左辺は
  $ s^(m \/ 2) (s v'' - 2(m + 1) x v' + (l(l + 1) - m(m + 1)) v) $
  で、かっこの中はステップ3の式（$k = m$）そのものなので0です。$Theta = (1 - x^2)^(m \/ 2) v$ は、陪方程式の解です。
]

#definition(title: [定義　ルジャンドル陪関数])[
  $l = 0, 1, 2, dots$ と $m = 0, 1, dots, l$ について
  $ P_l^m (x) = (1 - x^2)^(m \/ 2) (upright(d)^m P_l (x)) / (upright(d) x^m) $
  を、#strong[ルジャンドル陪関数]（associated Legendre function）と呼びます。

  $P_l^0 = P_l$ です。$x = cos theta$ では、$(1 - x^2)^(m \/ 2) = sin^m theta$ です。
]

$P_l$ は $l$ 次の多項式なので、$m > l$ では $m$ 回微分すると0になります。したがって、1⁠つの $l$ について $m$ は $0$ から $l$ までです。いくつか書くと
$ P_1^1 = sin theta, quad P_2^1 = 3 cos theta sin theta, quad P_2^2 = 3 sin^2 theta $
です。$P_1 = x$ を1回、$P_2 = (3 x^2 - 1) \/ 2$ を1回と2回微分して、$x = cos theta$ に戻しました。

#readeq[
  - #strong[意味]：$m$ が大きいほど、変化の多くを $phi$ の向きが受けもちます。$P_l$ の $l$ 個の零点のうち、隣り合う零点の間には、導関数の零点が1つずつあります。これは両端の値が等しいときの平均値の定理で、ロルの定理と呼びます。したがって、$m$ 回微分した多項式は $-1 < x < 1$ に $l - m$ 個の零点をもちます。$theta$ の向きに符号が変わる回数は $l - m$ です。
  - #strong[確かめ]：$m >= 1$ では、北極と南極（$x = plus.minus 1$）で $P_l^m = 0$ です。極では方位角が決まらないので、$ee^(ii m phi)$ のように $phi$ で変わる関数は、極で0でないと、1つの点に2つ以上の値がついてしまいます。
  - #strong[符号]：コンドン・ショートレーの符号 $(-1)^m$ を、本によっては $P_l^m$ の定義に含めます。この本ではその符号を次の $Y_(l m)$ の定義のほうに入れます。
]

#part[球面調和関数]

#step(5, [$theta$ と $phi$ を合わせ、大きさをそろえる])[
  角の部分の解は$P_l^(abs(m)) (cos theta) dot ee^(ii m phi)$（$m = -l, dots, l$ の $2 l + 1$ 個）です。$x = plus.minus 1$ で有限な解がこれだけであること（$m != 0$ でも $l$ は整数で、$abs(m) <= l$）は、第26巻第7節の $m = 0$ の場合と同じく、知られている事実として使います。

  これに定数をかけて、球面の上の2乗の積分が1になるようにそろえます。半径1の球面の面積要素は、$dif Omega = sin theta dif theta dif phi$ です（第7巻第10節の立体角）。

  $phi$ の積分は、$m' != m$ なら $integral_0^(2 pi) overline(ee^(ii m phi)) ee^(ii m' phi) dif phi = integral_0^(2 pi) ee^(ii (m' - m) phi) dif phi = 0$、$m' = m$ なら $2 pi$ です。$theta$ の積分は、$x = cos theta$ で $sin theta dif theta = -upright(d) x$ なので $integral_(-1)^1 (P_l^m)^2 dif x$ で、その値は
  $ integral_(-1)^1 (P_l^m (x))^2 dif x = 2 / (2 l + 1) ((l + m)!) / ((l - m)!) $
  であることが知られています。$m = 0$ では第26巻第8節の $2 \/ (2 l + 1)$ です。$l = m = 1$ では、左辺は $integral_(-1)^1 (1 - x^2) dif x = 4 \/ 3$、右辺は $(2 \/ 3) times 2! \/ 0! = 4 \/ 3$ で合っています。
]

#definition(title: [定義　球面調和関数])[
  $l = 0, 1, 2, dots$ と $m = 0, 1, dots, l$ について
  $ Y_(l m) (theta, phi) = (-1)^m sqrt((2 l + 1) / (4 pi) ((l - m)!) / ((l + m)!)) thin P_l^m (cos theta) dot ee^(ii m phi), quad Y_(l, -m) = (-1)^m overline(Y_(l m)) $
  を、#strong[球面調和関数]（spherical harmonics）と呼びます。$m$ は $-l$ から $l$ までの $2 l + 1$ 個です。
]

#theorem(title: [定理　球面調和関数の直交性])[
  $ integral overline(Y_(l m)) Y_(l' m') dif Omega = cases(1 & quad (l = l' " かつ " m = m'), 0 & quad ("それ以外")) $
  積分は球面全体（$0 <= theta <= pi$、$0 <= phi < 2 pi$）です。
]

#step(6, [直交性を確かめる])[
  $m != m'$ なら、ステップ5の $phi$ の積分が0です。$m = m'$、$l != l'$ のときは、$f = P_l^m$、$g = P_(l')^m$ が直交することを示します。

  $(1 - x^2) y'' - 2 x y' = ((1 - x^2) y')'$ なので、2つの陪方程式は
  $ ((1 - x^2) f')' + (l(l + 1) - m^2 / (1 - x^2)) f = 0 $
  $ ((1 - x^2) g')' + (l'(l' + 1) - m^2 / (1 - x^2)) g = 0 $
  です。1つ目に $g$、2つ目に $f$ をかけて引くと、$m^2$ の項は打ち消し合い
  $ g ((1 - x^2) f')' - f ((1 - x^2) g')' + (l(l + 1) - l'(l' + 1)) f g = 0 $
  です。最初の2つの項はまとめて $((1 - x^2)(g f' - f g'))'$ と書けます。積の微分で展開すると、$g' (1 - x^2) f'$ と $f' (1 - x^2) g'$ が消えて、もとの2つの項が残ります。

  $-1$ から1まで積分すると、この項は $x = plus.minus 1$ の値の差です。$m = 1$ だと $f'$ は $x = plus.minus 1$ で無限大になりますが、ステップ4の $Theta'$ の式に $1 - x^2$ をかけた $(1 - x^2) f' = s^(m \/ 2) (s v' - m x v)$ は0に近づきます。

  $g$ は有限なので、差は0です。$l(l + 1) != l'(l' + 1)$ なので、$integral_(-1)^1 f g dif x = 0$ です。第26巻第8節の、ルジャンドル多項式の直交性と同じ計算です。

  $l = l'$、$m = m'$ では、ステップ5の2つの積分の積は $2 pi times 2 (l + m)! \/ ((2 l + 1)(l - m)!)$ です。定数の2乗をその逆数に選べば、2乗の積分は1になり、それが定義の平方根の中身です。

  $Y_(l, -m)$ も、$abs(Y_(l, -m)) = abs(Y_(l m))$ なので、同じく大きさは1です。
]

$l = 0, 1, 2$ の球面調和関数を書いておきます。定義に、$P_0 = 1$、$P_1^0 = cos theta$ と、上の $P_1^1$、$P_2^m$ を入れました。
$ Y_(0 0) = 1 / sqrt(4 pi), quad Y_(1 0) = sqrt(3 / (4 pi)) cos theta, quad Y_(1, plus.minus 1) = minus.plus sqrt(3 / (8 pi)) sin theta dot ee^(plus.minus ii phi) $
$ Y_(2 0) = sqrt(5 / (16 pi)) (3 cos^2 theta - 1), quad Y_(2, plus.minus 1) = minus.plus sqrt(15 / (8 pi)) sin theta cos theta dot ee^(plus.minus ii phi) $
$ Y_(2, plus.minus 2) = sqrt(15 / (32 pi)) sin^2 theta dot ee^(plus.minus 2 ii phi) $

#zu("1.1", fig11, [球面調和関数の実部の符号を示します。横は方位角 $phi$、縦は天頂角 $theta$ で、上が北極です。青は正、橙は負、黒い線は零点です。緯度に沿う境目は $l-m$ 本、経度に沿う境目は $2m$ 本あります。])

図1.1 のように、符号の境目は、緯度の線（$theta$ が一定）と経度の線（$phi$ が一定）だけでできています。

$Y_(l m)$ が $theta$ の関数と $phi$ の関数の積だからです。

#step(7, [$r^l Y_(l m)$ は、$x$、$y$、$z$ の多項式])[
  ラプラス方程式の解 $r^l Y_(l m)$ を、直交座標で書いてみます。使うのは、次の2つの式です。
  $ r cos theta = z, quad r sin theta dot ee^(plus.minus ii phi) = r sin theta (cos phi plus.minus ii sin phi) = x plus.minus ii y $
  これらを表に入れると（$r^2 Y_(2 0)$ では $3 z^2 - r^2 = 2 z^2 - x^2 - y^2$ です）
  $ r Y_(1 0) = sqrt(3 / (4 pi)) z, quad r Y_(1, plus.minus 1) = minus.plus sqrt(3 / (8 pi)) (x plus.minus ii y), quad r^2 Y_(2 0) = sqrt(5 / (16 pi)) (2 z^2 - x^2 - y^2) $
  $ r^2 Y_(2, plus.minus 1) = minus.plus sqrt(15 / (8 pi)) z (x plus.minus ii y), quad r^2 Y_(2, plus.minus 2) = sqrt(15 / (32 pi)) (x plus.minus ii y)^2 $
  です。どれも $l$ 次の多項式で、ラプラス方程式を満たしています。たとえば、$nabla^2 (2 z^2 - x^2 - y^2) = 4 - 2 - 2 = 0$ です。$(x + ii y)^2 = x^2 - y^2 + 2 ii x y$ では、$nabla^2$ は $2 - 2 + 0 = 0$ です。
]

#part[球面の上の関数の展開]

#theorem(title: [定理　球面調和関数による展開])[
  球面の上の関数 $f(theta, phi)$ は（なめらかでなくても、2乗の積分が有限なら）
  $ f(theta, phi) = sum_(l = 0)^infinity sum_(m = -l)^l c_(l m) Y_(l m) (theta, phi), quad c_(l m) = integral overline(Y_(l m)) f dif Omega $
  と展開できます。展開できること（$Y_(l m)$ が「足りている」こと）は知られている事実で、この形の事実は第8節で扱います。

  係数の式は、両辺に $overline(Y_(l m))$ をかけて球面で積分し、直交性を使うと出ます。
]

#example("read-1",split:false,title: [球面のポテンシャルが $V_0 x^2 \/ R^2$ のとき])[
  半径 $R$ の球面の上の静電ポテンシャル（高校の言葉では電位）が、次の値に保たれています。球面の上では $x = R sin theta cos phi$ なので、$V_0 x^2 \/ R^2$ と同じです。
  $ V(theta, phi) = V_0 sin^2 theta cos^2 phi $
  球の中と外には電荷がなく、遠くでポテンシャルは0に近づきます。中と外のポテンシャル $u$ を求めます。

  #strong[展開する]　$cos^2 phi = (1 + cos 2 phi) \/ 2$ と、$sin^2 theta = 1 - cos^2 theta$ を使って
  $ sin^2 theta cos^2 phi = 1 / 3 - 1 / 6 (3 cos^2 theta - 1) + 1 / 2 sin^2 theta cos 2 phi $
  と分けます。確かめると、右辺の初めの2つの項の和は $(1 - cos^2 theta) \/ 2$ で、3つ目の項と合わせて $sin^2 theta (1 + cos 2 phi) \/ 2$ になります。

  $3 cos^2 theta - 1$ は $Y_(2 0)$ に比例し、$sin^2 theta cos 2 phi$ は $sqrt(8 pi \/ 15) (Y_(2 2) + Y_(2, -2))$ に等しいので、右辺は、$l = 0$ の項と $l = 2$ の項だけです。

  #strong[中と外]　球の中で有限な解は $r^l Y_(l m)$、外で0に近づく解は $r^(-(l + 1)) Y_(l m)$ です。$r = R$ で $V$ に合うように、$l$ の項に、中では $(r \/ R)^l$、外では $(R \/ r)^(l + 1)$ をかけます。
  $ u_"中" = V_0 [1 / 3 + r^2 / R^2 (-1 / 6 (3 cos^2 theta - 1) + 1 / 2 sin^2 theta cos 2 phi)] $
  $ u_"外" = V_0 [R / (3 r) + R^3 / r^3 (-1 / 6 (3 cos^2 theta - 1) + 1 / 2 sin^2 theta cos 2 phi)] $

  #strong[直交座標で見る]　$r^2 (3 cos^2 theta - 1) = 2 z^2 - x^2 - y^2$、$r^2 sin^2 theta cos 2 phi = x^2 - y^2$ なので、$u_"中" = V_0 (1 \/ 3 + (x^2 - r^2 \/ 3) \/ R^2)$ です。中心の値は $V_0 \/ 3$ で、球面の上の $V$ の平均（$x^2$、$y^2$、$z^2$ の平均はどれも $R^2 \/ 3$）と同じです。第18巻第6節の平均値の性質（電荷のない球の中心の値は、球面の上の平均）と合っています。
]

#part[加法定理と多重極展開]

#theorem(title: [定理　球面調和関数の加法定理])[
  向き $(theta, phi)$ と $(theta', phi')$ のなす角を $gamma$ とすると
  $ P_l (cos gamma) = (4 pi) / (2 l + 1) sum_(m = -l)^l overline(Y_(l m) (theta', phi')) thin Y_(l m) (theta, phi) $
  が成り立ちます。これを、#strong[球面調和関数の加法定理]（addition theorem）と呼びます。

  一般の $l$ で成り立つことは知られている事実として使い、次のステップ8で $l = 1$ の場合を確かめます。
]

#step(8, [$l = 1$ で確かめる])[
  表の $Y_(1 m)$ を入れると、右辺の和の3つの項は
  $ m = 0 : thin 3 / (4 pi) cos theta' cos theta, quad m = plus.minus 1 : thin 3 / (8 pi) sin theta' sin theta dot ee^(plus.minus ii (phi - phi')) $
  です。$m = plus.minus 1$ の項では、$Y_(1, plus.minus 1)$ の $minus.plus$ の符号が、共役をとった側と合わせて2回かかるので消えます。$4 pi \/ 3$ をかけて足すと
  $ cos theta cos theta' + 1 / 2 sin theta sin theta' dot (ee^(ii (phi - phi')) + ee^(-ii (phi - phi'))) \
  = cos theta cos theta' + sin theta sin theta' cos(phi - phi') $
  です。これは、2つの単位ベクトル $(sin theta cos phi, sin theta sin phi, cos theta)$ と $(sin theta' cos phi', dots)$ の内積で、$cos gamma = P_1 (cos gamma)$ です。
]

#step(9, [方位角にもよる多重極展開])[
  第26巻第10節の展開の $P_l (cos gamma)$ に、加法定理を入れます。係数は$1 \/ (4 pi epsilon_0)$ と $4 pi \/ (2 l + 1)$ の積で $1 \/ ((2 l + 1) epsilon_0)$ です。

  したがって、電荷の分布 $rho(bold(r)')$ の外側のポテンシャルは
  $ phi(bold(r)) = 1 / epsilon_0 sum_(l = 0)^infinity sum_(m = -l)^l q_(l m) / (2 l + 1) (Y_(l m) (theta, phi)) / r^(l + 1), quad q_(l m) = integral r'^l overline(Y_(l m) (theta', phi')) rho(bold(r)') dif V' $
  です。$q_(l m)$ は電荷の分布だけで決まる数で、#strong[多重極モーメント]（multipole moment）と呼びます。

  ここでの $phi$ はポテンシャルで、方位角はかっこの中の $(theta, phi)$ だけに使っています。
]

#readeq[
  - #strong[意味]：電荷の分布の形は、$l$ ごとに $2 l + 1$ 個の数 $q_(l m)$ にまとめられ、遠くでは $l$ の小さい項ほど大きな割合を占めます。
  - #strong[確かめ]：$l = 0$ では、$Y_(0 0) = 1 \/ sqrt(4 pi)$ なので $q_(0 0) = Q \/ sqrt(4 pi)$ です（$Q$ は全電荷）。項は $(1 \/ epsilon_0) times (Q \/ sqrt(4 pi)) times (1 \/ sqrt(4 pi)) \/ r = Q \/ (4 pi epsilon_0 r)$ で、点電荷のポテンシャルです。$l = 1$ は3個、$l = 2$ は5個で、双極子モーメントの3成分、第18巻第7節の4重極モーメントの独立な5個と、数が合っています。電荷が $z$ 軸の上だけにあれば、$theta' = 0$ か $pi$ で $Y_(l m) = 0$（$m != 0$）なので $q_(l m) = 0$（$m != 0$）、$q_(l 0) = sqrt((2 l + 1) \/ (4 pi)) Q_l$（$Q_l = sum q z^l$ は第26巻第10節の量）で、第26巻の式に戻ります。
  - #strong[単位]：$Y_(l m)$ には単位がないので、$q_(l m)$ の単位は $"C" dot "m"^l$ で、$q_(l m) \/ r^(l + 1)$ は C/m です。$epsilon_0$（F/m）で割ると C/F = V で、ポテンシャルの単位です。
]

#stuck[
  #qa(
    [$Y_(l m)$ の定義の $(-1)^m$ は、何のためにあるのですか。],
    [符号の約束です。こう選ぶと、量子力学で角運動量を扱うとき（深追い注意）、$m$ を1つずつ上げ下げする演算子の式の符号がそろいます。本によって $(-1)^m$ の置き場所が違うので、本ごとに定義を確かめてください。直交性や、$abs(Y_(l m))^2$ の形は、この約束によりません。],
  )
  #qa(
    [$m$ を $-l$ から $l$ まで動かして $2 l + 1$ 個です。実数の $cos m phi$、$sin m phi$ で数えると、何個ですか。],
    [$m = 0$ で1個、$m = 1, dots, l$ のそれぞれで $cos$ と $sin$ の2個なので、$1 + 2 l$ 個で同じです。$ee^(plus.minus ii m phi)$ の2つを足して2で割ると $cos m phi$、引いて $2 ii$ で割ると $sin m phi$ になり、同じ関数の組を、別の基底で書いているだけです。],
  )
]

#misread[
  「ルジャンドル陪関数は、$x$ の多項式」は誤りです。$m$ が奇数なら、$(1 - x^2)^(m \/ 2)$ は $sqrt(1 - x^2) = sin theta$ を含み、$x = cos theta$ の多項式ではありません（$P_1^1 = sqrt(1 - x^2)$）。

  多項式になるのは、$r^l$ をかけた $r^l Y_(l m)$ を、$x$、$y$、$z$ で書いたときです（ステップ7）。
]

#summary[$P_l^m = (1 - x^2)^(m \/ 2) upright(d)^m P_l \/ upright(d) x^m$ で、$Y_(l m) prop P_l^(abs(m)) (cos theta) dot ee^(ii m phi)$ は球面の上で正規直交です。\ 加法定理で $P_l (cos gamma)$ を $Y_(l m)$ に分けると、多重極モーメント $q_(l m)$ が決まります。]

#exercise("E1-0", [球面の値から中心の電場へ],kind:[例題])[
真空中の半径 $R$ の球内に電荷はありません。天頂角 $theta$ を $+z$ 軸から、方位角 $phi$ を $+x$ 軸から $+y$ 軸へ測ります。

球面での静電ポテンシャルは $V sin theta cos phi$ です。大きさを1にそろえた $Y_(1,plus.minus 1)=minus.plus sqrt(3 \/ (8 pi)) sin theta dot ee^(plus.minus ii phi)$ の組み合わせで球面の値を書き、中心で有限な解から中心の電場を求めてください。

次数 $l$ の半径の関数は $r^l$ と $r^(-l-1)$ の組み合わせです。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  $x=cos theta$ とし、$P_l (1)=1$、$P_l^m (x)=(1-x^2)^(m \/ 2) upright(d)^m P_l \/ upright(d) x^m$ とします。陪関数には $(-1)^m$ を含めません。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$P_3 = (5 x^3 - 3 x) \/ 2$ から、$P_3^1$、$P_3^2$、$P_3^3$ を求めなさい。],
    [(2)　$P_2^1 = 3 x sqrt(1 - x^2)$ が $l = 2$、$m = 1$ の陪方程式 $((1-x^2)y')'+(6-1 \/ (1-x^2))y=0$ を満たすことを、直接確かめなさい。],
  )
]

#exercise("s1.2", [1.2])[
  天頂角を $theta$、方位角を $phi$ とし、球面全体で $dif Omega=sin theta dif theta dif phi$ を使います。大きさ1の球面調和関数を次のようにとります。
  $ Y_(0 0)=1/sqrt(4 pi), quad Y_(2 0)=sqrt(5/(16 pi))(3cos^2 theta-1) $
  $ Y_(1 0)=sqrt(3/(4 pi))cos theta, quad Y_(1,plus.minus 1)=minus.plus sqrt(3/(8 pi))sin theta dot ee^(plus.minus ii phi) $
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$integral abs(Y_(1 1))^2 dif Omega = 1$ と、$integral overline(Y_(1 0)) Y_(1 1) dif Omega = 0$ を確かめなさい。],
    [(2)　$sin theta sin phi$（球面の上の $y \/ r$）と $cos^2 theta$ を、$Y_(l m)$ の和で書きなさい。],
    [(3)　球面 $r = R$ の上の値が $V_0 cos^2 theta$ です。球の中と外に電荷はありません。中心で有限、無限遠で0になるポテンシャルを求めなさい。],
  )
]

#exercise("s1.3", [1.3])[
  真空中で方位角 $phi$ を $+x$ 軸から $+y$ 軸へ測り、天頂角 $theta$ を $+z$ 軸から測ります。$x$ は直交座標です。$P_l (1)=1$ とし、大きさ1の球面調和関数には $m>=0$ で次の符号を使います。
  $ Y_(l m)=(-1)^m sqrt(((2l+1)(l-m)!)/(4 pi (l+m)!)) P_l^m (cos theta) dot ee^(ii m phi) $
  $P_l^m (u)=(1-u^2)^(m \/ 2) upright(d)^m P_l \/ upright(d) u^m$、$Y_(l,-m)=(-1)^m overline(Y_(l m))$ です。$P_0=1$、$P_1=u$、$P_2=(3u^2-1) \/ 2$ とし、$q_(l m)=sum_j q_j r_j^l overline(Y_(l m) (theta_j,phi_j))$ とします。電荷をすべて囲む球の外で、ポテンシャルの各項は $q_(l m) Y_(l m) \/ ((2l+1)epsilon_0 r^(l+1))$ です。
  $x y$ 平面の上の4点に電荷を置きます。$(plus.minus d, 0, 0)$ に $q$、$(0, plus.minus d, 0)$ に $-q$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$q_(0 0)$ と、$l = 1$ の $q_(1 m)$ がすべて0であることを確かめなさい。],
    [(2)　$l = 2$ の $q_(2 m)$ を求めなさい。0でないのは $m = plus.minus 2$ だけです。],
    [(3)　遠くのポテンシャルの $l = 2$ の項を、$theta$、$phi$ で書き、直交座標でも書きなさい。],
  )
]

#deepdive[
  球面調和関数は、量子力学では角運動量の固有関数になります。$Y_(l m)$ の $l$ が角運動量の大きさを、$m$ がその $z$ 成分を決めます（第41巻第4節「軌道角運動量の固有関数」）。

  化学で使う $p_x$、$p_y$、$p_z$ 軌道や $d$ 軌道の形は、$Y_(l, plus.minus m)$ を足し引きして実数にした関数（ステップ7の $x$、$y$、$z$ や $x^2 - y^2$）の形です。

  また、$Y_(l m)$ は、角の部分のラプラシアン（「思い出そう」の左辺）について $-l(l + 1)$ を固有値にもつ固有関数です。この見方は、次の節で一般の形にします。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ルジャンドル方程式を微分して、ルジャンドル陪関数がルジャンドル陪方程式の解であることを示せる], [ステップ2〜4、定義、式を読む、確認問題1.1]),
  ([球面調和関数の直交性を示し、球面の上の関数を展開して、球の内と外のラプラス方程式を解ける], [ステップ5〜7、定理、図1.1、#study-ref("read-1")[解説例「球面のポテンシャルが $V_0 x^2 \/ R^2$ のとき」]、よくある誤解、確認問題1.2]),
  ([加法定理を使って、多重極モーメント $q_(l m)$ でポテンシャルを書ける], [ステップ8・9、加法定理、式を読む、確認問題1.3]),
)

#nextsec([第2節　スツルム-リウヴィル問題])[
  $sin (n pi x \/ L)$、$P_l$、$P_l^m$ と、直交する関数の組が次々に現れました。どれも「両端の項が消えて、役を入れかえた式が同じ形になる」という同じしくみで直交しています。

  次の節では、このしくみを一般の形にまとめ、エルミート行列とつなげます。
]
]
