#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：引力のポテンシャルV = −2/ρ（単位をそろえた量）に、遠心力ポテンシャルl(l+1)/ρ²を足した有効ポテンシャル。
// l = 0（灰色）、l = 1（青）、l = 2（橙）。l ≥ 1では原点の近くに壁ができ、いちばん低い点が外へずれる（ρ = l(l+1)、値 −1/(l(l+1))）。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.42
  let sy = 2.0
  let xmax = 14.0
  line((0, 0), (xmax * sx + 0.3, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, -1.15 * sy), (0, 0.75 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((xmax * sx + 0.35, 0), anchor: "west", lab(size: 8pt)[$rho$])
  content((0, 0.78 * sy), anchor: "south", lab(size: 8pt)[$V_"eff"$])
  for t in (2, 6, 10) {
    line((t * sx, 0), (t * sx, -0.07), stroke: 0.6pt + c.sub)
    content((t * sx, 0.06), anchor: "south", lab(size: 8pt)[$#t$])
  }
  line((0, -1.0 * sy), (-0.08, -1.0 * sy), stroke: 0.6pt + c.sub)
  content((-0.12, -1.0 * sy), anchor: "east", lab(size: 8pt)[$-1$])
  fplot(r => -2 / r, 1.75, xmax, sx: sx, sy: sy, n: 120, stroke: (paint: c.sub, thickness: 1.0pt, dash: "dashed"))
  fplot(r => -2 / r + 2 / (r * r), 0.95, xmax, sx: sx, sy: sy, n: 160, stroke: 1.0pt + c.blue)
  fplot(r => -2 / r + 6 / (r * r), 2.0, xmax, sx: sx, sy: sy, n: 160, stroke: 1.0pt + c.orange)
  content((2.6 * sx, -1.05 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$l = 0$])
  content((1.7 * sx, -0.6 * sy), anchor: "north", lab(size: 8pt, fill: c.blue)[$l = 1$])
  content((3.9 * sx, 0.22 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$l = 2$])
})

// 図5.2：半径aの球の無限井戸のエネルギー（ℏ²/(2ma²)を単位）。列はl = 0〜3（s、p、d、f）。
// 値は(ka)²：l = 0で π² ≈ 9.87と(2π)² ≈ 39.5、l = 1で20.2と59.7、l = 2で33.2、l = 3で48.8。
// 線の上の数は、同じエネルギーの状態の数2l + 1。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 0.075
  let cols = (0.9, 2.4, 3.9, 5.4)
  let names = ([$l = 0$（s）], [$l = 1$（p）], [$l = 2$（d）], [$l = 3$（f）])
  line((0, 0), (0, 66 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0, 66 * sy + 0.05), anchor: "south", lab(size: 8pt)[$E$])
  for t in (20, 40, 60) {
    line((0, t * sy), (-0.08, t * sy), stroke: 0.6pt + c.sub)
    content((-0.12, t * sy), anchor: "east", lab(size: 8pt)[$#t$])
  }
  let levels = ((0, 9.870, [$9.87$]), (0, 39.478, [$39.5$]), (1, 20.191, [$20.2$]), (1, 59.680, [$59.7$]), (2, 33.217, [$33.2$]), (3, 48.831, [$48.8$]))
  let deg = (1, 3, 5, 7)
  for (l, e, t) in levels {
    let x = cols.at(l)
    line((x - 0.5, e * sy), (x + 0.5, e * sy), stroke: 1.3pt + c.blue)
    content((x, e * sy + 0.06), anchor: "south", lab(size: 8pt)[#t（#deg.at(l)）])
  }
  for i in range(4) {
    content((cols.at(i), -0.12), anchor: "north", lab(size: 8pt)[#names.at(i)])
  }
})

#opener(no: 5, title: [中心力と動径方程式], subtitle: [波動関数を角度の部分と距離の部分に分け、1~次元のような方程式にする])

#goals(time: [70〜90分],
  [中心力のハミルトニアンが$hat(L)^2$、$hat(L)_z$と交換することを示し、波動関数を$R(r) Y_(l m)$の形で書ける],
  [#strong[動径方程式]を導き、$u = r R$で1~次元の方程式の形にして、#strong[遠心力ポテンシャル]の意味を説明できる],
  [球の形の井戸を解き、$l = 0$と$l = 1$のエネルギーを求められる],
)

#prereq[第4節（$hat(L)^2$の微分の形）、第16巻第6節（曲線座標のラプラシアン）、第6巻第5節（有効ポテンシャル）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

原子の中の電子が受けるポテンシャルは、原子核からの距離$r$だけで決まります。このような中心力の問題では、どの向きに回しても形が変わらないので、角度の部分は第4節の$Y_(l m)$で解けてしまいます。

残るのは距離$r$だけの方程式で、1~次元のシュレディンガー方程式とほとんど同じ形になります。

古典力学で、角運動量を使って中心力の運動を$r$だけの問題にしたこと（有効ポテンシャル）と同じ考え方です。

#recall(src: [第4節、第16巻第6節、第6巻第5節])[
  - 曲線座標のラプラシアン（第16巻第6節）：球座標では
    $ nabla^2 f = 1 / r^2 partial / (partial r) (r^2 (partial f) / (partial r)) + 1 / (r^2 sin theta) partial / (partial theta) (sin theta (partial f) / (partial theta)) + 1 / (r^2 sin^2 theta) (partial^2 f) / (partial phi^2) $
  - $hat(L)^2$の微分の形（第4節）：$hat(L)^2 = -ℏ^2 ((1 slash sin theta) partial_theta (sin theta thin partial_theta) + (1 slash sin^2 theta) partial_phi^2)$で、$hat(L)^2 Y_(l m) = ℏ^2 l (l + 1) Y_(l m)$です。
  - 有効ポテンシャル（第6巻第5節）：中心力のポテンシャル（第6巻では$U$）に、一定の角運動量$L$から作った$L^2 slash (2 m r^2)$を足すと、エネルギーが$E = m dot(r)^2 slash 2 + U_"eff" (r)$と$r$だけの式になりました。
]

#part[角度と距離を分ける]

#step(1, [ハミルトニアンを球座標で書く])[
  ポテンシャルが距離だけの関数$V(r)$で決まるとき、ハミルトニアンは
  $ hat(H) = -ℏ^2 / (2 m) nabla^2 + V(r) $
  です。ラプラシアンの角度の部分2~つは、$hat(L)^2$の微分の形のかっこを$r^2$で割ったものなので、$-hat(L)^2 slash (ℏ^2 r^2)$と書けます。したがって
  $ hat(H) = -ℏ^2 / (2 m) 1 / r^2 partial / (partial r) (r^2 partial / (partial r)) + (hat(L)^2) / (2 m r^2) + V(r) $
  です。運動エネルギーが、距離の向きの部分と、角運動量の部分に分かれました。
]

#step(2, [$hat(H)$は$hat(L)^2$、$hat(L)_z$と交換する])[
  $hat(L)^2$と$hat(L)_z$は角$theta$、$phi$だけを微分するので、$r$だけの関数や$r$の微分とは交換します。$hat(L)^2$は自分自身とも$hat(L)_z$とも交換するので、$[hat(H), hat(L)^2] = 0$、$[hat(H), hat(L)_z] = 0$です。

  $hat(H)$、$hat(L)^2$、$hat(L)_z$の同時固有関数を探せます。角度の部分を$Y_(l m)$にして
  $ psi(r, theta, phi) = R(r) Y_(l m) (theta, phi) $
  とおきます。
]

#step(3, [距離の部分の方程式])[
  $hat(H) psi = E psi$に入れると、$hat(L)^2 Y_(l m) = ℏ^2 l (l + 1) Y_(l m)$なので、各項に$Y_(l m)$が残ります。両辺を$Y_(l m)$で割ると
  $ -ℏ^2 / (2 m) 1 / r^2 dif / (dif r) (r^2 (dif R) / (dif r)) + (V(r) + (ℏ^2 l (l + 1)) / (2 m r^2)) R = E R $
  です。この式に$Y_(l m)$の添字$m$は入らない（$2 m$の$m$は質量）ので、$l$を決めると、$m = -l, dots, l$の$2 l + 1$~個の状態が同じエネルギーをもちます。
]

#definition(title: [定義　動径方程式と遠心力ポテンシャル])[
  中心力の問題で、波動関数の距離の部分$R(r)$が満たすステップ3の方程式を、#strong[動径方程式]（radial equation）と呼びます。そこに現れる
  $ (ℏ^2 l (l + 1)) / (2 m r^2) $
  を、#strong[遠心力ポテンシャル]（centrifugal potential）と呼びます。
]

#step(4, [$u = r R$で1~次元の形にする])[
  $u(r) = r R(r)$とおくと、$R = u slash r$、$r^2 R' = r u' - u$なので、$(r^2 R')' = r u''$です。動径方程式の第1項は$-(ℏ^2 slash (2 m)) u'' slash r$になり、全体に$r$をかけると
  $ -ℏ^2 / (2 m) (dif^2 u) / (dif r^2) + V_"eff" (r) u = E u, quad V_"eff" (r) = V(r) + (ℏ^2 l (l + 1)) / (2 m r^2) $
  です。1~次元のシュレディンガー方程式と同じ形で、ポテンシャルの役を$V_"eff"$がします。規格化は$integral |psi|^2 dif V = integral_0^infinity |R|^2 r^2 dif r times integral |Y_(l m)|^2 dif Omega$なので、$integral_0^infinity |u|^2 dif r = 1$です。

  $R$が原点で有限なら$u = r R$は原点で0なので、条件は$u(0) = 0$です。
]

#readeq[
  - #strong[古典との対応]：遠心力ポテンシャルは、古典の有効ポテンシャルの$L^2 slash (2 m r^2)$で、$L^2$を$ℏ^2 l (l + 1)$にかえたものです。角運動量があると、粒子は原点に近づきにくくなります（図5.1）。
  - #strong[原点の近く]：$r^2 V(r) -> 0$のとき、$u prop r^s$を代入して最も低い次数の係数を比べると$s(s-1)=l(l+1)$です。$s=l+1,-l$のうち、$u(0)=0$を満たすのは$s=l+1$です。$l=0$でもこの条件から$u prop r$を選びます。
  - #strong[確かめ]：$l = 0$では$V_"eff" = V$で、$u(0) = 0$の1~次元の問題です。$x > 0$の部分だけを見た、$V(|x|)$の1~次元の問題の奇関数の解と同じです。
]

