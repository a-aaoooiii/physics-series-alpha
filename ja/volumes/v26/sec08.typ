#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.1：段の関数（x > 0 で 1、x < 0 で −1）のルジャンドル多項式による展開の部分和。
// 係数 c_l = (2l + 1)∫_0^1 P_l dx（奇数の l）は、作図用に別に計算した値。
#let c81 = (0.0, 1.5, 0.0, -0.875, 0.0, 0.6875, 0.0, -0.5859375, 0.0, 0.51953125, 0.0, -0.47167969, 0.0, 0.43505859, 0.0, -0.40585327, 0.0, 0.3818512, 0.0, -0.36166763, 0.0, 0.34438515)
#let leg81(l, x) = {
  if l == 0 { return 1 }
  let p0 = 1
  let p1 = x
  for n in range(1, l) {
    let p2 = ((2 * n + 1) * x * p1 - n * p0) / (n + 1)
    p0 = p1
    p1 = p2
  }
  p1
}
#let s81(nmax, x) = {
  let tot = 0.0
  for l in range(1, nmax + 1, step: 2) { tot += c81.at(l) * leg81(l, x) }
  tot
}
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.3
  let sy = 1.6
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-sx - 0.2, 0), (sx + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.6 * sy - 0.1), (0, 1.6 * sy + 0.3), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((sx + 0.4, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  for xv in (-1, 1) {
    line((xv * sx, -0.06), (xv * sx, 0.06), stroke: st)
  }
  content((-sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$-1$])
  content((sx, 0.14), anchor: "south", lab(size: 8pt, fill: c.sub)[$1$])
  for yv in (-1, 1) {
    line((-0.06, yv * sy), (0.06, yv * sy), stroke: st)
  }
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  content((0.12, -sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$-1$])
  line((-sx, -sy), (0, -sy), (0, sy), (sx, sy), stroke: (paint: c.ink, thickness: 1.6pt, dash: "dotted"))
  let cs = ((1, c.blue, "dashed"), (5, c.green, "dash-dotted"), (21, c.red, "solid"))
  for (nm, col, dsh) in cs {
    fplot(xx => s81(nm, xx), -1, 1, sx: sx, sy: sy, n: 140, stroke: (paint: col, thickness: 1.0pt, dash: dsh))
  }
  // 凡例（左上の、曲線のない場所に置く）
  let lg = ((c.ink, "dotted", 1.6pt, [もとの関数]), (c.blue, "dashed", 1.0pt, [$l <= 1$]), (c.green, "dash-dotted", 1.0pt, [$l <= 5$]), (c.red, "solid", 1.0pt, [$l <= 21$]))
  for (i, (col, dsh, th, body)) in lg.enumerate() {
    let y0 = 1.45 * sy - i * 0.36
    line((-0.97 * sx, y0), (-0.97 * sx + 0.55, y0), stroke: (paint: col, thickness: th, dash: dsh))
    content((-0.97 * sx + 0.65, y0), anchor: "west", lab(size: 8pt, fill: col)[#body])
  }
})

#opener(no: 8, title: [ルジャンドル多項式の性質], subtitle: [直交性で係数を取り出し、母関数でまとめて扱う])

#goals(time: [80〜100分],
  [ルジャンドル方程式の形から、$l$ の違う $P_l$ どうしが $-1 <= x <= 1$ で直交することを導き、球面の上の積分として読める],
  [点電荷のポテンシャルの展開から#strong[母関数] $1 \/ sqrt(1 - 2 x t + t^2) = sum P_l (x) t^l$ を導き、それを使って $integral P_l^2 dif x = 2 \/ (2 l + 1)$ を求められる],
  [関数を $P_l$ の和に展開し、係数を $c_l = ((2 l + 1) \/ 2) integral f P_l dif x$ で計算できる],
)

#prereq[第7節（ルジャンドル多項式）、第6節（球座標の変数分離）、第8巻第10節（関数の内積、直交関数）、第2巻第4節（テイラー展開）、第17巻第7・9節（点電荷のポテンシャル、ラプラス方程式）、第25巻第8節（正則関数のテイラー展開）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

次の節では、球面の上の値を $P_l (cos theta)$ の和に分けて、球の中と外のポテンシャルを求めます。フーリエ級数で $sin$ の係数を積分で取り出せたのは、$sin$ どうしが直交するからでした。

この節では、$P_l$ どうしも直交することを示し、係数を取り出す式を作ります。

もう1つ、すべての $P_l$ を1つの関数でまとめて表す「母関数」を、点電荷のポテンシャルから導きます。

母関数は、$P_l$ の性質を調べる道具になり、第10節では、そのまま多重極展開の式になります。

#recall(src: [第6・7節、第8巻第10節、第2巻第4節、第17巻第7・9節、第25巻第8節])[
  - 関数の内積と直交関数（第8巻第10節）：区間 $a <= x <= b$ の関数の内積は $chevron.l f, g chevron.r = integral_a^b f g dif x$ で、これが0の2つの関数を直交すると言います。
  - ルジャンドル多項式（第6・7節）：$P_l$ は $l$ 次の多項式で、$P_l (1) = 1$ です。ルジャンドル方程式は、第6節のステップ4の形に戻すと
    $ ((1 - x^2) P'_l)' + l (l + 1) P_l = 0 $
    です。方位角によらない、ラプラス方程式の解で $r^(-(l + 1))$ に比例するものは、$z$ 軸の上で有限なら、角の部分が $P_l (cos theta)$ の定数倍です。
  - テイラー展開（第2巻第4節）：係数は $f^((k))(0) \/ k!$ です。第7節の#study-ref("read-13")[解説例「$lambda = 0$ の奇数のべきの解」]から、$abs(t) < 1$ で $(1 \/ 2) ln((1 + t) \/ (1 - t)) = t + t^3 \/ 3 + t^5 \/ 5 + dots$ です。
  - 点電荷のポテンシャル（第17巻第7・9節）：点 $bold(r)'$ の点電荷のポテンシャルは $1 \/ abs(bold(r) - bold(r)')$ に比例し、電荷のない点ではラプラス方程式を満たします。
  - 正則関数のテイラー展開（第25巻第8節）：テイラー展開の収束半径は、少なくとも、中心から最も近い特異点までの距離です。
]

#part[直交性]

#step(1, [方程式に、別の $P_n$ をかけて積分する])[
  $l != n$ とします。$P_l$ の方程式に $P_n$ をかけ、$-1$ から1まで積分します。
  $ integral_(-1)^1 P_n ((1 - x^2) P'_l)' dif x + l (l + 1) integral_(-1)^1 P_n P_l dif x = 0 $
  第1項を部分積分すると、$[P_n (1 - x^2) P'_l]_(-1)^1 - integral (1 - x^2) P'_n P'_l dif x$ です。端の項は、$x = plus.minus 1$ で $1 - x^2 = 0$ なので0です。したがって
  $ -integral_(-1)^1 (1 - x^2) P'_n P'_l dif x + l (l + 1) integral_(-1)^1 P_n P_l dif x = 0 $
  です。
]

#pagebreak(weak:true)
#step(2, [役を入れかえて引く])[
  $l$ と $n$ の役を入れかえた式は、$-integral (1 - x^2) P'_l P'_n dif x + n (n + 1) integral P_l P_n dif x = 0$ です。第1項は2つの式で同じなので、引き算すると
  $ (l (l + 1) - n (n + 1)) integral_(-1)^1 P_l P_n dif x = 0 $
  です。$l$ と $n$ は違う0以上の整数なので、$l(l + 1) != n(n + 1)$ で、積分が0です。
]

#theorem(title: [定理　ルジャンドル多項式の直交性])[
  $ integral_(-1)^1 P_l (x) P_n (x) dif x = cases(0 & quad (l != n), 2 \/ (2 l + 1) & quad (l = n)) $
  これを、#strong[ルジャンドル多項式の直交性]と呼びます。$x = cos theta$ で書くと、左辺は
  $ integral_0^pi P_l (cos theta) P_n (cos theta) sin theta dif theta $
  です（$dif x = -sin theta dif theta$）。$l = n$ の値は、ステップ5で導きます。
]

