#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
#let fig31 = cetz.canvas(length: 0.9cm, {
  import cetz.draw: *
  circle((0, 0), radius: 1.5, stroke: (paint: c.line, thickness: 0.6pt, dash: "dotted"))
  let tip(t) = (0.16 * calc.cos(t), 0.16 * calc.sin(t))
  let tail(t) = (1.5 * calc.cos(t), 1.5 * calc.sin(t))
  arr(tail(0deg), tip(0deg), color: c.blue, w: 1.2pt, s: 0.65)
  arr(tail(90deg), tip(90deg), color: c.orange, w: 1.2pt, s: 0.65)
  arr(tail(-40deg), tip(-40deg), color: c.green, w: 1.2pt, s: 0.65)
  arr(tail(200deg), tip(200deg), color: c.purple, w: 1.2pt, s: 0.65)
  // 曲がりながら近づく道すじ：255° の向きのまわりで左右に揺れながら z0 へ（揺れは z0 に近いほど小さい）
  let ph = 255deg
  let wig(s) = {
    let off = 0.17 * calc.sin(s * 8.5) * calc.min(1, s / 0.7)
    (s * calc.cos(ph) - off * calc.sin(ph), s * calc.sin(ph) + off * calc.cos(ph))
  }
  line(..range(0, 61).map(i => wig(1.5 - 1.3 * i / 60)), stroke: (paint: c.red, thickness: 1.0pt),
    mark: (end: "stealth", fill: c.red, scale: 0.65))
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((-0.1, 0.12), anchor: "south-east", lab[$z_0$])
  content((1.58, 0), anchor: "west", lab(fill: c.blue)[実軸の向き（$h = Delta x$）])
  content((0, 1.58), anchor: "south", lab(fill: c.orange)[虚軸の向き（$h = upright(i) Delta y$）])
  content(tail(-40deg), anchor: "north-west", lab(fill: c.green)[ななめの向き])
  content(tail(200deg), anchor: "east", lab(fill: c.purple)[別の向き])
  content(wig(1.5), anchor: "north", lab(fill: c.red)[曲がりながら])
})

#let sq-panel(pa, pb, note) = cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let o = (0, 0)
  let s = (pa.at(0) + pb.at(0), pa.at(1) + pb.at(1))
  line(o, pa, s, pb, close: true, fill: c.gray-l, stroke: (paint: c.line, thickness: 0.6pt))
  arr(o, pa, color: c.blue, w: 1.3pt, s: 0.6)
  arr(o, pb, color: c.orange, w: 1.3pt, s: 0.6)
  circle(o, radius: 0.06, fill: c.ink, stroke: none)
  // 3つの絵で同じ見えない枠を使い、z0 の点と説明の高さをそろえる（(b) の上の角は高さ 2.16、(c) の下の端は −1.15）
  rect((-1.6, -1.25), (1.7, 2.25), stroke: none)
  content((0.05, -1.3), anchor: "north", lab(size: 8pt)[#note])
})

