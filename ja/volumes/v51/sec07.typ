#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：時間を N = 6 に刻んだ道。横が時刻 t（t_0 = 0 から t_N = T）、縦が位置 x。
// 端 (0, x_a) と (T, x_b) を結ぶ折れ線の道を3本（灰色）と、古典力学の道（青、ここでは直線）を描く。
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 1.05
  let N = 6
  line((-0.2, 0), (N * sx + 0.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.05), (0, 3.6), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((N * sx + 0.55, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((0, 3.65), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$])
  for j in range(0, N + 1) {
    if j > 0 { line((j * sx, 0), (j * sx, 3.3), stroke: (paint: c.sub.lighten(40%), thickness: 0.4pt, dash: "dotted")) }
    if j == 0 {
      content((0, -0.1), anchor: "north", lab(size: 7.5pt, fill: c.sub)[$t_0 = 0$])
    } else {
      content((j * sx, -0.1), anchor: "north", lab(size: 7.5pt, fill: c.sub)[#if j == N [$t_N = T$] else [$t_#j$]])
    }
  }
  let xa = 0.8
  let xb = 2.5
  let paths = (
    (0.8, 1.9, 1.2, 2.6, 2.0, 3.0, 2.5),
    (0.8, 0.5, 1.6, 0.9, 2.2, 1.6, 2.5),
    (0.8, 1.5, 2.6, 2.1, 1.1, 1.9, 2.5),
  )
  for pth in paths {
    line(..range(0, N + 1).map(j => (j * sx, pth.at(j))), stroke: 0.8pt + c.sub)
    for j in range(1, N) {
      circle((j * sx, pth.at(j)), radius: 0.045, fill: c.sub, stroke: none)
    }
  }
  line((0, xa), (N * sx, xb), stroke: 1.4pt + c.blue)
  circle((0, xa), radius: 0.07, fill: c.ink, stroke: none)
  circle((N * sx, xb), radius: 0.07, fill: c.ink, stroke: none)
  content((-0.1, xa), anchor: "east", lab(size: 8pt)[$x_a$])
  content((N * sx + 0.1, xb), anchor: "west", lab(size: 8pt)[$x_b$])
  line((4.75, 0.72), (4.45, 0.8 + 1.7 * 4.45 / (N * sx) - 0.05), stroke: 0.5pt + c.blue)
  content((4.7, 0.6), anchor: "north-west", box(fill: white, inset: (x: 1pt, y: 0.5pt), lab(size: 7.5pt, fill: c.blue)[古典力学の道]))
  content((2 * sx + 0.06, 2.62), anchor: "south-west", lab(size: 7.5pt, fill: c.sub)[$x_2$])
})

// 図7.2：道のずれ a に対する e^{i(S − S_cl)/ℏ} の実部 cos((S − S_cl)/ℏ)（S − S_cl = ℏ a² とした場合）。
// a = 0（作用が停留する道）の近くは位相がゆっくり変わり、振幅が強め合う（色をつけた範囲 |a| < √π）。遠くでは速く振動して打ち消し合う。
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.95
  let sy = 0.9
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((-calc.sqrt(calc.pi) * sx, -1.15 * sy), (calc.sqrt(calc.pi) * sx, 1.15 * sy), fill: c.blue-l.lighten(30%), stroke: none)
  line((-4.3 * sx, 0), (4.5 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.1 * sy), (0, 1.55 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.55 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[道のずれ$a$])
  content((0, 1.6 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$cos((S - S_"cl") slash ℏ)$（$S = S_"cl" + ℏ a^2$）])
  for v in (-1, 1) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.12, v * sy + (if v > 0 { 0.1 } else { 0 })), anchor: (if v > 0 { "south-east" } else { "east" }), lab(size: 7.5pt, fill: c.sub)[$#v$])
  }
  curve(a => (a * sx, calc.cos(a * a) * sy), -4.2, 4.2, n: 600, stroke: 1.0pt + c.blue)
  content((0, -1.2 * sy), anchor: "north", lab(size: 7.5pt, fill: c.blue)[停留する道の近く：振幅が強め合う])
  content((3.4 * sx, 1.15 * sy), anchor: "south", lab(size: 7.5pt, fill: c.sub)[速く振動して打ち消し合う])
})

#opener(no: 7, title: [経路積分], subtitle: [出発点と到着点を結ぶすべての道の振幅を足し合わせる])