#readeq[
  - #strong[意味]：$P_l$ どうしは、$-1 <= x <= 1$ の内積（第8巻第10節）で直交します。$sin theta dif theta dif phi$ は半径1の球面の面積要素なので、球面の上でも直交します。
  - #strong[符号]：$l = n$ の値 $2 \/ (2 l + 1)$ は正です。$P_l^2 >= 0$ の積分だからです。
  - #strong[単位]：$x$ も $P_l$ も単位をもたないので、積分も単位をもちません。
  - #strong[確かめ]：$integral_(-1)^1 P_0 P_2 dif x = [x^3 - x]_(-1)^1 \/ 2 = 0$、$integral P_1 P_3 dif x = [x^5 - x^3]_(-1)^1 \/ 2 = 0$ です。$integral P_0^2 dif x = 2$、$integral P_1^2 dif x = 2 \/ 3$ で、$2 \/ (2 l + 1)$ に合います。
]

#misread[
  「$P_l$ どうしは、どんな区間でも直交する」は誤りです。たとえば $integral_0^1 P_0 P_1 dif x = 1 \/ 2$ です。ステップ1で端の項が消えたのは、両端が $x = plus.minus 1$（$1 - x^2 = 0$）だからで、区間の全体、つまり球面の全体で積分することが欠かせません。
]