#let fig32 = {
  let a = 1.55
  let al = 35deg
  let pa = (a * calc.cos(al), a * calc.sin(al))
  let pb = (-a * calc.sin(al), a * calc.cos(al))
  grid(columns: 3, column-gutter: 6mm, row-gutter: 4pt, align: center + horizon,
    sq-panel((1.15, 0), (0, 1.15), [青：$Delta x$、橙：$upright(i) Delta y$]),
    sq-panel(pa, pb, [回して拡大（裏返らない）]),
    sq-panel((1.15, 0), (0, -1.15), [裏返し（橙が青の右側）]),
    text(size: 9pt)[(a) $z_0$ のそばの小さな正方形], text(size: 9pt)[(b) 正則な関数（$f'(z_0) != 0$）による像], text(size: 9pt)[(c) $overline(z)$ による像])
}

#opener(no: 3, title: [正則関数], subtitle: [どんな近づき方でも同じ微分])

#goals(time: [70〜90分],
  [複素微分の定義を書き、$z^2$ は微分できて $overline(z)$ は微分できない理由を、差の比の計算で説明できる],
  [コーシー-リーマンの関係式を導き、それを使って関数がどこで微分可能か、どこで正則かを判定し、導関数を求められる],
  [正則な関数は、$f' != 0$ の点のすぐそばで「回転と拡大」としてはたらくことを、ヤコビ行列の形で説明できる],
)

#prereq[第1巻第3節「微分の計算規則」、第4巻第6節「偏微分」、第4巻第7節「全微分と連鎖律」、第1節「複素平面」、第2節「複素関数」（5つとも下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

実数の関数の微分は、グラフの接線の傾きでした。$h$ を0に近づけるとき、近づく向きは右からと左からの2通りしかありません。

複素関数でも、同じ式で微分を定義できます。ところが $z$ は平面の点なので、$h$ を0に近づける向きは平面のあらゆる方向にあり、曲がりながら近づく道すじもあります（図3.1）。

「どんな近づき方でも同じ値になる」という条件は、実数のときよりずっと厳しい条件です。

この厳しい条件を満たす関数（#strong[正則関数]）は、驚くほど強い性質をもちます。第7節以降で見る積分の定理は、どれもこの条件から出てきます。

そして第4節では、この条件が、平面の場の「湧き出しもなく、渦もない」という物理の条件と、ちょうど同じことだとわかります。

#recall(src: [第1巻第3節・第4巻第6節・第4巻第7節・第1節・第2節])[
  - 共役 $overline(z)$ は $z$ を実軸で折り返した点で、$z = r upright(e)^(upright(i) theta)$ なら偏角の符号が変わり、$overline(z) = r upright(e)^(-upright(i) theta)$ です。
  - 微分の計算規則（積・商・合成関数）は、どれも差の比を式変形し、$h -> 0$ として導きました。
  - 複素関数は $f(z) = u(x, y) + upright(i) v(x, y)$ と、2つの実関数に分けられます。複素数 $a = p + upright(i) q$ をかける写像は、次の行列の「回転と拡大」でした。
    $ mat(p, -q; q, p) $
  - 偏微分：$partial u \/ partial x$ は、$y$ を止めて $x$ だけを動かしたときの $u$ の変化率です。
  - 全微分（1次の近似）：$u$ の偏導関数がその点のまわりで連続なら、小さな $Delta x$、$Delta y$ に対して
    $ Delta u = u(x + Delta x, y + Delta y) - u(x, y) = (partial u)/(partial x) Delta x + (partial u)/(partial y) Delta y + (#text[小さな誤差]) $
    で、誤差は $sqrt((Delta x)^2 + (Delta y)^2)$ で割っても0に近づきます。
]

#part[複素数で微分する]

#definition(title: [定義　複素微分])[
  複素関数 $f$ が、点 $z_0$ のまわりで決まっているとします。複素数 $h$ を0に近づけるとき、差の比が1つの値
  $ f'(z_0) = lim_(h -> 0) (f(z_0 + h) - f(z_0))/h $
  に近づき、その値が#strong[$h$ の近づき方によらない]なら、$f$ は点 $z_0$ で#strong[微分可能]（complex differentiable）であるといい、$f'(z_0)$ を点 $z_0$ での#strong[複素微分]（complex derivative）と呼びます。

  「近づき方によらない」とは、どの向きからまっすぐ近づいても、曲がりながら近づいても、$|h|$ が0に近づきさえすれば同じ値になる、という意味です。
]

#zu("3.1", fig31, [矢印は直線、赤い曲線は向きを変えながら $z_0$ に近づく道筋です。複素微分ができるとき、どの道筋でも差の比は同じ値に近づきます。])

2つの例で、この条件を確かめます。

#example("read-3",split:false,title: [$z^2$ は微分できる])[
  $f(z) = z^2$ の差の比を、展開して整理します。
  $ ((z_0 + h)^2 - z_0^2)/h = (2 z_0 h + h^2)/h = 2 z_0 + h $
  $h$ がどんな近づき方で0に近づいても、$2 z_0 + h$ は $2 z_0$ に近づきます。だから $z^2$ はどの点でも微分可能で、$(z^2)' = 2 z$ です。実数のときと同じ答えです。
]