#goals(time: [90〜110#sym.wj;分],
  [位置$x_a$から$x_b$へ移る振幅$chevron.l x_b|ee^(-ii hat(H) T slash ℏ)|x_a chevron.r$を、時間を短く刻んで、すべての道についての$ee^(ii S slash ℏ)$の和（#strong[経路積分]）に書きなおせる],
  [力を受けない粒子の振幅をガウス積分で求め、古典力学の道の作用$S_"cl"$を使って$ee^(ii S_"cl" slash ℏ)$の形に書けることを確かめられる],
  [$ℏ$が作用に比べて小さいとき、作用が停留する道（古典力学の道）の近くの道だけが打ち消し合わずに残ることを説明できる],
)

#prereq[#box[第12巻]#sym.wj;#box[第5節]（作用）、#box[第10巻]#sym.wj;#box[第7節]（ガウス積分）、#box[第40巻]#sym.wj;#box[第6・8節]（位置表示、時間発展演算子）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第12巻]では、粒子は作用が停留する道を通ると学びました。では、なぜ自然は作用を停留させるのでしょうか。

量子力学の答えは、粒子がある位置から別の位置へ移る振幅が、考えられるすべての道についての、作用で決まる位相の足し合わせになる、というものです。

その足し合わせの中で、作用が停留する道の近くだけが打ち消し合わずに残ります。この節では、1~つの粒子の量子力学から出発して、時間発展をすべての道についての和として書きなおします。

この書き方（経路積分）は、場の量子論の計算でも、基本の道具になります（深追い注意）。この節だけは、古典力学との関係を見るために$ℏ$を残して書きます。

#recall(src: [#box[第12巻]#sym.wj;#box[第5節]、#box[第10巻]#sym.wj;#box[第7節]、#box[第40巻]#sym.wj;#box[第6・8節]])[
  - 作用（#box[第12巻]#sym.wj;#box[第5節]）：質量$m$の粒子がポテンシャル$V(x)$の中を動くとき、道$x(t)$の作用は
    $ S[x] = integral_0^T L dif t, quad L = m / 2 dot(x)^2 - V(x) $
    で、両端を止めたとき、実際の運動は$S$が停留する道（$S$の変化が1#sym.wj;次で0になる道）です。
  - 時間発展演算子（#box[第40巻]#sym.wj;#box[第8節]）：ハミルトニアンが時刻によらなければ、#h(1.2pt)$|psi(T) chevron.r = ee^(-ii hat(H) T slash ℏ) |psi(0) chevron.r$です。
  - 位置表示と運動量表示（#box[第40巻]#sym.wj;#box[第6節]）：$chevron.l x|x' chevron.r = delta(x - x')$、#h(1.2pt)$integral |x chevron.r chevron.l x| dif x = 1$、#h(1.2pt)$integral |p chevron.r chevron.l p| dif p = 1$で、$chevron.l x|p chevron.r = ee^(ii p x slash ℏ) slash sqrt(2 pi ℏ)$です。
  - ガウス積分（#box[第10巻]#sym.wj;#box[第7節]）：$a > 0$のとき$integral_(-oo)^oo ee^(-a x^2) dif x = sqrt(pi slash a)$で、平方完成すると次の式になります。$b$は純虚数でもよく、ガウス関数のフーリエ変換は$b = -ii k$の場合です。この節では、純虚数の$a$にも、小さな正の数を足して0に近づけた極限として同じ式を使い、平方根は実部が正の側からつなぎます。
    $ integral_(-oo)^oo ee^(-a x^2 + b x) dif x = sqrt(pi / a) ee^(b^2 slash (4 a)) $
]

#part[すべての道の足し合わせ]

#step(1, [移る振幅])[
  時刻0に位置$x_a$にいた粒子が、時刻$T$に位置$x_b$に見つかる振幅を
  $ K(x_b, x_a; T) = chevron.l x_b|ee^(-ii hat(H) T slash ℏ)|x_a chevron.r $
  と書きます。どんなはじめの波動関数$psi(x, 0)$についても、$1 = integral |x_a chevron.r chevron.l x_a| dif x_a$をはさむと
  $ psi(x_b, T) = integral K(x_b, x_a; T) psi(x_a, 0) dif x_a $
  なので、$K$がわかれば時間発展がすべてわかります。
]