#pagebreak(weak:true)
#part[母関数]

#step(3, [点電荷のポテンシャルを、距離の比で展開する])[
  $z$ 軸の上の点 $(0, 0, d)$ に置いた点電荷のポテンシャルは、$1 \/ abs(bold(r) - d bold(e)_z)$ に比例します。$abs(bold(r) - d bold(e)_z)^2 = r^2 - 2 r d cos theta + d^2$ なので、$x = cos theta$、$t = d \/ r$ とおくと
  $ 1 / abs(bold(r) - d bold(e)_z) = 1 / r dot 1 / sqrt(1 - 2 x t + t^2) $
  です。根号の中が0になる $t = x plus.minus ii sqrt(1 - x^2)$ は絶対値が1で、最も近い特異点なので、$abs(t) < 1$（$r > d$）で、右の因子は $t$ のべき級数 $sum c_l (x) t^l$ に展開できて
  $ 1 / abs(bold(r) - d bold(e)_z) = sum_(l = 0)^infinity c_l (x) d^l / r^(l + 1) $
  です。
]

#step(4, [各項は、ラプラス方程式の解])[
  左辺は、電荷のない点で、どんな小さな $d$ でもラプラス方程式を満たします。$nabla^2$ は $r$ と $theta$ にはたらき、$d$ は定数なので、$nabla^2$ を各項にはたらかせた $sum d^l nabla^2 (c_l \/ r^(l + 1))$ が、どの $d$ でも0です。

  $d$ のべき級数がいつも0なら係数はすべて0なので、各項 $c_l (cos theta) \/ r^(l + 1)$ がラプラス方程式を満たします。

  この項は方位角によらず、$z$ 軸の上（$x = plus.minus 1$、$r > d$）でも有限なので、思い出そうから $c_l = A_l P_l$ です。$z$ 軸の正の向き（$x = 1$）では、左辺は $1 \/ (r - d) = (1 \/ r) sum (d \/ r)^l$（等比級数）なので $c_l (1) = 1$ で、$P_l (1) = 1$ から $A_l = 1$ です。
]

#definition(title: [定義　ルジャンドル多項式の母関数])[
  $-1 <= x <= 1$、$abs(t) < 1$ で
  $ g(x, t) = 1 / sqrt(1 - 2 x t + t^2) = sum_(l = 0)^infinity P_l (x) t^l $
  が成り立ちます。$t$ のべきの係数として $P_l$ をすべて生み出すので、$g$ を#strong[ルジャンドル多項式の母関数]（generating function）と呼びます。

  第14巻第5節の母関数（正準変換を作る関数）とは、名前が同じだけの別のものです。
]

#example("read-16",split:false,title: [母関数を2項展開で確かめる])[
  $f(u) = (1 - u)^(-1 \/ 2)$ を3回まで微分すると
  $ f' = 1 / 2 (1 - u)^(-3 \/ 2), quad f'' = 3 / 4 (1 - u)^(-5 \/ 2), quad f''' = 15 / 8 (1 - u)^(-7 \/ 2) $
  なので、テイラー展開は
  $ (1 - u)^(-1 \/ 2) = 1 + u / 2 + 3 / 8 u^2 + 5 / 16 u^3 + dots $
  です。$u = 2 x t - t^2$ を入れ、$t$ のべきごとにまとめます。$u^2 = 4 x^2 t^2 - 4 x t^3 + dots$、$u^3 = 8 x^3 t^3 + dots$ なので
  $ t^1 : x, quad t^2 : -1 / 2 + 3 / 8 times 4 x^2 = (3 x^2 - 1) / 2, quad t^3 : 3 / 8 times (-4 x) + 5 / 16 times 8 x^3 = (5 x^3 - 3 x) / 2 $
  で、$P_1$、$P_2$、$P_3$ が出てきます。
]

