#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図10.1：原点のまわりの電荷の分布（半径 a の球の中）と、遠くの点 P。r と r′ のなす角が γ。
#let fig101 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  circle((0, 0), radius: 1.1, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
  let Pp = (0.3, 0.8)
  let P = (3.6, 1.2)
  circle(Pp, radius: 0.1, fill: c.orange, stroke: none)
  arr((0, 0), (Pp.at(0) - 0.035, Pp.at(1) - 0.09), color: c.orange, w: 1.0pt, s: 0.45)
  arr((0, 0), (P.at(0) - 0.08, P.at(1) - 0.027), color: c.blue, w: 1.0pt, s: 0.45)
  line((Pp.at(0) + 0.1, Pp.at(1) + 0.012), P, stroke: (paint: c.ink, thickness: 0.7pt, dash: "dashed"))
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  circle(P, radius: 0.06, fill: c.ink, stroke: none)
  let a1 = calc.atan2(P.at(0), P.at(1))
  let a2 = calc.atan2(Pp.at(0), Pp.at(1))
  arc((0, 0), start: a1, stop: a2, radius: 0.48, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.72 * calc.cos((a1 + a2) / 2), 0.72 * calc.sin((a1 + a2) / 2)), lab(size: 8pt)[$gamma$])
  content((-0.08, -0.1), anchor: "north-east", lab(size: 8pt)[O])
  content((P.at(0) + 0.1, P.at(1)), anchor: "west", lab(size: 8pt)[P（調べる点）])
  content((-0.025, 0.5), anchor: "east", lab(size: 8pt, fill: c.orange)[$bold(r)'$])
  content((2.1, 0.53), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$bold(r)$])
  content((1.95, 1.19), anchor: "south", lab(size: 8pt)[$abs(bold(r) - bold(r)')$])
  content((-0.85, -1.05), anchor: "north-east", lab(size: 8pt, fill: c.blue)[電荷のある範囲（$r' < a$）])
})

#opener(no: 10, title: [多重極展開の一般形], subtitle: [$1 \/ abs(bold(r) - bold(r)')$ を $P_l$ で展開し、遠くのポテンシャルを順に読む])

#goals(time: [70〜90分],
  [母関数から、$r > r'$ で $1 \/ abs(bold(r) - bold(r)') = sum (r'^l \/ r^(l + 1)) P_l (cos gamma)$ となることと、$r < r'$ での形を導ける],
  [電荷の分布の遠くのポテンシャルを $P_l$ で展開し、$l = 0, 1, 2$ の項が、全電荷・双極子・4重極の項（第18巻第7節）に一致することを確かめられる],
  [$z$ 軸の上のポテンシャルを $r$ のべきで展開し、各項に $P_l (cos theta)$ をかけて、軸の外の点のポテンシャルを求められる],
)

#prereq[第8節（ルジャンドル多項式の母関数）、第9節（軸対称なラプラス方程式の一般解）、第18巻第7節（多重極展開）、第17巻第3節（円輪の軸の上の電場）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第18巻第7節では、原点の近くに集まった電荷の遠くのポテンシャルを、$1 \/ r$、$1 \/ r^2$、$1 \/ r^3$ の項に分けました。

そこでは、$r' \/ r$ について2次まで、直交座標で展開しました。4重極の先へ進むには展開を続ける必要がありますが、直交座標のままでは、計算はすぐに手に負えなくなります。

第8節の母関数は、$z$ 軸の上の点電荷のポテンシャルを、すべての次数まで一度に展開した式でした。

この節では、これを、向きの決まっていない一般の点電荷と、広がった電荷の分布に広げます。この巻の最後の節です。

#recall(src: [第8・9節、第18巻第7節、第17巻第3節])[
  - 母関数（第8節）：$-1 <= x <= 1$、$abs(t) < 1$ で、$1 \/ sqrt(1 - 2 x t + t^2) = sum P_l (x) t^l$ です。
  - 多重極展開（第18巻第7節）：原点の近くに集まった電荷の遠くのポテンシャルは
    $ phi approx 1 / (4 pi epsilon_0) (Q / r + (bold(p) dot hat(bold(r))) / r^2 + 1 / (2 r^3) sum_(j, k) Q_(j k) hat(r)_j hat(r)_k) $
    でした。$Q$ は全電荷、$bold(p) = sum q_a bold(r)_a$ は双極子モーメントで、4重極モーメントは
    $ Q_(j k) = sum_a q_a (3 x_(a j) x_(a k) - r_a^2 delta_(j k)) $
    です（$x_(a j)$ は電荷 $a$ の位置の $j$ 成分）。
  - 軸対称な一般解（第9節）：方位角によらない解は $sum (A_l r^l + B_l \/ r^(l + 1)) P_l (cos theta)$ で、係数はただ1通りに決まります。$z$ 軸の正の向き（$theta = 0$）では $P_l (1) = 1$ です。
  - 円輪の軸の上（第17巻第3節）：半径 $a$ の円輪に一様に広がった電荷 $Q$ から、軸の上の距離 $z$ の点までの距離は、円輪のどの部分からも $sqrt(z^2 + a^2)$ です。
]

#part[$1 \/ abs(bold(r) - bold(r)′)$ の展開]

#step(1, [2つの向きのなす角で書く])[
  電荷の位置 $bold(r)'$ と調べる点 $bold(r)$ のなす角を $gamma$ とします（図10.1）。$cos gamma = hat(bold(r)) dot hat(bold(r))'$ です。余弦定理から
  $ abs(bold(r) - bold(r)')^2 = r^2 - 2 r r' cos gamma + r'^2 $
  です。$r > r'$ なら、$r^2$ をくくり出して、$t = r' \/ r$、$x = cos gamma$ とおくと、母関数の形になります。
  $ 1 / abs(bold(r) - bold(r)') = 1 / r dot 1 / sqrt(1 - 2 (r' / r) cos gamma + (r' / r)^2) = sum_(l = 0)^infinity r'^l / r^(l + 1) P_l (cos gamma) $
  $r < r'$ なら、$r'^2$ をくくり出して、$t = r \/ r'$ とおくので、$r$ と $r'$ の役が入れかわり、$sum (r^l \/ r'^(l + 1)) P_l (cos gamma)$ です。
]

#zu("10.1", fig101, [原点 O のまわりの、半径 $a$ の球の中にある電荷（青い部分）。その1点 $bold(r)'$（橙）と、遠くの調べる点 P の位置 $bold(r)$（青）のなす角が $gamma$。])

#step(2, [電荷の分布へ広げる])[
  電荷が半径 $a$ の球の中（$r' < a$）に密度 $rho(bold(r)')$ で分布しているとき、$r > a$ の点のポテンシャルは、各点の電荷のポテンシャルの重ね合わせ
  $ phi(bold(r)) = 1 / (4 pi epsilon_0) integral (rho(bold(r)')) / abs(bold(r) - bold(r)') dif V' $
  です。どの $bold(r)'$ でも $r > r'$ なので、ステップ1の展開を入れて、$l$ ごとにまとめます。
]

#theorem(title: [定理　ルジャンドル多項式による多重極展開])[
  半径 $a$ の球の中にある電荷の分布 $rho(bold(r)')$ の、$r > a$ の点のポテンシャルは
  $ phi(bold(r)) = 1 / (4 pi epsilon_0) sum_(l = 0)^infinity 1 / r^(l + 1) integral r'^l P_l (cos gamma) rho(bold(r)') dif V' $
  です。$gamma$ は $bold(r)$ と $bold(r)'$ のなす角です。これを、#strong[ルジャンドル多項式による多重極展開]と呼びます。

  $l = 0, 1, 2, 3$ の項を、単極（monopole）、双極子、4重極、8重極（octupole）の項と呼びます。
]

#readeq[
  - #strong[意味]：$l$ の項は $1 \/ r^(l + 1)$ で小さくなり、ひとつ前の項との比はおよそ $a \/ r$ です。遠くでは、0でない最初の項だけが目立ちます。
  - #strong[符号]：$cos gamma$ は、調べる向き $hat(bold(r))$ と電荷の向き $hat(bold(r))'$ の内積で、向きによって正にも負にもなります。
  - #strong[単位]：$integral r'^l rho dif V'$ は $"C" dot "m"^l$ で、$r^(l + 1)$（$"m"^(l + 1)$）で割ると C/m、$1 \/ (4 pi epsilon_0)$ をかけて V です。
  - #strong[確かめ]：$l = 0$ の項は、$P_0 = 1$ なので、全電荷 $Q$ の項です。$l = 1$ の項では、$r' cos gamma$ が $hat(bold(r))$ と $bold(r)'$ の内積なので、積分は $hat(bold(r)) dot bold(p)$ になり、双極子の項に戻ります。
]

#step(3, [$l = 2$ は、4重極の項])[
  $P_2 (cos gamma) = (3 cos^2 gamma - 1) \/ 2$ に $r'^2$ をかけると、$r' cos gamma = hat(bold(r)) dot bold(r)' = sum_j hat(r)_j x'_j$ なので
  $ r'^2 P_2 (cos gamma) = 1 / 2 (3 (hat(bold(r)) dot bold(r)')^2 - r'^2) = 1 / 2 sum_(j, k) (3 x'_j x'_k - r'^2 delta_(j k)) hat(r)_j hat(r)_k $
  です。$x'_j$ は $bold(r)'$ の $j$ 成分です。最後の式では、$sum_(j, k) delta_(j k) hat(r)_j hat(r)_k = abs(hat(bold(r)))^2 = 1$ を使いました。電荷をかけて足すと $(1 \/ 2) sum Q_(j k) hat(r)_j hat(r)_k$ で、第18巻第7節の3つめの項と一致します。

  この節の式は、その先の8重極、16重極、…の項まで、同じ形で続けられます。
]

