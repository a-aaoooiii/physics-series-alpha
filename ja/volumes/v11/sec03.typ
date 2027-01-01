#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：右へ進む進行波 f(x − vt)。時刻0（青）と時刻 t（橙の破線）。山は距離 vt だけ右へずれる
#let fig31 = cetz.canvas(length: 1.2cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let F(X) = 1.2 * calc.exp(-calc.pow(X / 0.55, 2)) * (1 + 0.35 * X)
  line((-0.3, 0), (7.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((7.45, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  curve(X => (X, F(X - 1.6)), -0.2, 4.2, n: 160, stroke: (paint: c.blue, thickness: 1.0pt))
  curve(X => (X, F(X - 5.0)), 2.6, 7.2, n: 160, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  line((1.75, 1.72), (5.15, 1.72), stroke: (paint: c.red, thickness: 0.7pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
  content((3.45, 1.78), anchor: "south", lab(size: 8pt, fill: c.red)[$v t$])
  content((0.55, 0.9), anchor: "east", lab(size: 8pt, fill: c.blue)[時刻 0])
  content((6.05, 1.0), anchor: "west", lab(size: 8pt, fill: c.orange)[時刻 $t$])
})

// 図3.2：静かにはなした三角の山（高さ h、半幅 b）が、高さ h/2 の2つの山に分かれて左右へ進む
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let tri(X) = calc.max(0, 1 - calc.abs(X))
  let sx = 0.95
  let sy = 0.9
  let rows = ((0, [$t = 0$]), (0.5, [$t = b \/ (2 v)$]), (1, [$t = b \/ v$]), (2, [$t = 2 b \/ v$]))
  for (i, (tt, l)) in rows.enumerate() {
    let y0 = -1.45 * i
    line((-3.6 * sx, y0), (3.6 * sx, y0), stroke: st)
    curve(X => (sx * X, y0 + sy * 0.5 * (tri(X - tt) + tri(X + tt))), -3.4, 3.4, n: 400, stroke: (paint: c.blue, thickness: 1.0pt))
    content((-3.75 * sx, y0 + 0.25), anchor: "east", lab(size: 8pt, fill: c.sub, l))
  }
  line((0, 0), (0, sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((0.12, sy + 0.02), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$h$])
  for X in (-1, 1) {
    line((sx * X, -0.05), (sx * X, 0.05), stroke: st)
  }
  content((sx, -0.08), anchor: "north", lab(size: 8pt, fill: c.sub)[$b$])
  content((-sx, -0.08), anchor: "north", lab(size: 8pt, fill: c.sub)[$-b$])
  content((sx * 2.0 + 0.12, -1.45 * 3 + 0.5 * sy + 0.02), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$h \/ 2$])
})

// 図3.3：x と t の平面。はじめに |x| < b にあった乱れが届く範囲（色のついた部分）は、傾き ±1/v の2本の直線の内側
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let b = 0.7
  let T = 2.4
  let vv = 1.3
  merge-path(fill: c.blue.lighten(85%), stroke: none, {
    line((-b, 0), (-b - vv * T, T), (b + vv * T, T), (b, 0), close: true)
  })
  line((-4.0, 0), (4.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, T + 0.4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.35, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, T + 0.45), anchor: "south", lab(size: 8pt, fill: c.sub)[$t$])
  line((-b, 0), (-b - vv * T, T), stroke: (paint: c.blue, thickness: 0.8pt))
  line((b, 0), (b + vv * T, T), stroke: (paint: c.blue, thickness: 0.8pt))
  line((-b, 0), (b, 0), stroke: (paint: c.red, thickness: 2.2pt))
  content((b, -0.08), anchor: "north", lab(size: 8pt, fill: c.red)[$b$])
  content((-b, -0.08), anchor: "north", lab(size: 8pt, fill: c.red)[$-b$])
  content((b + vv * 1.2 + 0.15, 1.2), anchor: "west", lab(size: 8pt, fill: c.blue)[$x = b + v t$])
  content((-b - vv * 1.2 - 0.15, 1.2), anchor: "east", lab(size: 8pt, fill: c.blue)[$x = -b - v t$])
  content((0.15, 1.75), anchor: "west", lab(size: 8pt, fill: c.blue)[乱れが届く範囲])
})

#opener(no: 3, title: [ダランベールの解], subtitle: [どんな解も、右へ進む形と左へ進む形の和になる])

#goals(time: [80〜100分],
  [$f(x - v t)$ と $g(x + v t)$ が波動方程式を満たし、形を変えずに速さ $v$ で進む#strong[進行波]であることを説明できる],
  [変数を $x - v t$ と $x + v t$ に変えて、波動方程式のすべての解（#strong[ダランベールの解]）を導ける],
  [はじめの形とはじめの速さから、のちの時刻の形を求め、乱れが速さ $v$ より速くは伝わらないことを説明できる],
)

#prereq[第1・2節（波動方程式、弦の運動方程式）、第4巻第7節（多変数の連鎖律）、第4巻第6節（偏微分の順序交換）、第1巻第3節（合成関数の微分）、第1巻第5節（微積分の基本定理）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

長いロープの端を、1回だけさっと振ると、山が1つできて、ロープを伝わっていきます。山は、ほとんど形を変えずに進みます。

第1・2節で、弦もおもりの列の極限も、波動方程式 $partial^2 u \/ partial t^2 = v^2 partial^2 u \/ partial x^2$ に従うことを見ました。では、この方程式は、ロープを伝わる山をどう表すのでしょうか。

第1節では、$sin(2 pi x \/ lambda) cos omega t$ や $(x - v t)^2$ が波動方程式の解になることを確かめました。この節では、波動方程式の解を、ひとつ残らず書き下します。

答えは驚くほど簡単で、どんな解も、形を変えずに右へ進む波と左へ進む波の和です。そして、第1節の定数 $v$ が、波の進む速さそのものであることがわかります。

#recall(src: [第1節、第4巻第6・7節、第1巻第3・5節])[
  - 波動方程式（第1節）：$partial^2 u \/ partial t^2 = v^2 partial^2 u \/ partial x^2$（$v > 0$）です。
  - 合成関数の微分（第1巻第3節）：$f(x - v t)$ を $x$ で偏微分すると $f'(x - v t)$、$t$ で偏微分すると $-v f'(x - v t)$ です（$f'$ は、$f$ をその1つの変数で微分した関数）。
  - 多変数の連鎖律（第4巻第7節）：$xi$、$eta$ が $x$ と $t$ の関数で $u(x, t) = U(xi, eta)$ なら、$t$ を止めて $x$ で偏微分するとき（$t$ でも同じ）、次の式が成り立ちます。
    $ (partial u) / (partial x) = (partial U) / (partial xi) (partial xi) / (partial x) + (partial U) / (partial eta) (partial eta) / (partial x) $
  - 偏微分の順序交換（第4巻第6節）：2回の偏微分がなめらかなら、微分する順序を入れかえても同じです。
  - 微積分の基本定理（第1巻第5節）：$integral_0^x y'(s) dif s = y(x) - y(0)$ です（導関数を積分すると、もとの関数の差）。導関数がどこでも0の関数は、定数です。
]

#part[形を変えずに進む波]

#step(1, [$f(x - v t)$ は、右へ進む])[
  1つの変数の関数 $f$ を、2回微分できるものなら何でもよいので、1つとります。$u(x, t) = f(x - v t)$ を、波動方程式に入れてみます。合成関数の微分から
  $ (partial^2 u) / (partial x^2) = f''(x - v t), quad (partial u) / (partial t) = -v f'(x - v t), quad (partial^2 u) / (partial t^2) = v^2 f''(x - v t) $
  なので、$partial^2 u \/ partial t^2 = v^2 partial^2 u \/ partial x^2$ が成り立ちます。#strong[どんな形 $f$ でも]解です。

  この解の意味を見ます。時刻0の形は $u(x, 0) = f(x)$ です。時刻 $t$ の形 $f(x - v t)$ は、$x$ を $x + v t$ に置きかえると $f(x)$ に戻るので、時刻0の形を、そのまま右へ $v t$ だけずらしたものです（図3.1）。

  形は変わらず、速さ $v$ で右へ進みます。同じように、$g(x + v t)$ も解で、形を変えずに速さ $v$ で左へ進みます。
]