#step(5, [母関数で、$integral P_l^2 dif x$ を求める])[
  母関数の2乗を積分します。直交性から、$l != n$ の積は消えるので
  $ integral_(-1)^1 g^2 dif x = sum_l sum_n t^(l + n) integral_(-1)^1 P_l P_n dif x = sum_l t^(2 l) integral_(-1)^1 P_l^2 dif x $
  です。一方、$g^2 = 1 \/ (1 - 2 x t + t^2)$ は $x$ で直接積分できて
  $ integral_(-1)^1 (dif x) / (1 - 2 x t + t^2) = [-1 / (2 t) ln (1 - 2 x t + t^2)]_(-1)^1 = 1 / t ln (1 + t) / (1 - t) = sum_l 2 / (2 l + 1) t^(2 l) $
  です。両端の対数は $x=1$ で $ln((1-t)^2)$、$x=-1$ で $ln((1+t)^2)$ です。最後に対数を級数に展開しました。$t^(2l)$ の係数を比べると $integral_(-1)^1 P_l^2 dif x=2 \/ (2l+1)$ です。
]

#stuck[
  #qa(
    [ステップ4で、$d$ のべき級数の係数がすべて0と言えるのは、なぜですか。],
    [べき級数の係数は、$d = 0$ での微分で1通りに決まるからです（思い出そう）。どの $d$ でも0になる級数は、どの次数の微分も0なので、係数がすべて0です。],
  )
  #qa(
    [$x = cos theta$ に直すと、なぜ $sin theta$ がかかるのですか。],
    [置換積分で $dif x = -sin theta dif theta$ だからです。$x$ が $-1$ から1まで変わるとき、$theta$ は $pi$ から0まで変わるので、マイナスは積分の向きを入れかえて消えます。],
  )
]

#part[$P_l$ による展開]

#step(6, [係数を取り出す])[
  $-1 <= x <= 1$ の関数 $f$ を $f(x) = sum c_l P_l (x)$ と書けたとします。両辺に $P_n$ をかけて積分すると、直交性で $l = n$ の項だけが残り、$integral f P_n dif x = c_n times 2 \/ (2 n + 1)$ です。したがって
  $ c_l = (2 l + 1) / 2 integral_(-1)^1 f(x) P_l (x) dif x $
  です。区分的になめらかな $f$ なら、この級数は、フーリエ級数と同じく、連続な点では $f$ に、値が飛ぶ点では左右の平均に近づくことが知られています（この巻では証明しません）。

  $P_l$ は $l$ 次なので、$N$ 次の多項式は、$P_0$ から $P_N$ までの有限の和で書けます（確認問題8.1）。
]

#example("read-17",split:false,title: [段の形の関数を展開する])[
  $x > 0$ で $f = 1$、$x < 0$ で $f = -1$ の関数を展開します。$f$ は奇関数なので、偶数の $l$ の係数は0です（$f P_l$ が奇関数）。

  奇数の $l$ では、$f P_l$ が偶関数で、積分は $0 <= x <= 1$ の2倍なので、$c_l = (2 l + 1) integral_0^1 P_l dif x$ です。
  $ c_1 = 3 integral_0^1 x dif x = 3 / 2, quad c_3 = 7 integral_0^1 (5 x^3 - 3 x) / 2 dif x = 7 / 2 (5 / 4 - 3 / 2) = -7 / 8 $
  $ c_5 = 11 integral_0^1 (63 x^5 - 70 x^3 + 15 x) / 8 dif x = 11 / 8 (21 / 2 - 35 / 2 + 15 / 2) = 11 / 16 $
  で（$P_5$ は確認問題7.1 で求めた式）、$f = (3 \/ 2) P_1 - (7 \/ 8) P_3 + (11 \/ 16) P_5 - dots$ です。図8.1 のように、足す項をふやすと、段の形に近づきます。
]

#zu("8.1", fig81, [段の形の関数（黒の点線）を $P_l$ で展開した部分和。$l <= 1$（青の破線）、$l <= 5$（緑の一点鎖線）、$l <= 21$（赤）。項をふやすと段に近づくが、値が飛ぶ点の近くと両端では近づき方がゆっくりで、$x = 0$ では、どの部分和も左右の平均の0になる。])