#example("read-4",split:false,title: [$overline(z)$ は微分できない])[
  $f(z) = overline(z)$ の差の比を、$h = epsilon upright(e)^(upright(i) alpha)$（$epsilon > 0$、$alpha$ は近づく向きの角）とおいて調べます。向き $alpha$ を決めたまま、$epsilon$ を0に近づけます。

  共役の性質 $overline(z_0 + h) = overline(z_0) + overline(h)$ と、共役が偏角の符号を変えること（$overline(h) = epsilon upright(e)^(-upright(i) alpha)$）から
  $ (overline(z_0 + h) - overline(z_0))/h = overline(h)/h = upright(e)^(-2 upright(i) alpha) $
  です。実軸の向き（$alpha = 0$）からなら1、虚軸の向き（$alpha = pi \/ 2$）からなら $upright(e)^(-upright(i) pi) = -1$ です。近づく向きで値が違うので、$overline(z)$ はどの点でも微分できません。

  違う値になる近づき方が1つでもあれば、それだけで微分できないと言えます。逆に、まっすぐな向きだけを調べて同じ値でも、曲がった道すじまで確かめないと、微分できるとは言えません。
]

$f$ が $z_0$ で微分可能なら、$f(z_0 + h) - f(z_0) = $（差の比）$times h$ は、$h -> 0$ で $f'(z_0) times 0 = 0$ に近づきます。だから $f$ は $z_0$ で連続です。

この性質と差の比の変形だけを使うので、和・積・商・合成関数の微分の規則も、第1巻第3節と同じ証明で成り立ちます。
$ (f g)' = f' g + f g', quad (f / g)' = (f' g - f g')/g^2 med (g(z) != 0), quad (f(g(z)))' = f'(g(z)) thin g'(z) $
積の規則をくり返し使うと $(z^n)' = n z^(n - 1)$（$n$ は正の整数）なので、多項式はどの点でも微分可能です。$1 \/ z$ も、商の規則から $z != 0$ のどの点でも微分可能で、$(1 \/ z)' = -1 \/ z^2$ です。

いっぽう $overline(z) = x - upright(i) y$ は、$x$ と $y$ のとても素直な関数なのに、複素数としては微分できません。何が足りないのかを、次に調べます。

#part[コーシー-リーマンの関係式]

$f = u + upright(i) v$ が点 $z_0 = x_0 + upright(i) y_0$ で微分可能だとします。どんな近づき方でも同じ値になるので、特に、実軸の向きと虚軸の向きからまっすぐ近づけた2つの値も同じはずです。この2つを計算して比べます。

#step(1, [実軸の向きから近づける])[
  $h = Delta x$（実数）とすると、$z_0 + h = (x_0 + Delta x) + upright(i) y_0$ で、$y$ は動きません。差の比は
  $ (u(x_0 + Delta x, y_0) - u(x_0, y_0))/(Delta x) + upright(i) (v(x_0 + Delta x, y_0) - v(x_0, y_0))/(Delta x) $
  で、$Delta x -> 0$ で偏微分の定義そのものになります。
  $ f'(z_0) = (partial u)/(partial x) + upright(i) (partial v)/(partial x) $
]

#step(2, [虚軸の向きから近づける])[
  $h = upright(i) Delta y$（$Delta y$ は実数）とすると、今度は $x$ が動きません。差の比は、ステップ1の式の $x$ の向きの差を $y$ の向きの差に、分母を $upright(i) Delta y$ に変えたもので、$Delta y -> 0$ で $y$ についての偏微分を $upright(i)$ で割ったものになります。
  $ f'(z_0) = 1/upright(i) ((partial u)/(partial y) + upright(i) (partial v)/(partial y)) = (partial v)/(partial y) - upright(i) (partial u)/(partial y) $
  です（$1 \/ upright(i) = -upright(i)$ を使いました）。
]

#step(3, [2つを等しいとおく])[
  ステップ1・2の結果は同じ $f'(z_0)$ なので、実部どうし、虚部どうしが等しくなります（虚部どうしの式 $partial v \/ partial x = -partial u \/ partial y$ は、両辺に $-1$ をかけて左右を入れかえました）。
  $ (partial u)/(partial x) = (partial v)/(partial y), quad (partial u)/(partial y) = -(partial v)/(partial x) $
]