#part[軸対称な電荷]

#step(4, [$z$ 軸の上の点電荷])[
  点電荷 $q_a$ が $z$ 軸の上の $z = z_a$ にあるとき、$r' = abs(z_a)$ です。$z_a > 0$ なら $cos gamma = cos theta$、$z_a < 0$ なら $cos gamma = -cos theta$ です。後の場合も、$P_l$ の偶奇の性質 $P_l (-x) = (-1)^l P_l (x)$ を使うと、どちらでも
  $ r'^l P_l (cos gamma) = z_a^l P_l (cos theta) $
  になるので
  $ phi = 1 / (4 pi epsilon_0) sum_(l = 0)^infinity Q_l / r^(l + 1) P_l (cos theta), quad Q_l = sum_a q_a z_a^l $
  です。$Q_l$ を、$z$ 軸の上の電荷の多重極モーメントと呼びます。
]

#example("read-21",split:false,title: [直線の4重極])[
  $z = plus.minus d$ に電荷 $q$、原点に電荷 $-2 q$ を置きます。$Q_0 = q - 2 q + q = 0$、$Q_1 = q d - q d = 0$、$Q_2 = q d^2 + q d^2 = 2 q d^2$、$Q_3 = 0$、$Q_4 = 2 q d^4$ なので
  $ phi = q / (4 pi epsilon_0) ((2 d^2) / r^3 P_2 (cos theta) + (2 d^4) / r^5 P_4 (cos theta) + dots) $
  です。最初の項は、第18巻第7節の直線の4重極（$Q_(z z) = 4 q d^2$、$Q_(x x) = Q_(y y) = -2 q d^2$）の項と同じです。次の項は $(d \/ r)^2$ 倍の大きさで、$r = 10 d$ では1%ほどです。
]