#zu("3.1", fig31, [右へ進む進行波 $u = f(x - v t)$。時刻0の形（青）は、時刻 $t$ には、形を変えずに右へ $v t$ だけずれる（橙の破線）。])

#definition(title: [定義　進行波])[
  1つの変数の関数 $f$、$g$ を使って $u = f(x - v t)$ と書ける波を、右へ進む#strong[進行波]（traveling wave）、$u = g(x + v t)$ と書ける波を、左へ進む進行波と呼びます。

  形 $f$、$g$ を変えずに、速さ $v$ で進みます。
]

#readeq[
  - #strong[意味]：$f$ の中身 $x - v t$ が同じ値の点は、同じずれをもちます。$x - v t = 0$ の点、つまり $x = v t$ が、山の目印として速さ $v$ で右へ動きます。
  - #strong[符号]：中身が $x - v t$ なら右へ、$x + v t$ なら左へ進みます。$t$ が増えるとき、中身を同じ値に保つ $x$ が増えるか減るかで、向きが決まります。
  - #strong[単位]：$x - v t$ は、m から（m/s）×s を引いた長さです。$f$ の中身は長さです。
  - #strong[確かめ]：第1節確認問題1.3の $(x - v t)^2$ は、放物線 $x^2$ を右へ $v t$ だけずらしたもので、右へ進む進行波です。
]