#theorem(title: [定理　コーシー-リーマンの関係式])[
  $f = u + upright(i) v$ が点 $z_0$ で微分可能なら、その点で次の#strong[コーシー-リーマンの関係式]（Cauchy-Riemann equations）が成り立ち、$f'(z_0) = partial u \/ partial x + upright(i) thin partial v \/ partial x$ です。
  $ (partial u)/(partial x) = (partial v)/(partial y), quad (partial u)/(partial y) = -(partial v)/(partial x) $
  逆に、$u$ と $v$ の偏導関数が $z_0$ のまわりで連続で、$z_0$ でこの関係式が成り立てば、$f$ は $z_0$ で微分可能です。
]

#readeq[
  - #strong[意味]：ステップ1・2のとおり、$f'(z_0)$ は「$z$ を右へ動かしたときの $f$ の変化の割合」とも、「上へ動かしたときの変化の割合を $upright(i)$ で割ったもの」とも書けます。関係式は、上へ動かしたときの変化の割合が、右へ動かしたときの $upright(i)$ 倍（$90 degree$ 回したもの）になるという条件です。
  - #strong[符号]：2つ目の式のマイナスが大切です。$f = upright(i) z$（$90 degree$ の回転）では $u = -y$、$v = x$ で、$partial u \/ partial y = -1$、$partial v \/ partial x = 1$ と、マイナスがあってはじめて成り立ちます。$f = overline(z)$（$v = -y$）では、1つ目の式が $1 = -1$ になって破れます。
  - #strong[単位]：$z$ が長さ（m）で、$f$ がたとえばVで測った静電ポテンシャルなら、4つの偏導関数も $f'$ も #box[V/m] で、両辺の単位はそろっています。
  - #strong[確かめ]：$f = z^2$ では $u = x^2 - y^2$、$v = 2 x y$ です。$partial u \/ partial x$ と $partial v \/ partial y$ はどちらも $2 x$、$partial u \/ partial y$ と $-partial v \/ partial x$ はどちらも $-2 y$ なので、関係式が成り立ちます。$f' = 2 x + 2 upright(i) y = 2 z$ も#study-ref("read-3")[解説例「$z^2$ は微分できる」]と一致します。
]

#block(breakable:false)[
#step(4, [逆向き：関係式から微分可能を導く])[
  $h = Delta x + upright(i) Delta y$ とし、$Delta f = f(z_0 + h) - f(z_0)$ を考えます。偏導関数が $z_0$ のまわりで連続なので、$u$ と $v$ の両方に1次の近似が使えて
  $ Delta f = Delta u + upright(i) Delta v = ((partial u)/(partial x) + upright(i) (partial v)/(partial x)) Delta x + ((partial u)/(partial y) + upright(i) (partial v)/(partial y)) Delta y + (#text[小さな誤差]) $
  です。関係式を使って $partial u \/ partial y = -partial v \/ partial x$、$partial v \/ partial y = partial u \/ partial x$ と入れかえると、$Delta y$ の係数は
  $ -(partial v)/(partial x) + upright(i) (partial u)/(partial x) = upright(i) ((partial u)/(partial x) + upright(i) (partial v)/(partial x)) $
  になります。そこで $A = partial u \/ partial x + upright(i) thin partial v \/ partial x$ とおくと
  $ Delta f = A (Delta x + upright(i) Delta y) + (#text[小さな誤差]) = A h + (#text[小さな誤差]) $
  です。両辺を $h$ で割ります。$|h| = sqrt((Delta x)^2 + (Delta y)^2)$ なので、誤差を $h$ で割ったものの大きさは（誤差の大きさ）$\/ abs(h)$ で、$h$ の向きや道すじによらず、$|h| -> 0$ で0に近づきます。

  だから $Delta f \/ h$ は、近づき方によらず $A$ に近づきます。
]
]

#definition(title: [定義　領域と正則関数])[
  平面の中で、ひと続きに広がっていて（中のどの2点も、その中だけを通る折れ線で結べて）、境目を含めない部分を#strong[領域]（domain）と呼びます。

  ある領域のすべての点で微分可能な関数 $f$ は、その領域で#strong[正則]（holomorphic）であるといいます。

  点 $z_0$ で正則とは、$z_0$ を中心とするある小さな円の内側のすべての点で微分可能なことです。
]

微分の規則から、多項式は平面全体で、$1 \/ z$ は原点を除いた平面で正則です。もう1つ例を見ます。