#step(2, [時間を刻む])[
  $T$を$N$等分し、$epsilon = T slash N$とします。$ee^(-ii hat(H) T slash ℏ) = (ee^(-ii hat(H) epsilon slash ℏ))^N$の各因子のあいだに、$1 = integral |x_j chevron.r chevron.l x_j| dif x_j$（$j = 1, dots, N - 1$）をはさむと、$x_0 = x_a$、$x_N = x_b$として
  $ K = integral dif x_1 dots dif x_(N - 1) product_(j = 0)^(N - 1) chevron.l x_(j + 1)|ee^(-ii hat(H) epsilon slash ℏ)|x_j chevron.r $
  です。途中の位置$x_1, dots, x_(N - 1)$の1~組が、1~つの折れ線の道にあたり（図7.1）、その組すべてについて積分しています。
]

#zu("7.1", fig71, [時間を$N = 6$に刻んだ道。途中の位置$x_1, dots, x_5$の1~組が1本の折れ線の道（灰色）で、経路積分は、端$x_a$、$x_b$を止めたすべての道について足し合わせる。青は古典力学の道（ここでは力を受けない粒子の直線）。])

#step(3, [短い時間の振幅])[
  $hat(H) = hat(p)^2 slash (2 m) + V(hat(x))$で、$epsilon$が小さいとき、$ee^(-ii hat(H) epsilon slash ℏ) approx ee^(-ii hat(p)^2 epsilon slash (2 m ℏ)) ee^(-ii V(hat(x)) epsilon slash ℏ)$です（ちがいは$epsilon^2$の大きさで、$N -> oo$では誤差の総和も0に近づきます）。$V(hat(x))$は$|x_j chevron.r$に$V(x_j)$をかけ、運動量の部分は$|p chevron.r$をはさんでガウス積分すると（確認問題7.1）
  $ chevron.l x_(j + 1)|ee^(-ii hat(p)^2 epsilon slash (2 m ℏ))|x_j chevron.r = integral (dif p) / (2 pi ℏ) ee^(ii p (x_(j + 1) - x_j) slash ℏ - ii p^2 epsilon slash (2 m ℏ)) = sqrt(m / (2 pi ii ℏ epsilon)) ee^(ii m (x_(j + 1) - x_j)^2 slash (2 ℏ epsilon)) $
  です。2~つを合わせると、指数は
  $ ii / ℏ epsilon (m / 2 ((x_(j + 1) - x_j) / epsilon)^2 - V(x_j)) $
  で、かっこの中は、折れ線の道のその区間のラグランジアンです。
]

#step(4, [作用が現れる])[
  $N$~個の区間の指数を足すと、$epsilon times L$の和、つまり折れ線の道の作用$S$になります。したがって
  $ K = lim_(N -> oo) (m / (2 pi ii ℏ epsilon))^(N slash 2) integral dif x_1 dots dif x_(N - 1) ee^(ii S[x] slash ℏ) $
  です。すべての道が、大きさの同じ重み$ee^(ii S slash ℏ)$で足し合わされます。
]

#definition(title: [定義　経路積分])[
  端を止めたすべての道$x(t)$について、作用で決まる位相$ee^(ii S[x] slash ℏ)$を足し合わせて振幅を作ることを、#strong[経路積分]（path integral）と呼び、ステップ4の極限を次のように書きます（$cal(D) x$は、係数$(m slash (2 pi ii ℏ epsilon))^(N slash 2)$と$dif x_1 dots dif x_(N - 1)$をまとめて$N -> oo$とした記号です）。
  $ K(x_b, x_a; T) = integral cal(D) x thin ee^(ii S[x] slash ℏ) $
]

#part[力を受けない粒子]

#step(5, [自由粒子の振幅を運動量積分で求める])[
  $V = 0$では、$ee^(-ii hat(p)^2 T slash (2 m ℏ))$が$|p chevron.r$に$ee^(-ii p^2 T slash (2 m ℏ))$をかけるだけなので、ステップ3と同じガウス積分で、$epsilon$を$T$にかえた
  $ K(x_b, x_a; T) = sqrt(m / (2 pi ii ℏ T)) exp((ii m (x_b - x_a)^2) / (2 ℏ T)) $
  が、刻まずに求まります。刻んだ式で$x_1, dots, x_(N - 1)$を1~つずつ積分しても、振幅をつなぐたびに時間が足し算になり（確認問題7.1）、同じ結果です。
]

#theorem(title: [定理　力を受けない粒子の振幅])[
  力を受けない粒子の古典力学の道は、$x_a$から$x_b$への等速直線運動で、その作用は$S_"cl" = m (x_b - x_a)^2 slash (2 T)$です。振幅は
  $ K(x_b, x_a; T) = sqrt(m / (2 pi ii ℏ T)) ee^(ii S_"cl" slash ℏ) $
  で、位相は古典力学の道の作用で決まります。
]

