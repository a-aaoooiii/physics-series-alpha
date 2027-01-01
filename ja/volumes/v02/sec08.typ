#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.1：振り子。重力を、円に沿った向きと糸に沿った向きに分ける
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 3.2
  let th = 32
  let (sn, cs) = (calc.sin(th * 1deg), calc.cos(th * 1deg))
  let P = (L * sn, -L * cs)
  // 天井
  line((-1.0, 0), (1.2, 0), stroke: (paint: c.sub, thickness: 1.2pt))
  for k in range(9) { line((-1.0 + k * 0.25, 0), (-1.0 + k * 0.25 + 0.18, 0.18), stroke: (paint: c.sub, thickness: 0.5pt)) }
  // 鉛直線
  line((0, 0), (0, -L - 0.05), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  // 糸
  line((0, 0), P, stroke: (paint: c.ink, thickness: 0.9pt))
  content((P.at(0) / 2 + 0.12, P.at(1) / 2), anchor: "west", lab[$ell$])
  // 角 θ
  arc((0, 0), start: -90deg, stop: (-90 + th) * 1deg, radius: 1.0, anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt))
  content((0.28, -1.12), anchor: "north", lab(size: 8pt, fill: c.red)[$theta$])
  // 円弧（長さ s = ℓθ）
  arc((0, 0), start: -90deg, stop: (-90 + th) * 1deg, radius: L, anchor: "origin", stroke: (paint: c.blue, thickness: 1.2pt))
  content((0.62, -L + 0.3), anchor: "south", lab(size: 8pt, fill: c.blue)[$s = ell theta$])
  // おもり
  circle(P, radius: 0.15, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  // 重力と、その2つの成分（円に沿った向き：緑、糸に沿った向き：灰色の破線）
  let G = 1.9
  let Gt = (P.at(0) - G * sn * cs, P.at(1) - G * sn * sn)
  let Gr = (P.at(0) + G * cs * sn, P.at(1) - G * cs * cs)
  let Gg = (P.at(0), P.at(1) - G)
  line(Gt, Gg, stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line(Gr, Gg, stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line(P, Gr, stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P, Gg, stroke: (paint: c.red, thickness: 1.0pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
  content((Gg.at(0), Gg.at(1) - 0.08), anchor: "north", lab(size: 8pt, fill: c.red)[$m g$])
  line(P, Gt, stroke: (paint: c.green, thickness: 1.3pt), mark: (end: "stealth", fill: c.green, scale: 0.45))
  content((Gt.at(0) - 0.04, Gt.at(1) - 0.1), anchor: "north-east", lab(size: 8pt, fill: c.green)[$m g sin theta$])
})

// 図8.2：sin θ と θ
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (3.0, 3.0)
  xy-axes(x1: 1.25, y1: 1.25, sx: sx, sy: sy, xt: (0.5, 1), yt: (0.5, 1), xl: [$theta$], yl: [$y$])
  fplot(t => t, 0, 1.2, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  fplot(t => calc.sin(t), 0, 1.2, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  content((1.2 * sx + 0.05, 1.2 * sy), anchor: "west", lab(fill: c.orange)[$y = theta$])
  content((1.2 * sx + 0.05, calc.sin(1.2) * sy), anchor: "west", lab(fill: c.blue)[$y = sin theta$])
  for t in (0.5, 1.0) {
    line((t * sx, calc.sin(t) * sy), (t * sx, t * sy), stroke: (paint: c.red, thickness: 1.4pt))
  }
})

#opener(no: 8, title: [物理の近似と見積もり], subtitle: [式を簡単にし、答えの大きさに見当をつける])

#goals(time: [70〜90分],
  [振り子の運動方程式を#strong[小角近似]で簡単にし、近似のずれの大きさを見積もれる],
  [#strong[次元解析]で、物理量の関係の形を見抜き、式の誤りを見つけられる],
  [#strong[桁の見積もり]で答えの大きさの見当をつけ、近似してよいかを判断できる],
)

#prereq[第1節（1次の近似）、第3節（ばねの周期）、第4節（よく使う展開）、第1巻第7節（運動方程式）、高校の物理「振り子」「単振動」（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

物理の問題は、そのままでは解けないことがほとんどです。振り子のように身近な運動でも、運動方程式には $sin theta$ が入っていて、振れ角を時刻の関数として簡単な式で書くことはできません。

そこで物理では、「小さい量は小さいとして捨てる」近似を、根拠をつけて使います。第4節のテイラー展開は、その根拠を与える道具でした。

もう1つ大切なのは、計算する前に答えの見当をつけることです。答えがどんな量の組み合わせになるかは、単位を見るだけでかなりわかります。

答えの大きさも、桁（10 の何乗か）だけなら、簡単な計算で見当がつきます。この節では、近似・次元・桁の3つの道具を、物理の問題で使えるようにします。この巻のまとめでもあります。

#recall(src: [第3節、第4節、高校の物理])[
  - よく使う展開（第4節）：$x$ が小さいとき、2次まで書くと次のとおりです（$sin x$ は2次の項が0です）。係数は、導関数の値から $f^((k))(0) \/ k!$ と決まりました。
    $ sin x approx x, quad cos x approx 1 - x^2 / 2! $
  - 振り子（高校の物理）：長さ $ell$ の糸の先のおもりは、半径 $ell$ の円の上を動きます。糸が鉛直とつくる角を $theta$（弧度法）とすると、円に沿った位置は $s = ell theta$ です。円に沿った向きには、重力の成分 $-m g sin theta$ だけがはたらき（糸の張力は円に沿った向きと垂直です）、運動方程式は $m s'' = -m g sin theta$ です（図8.1）。
  - 単振動（高校の物理）：$x'' = -omega^2 x$（$omega$ は正の定数）の形の運動で、周期 $T = 2 pi \/ omega$ でくり返します（第3節の#study-ref("read-8")[解説例「ばねにつながれた物体が進む時間」]で、ばねについて導きました）。
]

#part[小角近似と振り子]

#zu("8.1", fig81, [長さ $ell$ の振り子。おもりは半径 $ell$ の円の上を動き、鉛直から角 $theta$ のとき、円に沿った位置は $s = ell theta$（青の弧の長さ）。重力 $m g$（赤）を、円に沿った向き（緑）と糸に沿った向き（灰色の破線）に分けると、円に沿った向きの成分は $m g sin theta$ で、$theta$ が減る向きを向く。])

#step(1, [運動方程式を角で書く])[
  振り子の運動方程式 $m s'' = -m g sin theta$ に、円に沿った位置 $s = ell theta$ を入れます。糸の長さ $ell$ は定数なので、$s'' = ell theta''$ です。両辺を $m ell$ で割って
  $ theta'' = - g / ell sin theta $
  です。右辺に $sin theta$ が入っているため、振り子が往復するときの $theta$ を、指数関数や三角関数のような、これまでに出てきた関数で時刻の関数として書き表すことはできません。
]

#step(2, [$sin theta$ を $theta$ で置きかえる])[
  振れ角が小さいとき、第4節の展開から $sin theta = theta - theta^3 \/ 6 + dots.c$ で、$theta$ にくらべて $theta^3 \/ 6$ はずっと小さくなります。そこで $sin theta approx theta$ とすると
  $ theta'' = - g / ell theta $
  です。これは $omega^2 = g \/ ell$ とした単振動の式で、振り子は周期
  $ T = (2 pi) / omega = 2 pi sqrt(ell / g) $
  の振動をくり返します。
]

#definition(title: [定義　小角近似])[
  角 $theta$（弧度法）の大きさが1よりずっと小さいとき、テイラー展開の2次までの項だけを残して
  $ sin theta approx theta, quad cos theta approx 1 - theta^2 / 2, quad tan theta approx theta $
  とする近似を、#strong[小角近似]（small-angle approximation）と呼びます。

  $tan theta$ の式は、$tan theta = sin theta \/ cos theta$ の分母の $cos theta$ を1として得られます。分母を $1 - theta^2 \/ 2$ としても、第1節の $(1 + x)^(-1) approx 1 - x$ から、変わるのは3次の項だけだからです。
]

#readeq[
  - #strong[意味]：角度 $theta$ の時間についての2階微分 $theta''$ は、角速度がどれだけの割合で変わるかを表します。大きさは鉛直からのずれの大きさに比例し、向きはおもりをもとに戻す向きです。
  - #strong[符号]：$theta > 0$（右へずれた）なら $theta'' < 0$ で、左へ戻す向きです。$theta < 0$ なら逆です。
  - #strong[単位]：$g \/ ell$ の単位は、m/s² を m で割った 1/s² で、$theta''$（$theta$ は単位のない数）の単位と同じです。周期 $2 pi sqrt(ell \/ g)$ の単位は s です。
  - #strong[確かめ]：糸が長いほど $g \/ ell$ は小さく、戻す勢いが弱いので、周期は長くなります。$ell = 1.0$~m なら $T = 2 pi sqrt(1.0 \/ 9.8) approx 2.0$~s で、ゆっくり数えて「いち、に」で1往復する、身近な振り子の速さです。
]