#step(5, [$z$ 軸の上の値から、全体を求める])[
  方位角によらないポテンシャルは、$r > a$ では $phi = sum B_l P_l (cos theta) \/ r^(l + 1)$ と書けます。$z$ 軸の正の向き（$theta = 0$、$r = z$）では、$P_l (1) = 1$ なので
  $ phi(z) = sum_(l = 0)^infinity B_l / z^(l + 1) $
  です。軸の上のポテンシャルを $1 \/ z$ のべきで展開できれば、係数 $B_l$ がそのまま読みとれます。各項に $P_l (cos theta)$ をかけ、$z$ を $r$ にかえれば、軸の外のポテンシャルになります。

  係数がただ1通りに決まるので、軸の上だけの計算で全体が決まるのです。
]

#example("read-22",split:false,title: [一様に帯電した円輪])[
  $x y$ 平面の上の、原点を中心とする半径 $a$ の円輪に、電荷 $Q$ が一様に広がっています。軸の上の点では、どの部分からの距離も $sqrt(z^2 + a^2)$ なので、$phi(z) = Q \/ (4 pi epsilon_0 sqrt(z^2 + a^2))$ です。

  $z > a$ では、第8節の#study-ref("read-16")[解説例「母関数を2項展開で確かめる」]の $(1 - u)^(-1 \/ 2) = 1 + u \/ 2 + 3 u^2 \/ 8 + dots$ で $u = -a^2 \/ z^2$ とおいて
  $ phi(z) = Q / (4 pi epsilon_0 z) (1 + a^2 / z^2)^(-1 \/ 2) = Q / (4 pi epsilon_0) (1 / z - a^2 / (2 z^3) + (3 a^4) / (8 z^5) - dots) $
  です。したがって、$r > a$ では
  $ phi = Q / (4 pi epsilon_0) (1 / r - a^2 / (2 r^3) P_2 (cos theta) + (3 a^4) / (8 r^5) P_4 (cos theta) - dots) $
  です。$r < a$ では、軸の上の値を $z \/ a$ のべきで展開し、$A_l r^l$ の形の項に同じ手順を使うと
  $ phi = Q / (4 pi epsilon_0 a) (1 - r^2 / (2 a^2) P_2 (cos theta) + dots) $
  です。
]