#summary[$P_l$ どうしは直交し、展開の係数は $c_l = ((2 l + 1) \/ 2) integral f P_l dif x$ で取り出せます。\ 母関数 $sum P_l t^l = 1 \/ sqrt(1 - 2 x t + t^2)$ は、点電荷のポテンシャルから出てきます。]

#part[確認問題]

#exercise("s8.1", [8.1])[
  $P_l$ は $P_l (1)=1$ のルジャンドル多項式です。$integral_(-1)^1 P_l (x) P_m (x) dif x=2 delta_(l m) \/ (2l+1)$ を使えます。$P_0=1$、$P_1=x$、$P_2=(3x^2-1) \/ 2$、$P_3=(5x^3-3x) \/ 2$ です。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$x^2$ と $x^3$ を、それぞれ $P_l$ の和で書きなさい。],
    [(2)　(1) と直交性を使って、すべての $l$ について $integral_(-1)^1 x^2 P_l (x) dif x$ を求めなさい。$l = 2$ の値は、直接の積分でも確かめなさい。],
  )
]

#exercise("s8.2", [8.2])[
  $P_l$ は $P_l (1)=1$ のルジャンドル多項式です。$integral_(-1)^1 P_l (x) P_m (x) dif x=2 delta_(l m) \/ (2l+1)$ を使えます。$P_l (-x)=(-1)^l P_l (x)$、$P_0=1$、$P_2=(3x^2-1) \/ 2$、$P_4=(35x^4-30x^2+3) \/ 8$ とします。
  $f(x) = abs(x)$（$-1 <= x <= 1$）を $sum_(l=0)^infinity c_l P_l (x)$ と展開します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$c_0$、$c_2$、$c_4$ を求めなさい。奇数の $l$ の係数が0になる理由も答えなさい。],
    [(2)　$l <= 4$ の部分和の、$x = 1$ と $x = 0$ での値を求め、$f$ の値と比べなさい。],
  )
]

#exercise("s8.3", [8.3])[
  $P_l$ は $P_l (1)=1$ のルジャンドル多項式です。$-1<=x<=1$、$abs(t)<1$ で母関数を $g(x,t)=1 \/ sqrt(1-2x t+t^2)=sum_(l=0)^infinity P_l (x)t^l$ とします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$x = -1$ とおいて、すべての $l$ で $P_l (-1) = (-1)^l$ となることを示しなさい。],
    [(2)　$x = 0$ とおいて、$P_2 (0)$、$P_3 (0)$、$P_4 (0)$ を求め、$(1-x^2)y''-2x y'+l(l+1)y=0$ の多項式解の定数項と比べなさい。],
    [(3)　$integral_(-1)^1 g dif x$ を計算して、すべての $l$ について $integral_(-1)^1 P_l dif x$ を求めなさい。],
  )
]

#deepdive[
  母関数を $t$ で微分した式から、となり合う3つの $P_l$ を結ぶ関係
  $ (l + 1) P_(l + 1) = (2 l + 1) x P_l - l P_(l - 1) $
  が出て、$P_l$ を順に計算する便利な方法になります。直交性が成り立つしくみ（ステップ1・2で、端の項が消えて、役を入れかえた式が同じ形になったこと）は、ルジャンドル方程式に限らず、もっと広い種類の方程式で成り立ち、第27巻第2節「スツルム-リウヴィル問題」で一般の形にします。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([$P_l$ の直交性を導き、球面の上の積分として読める], [ステップ1・2、定理、式を読む、よくある誤解、手が止まりやすいところ、確認問題8.1]),
  ([点電荷のポテンシャルから母関数を導き、$integral P_l^2 dif x = 2 \/ (2 l + 1)$ を求められる], [ステップ3〜5、定義、#study-ref("read-16")[解説例「母関数を2項展開で確かめる」]、確認問題8.3]),
  ([関数を $P_l$ で展開し、係数を計算できる], [ステップ6、#study-ref("read-17")[解説例「段の形の関数を展開する」]、図8.1、確認問題8.1・8.2]),
)

#nextsec([第9節　軸対称な静電場])[
  これで、球面の上の値を $P_l$ に分ける道具がそろいました。次の節では、球面の上のポテンシャルや電荷から、球の中と外の静電場を、$r^l P_l$ と $P_l \/ r^(l + 1)$ の和で求めます。
]
]