近似のずれを見積もります。$sin theta approx theta$ の相対的なずれは、展開の次の項を使って
$ (theta - sin theta) / (sin theta) approx (theta^3 \/ 6) / theta = theta^2 / 6 $
です。$theta = 0.1$（約 $5.7 degree$）なら 0.0017（0.17%）、$theta = 0.5$（約 $29 degree$）でも 0.042（4%）です。

1 よりずっと小さいとは言えない $theta = 1$（約 $57 degree$）では、この式でも 0.17（17%）、正確に計算すると約 19% のずれになり、近似はもう使えません（図8.2）。

#zu("8.2", fig82, [$sin theta$（青）と $theta$（橙の破線）。$theta$ が小さいところでは2つはほとんど重なる。赤の線の長さは、$theta = 1$ での差 $theta - sin theta$ で、$sin theta$ の約 19%。$theta = 0.5$ での差（約 4%）は、この図では線の太さほどしかない。])

#misread[
  「振り子の周期は、振れ角によらない」は、振れ角が小さいときだけの近似です。周期 $2 pi sqrt(ell \/ g)$ は、$sin theta$ を $theta$ で置きかえた式から出したものでした。

  振れ角が大きいと、$sin theta < theta$ なので、もとへ戻す力は近似の式より弱くなり、周期は $2 pi sqrt(ell \/ g)$ より長くなります。
]