#misread[
  「弦の点は、波といっしょに右へ進む」は誤りです。弦の点は $u$ の向き（弦に垂直な向き）にだけ動き、右へ進むのは形です。

  場所 $x$ の点の速度は $partial u \/ partial t = -v f'(x - v t)$ で、山の前の斜面では上向き、後ろの斜面では下向きです。点の速さは、波の速さ $v$ とは別のものです。
]

#part[すべての解]

#step(2, [変数を $x - v t$ と $x + v t$ に変える])[
  逆に、波動方程式の解は、すべてこの2種類の和で書けることを示します。新しい変数を
  $ xi = x - v t, quad eta = x + v t $
  とし、解 $u(x, t)$ を、$xi$ と $eta$ の関数 $U(xi, eta)$ と見ます。$x = (xi + eta) \/ 2$、$t = (eta - xi) \/ (2 v)$ なので、$(x, t)$ と $(xi, eta)$ は、1つずつ対応します。

  $t$ を止めて $x$ だけを動かすと、$xi$ と $eta$ はどちらも $x$ と同じだけ変わります。$x$ を止めて $t$ だけを動かすと、$xi$ は $t$ の $-v$ 倍、$eta$ は $v$ 倍の割合で変わります。つまり
  $ (partial xi) / (partial x) = (partial eta) / (partial x) = 1, quad (partial xi) / (partial t) = -v, quad (partial eta) / (partial t) = v $
  です。多変数の連鎖律から
  $ (partial u) / (partial x) = (partial U) / (partial xi) + (partial U) / (partial eta), quad (partial u) / (partial t) = -v (partial U) / (partial xi) + v (partial U) / (partial eta) $
  です。右辺の $partial U \/ partial xi$、$partial U \/ partial eta$ も $xi$ と $eta$ の関数なので、もう1回微分するときも同じ連鎖律を使います。$t$ では
  $ partial / (partial t) ((partial U) / (partial xi)) &= -v (partial^2 U) / (partial xi^2) + v (partial^2 U) / (partial eta partial xi) \
  partial / (partial t) ((partial U) / (partial eta)) &= -v (partial^2 U) / (partial xi partial eta) + v (partial^2 U) / (partial eta^2) $
  です。$partial u \/ partial t$ の式のとおり、1行目に $-v$、2行目に $v$ をかけて足し、順序を交換して $partial^2 U \/ partial xi partial eta$ の2つの項をまとめると（$x$ でも同じようにして）
  $ (partial^2 u) / (partial x^2) &= (partial^2 U) / (partial xi^2) + 2 (partial^2 U) / (partial xi partial eta) + (partial^2 U) / (partial eta^2) \
  (partial^2 u) / (partial t^2) &= v^2 ((partial^2 U) / (partial xi^2) - 2 (partial^2 U) / (partial xi partial eta) + (partial^2 U) / (partial eta^2)) $
  です。波動方程式 $partial^2 u \/ partial t^2 = v^2 partial^2 u \/ partial x^2$ に入れると、$partial^2 U \/ partial xi^2$ と $partial^2 U \/ partial eta^2$ の項は両辺で打ち消し合い、$-4 v^2 partial^2 U \/ partial xi partial eta = 0$、つまり
  $ partial / (partial eta) ((partial U) / (partial xi)) = 0 $
  が残ります。
]

#step(3, [2回積分する])[
  $partial U \/ partial xi$ を $eta$ で偏微分すると0なので、$partial U \/ partial xi$ は $eta$ によらず、$xi$ だけの関数です。それを $F(xi)$ とし、$F$ の原始関数の1つを $f$ とします（$f' = F$）。

  すると、$U - f(xi)$ を $xi$ で偏微分すると0なので、$U - f(xi)$ は $xi$ によらず、$eta$ だけの関数 $g(eta)$ です。こうして
  $ U = f(xi) + g(eta), quad "つまり" quad u(x, t) = f(x - v t) + g(x + v t) $
  です。右へ進む進行波と、左へ進む進行波の和です。
]