#zu("5.1", fig51, [引力のポテンシャル$V = -2 slash rho$（灰色の破線）に、遠心力ポテンシャル$l (l + 1) slash rho^2$を足した有効ポテンシャル。横の$rho$は距離を、縦はエネルギーを、それぞれ目安の大きさで割った数（水素原子の目安は第6節で決める）。$l >= 1$では原点の近くに壁ができ、いちばん低い点が外へずれる。])

#part[球の形の井戸]

#step(5, [球の井戸の$l = 0$の状態])[
  半径$a$の球の中で$V = 0$、外で$V$が無限大の井戸を考えます。$k = sqrt(2 m E) slash ℏ$とおくと、$l = 0$の式は$u'' = -k^2 u$で、$u(0) = 0$から$u = sin k r$です。

  壁の上で$u(a) = 0$なので$k a = n pi$で
  $ E = (n^2 pi^2 ℏ^2) / (2 m a^2) quad (n = 1, 2, 3, dots) $
  です。幅$a$の1~次元の無限井戸（第38巻第7節）と同じ値です。
]

#step(6, [$l = 1$の状態])[
  $l = 1$の式は$u'' - 2 u slash r^2 = -k^2 u$です。$x = k r$とおき、$u = U(x)$と書くと、$u'' = k^2 U''$なので、式は$U'' - 2 U slash x^2 = -U$になります。$U = sin x slash x - cos x$がその解です。実際、微分すると
  $ U' = (cos x) / x - (sin x) / x^2 + sin x, quad U'' = -(sin x) / x - (2 cos x) / x^2 + (2 sin x) / x^3 + cos x $
  で、$U'' - 2 U slash x^2$を計算すると、$2 sin x slash x^3$と$2 cos x slash x^2$の項が打ち消し合い、$-sin x slash x + cos x = -U$になります。原点の近くでは$sin x slash x - cos x approx x^2 slash 3$で、$r^(l + 1) = r^2$の形です。

  壁の条件$u(a) = 0$は$tan k a = k a$で、最小の正の解は$k a approx 4.493$です。エネルギーは$(4.493)^2 ℏ^2 slash (2 m a^2) approx 20.2 thin ℏ^2 slash (2 m a^2)$で、$l = 0$のいちばん低い$pi^2 approx 9.87$の約2~倍です（図5.2）。
]