#part[次元解析]

物理量には、長さ・質量・時間のどれを何回かけたり割ったりしたものか、という種類があります。速さは「長さ $div$ 時間」、力は「質量 $times$ 長さ $div$ 時間の2乗」です（$1 "N" = 1 "kg" dot "m/s"^2$）。

正しい式なら、両辺の種類がそろっていなければなりません。

#definition(title: [定義　次元と次元解析])[
  物理量が、長さ・質量・時間をそれぞれ何乗した組み合わせかを、その量の次元（dimension）と呼びます。

  長さ・質量・時間の次元を $"L"$、$"M"$、$"T"$ と書き、物理量 $q$ の次元を $[q]$ と書きます。たとえば $[v] = "L" "T"^(-1)$、$[F] = "M" "L" "T"^(-2)$ です。

  式の両辺の次元がそろうことを使って、物理量の関係の形を見抜いたり、式の誤りを見つけたりする方法を、#strong[次元解析]（dimensional analysis）と呼びます。
]

角 $theta = s \/ ell$ は「長さ $div$ 長さ」なので、次元をもちません。指数関数や三角関数に入る量は、どれも次元をもたない数です。

#step(3, [振り子の周期の形を、次元から見抜く])[
  振り子の周期 $T$ が、おもりの質量 $m$、糸の長さ $ell$、重力の加速度 $g$ で決まるとします。$T = C m^a ell^b g^c$（$C$ は次元をもたない数）と書けるとして、両辺の次元をそろえます。

  周期 $T$ の次元は時間なので、$[T] = "T"$ です（斜体の $T$ は周期、立体の $"T"$ は時間の次元を表す記号で、別のものです）。

  $[m] = "M"$、$[ell] = "L"$、$[g] = "L" "T"^(-2)$ なので
  $ "T"^1 = "M"^a "L"^b ("L" "T"^(-2))^c = "M"^a "L"^(b + c) space "T"^(-2 c) $
  です。$"M"$、$"L"$、$"T"$ の指数をそれぞれ比べると、$a = 0$、$b + c = 0$、$-2 c = 1$ です。したがって $c = -1 \/ 2$、$b = 1 \/ 2$ で
  $ T = C sqrt(ell / g) $
  です。周期は質量によりません。数 $C$ は次元からは決まりませんが、ステップ2の小角近似の計算では $C = 2 pi$ でした。
]

#example("read-25",title: [落ちるまでの時間])[
  高さ $h$ から静かに落としたボールが地面に着くまでの時間 $t$ を、$h$ と $g$ で表します（空気の抵抗は無視します）。

  $t = C h^b g^c$ とすると、$"T" = "L"^b ("L" "T"^(-2))^c$ から $b + c = 0$、$-2 c = 1$ で、$t = C sqrt(h \/ g)$ です。じっさいに $h = (1 \/ 2) g t^2$ を解くと $t = sqrt(2 h \/ g)$ で、$C = sqrt(2)$ です。形は次元だけで決まり、数 $sqrt(2)$ は計算で決まりました。
]