#theorem(title: [定理　ダランベールの解])[
  $x$ と $t$ のすべての値で波動方程式 $partial^2 u \/ partial t^2 = v^2 partial^2 u \/ partial x^2$ を満たし、2回の偏微分がなめらかな $u(x, t)$ は、1つの変数の関数 $f$、$g$ を使って
  $ u(x, t) = f(x - v t) + g(x + v t) $
  と書けます。逆に、2回微分できるどんな $f$、$g$ でも、この形は解です。これを、#strong[ダランベールの解]（d'Alembert's solution）と呼びます。
]

#stuck[
  #qa(
    [ステップ3で、「$eta$ で偏微分すると0なので、$eta$ によらない」と言えるのはなぜですか。],
    [$xi$ を止めると、$partial U \/ partial xi$ は $eta$ だけの関数で、その導関数がどこでも0です。導関数が0の関数は定数です（第1巻第5節）。その「定数」は、止めておいた $xi$ ごとに違ってよいので、$xi$ の関数 $F(xi)$ になります。],
  )
  #qa(
    [三角の山のように、角のある形でもよいのですか。角では2回微分できません。],
    [定理の条件は満たしませんが、角を少し丸めて考えます。丸めを小さくするほど、答えは角のある形をそのまま $f$ に入れたものに近づくので、使えます。],
  )
]

#part[はじめの形と、はじめの速さ]

#step(4, [$f$ と $g$ を、はじめの条件で決める])[
  時刻0の形 $u(x, 0) = u_0(x)$ と、時刻0の各点の速度 $(partial u \/ partial t)(x, 0) = w_0(x)$ がわかっているとします。ダランベールの解に $t = 0$ を入れると
  $ f(x) + g(x) = u_0(x), quad -v f'(x) + v g'(x) = w_0(x) $
  です。2つ目を $v$ で割って0から $x$ まで積分すると、$C = g(0) - f(0)$ として
  $ -f(x) + g(x) = 1 / v integral_0^x w_0(s) dif s + C $
  です。1つ目との和と差を2で割ると
  $ f(x) = (u_0(x) - C) / 2 - 1 / (2 v) integral_0^x w_0(s) dif s, quad g(x) = (u_0(x) + C) / 2 + 1 / (2 v) integral_0^x w_0(s) dif s $
  です。$u = f(x - v t) + g(x + v t)$ に入れると、$C \/ 2$ は打ち消し合い、2つの積分は区間 $[x - v t, x + v t]$ の積分にまとまって
  $ u(x, t) = (u_0(x - v t) + u_0(x + v t)) / 2 + 1 / (2 v) integral_(x - v t)^(x + v t) w_0(s) dif s $
  となります。はじめの形は半分ずつ左右へ進みます。はじめの速度を積分するのは区間$[x - v t, x + v t]$だけです。積分の項の単位は m で、$t$ が小さいと $u approx u_0(x) + w_0(x) t$ です。
]

#example("read-4",title: [静かにはなした三角の山])[
  長い弦の $x = 0$ のところをつまんで、高さ $h$、底の半幅 $b$ の三角の山の形にし、時刻0に静かにはなします（$w_0 = 0$）。ステップ4の式から
  $ u(x, t) = 1 / 2 u_0 (x - v t) + 1 / 2 u_0 (x + v t) $
  です。高さ $h \/ 2$ の同じ形の山が2つ、左右へ速さ $v$ で進みます（図3.2）。時刻 $b \/ (2 v)$ では、2つの山が重なり合い、上が平らな形になります。

  時刻 $b \/ v$ で2つの山はちょうど離れ、そのあとは、あいだが平らな0の線のまま、離れていきます。

  まん中 $x = 0$ の点は、時刻0の高さ $h$ から下がり、時刻 $b \/ v$ に0になったあとは、ずっと0のままです（$t < b \/ v$ では $u(0, t) = h (1 - v t \/ b)$）。
]

#zu("3.2", fig32, [静かにはなした三角の山（高さ $h$、半幅 $b$）。高さ $h \/ 2$ の2つの山に分かれて、左右へ速さ $v$ で進む。時刻 $b \/ v$ で離れ、そのあとは形を変えずに遠ざかる。])

#step(5, [乱れは、速さ $v$ より速く伝わらない])[
  ステップ4の式によると、時刻$t$の位置$x$での変位は、区間$[x - v t, x + v t]$の両端での初めの変位と、区間内の初めの速度だけで決まります。

  区間の外のはじめの条件を変えても、$u(x, t)$ は変わりません。

  逆に、時刻0の乱れが $-b <= x <= b$ の中にだけあった（その外では $u_0 = 0$、$w_0 = 0$）とします。時刻 $t$ に場所 $x$ が動いているには、区間 $[x - v t, x + v t]$ が $[-b, b]$ と重ならなければなりません。つまり、乱れが届くのは $|x| <= b + v t$ の範囲だけです（図3.3）。#strong[波動方程式に従う波では、乱れは速さ $v$ より速くは伝わりません。]
]

