#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：横は q/A、縦は p/(mω1A)。(a) はじめの軌道（単位円）と、ω2 = 2ω1 の軌道のうち、内側（1/2, 1）と外側（1, 2）。
// (b) 変えてから 1/4 周期（ω2 の周期）たつと、単位円の中の点の集まりは、横 1/2・縦 2 の楕円の中に移る（面積はどちらも π）。灰は ω2 の軌道
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.3
  let st = (paint: c.sub, thickness: 0.5pt)
  let ell(ox, a, b, ..sty) = curve(u => (ox + a * s * calc.sin(u), b * s * calc.cos(u)), 0, 2 * calc.pi, n: 120, ..sty)
  let axes(ox) = {
    line((ox - 1.6 * s, 0), (ox + 1.7 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -2.25 * s), (ox, 2.35 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 1.7 * s + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$q$])
    content((ox, 2.35 * s + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$p$])
  }
  // (a)
  axes(0)
  ell(0, 1, 2, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  ell(0, 1, 1, stroke: (paint: c.blue, thickness: 1.8pt))
  ell(0, 0.5, 1, stroke: (paint: c.green, thickness: 1.2pt, dash: "dashed"))
  circle((s, 0), radius: 0.065, fill: c.orange, stroke: none)
  circle((0, s), radius: 0.065, fill: c.green, stroke: none)
  content((s + 0.08, -0.08), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$A$])
  content((-0.06, s + 0.05), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$m omega_1 A$])
  content((-0.06, 2 * s + 0.03), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$2 m omega_1 A$])
  content((0.88 * s, 1.35 * s), anchor: "west", lab(size: 8pt, fill: c.orange)[外側（$J_2 = 2 J_1$）])
  content((1.02 * s, 0.6 * s), anchor: "west", lab(size: 8pt, fill: c.blue)[はじめ（$J_1$）])
  line((0.36 * s, -0.72 * s), (1.0 * s, -1.12 * s), stroke: (paint: c.green, thickness: 0.5pt))
  content((1.02 * s, -1.14 * s), anchor: "west", lab(size: 8pt, fill: c.green)[内側（$J_2 = J_1 \/ 2$）])
  content((0, -2.5 * s), anchor: "north", lab(size: 8.5pt)[(a) 変えたあとの軌道の範囲])
  // (b)
  let ox = 7.0
  axes(ox)
  let fillell(a, b, col) = line(..range(121).map(i => (ox + a * s * calc.sin(i * 3deg), b * s * calc.cos(i * 3deg))), close: true, fill: col, stroke: none)
  fillell(0.5, 2, c.purple.transparentize(75%))
  fillell(1, 1, c.blue.transparentize(80%))
  for k in (0.5, 0.75, 1.0) { ell(ox, k, 2 * k, stroke: (paint: c.line, thickness: 0.8pt)) }
  ell(ox, 1, 1, stroke: (paint: c.blue, thickness: 1.4pt))
  ell(ox, 0.5, 2, stroke: (paint: c.purple, thickness: 1.4pt, dash: "dashed"))
  content((ox + 1.02 * s, 0.6 * s), anchor: "west", lab(size: 8pt, fill: c.blue)[変えた直後])
  line((ox + 0.33 * s, 1.5 * s), (ox + 0.98 * s, 1.75 * s), stroke: (paint: c.purple, thickness: 0.5pt))
  content((ox + 1.0 * s, 1.77 * s), anchor: "west", lab(size: 8pt, fill: c.purple)[$1 \/ 4$ 周期あと])
  content((ox, -2.5 * s), anchor: "north", lab(size: 8.5pt)[(b) 点の集まりの動き])
})