#example("read-5",split:false,title: [指数関数 $upright(e)^z$])[
  第2節で見たように、$upright(e)^z = upright(e)^x cos y + upright(i) upright(e)^x sin y$ なので、$u = upright(e)^x cos y$、$v = upright(e)^x sin y$ です。偏導関数は
  $ (partial u)/(partial x) = upright(e)^x cos y, quad (partial v)/(partial y) = upright(e)^x cos y, quad (partial u)/(partial y) = -upright(e)^x sin y, quad (partial v)/(partial x) = upright(e)^x sin y $
  で、関係式が平面のどこでも成り立ちます。偏導関数はどれも連続なので、定理の後半から、$upright(e)^z$ は平面全体で正則です。導関数は
  $ (upright(e)^z)' = (partial u)/(partial x) + upright(i) (partial v)/(partial x) = upright(e)^x cos y + upright(i) upright(e)^x sin y = upright(e)^z $
  で、実数のときと同じく、微分しても変わりません。
]

関係式が1点だけで成り立つ関数もあります。$f(z) = |z|^2 = x^2 + y^2$ では $u = x^2 + y^2$、$v = 0$ で、関係式 $2 x = 0$、$2 y = 0$ が成り立つのは原点だけです。

偏導関数 $2 x$、$2 y$、$0$、$0$ はどれも連続なので、定理の後半から、$|z|^2$ は原点で微分可能です（差の比も $|h|^2 \/ h = overline(h)$ で、0に近づきます）。

原点以外の点では微分できないので、原点を中心とするどんな小さな円の中にも微分できない点があり、$|z|^2$ はどこでも正則ではありません。

#part[意味：すぐそばでは、回転と拡大]

$f$ が $z_0$ で微分可能なら、差の比が $f'(z_0)$ に近づくので、$h$ について1次の近似で $f(z_0 + h) approx f(z_0) + f'(z_0) h$ です。

$f'(z_0) = |f'(z_0)| upright(e)^(upright(i) beta) != 0$ なら、$z_0$ のすぐそばの $f$ は「ずれ $h$ を、角 $beta$ だけ回して $|f'(z_0)|$ 倍する」写像です。

行列で見ます。思い出そうの全微分を $u$ と $v$ に使うと、$(Delta x, Delta y)$ から $(Delta u, Delta v)$ への1次の近似は、$u$ と $v$ の偏導関数を並べた行列で書けます。

この行列を#strong[ヤコビ行列]（Jacobian matrix）と呼びます。$p = partial u \/ partial x$、$q = partial v \/ partial x$ とおき、関係式で右の列を書きかえると
$ mat(Delta u; Delta v) approx mat(display((partial u)/(partial x)), display((partial u)/(partial y)); display((partial v)/(partial x)), display((partial v)/(partial y))) mat(Delta x; Delta y) = mat(p, -q; q, p) mat(Delta x; Delta y) $
です。右辺は、第2節で見た「複素数 $p + upright(i) q$ をかける」行列、つまり回転と拡大の行列です。$p + upright(i) q = f'(z_0)$ なので、上の「回して拡大」を行列で言いかえたものです。

#zu("3.2", fig32, [$f'(z_0) != 0$ なら、正則関数で写した小さな正方形はほぼ正方形のままです。青から橙へ左に $90 degree$ 回る向きも保ちます。$overline(z)$ では右回りになります。])

図3.2(b)のように、正則な関数は、$f'(z_0) != 0$ の点のすぐそばでは、小さな図形の形をほぼ保ったまま回して拡大します。

第2節の図2.1で放物線どうしが直角に交わっていたのは、このためです。図2.1の交点はどれも原点から離れていて、$z^2$ の導関数 $2 z$ は0になりません。

$f'(z_0) = 0$ の点では、1次の近似の項 $f'(z_0) h$ が0になり、形は保たれません。たとえば $z^2$ は原点でも正則ですが、$(z^2)' = 2 z$ は原点で0です。

実軸の向きの1歩 $t$（$t > 0$）は $t^2$ へ、虚軸の向きの1歩 $upright(i) t$ は $-t^2$ へ写り、原点で直角だった2つの向きが $180 degree$ に開きます。

いっぽう $overline(z)$ は、図3.2(c)のように図形を裏返します。裏返しは、どんな「回転と拡大」でも表せません。