#zu("5.2", fig52, [半径$a$の球の井戸のエネルギー（$ℏ^2 slash (2 m a^2)$を単位）。列は$l = 0$〜$3$。かっこの中は、同じエネルギーの状態の数$2 l + 1$。])

#example("read-5",split:false,title: [原子核の中の中性子])[
  原子核の中の中性子（$m = 1.67 times 10^(-27)$~kg）を、半径$a = 5.0$~fmの球の井戸の中の粒子とみます。エネルギーの単位は
  $ ℏ^2 / (2 m a^2) = (1.055 times 10^(-34))^2 / (2 times 1.67 times 10^(-27) times (5.0 times 10^(-15))^2) "J" approx 1.33 times 10^(-13) "J" approx 0.83 "MeV" $
  です（1~MeVは$1.602 times 10^(-13)$~J）。図5.2の値にかけると、いちばん低い$l = 0$の状態は約8.2~MeV、$l = 1$の状態は約16.8~MeV（3~つ）です。

  原子の中の電子のエネルギー（eVの程度）の約100万倍で、原子核が小さいことの表れです。
]

#stuck[
  #qa(
    [$u(0) = 0$の条件は、どこから出てくるのですか。],
    [$R$が原点で有限なら、$u = r R$は原点で0です。$l >= 1$では、原点の近くの解$r^(-l)$は$R prop r^(-l - 1)$で、規格化の積分$integral |u|^2 dif r$が原点で無限大になるので使えません。$l = 0$の$r^0$（$R prop 1 slash r$）は規格化はできますが、$nabla^2 (1 slash r)$が原点でデルタ関数になり、方程式を満たしません。],
  )
]