#stuck[
  #qa(
    [$cos gamma$ は、一般にはどう計算するのですか。],
    [単位ベクトルの内積 $hat(bold(r)) dot hat(bold(r))'$ で計算します。2つの向きの天頂角を $theta$、$theta'$、方位角の差を $beta$ とすると、球座標の成分から $cos gamma = cos theta cos theta' + sin theta sin theta' cos beta$ です。$z$ 軸の上の電荷では $theta' = 0$ か $pi$ で、$cos gamma = plus.minus cos theta$ になります。],
  )
  #qa(
    [$r > r'$ と $r < r'$ で、展開の形を変えるのは、なぜですか。],
    [母関数の級数は $abs(t) < 1$ でしか収束しないからです。$t$ には、$r$ と $r'$ の小さいほうを大きいほうで割った比を使います。],
  )
]

#misread[
  「多重極展開は、どこでも使える」は誤りです。定理の式は、すべての電荷より外（$r > a$）の点でだけ成り立ちます。

  電荷の分布の中の点では、その点より内側の電荷には $r'^l \/ r^(l + 1)$ の形を、外側の電荷には $r^l \/ r'^(l + 1)$ の形を使い分けなければなりません。

  #study-ref("read-22")[解説例「一様に帯電した円輪」]で、$r > a$ と $r < a$ の式が違うのも、このためです。
]

#summary[$1 \/ abs(bold(r) - bold(r)')$ を $P_l (cos gamma)$ で展開すると、遠くでは $l$ の項が $1 \/ r^(l + 1)$ で並びます。\ 軸対称なら、軸の上の展開の各項に $P_l (cos theta)$ をかけて、全体が求まります。]

#part[確認問題]

#exercise("s10.1", [10.1])[
  真空中で $z$ 軸のまわりに対称な静電ポテンシャル $phi(r,theta)$ を考えます。天頂角 $theta$ は $+z$ 軸から測り、無限遠で $phi=0$ とします。$P_l$ は $P_l (1)=1$ のルジャンドル多項式です。電荷は $z$ 軸上にあり、$d>0$、$q>0$、$r>d$ です。
  $z = d$ に電荷 $q$、$z = -d$ に電荷 $-q$ があります。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$Q_l = sum_a q_a z_a^l$ をすべての $l$ について求め、ポテンシャルを $P_l$ で展開しなさい。],
    [(2)　最初の項が、双極子モーメント $p = 2 q d$ の双極子の項であることを確かめなさい。],
    [(3)　正の $z$ 軸上の $r = 10 d$ で、次の項は最初の項の何倍ですか。],
  )
]