#part[古典力学の道が現れるしくみ]

#step(6, [作用が停留する道の近くで振幅が強め合う])[
  古典力学の道を$x_"cl" (t)$とし、ほかの道を$x(t) = x_"cl" (t) + y(t)$（$y(0) = y(T) = 0$）と書きます。$x_"cl"$では作用が停留するので、$S[x_"cl" + y] - S_"cl"$は$y$の2#sym.wj;次から始まります。力を受けない粒子では、ちょうど
  $ S[x_"cl" + y] = S_"cl" + m / 2 integral_0^T dot(y)^2 dif t $
  です（確認問題7.2）。$y$を大きくすると、$S slash ℏ$は急に変わり、となりあう道の$ee^(ii S slash ℏ)$は向きがばらばらになって打ち消し合います。

  位相差が$pi$になると、2つの振幅の向きは正反対です。そこで$S - S_"cl"$が$pi ℏ$になるまでを、振幅が強め合う範囲の目安にします（図7.2）。
]

#zu("7.2", fig72, [道のずれ$a$に対する$ee^(ii (S - S_"cl") slash ℏ)$の実部（$S - S_"cl" = ℏ a^2$とした例）。作用が停留する$a = 0$の近く（色をつけた$abs(a) < sqrt(pi)$#h(1.2pt)）では位相がゆっくり変わって振幅が強め合い、遠くでは速く振動して打ち消し合う。])

#readeq[
  - #strong[古典力学の極限]：$ℏ$が作用に比べて小さいほど、残る道の幅はせまくなり、粒子は古典力学の道を通るように見えます。#box[第12巻]で「作用が停留する」とした理由が、これです。
  - #strong[前の係数]：$sqrt(m slash (2 pi ii ℏ T))$は、古典力学の道のまわりの道を足し合わせた結果で、波束の広がりのような量子力学の効果を表します。
]

#example("read-7",split:false,title: [道の幅の見積もり])[
  ずれ$y(t) = Delta y sin(pi t slash T)$では、作用の増え分は$pi^2 m (Delta y)^2 slash (4 T)$です（確認問題7.2）。これが$pi ℏ$（位相が$pi$ずれる）になる$Delta y = sqrt(4 ℏ T slash (pi m))$を、残る道の幅の目安とします。

  $ℏ = 1.055 times 10^(-34)$~#box[J·s]として
  - 電子（$m = 9.11 times 10^(-31)$~kg）で$T = 1.0$~ns：$Delta y approx 3.8 times 10^(-7)$~m（0.38~μm）
  - ちり（$m = 1.0 times 10^(-15)$~kg）で$T = 1.0$~s：$Delta y approx 3.7 times 10^(-10)$~m（0.37~nm）
  です。電子では、原子の大きさ（0.1~nmほど）よりずっと大きく、量子力学の効果が見えます。

  ちりでは、ちり自身の大きさ（1~μmほど）よりずっと小さく、古典力学の道からのずれは見えません。
]

#stuck[
  #qa(
    [ステップ3で、$ee^(-ii (hat(A) + hat(B)) epsilon)$を$ee^(-ii hat(A) epsilon) ee^(-ii hat(B) epsilon)$に分けてよいのは、なぜですか。],
    [$hat(A)$（運動量の部分）と$hat(B)$（$V$の部分）が交換しないと、2~つは等しくありません。ただし、ちがいは$epsilon^2 [hat(A), hat(B)] slash 2$ほどの大きさです。$N$~個の因子のちがいを合わせても$N epsilon^2 = T epsilon$ほどなので、$epsilon -> 0$で0になります。],
  )
]

#misread[
  「経路積分では、たくさんの道のうち1本を粒子が確率的に選ぶ」というのは誤りです。足し合わせるのは確率ではなく振幅$ee^(ii S slash ℏ)$で、ちがう道どうしが干渉します。

  打ち消し合いがあるからこそ、古典力学の道が選び出されます。
]

#summary[振幅は、端を止めたすべての道についての$ee^(ii S slash ℏ)$の足し合わせです。\ $ℏ$が小さいと、作用が停留する古典力学の道の近くだけが残ります。]

#exercise("E7-0", [時間を不等分したときの通過点],kind:[例題])[
質量$m$の自由粒子が時間$3T$で位置0から$a$まで進みます。時刻$T$に位置$y$を通り、前後の区間ではそれぞれ等速とします。

作用が停留する$y$を求め、そこから$h$だけずらしたときの位相の増分を$ℏ$を残して書いてください。
]