#misread[
  $l$だけで準位の順は決まりません。図5.2では、$l=2$の最低準位が$l=0$の2~番目の準位より低くなっています。
]

#summary[中心力の波動関数は$R(r) Y_(l m)$で、$u = r R$は1~次元と同じ形の方程式を満たします。\ 遠心力ポテンシャルが加わり、エネルギーは$Y_(l m)$の添字$m$によりません。]

#exercise("E5-0", [球の外側半分で見つかる確率],kind:[例題])[
半径$a$の球内でポテンシャルが0、外で無限大の井戸に粒子がいます。角度の部分は規格化され、$l=0$の最低準位の動径関数は$R(r)=C sin (pi r slash a) slash r$です。

$C>0$を求め、$a slash 2<r<a$に粒子を見つける確率を計算してください。原点での$R$は極限値とします。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  動径方程式の性質を確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$hat(H)=-ℏ^2 nabla^2 slash (2 m)+V(r)$と$hat(L)_z=-ii ℏ partial_phi$が交換することを示しなさい。],
    [(2)　$u = r R$のとき、$(1 slash r^2)(r^2 R')' = u'' slash r$を示しなさい。],
    [(3)　$r -> 0$で$r^2 V(r) -> 0$なら、$u prop r^s$の指数が$s=l+1,-l$になることを示しなさい。],
  )
]

#exercise("s5.2", [5.2])[
  半径$a$の球形の無限井戸で、内部では$V=0$、$k=sqrt(2 m E) slash ℏ$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$l = 0$のいちばん低い状態の$R(r)$を規格化して求めなさい。],
    [(2)　電卓で$tan 4.493$と4.493を比べ、$tan x=x$の最小の正の解が$3 pi slash 2$より少し小さい理由をグラフで説明しなさい。],
    [(3)　低い方から4~準位の$l$、縮退の数と総状態数を求めなさい。$l=2$の最低準位では$k a approx 5.763$です。],
  )
]

#exercise("s5.3", [5.3])[
  半径$a$の球内でポテンシャルが0、外で無限大となる井戸（$ℏ^2 slash (2 m a^2) approx 0.83$~MeV）で考えます。$l=1,2$で最小の正の$k a$は順に4.493、5.763です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$l = 2$のいちばん低い状態と、$l = 0$の2~番目の状態のエネルギーをMeVで求めなさい。],
    [(2)　$l = 1$のいちばん低い状態から$l = 0$のいちばん低い状態へ移るとき、出るエネルギーを求めなさい。],
    [(3)　半径が2~倍の原子核では、(2)のエネルギーは何倍になりますか。],
  )
]

#deepdive[
  球の井戸では、半径を変えると準位の間隔が変わります。半径を固定し、粒子の質量だけを2~倍にすると、間隔は半分になります。

  どちらの場合も、壁で波動関数が0になる条件から決まる$k a$の値は変わりません。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([中心力のハミルトニアンと$hat(L)^2$、$hat(L)_z$の交換を示し、波動関数を$R(r) Y_(l m)$と書ける], [ステップ1・2、確認問題5.1]),
  ([動径方程式を導き、$u = r R$の形と遠心力ポテンシャルの意味を説明できる], [ステップ3・4、定義（動径方程式と遠心力ポテンシャル）、式を読む、図5.1、手が止まりやすいところ、確認問題5.1]),
  ([球の形の井戸を解き、$l = 0$と$l = 1$のエネルギーを求められる], [ステップ5・6、図5.2、#study-ref("read-5")[解説例「原子核の中の中性子」]、よくある誤解、確認問題5.2・5.3]),
)

#nextsec([第6節　水素原子のエネルギー])[
  原子核の電荷のクーロン引力を、動径方程式に入れます。級数で解くと、水素原子のエネルギーが$1 slash n^2$に比例してとびとびになることが出てきます。
]
]