次元解析は、式の誤りを見つけるのにも使えます。たとえば「$x = v_0 t + a t$」と書いてしまったら、$[a t] = "L" "T"^(-2) dot "T" = "L" "T"^(-1)$ で、$[x] = "L"$ とそろわないので、どこかが誤りだとわかります（正しくは $a t^2 \/ 2$）。

#misread[
  「次元解析をすれば、答えの式が決まる」は言いすぎです。決まるのは、次元をもつ量の組み合わせ方だけです。

  $C = 2 pi$ のような数は決まりません。さらに、次元をもたない量があると、それをどう使うかは決まりません。

  たとえば振り子のはじめの振れ角 $theta_0$ は次元をもたないので、周期は $sqrt(ell \/ g)$ に $theta_0$ の関数をかけた形でもよく、次元解析だけでは、周期が振れ角によるかどうかは言えません。
]

#part[桁の見積もり]

答えの大きさを、10 の何乗かという桁で見当をつけることを考えます。2つの量 $A$、$B$ が同じ桁の大きさであることを、$A tilde B$ と書きます。

$approx$ は「ほぼ等しい」（数値として近い）、$tilde$ は「桁が同じ」（数倍の違いは気にしない）で、使い分けます。

#definition(title: [定義　桁の見積もり])[
  知っている量の大まかな値を組み合わせて、求めたい量が10の何乗くらいかを決めることを、#strong[桁の見積もり]（order-of-magnitude estimate）と呼びます。

  数倍の違いは気にせず、どの量が大きく影響するか、どの量を無視できるかを判断するのに使います。
]

#exercise("E8-10", [地球の大気の質量],kind:[例題])[
地球を半径 $R=6.4 times 10^6$~m の球で近似します。地表での気圧はどこでも $1.0 times 10^5$~Pa とし、これは地表 1 m² あたりにのる空気の重さが $1.0 times 10^5$~N であることを表します。

地表の面積 $4 pi R^2$ から、大気全体の質量を kg で見積もりましょう。大気の厚さは半径に比べて小さく、重力の加速度は $9.8 space "m/s"^2$ で一定とします。
]

#block(width: 100%, above:1.5em, below:1.0em, sticky:true)[#text(fill:c.blue, weight:"bold", size:10.8pt)[次元解析と桁の見積もりを組み合わせる]]
#example("read-26",title: [空気の抵抗を無視してよいか])[
  速く飛ぶボールが空気から受ける抵抗の大きさ $F$ を考えます。空気のねばりけの影響は小さく、ボールが空気を押しのける勢いで抵抗が決まるとすると、$F$ は空気の密度 $rho$（1 m³ あたりの質量）、ボールの半径 $r$、速さ $v$ で表せます。

  $F = C rho^a r^b v^c$ とすると、$[rho] = "M" "L"^(-3)$ なので
  $ "M" "L" "T"^(-2) = "M"^a "L"^(-3 a + b + c) space "T"^(-c) $
  から $a = 1$、$c = 2$、$b = 2$ で、$F = C rho r^2 v^2$ です。数 $C$ は次元からは決まりませんが、1の桁の数だとして、$F tilde rho r^2 v^2$ と見積もります。

  サッカーボール（$r approx 0.11$~m、質量 0.43 kg）が $v = 10$~m/s で飛ぶとき、$rho approx 1.2 space "kg/m"^3$ として
  $ F tilde 1.2 times 0.11^2 times 10^2 approx 1.5 "N" $
  です。重力 $m g approx 4.2$~N と同じ桁なので、この速さでは空気の抵抗を無視できません。$v = 1$~m/s なら $F tilde 0.015$~N で、重力の 300 分の1ほどなので、無視してかまいません。
]

#stuck[
  #qa(
    [桁の見積もりで、$2$ や $pi$ のような数を1としてしまってよいのですか。],
    [求めたいものが「10 の何乗か」なら、かまいません。$2$ や $pi$ を1としても、答えは数倍しか変わらず、桁はほとんど変わらないからです。見積もりで知りたいのは、2つの量のどちらが大きいか、ある量を無視してよいか、といったことで、そのためには桁がわかれば十分です。ただし、数倍の違いが大切なとき（2つの量が同じ桁のとき）は、数をきちんと入れて計算し直します。],
  )
]