#zu("3.3", fig33, [横に場所 $x$、縦に時刻 $t$ をとった図。時刻0に $|x| <= b$（赤）にあった乱れが届くのは、速さ $v$ で外へ動く2本の直線 $x = plus.minus (b + v t)$ の内側（青い部分）に限られる。])

#summary[波動方程式のどんな解も $f(x - v t) + g(x + v t)$ と書けます。$f$ と $g$ は、はじめの形と速度で決まり、それぞれ形を変えずに速さ $v$ で右と左へ進みます。]

#exercise("E3-0", [静止画で進む向きがわかるか],kind:[例題])[
速さ $v>0$ の弦の波が、右か左の1方向だけに進んでいます。時刻0の形は $f(x)$ で、$f'(0)=0.02$ です。この写真だけで進む向きが決まりますか。

さらに原点の弦が下向きに動いているとわかったらどうですか。上向きを変位の正とします。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  次の $u(x, t)$ が、進行波（または進行波の和）であることを確かめ、進む向きと速さを答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$u = upright(e)^(-(x - 3 t)^2)$],
    [(2)　$u = 1 \/ (1 + (2 x + 6 t)^2)$],
    [(3)　$u = sin x cos 5 t$（積を和に直す式を使いなさい）],
  )
]

#exercise("s3.2", [3.2])[
  はじめの形が $u_0(x) = h upright(e)^(-x^2 \/ b^2)$（$h$、$b$ は正の定数）、はじめの速度が $w_0 = 0$ の弦があります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　時刻 $t$ の形 $u(x, t)$ を書きなさい。],
    [(2)　まん中 $x = 0$ の点のずれが、はじめの $1 \/ upright(e)$ 倍になる時刻を求めなさい。],
  )
]

#exercise("s3.3", [3.3])[
  両側にどこまでも続く弦（波の速さ $v > 0$、初めの変位 $u_0 = 0$）の $|x| < b$ の部分を、時刻0にたたいて、上向きの速度 $W$ を一様に与えました（$|x| > b$ では $w_0 = 0$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ステップ4の式で、$u(0, t)$ を $t <= b \/ v$ と $t >= b \/ v$ に分けて求めなさい。],
    [(2)　場所 $x$ を固定して十分に待つと、変位はどうなりますか。まだ動いていない部分と、動き始めた部分の境目も答えなさい。ステップ4の式から説明しなさい。],
    [(3)　$v = 200$~m/s、$b = 0.10$~m なら、$x = 10$~m の点が動き始めるのは、早くても時刻がいくらのときですか。ステップ5の考え方で答えなさい。],
  )
]

#exercise("s3.4", [3.4])[
  ステップ2と同じ変数 $xi = x - v t$、$eta = x + v t$ に変えて、$partial u \/ partial t + v partial u \/ partial x = 0$ を満たす $u(x, t)$ は、すべて $f(x - v t)$ の形（右へ進む進行波）であることを示しなさい。
]

#deepdive[
  ステップ5の「乱れが届く範囲は、2本の直線で区切られる」という考え方は、光の速さで伝わる電磁波（第23巻第1節「電磁波の波動方程式」）で、時間と空間を一緒に扱う相対論の時空図（第29巻）につながります。

  3次元では、ダランベールの解のような簡単な形はありませんが、点から出る波については、第10節の球面波で、似た形の解を作ります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([$f(x - v t)$ と $g(x + v t)$ が解で、形を変えずに速さ $v$ で進む進行波であることを説明できる], [ステップ1、図3.1、進行波の定義、式を読む、よくある誤解、確認問題3.1]),
  ([変数を変えて、波動方程式のすべての解を導ける], [ステップ2・3、ダランベールの解の定理、手が止まりやすいところ、確認問題3.4]),
  ([はじめの条件からのちの形を求め、乱れが速さ $v$ より速く伝わらないことを説明できる], [ステップ4・5、#study-ref("read-4")[解説例「静かにはなした三角の山」]、図3.2・3.3、確認問題3.2・3.3]),
)

#nextsec([第4節　正弦波])[
  進行波の形 $f$ は自由に選べました。次の節では、その中で最も大切な、正弦関数の形の進行波（正弦波）を調べます。

  波長・振動数・波数・角振動数と、位相が進む速さ（位相速度）を、複素表示とあわせて整理します。
]
]