#stuck[
  #qa(
    [$overline(z) = x - upright(i) y$ は、$x$ でも $y$ でも何回でも偏微分できます。それなのに「微分できない」のは、なぜですか。],
    [2つの「微分できる」が違うからです。$u$ と $v$ の偏導関数があって連続なことは、平面から平面への写像として「なめらか」（すぐそばで、ヤコビ行列による1次の近似が使える）だという意味で、$overline(z)$ の $u = x$、$v = -y$ はこの意味でなめらかです。複素数として微分できるには、さらに、ヤコビ行列が、下の左の「回転と拡大」の形でなければなりません。
    $ mat(p, -q; q, p) quad quad mat(1, 0; 0, -1) $
    $overline(z)$ のヤコビ行列は上の右（裏返し）で、左の形ではありません。],
  )
]

#misread[
  「$u$ と $v$ がそれぞれなめらかなら、$f = u + upright(i) v$ は正則」は誤りです。$overline(z)$ や $|z|^2$ のように、$u$ と $v$ がどんなになめらかでも、コーシー-リーマンの関係式を満たさなければ正則ではありません。

  正則であるためには、$u$ と $v$ が関係式で結ばれていることが必要です。そのため、領域で $u$ を決めると、$v$ は定数の違いを除いて決まってしまいます（確認問題3.3の解答の最後で確かめます）。このことは第4節で使います。
]

#summary[複素微分できる関数の $u$ と $v$ は、コーシー-リーマンの関係式を満たします。\ 正則な関数は、$f' != 0$ の点のすぐそばで「回転と拡大」としてはたらきます。]

#part[確認問題]

#exercise("s3.1", [3.1])[
  $f(z) = z^3$ について答えてください。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$u$ と $v$ を求め、コーシー-リーマンの関係式が平面のどこでも成り立つことと、$f' = partial u \/ partial x + upright(i) thin partial v \/ partial x$ が $3 z^2$ に等しいことを確かめてください。],
    [(2)　点 $1 + upright(i)$ でのヤコビ行列を求め、「回転と拡大」の形（1行目が $(p, -q)$、2行目が $(q, p)$）になっていることを確かめてください。この点のすぐそばで、$f$ は小さな図形を何度回して何倍にしますか。],
  )
]

#exercise("s3.2", [3.2])[
  以下では $z=x+upright(i)y$ とします。次の関数は、どこで微分可能で、どこで正則ですか。関係式を使って調べ、微分可能な点では導関数も求めてください。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$f(z) = x^2 + y^2 + 2 upright(i) x y$。まず点 $upright(i)$ で、$h = Delta x$ と $h = upright(i) Delta y$ の2つの向きから0に近づけたときの差の比を求めて、比べてください。],
    [(2)　$f(z) = 1 \/ z$。$u$ と $v$ を $x$、$y$ で表してから調べてください。],
  )
]

#exercise("s3.3", [3.3])[
  ある領域で正則な関数 $f$ が、その領域でいつも実数の値しかとらない（$v = 0$）とします。$f$ はその領域で定数であることを、コーシー-リーマンの関係式を使って説明してください。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([複素微分の定義を書き、$z^2$ と $overline(z)$ の差の比を計算できる], [#study-ref("read-3")[解説例「$z^2$ は微分できる」]と#study-ref("read-4")[解説例「$overline(z)$ は微分できない」]、確認問題3.2(1)]),
  ([実軸と虚軸の向きの比較から、コーシー-リーマンの関係式を導ける], [ステップ1〜3]),
  ([関係式と偏導関数の連続から、微分可能な点と正則な領域を判定できる], [#study-ref("read-5")[解説例「指数関数 $upright(e)^z$」]、$|z|^2$ の段落、確認問題3.1・3.2]),
  ([正則な関数のヤコビ行列が「回転と拡大」の形になることを説明できる], [意味：すぐそばでは、回転と拡大、確認問題3.1(2)]),
  ([実数の値しかとらない正則関数は定数だと、関係式から説明できる], [よくある誤解、確認問題3.3]),
)

#nextsec([第4節　正則関数と平面の場])[
  コーシー-リーマンの関係式は、第15巻第3節の「発散」や第16巻第2節の「回転」と同じく、偏導関数の組み合わせです。

  次の節では、正則関数から平面のベクトル場を作り、関係式が「湧き出しもなく、渦もない」場の条件とちょうど同じであることを確かめます。
]
]