#part[確認問題]

#exercise("s7.1", [7.1])[
  ガウス積分で、振幅を求めます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　平方完成で、#h(1.2pt)$integral_(-oo)^oo ee^(-a x^2 + b x) dif x = sqrt(pi slash a) ee^(b^2 slash (4 a))$（$a > 0$）を示しなさい。],
    [(2)　(1)で$a = ii epsilon slash (2 m ℏ)$、$b = ii (x_(j + 1) - x_j) slash ℏ$とおいて、ステップ3の短い時間の振幅を導き、$N$~個をかけると係数と指数がステップ4の形になることを確かめなさい。],
    [(3)　ステップ5の$K$について、#h(1.2pt)$integral K(x_2, x_1; T_2) K(x_1, x_0; T_1) dif x_1 = K(x_2, x_0; T_1 + T_2)$を示しなさい（指数を$x_1$について平方完成します）。],
  )
]

#exercise("s7.2", [7.2])[
  作用を計算します。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　次の等速直線運動（力を受けない粒子の古典力学の道）の作用が、$m (x_b - x_a)^2 slash (2 T)$であることを示しなさい。
    $ x_"cl" (t) = x_a + (x_b - x_a) t / T $],
    [(2)　$y(0) = y(T) = 0$のとき、$S[x_"cl" + y] = S_"cl" + (m slash 2) integral_0^T dot(y)^2 dif t$を示しなさい（交差項を部分積分します）。],
    [(3)　$y(t) = Delta y sin(pi t slash T)$のとき、$(m slash 2) integral_0^T dot(y)^2 dif t = pi^2 m (Delta y)^2 slash (4 T)$を示しなさい。],
  )
]

#exercise("s7.3", [7.3])[
  振幅の性質と、道の幅を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ5の$K$が、$x_b$と$T$の関数として、自由な粒子のシュレディンガー方程式$ii ℏ partial_T K = -(ℏ^2 slash (2 m)) partial_(x_b)^2 K$を満たすことを確かめなさい。],
    [(2)　$abs(K)^2$が$x_b$によらないことを確かめ、$T -> 0$で$K$がどんな性質の関数に近づくかを、ステップ1の式から考えなさい。],
    [(3)　フラーレン$"C"_60$（炭素原子60~個の分子、$m = 1.2 times 10^(-24)$~kg）が$T = 10$~ms飛ぶときの、道の幅の目安$Delta y = sqrt(4 ℏ T slash (pi m))$（$ℏ = 1.055 times 10^(-34)$~#box[J·s]）を求め、分子の大きさ（1~nmほど）とくらべなさい。],
  )
]

#deepdive[
  経路積分は、1933年のディラックのアイデアをもとに、1948年にファインマンがまとめました。

  時刻$t$を虚数$-ii tau$にかえると、$ee^(-ii hat(H) epsilon slash ℏ)$は$ee^(-hat(H) epsilon slash ℏ)$になり、刻んだ積は、#box[第37巻]#sym.wj;#box[第4節]「1~次元イジング模型」の転送行列をかけ合わせる計算と同じ形になります。

  とくに分配関数$op("tr") ee^(-beta hat(H))$は、$tau$について周期$beta ℏ$の道についての足し合わせとして書けます。場の量子論では、道$x(t)$のかわりに場の時空の形$phi(bold(x), t)$について足し合わせ、時空を格子に刻んで計算機で求めることもできます（#box[第2節]の深追い注意の格子場の理論）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([移る振幅を、時間を刻んで、すべての道についての$ee^(ii S slash ℏ)$の和に書きなおせる], [ステップ1〜4、図7.1、定義（経路積分）、手が止まりやすいところ、確認問題7.1(1)(2)]),
  ([力を受けない粒子の振幅を求め、$ee^(ii S_"cl" slash ℏ)$の形に書けることを確かめられる], [ステップ5、定理、確認問題7.1(3)・7.2(1)・7.3(1)(2)]),
  ([作用が停留する道の近くだけが打ち消し合わずに残ることを説明できる], [ステップ6、図7.2、式を読む、#study-ref("read-7")[解説例「道の幅の見積もり」]、よくある誤解、確認問題7.2(2)(3)・7.3(3)]),
)

#nextsec([第52巻　物性物理Ⅰ])[
  次の巻では、原子が周期的に並んだ結晶を扱います。結晶の格子の振動を量子化すると、この巻の#box[第2〜4節]と同じ考えで、フォノンと呼ばれる粒子が現れます。
]
]