#solution([4], level: "hatten", title: [階段を細かくすると、断熱不変量が見えてくる], display: [階段を細かくすると、\ 断熱不変量が見えてくる], aim: [急な変化で作用変数がどれだけ変わるかを、位相の関数として求めること。細かく分けた変化を重ねて、断熱不変量が「平均の打ち消し合い」から生まれることをつかむこと。], fuda: "14-3, 14-6, 14-8, 2-7", back: [第8節の単振動の作用変数と断熱不変量、第3節の単振動の楕円の軌道、第6節のリウヴィルの定理、第2巻第7節の双曲線関数])[
  #plan[
    一瞬で変えるときは、$q$ と $p$ がそのままです。変わるのは、同じ点を通る軌道の形です。直後のエネルギーを、新しい $omega_2$ で計算し、$J = 2 pi E \/ omega$ に入れます。

    (2) は、1つ1つの状態の $J$ と、点の集まりの面積を区別します。はじめの楕円は、$omega$ を変えたあとの軌道ではありません。

    (3) は、1回あたりの平均の倍率を $N$ 回かけます。比が等しいので、1回の比を $ee^x$ と書くと、平均が双曲線関数にまとまります。
  ]
  #solve[
    #strong[(1)]　単振動の作用変数は $J = 2 pi E \/ omega$ です。直前のエネルギーは
    $ E_1 = p^2 / (2 m) + 1 / 2 m omega_1^2 q^2 = 1 / 2 m omega_1^2 A^2 (cos^2 phi + sin^2 phi) = 1 / 2 m omega_1^2 A^2 $
    です。直後は、$q$ と $p$ が同じで、$omega$ だけが $omega_2$ になるので
    $ E_2 = 1 / 2 m omega_1^2 A^2 cos^2 phi + 1 / 2 m omega_2^2 A^2 sin^2 phi $
    です。運動エネルギーの項は変わらず、ポテンシャルエネルギーの項だけが $(omega_2 \/ omega_1)^2$ 倍になります。作用変数の比は、$E \/ omega$ の比なので、次のようになります。
    $ J_2 / J_1 = (E_2 \/ omega_2) / (E_1 \/ omega_1) = omega_1 / omega_2 (cos^2 phi + omega_2^2 / omega_1^2 sin^2 phi) = omega_1 / omega_2 cos^2 phi + omega_2 / omega_1 sin^2 phi $

    位相が一様に散らばっているとき、$cos^2 phi$ と $sin^2 phi$ の平均は、どちらも $1 \/ 2$ です。倍率の平均は
    $ lr(chevron.l J_2 / J_1 chevron.r) = 1 / 2 (omega_1 / omega_2 + omega_2 / omega_1) $
    です。比を $rho = omega_2 \/ omega_1$ とおくと
    $ 1 / 2 (rho + 1 / rho) - 1 = (rho^2 - 2 rho + 1) / (2 rho) = (rho - 1)^2 / (2 rho) >= 0 $
    なので、平均は1より小さくなりません。$omega$ を上げても下げても、平均の $J$ は増えます。

    #kotae[$J_2 \/ J_1 = (omega_1 \/ omega_2) cos^2 phi + (omega_2 \/ omega_1) sin^2 phi$。\ 平均は $(1 \/ 2)(omega_1 \/ omega_2 + omega_2 \/ omega_1) >= 1$（等しいのは $omega_2 = omega_1$ のときだけ）。]

    #strong[(2)]　$omega_2 = 2 omega_1$ では
    $ J_2 / J_1 = 1 / 2 cos^2 phi + 2 sin^2 phi $
    で、$sin^2 phi$ が0から1まで動くので、$1 \/ 2$ から2まで変わります。いちばん小さいのは、つり合いの位置（$q = 0$）を通る瞬間に変えたときです。いちばん大きいのは、折り返し点（$p = 0$）で変えたときです。

    図を描きます。$omega_2$ の軌道は、縦と横の半径の比が $m omega_2 = 2 m omega_1$ の楕円です。
    - はじめの軌道：横の半径 $A$、縦の半径 $m omega_1 A$ の楕円
    - いちばん内側：$(0, m omega_1 A)$ を通るので、縦の半径 $m omega_1 A$、横の半径 $A \/ 2$
    - いちばん外側：$(A, 0)$ を通るので、横の半径 $A$、縦の半径 $2 m omega_1 A$
    面積は、内側がはじめの $1 \/ 2$ 倍、外側が2倍で、上の計算と合っています（図1(a)）。

    #zu([1], fig1, [横軸と縦軸の目盛りを、はじめの軌道（青）が円に見えるようにとった相空間。(a) $omega_2 = 2 omega_1$ にしたあと、青の円の上の状態は、緑と橙のあいだの、いろいろな軌道に分かれる。(b) 青の円の中の点の集まりは、変えてから $1 \/ 4$ 周期あとに、紫の楕円の中に移る。灰の線は $omega_2$ の軌道。青と紫の面積は同じ。])

    リウヴィルの定理が言っているのは、点の集まりを運動とともに運ぶと、その面積が変わらない、ということです。$omega$ を変える瞬間には $q$ も $p$ も動かないので、点の集まりはそのままです。そのあとは $omega_2$ の正準方程式で運ばれ、形は変わりますが、面積は $J_1$ のままです（図1(b)）。

    定理が言っていないのは、1つ1つの状態の $J$ が変わらない、ということです。$J$ は、その状態がこれから回る軌道の囲む面積です。$omega$ を変えたとたんに、同じ点を通る軌道は、別の楕円になります。はじめの楕円は、$omega_2$ の軌道の1つではなく、いくつもの $omega_2$ の軌道を横切っています。だから、その上の状態は、いろいろな $J$ をもつようになります。

    面積が一定であることから $J$ の一定が言えるのは、はじめに1つの軌道にのっていた状態が、変えたあとも1つの軌道にのっているときです。一瞬の変化では、この条件が成り立ちません。

    #kotae[図は図1(a)。定理が言うのは、運ばれる点の集まりの面積が一定なこと。\ 1つ1つの状態の $J$ は、新しい軌道の囲む面積。はじめの楕円は新しい軌道ではないので、変わってよい。]

    #strong[(3)]　$N$ 回で2倍にするので、1回の比は $2^(1 \/ N) = ee^x$、$x = ln 2 \/ N$ です。(1) から、1回あたりの倍率の平均は、双曲線関数で書けます。
    $ 1 / 2 (ee^x + ee^(-x)) = cosh x $

    次の回の倍率は、そのときの位相だけで決まります。位相は、それまでの $J$ と関係なく一様に散らばっているので、どの $J$ の状態でも、平均すると $cosh x$ 倍になります。したがって、平均の $J$ は、1回ごとに $cosh x$ 倍になります。これを $N$ 回くり返します。
    $ (chevron.l J chevron.r) / J_1 = (cosh (ln 2) / N)^N $

    $N$ が大きいと $x$ は小さいので、$cosh x approx 1 + x^2 \/ 2$ です。小さい増え分 $x^2 \/ 2$ を $N$ 回重ねると、いちばん大きな項は、その $N$ 倍なので
    $ (chevron.l J chevron.r) / J_1 approx 1 + N dot x^2 / 2 = 1 + (ln 2)^2 / (2 N) $
    です。1回の増え分は $1 \/ N^2$ に比例して小さくなり、回数は $N$ なので、合わせた増え分は $1 \/ N$ に比例します。

    増えた分が 1% より小さい条件は
    $ (ln 2)^2 / (2 N) < 0.01 quad "より" quad N > 0.480 / 0.020 = 24 $
    です（$0.693^2 approx 0.480$）。およそ25回以上に分ければよいことになります。

    #strong[「ゆっくり」のしくみ。]　1回ごとの倍率を、$x$ の1次まで書くと
    $ J_2 / J_1 = ee^(-x) cos^2 phi + ee^x sin^2 phi approx 1 - x (cos^2 phi - sin^2 phi) = 1 - x cos 2 phi $
    です。$x$ の1次の変化は、位相によって正にも負にもなり、平均すると0です。平均に残るのは、$x^2$ の項からです。

    パラメータを一気に変えると、1つの位相でしか変化を受けないので、$J$ は大きく変わります。何周期にもわたって少しずつ変えると、いろいろな位相で小さな変化を受け、1次の変化が打ち消し合います。残りの $x^2$ の項は、分ける回数を増やすほど小さくなります。これが、ゆっくり変えると $J$ が保たれるしくみです。

    #kotae[平均は $(cosh (ln 2 \/ N))^N$ 倍で、$N$ が大きいと約 $1 + (ln 2)^2 \/ (2 N)$ 倍。1% より小さくするには、およそ25回以上。\ 1回ごとの変化の1次の項 $-x cos 2 phi$ は、いろいろな位相で打ち消し合い、2次の項は分けるほど小さくなる。]
  ]
  #verify(
    unit: [$J_2 \/ J_1$ は $omega$ の比と $cos^2 phi$、$sin^2 phi$ だけでできていて、単位のない数です。図1の楕円の面積は、長さと運動量の積なので J·s となり、作用変数の単位と合います。],
    limit: [$omega_2 = omega_1$ では、どの位相でも $J_2 \/ J_1 = cos^2 phi + sin^2 phi = 1$ で、何も変わりません。$N -> infinity$ では平均の倍率が1に近づき、本編の断熱不変量に戻ります。],
    number: [$N = 1$ では $cosh (ln 2) = (2 + 1 \/ 2) \/ 2 = 1.25$ で、(1) の平均 $5 \/ 4$ と同じです。$N = 2$ では1回の比が $sqrt(2)$ で、$[(sqrt(2) + 1 \/ sqrt(2)) \/ 2]^2 = 9 \/ 8 = 1.125$、近似の式では 1.120 です。$N = 10$ では 1.024 で、20万個の位相を乱数で選んで10回変える計算の平均とも合います。],
  )
  #pitfall[
    - (1) で、$J = 2 pi E \/ omega$ の $E$ を直前のままにする誤り：$J_2 \/ J_1 = omega_1 \/ omega_2$ となり、位相によらなくなります。折り返し点で変えたときを考えると、$q = A$ のままばねが硬くなり、エネルギーは $(omega_2 \/ omega_1)^2$ 倍に増えるはずです。外から仕事をされていることを忘れていないかで、気づけます。
    - 「リウヴィルの定理から面積は一定、だから $J$ も一定」とする誤り：(2) で $J_2$ が $1 \/ 2$ 倍から2倍まで変わることと食いちがいます。$J$ が一定と言うには、点の集まりの境目が、変えたあとも $H$ の1本の等高線になっているかを確かめます。
    - 平均の増え分が 1% なら、1つ1つの状態の $J$ も 1% 以内だとする誤り：1回ごとの変化 $-x cos 2 phi$ は、位相がでたらめなら、完全には打ち消し合いません。25回に分けたとき、ずれの2乗の平均の平方根は約 $ln 2 \/ sqrt(2 N) approx 0.098$ で、10% ほどです。(3) で求めたのは平均だけだったことを思い出すと、気づけます。
  ]
  #further[
    $omega$ を段でなく、なめらかに変えると、となり合う位相での変化が規則正しく打ち消し合うので、1つ1つの状態の $J$ も、段で変えるときよりずっとよく保たれます（変化は、かける時間を長くするほど小さくなります）。逆に、周期に合わせて $omega$ を上げ下げすると、変化が同じ向きに積み重なり、$J$ は回数とともに何倍にも増えます。ブランコをこぐときは、これを使っています。
  ]
]