#summary[小さい角では $sin theta approx theta$ で、振り子は周期 $2 pi sqrt(ell \/ g)$ の単振動になります。\ 次元をそろえると式の形がわかり、桁の見積もり（$tilde$）で答えの見当がつきます。]

#part[確認問題]

#exercise("s8.1", [8.1])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$sin x$、$upright(e)^x$、$(1 + x)^r$ を、$x = 0$ のまわりで2次まで展開しなさい。係数は、導関数から求めなさい。],
    [(2)　(1) の結果を使って、振れ角の小さい振り子の運動方程式が単振動の式になることを示し、長さ 0.25 m の振り子の周期を求めなさい（$g = 9.8 space "m/s"^2$）。],
    [(3)　振れ角が 0.2 rad のとき、$sin theta approx theta$ の相対的なずれはおよそ#box[#set text(cjk-latin-spacing: none);何%]ですか。],
  )
]

#exercise("s8.2", [8.2])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　深い海の波の速さ $v$ は、重力の加速度 $g$ と波長 $lambda$ だけで決まります。$v$ を $g$ と $lambda$ で表しなさい（次元をもたない数 $C$ は残してよい）。],
    [(2)　ばね定数 $k$ のばねにつながれた質量 $m$ の物体の振動の周期 $T$ を、次元解析で $k$ と $m$ で表しなさい。],
    [(3)　次の式のうち、次元がそろっていないものをすべて選び、理由を答えなさい。\ (a) $v^2 = v_0^2 + 2 a t$　(b) $x = v_0 t + a t^2 \/ 2$　(c) $E = m v^2 \/ 2 + m g$],
  )
]

#exercise("s8.3", [8.3])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　人の心臓は、一生（80 年とする）のあいだに何回くらい打ちますか。1分に 70 回として、桁を見積もりなさい。],
    [(2)　半径 1 mm の雨つぶ（水の密度は $1.0 times 10^3 space "kg/m"^3$）が落ちるとき、空気の抵抗の大きさ $rho r^2 v^2$ が重力と同じ桁になる速さを見積もりなさい（空気の密度は $rho approx 1.2 space "kg/m"^3$ とする）。空気の抵抗がなければ、1000 m の高さから落ちた雨つぶの速さはいくらになりますか。2つを比べて、雨つぶの運動について言えることを答えなさい。],
  )
]

#deepdive[
  小角近似で得た $theta'' = -(g \/ ell) theta$ は、第3巻第5節「単振動」で、時刻の関数として解きます。振り子に限らず、ポテンシャルエネルギーの谷の底 $a$ で $U''(a)>0$ なら、底の近くの運動を単振動で近似できることを、第3巻第11節「平衡点のまわりの小さな振動」で示します。

  空気の抵抗を入れた運動は、第3巻第3節「抵抗のある運動」で扱い、雨つぶが一定の速さに落ち着くことを確かめます。

  円に沿った向きの加速度が $s''$ になることは、第6巻第4節「極座標の運動方程式」で、極座標の加速度から確かめます。
]

#pagebreak(weak:true)
#part[要点・関連節]

#clear-check(
  ([振り子の運動方程式を小角近似で単振動の式にし、周期を求められる], [ステップ1・2、小角近似の定義、確認問題8.1(1)(2)]),
  ([小角近似のずれを、展開の次の項で見積もれる], [近似のずれの段落、図8.2、よくある誤解、確認問題8.1(3)]),
  ([次元をそろえて関係の形を見抜き、式の誤りを見つけられる], [次元と次元解析の定義、ステップ3、#study-ref("read-25")[解説例「落ちるまでの時間」]、確認問題8.2]),
  ([桁の見積もりで答えの大きさと、近似してよいかを判断できる], [桁の見積もりの定義、#study-ref("qE8-10")[例題「地球の大気の質量」]、#study-ref("read-26")[解説例「空気の抵抗を無視してよいか」]、確認問題8.3]),
)

#nextsec([第3巻　運動方程式を解く])[
  この巻で、関数を近似する技術と、指数関数・三角関数・複素数がそろいました。第3巻では、これらを使って運動方程式を「解き」ます。

  運動方程式は、位置とその導関数のあいだの関係を表す方程式です。空気の抵抗のある運動や、この節の振り子の振動を、指数関数と三角関数で時刻の関数として書き表します。
]