#exercise("s10.2", [10.2])[
  真空中で $z$ 軸のまわりに対称な静電ポテンシャル $phi(r,theta)$ を考えます。天頂角 $theta$ は $+z$ 軸から測り、無限遠で $phi=0$ とします。$P_l$ は $P_l (1)=1$ のルジャンドル多項式です。4重極の項は $sum_(j,k) Q_(j k) hat(r)_j hat(r)_k \/ (8 pi epsilon_0 r^3)$ です。$hat(bold(r))$ は原点から観測点に向かう方向の単位ベクトルで、$Q_(j k)$ は対角の和が0です。
  半径 $a$ の円板に、面電荷密度 $sigma$ で一様に電荷が広がっています（全電荷 $Q = pi a^2 sigma$）。円板は $x y$ 平面の上にあり、中心は原点です。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　円板を、半径 $s$、幅 $dif s$ の円輪に分けて、軸の上の点（$z > 0$）のポテンシャルが
    $ phi(z) = sigma / (2 epsilon_0) (sqrt(z^2 + a^2) - z) $
    になることを導きなさい。],
    [(2)　$z > a$ で $phi(z)$ を $1 \/ z$ のべきで展開し、$r > a$ のポテンシャルを $P_2$ の項まで書きなさい。最初の項が $Q \/ (4 pi epsilon_0 r)$ であることと、$P_2$ の項が第18巻第7節の4重極の項（この円板では $Q_(z z) = -Q a^2 \/ 2$）と一致することも確かめなさい。],
  )
]

#exercise("s10.3", [10.3])[
  真空中で $z$ 軸のまわりに対称な静電ポテンシャル $phi(r,theta)$ を考えます。天頂角 $theta$ は $+z$ 軸から測り、無限遠で $phi=0$ とします。$P_l$ は $P_l (1)=1$ のルジャンドル多項式です。点電荷は $z$ 軸上にあり、$b>0$ です。$-1<=x<=1$、$abs(t)<1$ で母関数を $g(x,t)=1 \/ sqrt(1-2x t+t^2)=sum_(l=0)^infinity P_l (x)t^l$ とします。
  $z = plus.minus b$ に、同じ電荷 $q$（$q > 0$）を置きます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　原点の近く（$r < b$）のポテンシャルを、$P_l$ で $l = 2$ の項まで書きなさい。奇数の $l$ の項がない理由も答えなさい。],
    [(2)　(1) を直交座標で書き、原点に置いた正の試し電荷が、どの向きに少しずれると戻され、どの向きにずれると離れていくかを答えなさい。],
  )
]

#deepdive[
  方位角にもよる一般の場合は、$P_l (cos gamma)$ を、$bold(r)$ の向きの関数と $bold(r)'$ の向きの関数の積の和に分ける式（球面調和関数の加法定理）を使い、電荷の分布ごとの多重極モーメントを決めます（第27巻第1節「球面調和関数」）。

  時間とともに変わる双極子は光を出し（第28巻第3節「双極子放射の場」）、質量の4重極が変わると重力波が出ます（第49巻第7節「重力波の放射と検出」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([母関数から $1 \/ abs(bold(r) - bold(r)')$ の展開を、$r > r'$ と $r < r'$ で導ける], [ステップ1、図10.1、手が止まりやすいところ、よくある誤解]),
  ([遠くのポテンシャルを $P_l$ で展開し、$l = 0, 1, 2$ の項を全電荷・双極子・4重極と結びつけられる], [ステップ2〜4、定理、式を読む、#study-ref("read-21")[解説例「直線の4重極」]、確認問題10.1・10.2]),
  ([軸の上のポテンシャルの展開から、軸の外のポテンシャルを求められる], [ステップ5、#study-ref("read-22")[解説例「一様に帯電した円輪」]、確認問題10.2・10.3]),
)

#nextsec([第27巻　偏微分方程式Ⅱ])[
  この巻では、方位角によらない場合だけを扱いました。次の巻では、方位角にもよる場合の球面調和関数、円筒で現れるベッセル関数などの特殊関数を、まとめて1つの見方で整理し、源のある方程式を解くグリーン関数へ進みます。
]
]
