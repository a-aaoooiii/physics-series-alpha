#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：高さ1・幅 2a の四角い山を、周期 2L でくり返したもの。上は L = 2a、下は L = 4a
#let fig51 = cetz.canvas(length: 1.2cm, {
  import cetz.draw: *
  let sx = 0.36
  let st = (paint: c.sub, thickness: 0.5pt)
  for (row, LL, lbl) in ((0, 2, [$L = 2 a$]), (1, 4, [$L = 4 a$])) {
    let y0 = -1.35 * row
    line((-9.3 * sx, y0), (9.6 * sx, y0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((9.65 * sx, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    let m = 0
    for j in range(-3, 4) {
      let cx = 2 * LL * j
      if calc.abs(cx) <= 9 {
        let col = if j == 0 { c.blue } else { c.sub }
        line((sx * (cx - 1), y0), (sx * (cx - 1), y0 + 0.6), (sx * (cx + 1), y0 + 0.6), (sx * (cx + 1), y0),
          stroke: (paint: col, thickness: if j == 0 { 1.2pt } else { 0.8pt }, dash: if j == 0 { none } else { "dashed" }))
      }
    }
    content((-9.4 * sx, y0 + 0.3), anchor: "east", lab(size: 8.5pt, fill: c.ink, lbl))
    // 周期の矢印
    line((sx * 0, y0 + 0.85), (sx * 2 * LL, y0 + 0.85), stroke: (paint: c.orange, thickness: 0.6pt),
      mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.4))
    content((sx * LL, y0 + 0.88), anchor: "south", lab(size: 8pt, fill: c.orange)[$2 L$])
  }
  content((sx * 1, 0), anchor: "north", lab(size: 8pt, fill: c.sub)[$a$])
  content((sx * -1, 0), anchor: "north", lab(size: 8pt, fill: c.sub)[$-a$])
})

// 図5.2：2L c_n の点（L = 2a：橙の四角、L = 4a：青の丸）は、どれも曲線 2 sin(ka)/k（灰）の上にある
#let sincf(k) = if calc.abs(k) < 1e-9 { 2 } else { 2 * calc.sin(k) / k }
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.34
  let sy = 1.05
  let P(x, y) = (sx * x, sy * y)
  let st = (paint: c.sub, thickness: 0.5pt)
  let K = 4.2 * calc.pi
  line(P(-K - 0.5, 0), P(K + 1.2, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(0, -0.45), P(0, 2.45), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(K + 1.3, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$k$])
  content(P(0, 2.5), anchor: "south", lab(size: 8pt, fill: c.sub)[$tilde(f)(k)$])
  for (m, t) in ((1, [$pi \/ a$]), (2, [$2 pi \/ a$]), (-1, [$-pi \/ a$]), (-2, [$-2 pi \/ a$])) {
    line(P(m * calc.pi, -0.05), P(m * calc.pi, 0.05), stroke: st)
    content(P(m * calc.pi, -0.5), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  content(P(-0.32, 2.05), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$2 a$])
  fplot(sincf, -K, K, sx: sx, sy: sy, n: 400, stroke: (paint: c.sub, thickness: 1.0pt))
  // L = 2a：Δk = π/(2a) → ka = nπ/2
  for n in range(-8, 9) {
    let ka = n * calc.pi / 2
    let (px, py) = P(ka, sincf(ka))
    rect((px - 0.07, py - 0.07), (px + 0.07, py + 0.07), fill: c.orange, stroke: none)
  }
  // L = 4a：Δk = π/(4a) → ka = nπ/4
  for n in range(-16, 17) {
    let ka = n * calc.pi / 4
    circle(P(ka, sincf(ka)), radius: 0.045, fill: c.blue, stroke: none)
  }
  let (lx1, ly1) = P(4.6, 1.75)
  rect((lx1 - 0.07, ly1 - 0.07), (lx1 + 0.07, ly1 + 0.07), fill: c.orange, stroke: none)
  content((lx1 + 0.15, ly1), anchor: "west", lab(size: 8pt, fill: c.orange)[$L = 2 a$])
  let (lx2, ly2) = P(4.6, 1.45)
  circle((lx2, ly2), radius: 0.05, fill: c.blue, stroke: none)
  content((lx2 + 0.15, ly2), anchor: "west", lab(size: 8pt, fill: c.blue)[$L = 4 a$])
})

// 図5.3：e^{−a|x|}（上）と、そのフーリエ変換 2a/(a² + k²)（下）。a = 1 で描く
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // 左：f(x)
  let sx = 0.55
  let sy = 1.3
  line((-3.6 * sx, 0), (3.9 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 1.45 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.95 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.47 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$f(x)$])
  fplot(x => calc.exp(-calc.abs(x)), -3.5, 3.5, sx: sx, sy: sy, n: 140, stroke: (paint: c.blue, thickness: 1.1pt))
  content((-0.08, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  for (m, t) in ((1, [$1 \/ a$]), (-1, [$-1 \/ a$])) {
    line((m * sx, -0.05), (m * sx, 0.05), stroke: st)
    content((m * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  // 右：フーリエ変換
  let ox = 6.2
  let kx = 0.42
  let ky = 0.65
  line((ox - 5.2 * kx, 0), (ox + 5.6 * kx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, -0.1), (ox, 2.7 * ky), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 5.65 * kx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$k$])
  content((ox, 2.72 * ky), anchor: "south", lab(size: 8pt, fill: c.sub)[$tilde(f)(k)$])
  curve(k => (ox + kx * k, ky * 2 / (1 + k * k)), -5, 5, n: 200, stroke: (paint: c.orange, thickness: 1.1pt))
  content((ox - 0.06, 2 * ky + 0.07), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$2 \/ a$])
  for (m, t) in ((1, [$a$]), (-1, [$-a$])) {
    line((ox + m * kx, -0.05), (ox + m * kx, 0.05), stroke: st)
    content((ox + m * kx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  line((ox - kx, ky), (ox + kx, ky), stroke: (paint: c.orange, thickness: 0.5pt, dash: "dashed"))
})

#opener(no: 5, title: [フーリエ変換], subtitle: [くり返さない形を、連続した波数の成分に分ける])

#goals(time: [80〜100分],
  [周期を限りなく長くして、複素フーリエ級数から#strong[フーリエ変換]と、もとに戻す式（逆変換）を導ける],
  [四角い山や指数関数の山のフーリエ変換を計算し、その意味（どの波数がどれだけ含まれるか）を読める],
  [関数が実数のとき、偶関数・奇関数のときのフーリエ変換の性質を説明できる],
)

#prereq[第3節（複素フーリエ級数）、第2節（波数）、第1巻第5節（定積分と長方形の和）、第1巻第10節（無限大までの積分）、第2巻第3節（逆三角関数の微分）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ロープの端を1回だけ振ると、1つの山がロープを伝わっていきます。手を1回たたいた音も、1回だけの短い圧力の変化です。

これらは、くり返さない形なので、ここまでのフーリエ級数はそのままでは使えません。

それでも、ロープの山や短い音も、いろいろな波数（音なら振動数）の波を重ね合わせたものとして書けるはずです。

この節では、くり返さない形を「とても長い周期の、1つだけの山」と見て、周期を限りなく長くします。

すると、波数の飛び飛びの値の和が、波数についての積分に変わり、#strong[フーリエ変換]が現れます。

#recall(src: [第2節・第3節、第1巻第5節・第10節、第2巻第3節])[
  - 複素フーリエ級数（第3節）：周期 $2 L$ の関数は、波数 $k_n = n pi \/ L$（$n$ はすべての整数）で、次のように書けました。
    $ f(x) = sum_(n = -infinity)^infinity c_n upright(e)^(ii k_n x), quad c_n = 1 / (2 L) integral_(-L)^L f(x) upright(e)^(-ii k_n x) dif x $
  - 長方形の和（第1巻第5節）：有限の区間を幅 $Delta k$ に分け、値 $g(k_n)$ に $Delta k$ をかけて足した和は、$Delta k -> 0$ でその区間の定積分 $integral g(k) dif k$ に近づきます。
  - 無限大までの積分（第1巻第10節）：$integral_a^infinity f dif x$ は、$integral_a^X f dif x$ の $X -> infinity$ の極限の意味です。$integral_(-infinity)^infinity$ は、両端をそれぞれ限りなく遠くした極限です。
  - 逆三角関数の微分（第2巻第3節）：$dif \/ upright(d) u thin arctan u = 1 \/ (1 + u^2)$ で、$u -> plus.minus infinity$ で $arctan u -> plus.minus pi \/ 2$ です。
]

#part[周期を限りなく長くする]

#step(1, [1つの山を、長い周期でくり返す])[
  $|x| < a$ でだけ0でない関数 $f(x)$（1つの山）を考えます。$L > a$ として、$-L < x < L$ の形を周期 $2 L$ でくり返した関数 $f_L$ を作ります（図5.1）。

  $f_L$ は、複素フーリエ級数で書けます。$L$ を大きくするほど、となりの山（写し）は遠ざかり、$f_L$ は広い範囲で $f$ と同じになります。

  $L -> infinity$ で、$f_L$ は $f$ そのものになるはずです。

  ところが、係数 $c_n$ の式には $1 \/ (2 L)$ がかかっているので、$L$ を大きくすると、どの $c_n$ も0に近づいてしまいます。積分の部分は、山の外では $f = 0$ なので
  $ integral_(-L)^L f(x) upright(e)^(-ii k_n x) dif x = integral_(-infinity)^infinity f(x) upright(e)^(-ii k_n x) dif x $
  で、$|upright(e)^(-ii k_n x)| = 1$ から、その大きさは $L$ によらない値 $integral |f| dif x$ をこえないからです。そこで、$1 \/ (2 L)$ をはずした量 $2 L c_n$ に注目します。
]

#zu("5.1", fig51, [高さ1・幅 $2 a$ の四角い山（青）を、周期 $2 L$ でくり返した関数（灰色の破線はくり返した写し）。上は $L = 2 a$、下は $L = 4 a$。$L$ を大きくするほど、写しは遠ざかる。])

#step(2, [和が積分に変わる])[
  波数の関数 $tilde(f)(k)$ を
  $ tilde(f)(k) = integral_(-infinity)^infinity f(x) upright(e)^(-ii k x) dif x $
  と決めます。ステップ1の積分は、この式で $k$ を $k_n$ にしたものなので、次のようになります。
  $ 2 L c_n = tilde(f)(k_n) $
  波数の間隔を $Delta k = k_(n + 1) - k_n = pi \/ L$ と書くと
  $ c_n = (tilde(f)(k_n)) / (2 L) = tilde(f)(k_n) (Delta k) / (2 pi) $
  です。図5.2は、四角い山について $2 L c_n$ の点を描いたものです。$L$ を2倍にすると、点の間隔は半分になりますが、点はどれも同じ曲線 $tilde(f)(k)$ の上にあります。

  級数に入れると
  $ f_L (x) = sum_(n = -infinity)^infinity tilde(f)(k_n) upright(e)^(ii k_n x) (Delta k) / (2 pi) $
  で、これは $tilde(f)(k) upright(e)^(ii k x) \/ 2 pi$ の、幅 $Delta k$ の長方形の和です。$L -> infinity$ で $Delta k -> 0$ なので、和は積分に変わり、$f_L$ は $f$ になります。
  $ f(x) = integral_(-infinity)^infinity tilde(f)(k) upright(e)^(ii k x) (dif k) / (2 pi) $
]

#zu("5.2", fig52, [図5.1の四角い山の $2 L c_n$ の点。$L = 2 a$（橙の四角）では間隔 $pi \/ (2 a)$、$L = 4 a$（青の丸）では間隔 $pi \/ (4 a)$ で並ぶが、どれも同じ曲線 $tilde(f)(k) = 2 sin(k a) \/ k$（灰色）の上にある。])

#definition(title: [定義　フーリエ変換])[
  $x$ の関数 $f(x)$ から、波数 $k$ の関数
  $ tilde(f)(k) = integral_(-infinity)^infinity f(x) upright(e)^(-ii k x) dif x $
  を作ることを、#strong[フーリエ変換]（Fourier transform）と呼び、$tilde(f)$ を $f$ のフーリエ変換と呼びます。もとの関数は
  $ f(x) = integral_(-infinity)^infinity tilde(f)(k) upright(e)^(ii k x) (dif k) / (2 pi) $
  で戻ります。これを、フーリエ逆変換（inverse Fourier transform）と呼びます。
]

ステップ2は、有限の区間で確かめた長方形の和を、限りなく長い区間に広げた見通しで、証明ではありません。次のことが知られています（この巻では証明しません）。

#theorem(title: [定理　フーリエ逆変換])[
  $integral_(-infinity)^infinity |f(x)| dif x$ が有限で、$f$ が区分的になめらかなら、フーリエ変換 $tilde(f)(k)$ はすべての $k$ で決まり、逆変換の式は、$f$ が連続な点で $f(x)$ に、値が飛ぶ点で左右の値の平均に等しくなります。

  ただし、$k$ の積分は、$integral_(-K)^K$ の $K -> infinity$ の極限の意味です。
]

#readeq[
  - #strong[意味]：$f$ は、波数 $k$ の波 $upright(e)^(ii k x)$ を、すべての $k$ について重ね合わせたものです。$tilde(f)(k) dif k \/ 2 pi$ が、$k$ と $k + dif k$ のあいだの波数の波の量で、$tilde(f)(k)$ は「波数あたりの量」（波数の分布）を表します。
  - #strong[符号と $2 pi$]：分ける式（フーリエ変換）は $upright(e)^(-ii k x)$、戻す式（逆変換）は $upright(e)^(+ii k x)$ と $1 \/ 2 pi$ です。符号は複素フーリエ級数と同じ並びです。級数の $c_n$ の $1 \/ (2 L)$ は、ステップ2で戻す式の $1 \/ 2 pi$ に移りました。このシリーズでは、空間についてはいつもこの約束を使います。
  - #strong[単位]：$tilde(f)$ の単位は、$f$ の単位に $x$ の単位をかけたものです（$dif x$ がかかるからです）。$k$ の単位は rad/m で、$tilde(f) dif k \/ 2 pi$ の単位は $f$ と同じに戻ります。
  - #strong[確かめ]：$k = 0$ では $upright(e)^0 = 1$ なので、$tilde(f)(0) = integral f dif x$ は、$f$ のグラフの面積です。波数0の成分（平らな成分）の量が、山全体の面積で決まる、ということです。
]

#part[例で計算する]

#example("read-8",title: [四角い山])[
  高さ1、幅 $2 a$ の四角い山（$|x| < a$ で $1$、ほかで $0$）のフーリエ変換は、$k != 0$ では
  $ tilde(f)(k) = integral_(-a)^a upright(e)^(-ii k x) dif x = [upright(e)^(-ii k x) / (-ii k)]_(-a)^a = (upright(e)^(-ii k a) - upright(e)^(ii k a)) / (-ii k) = (2 sin k a) / k $
  です（$upright(e)^(ii k a) - upright(e)^(-ii k a) = 2 ii sin k a$ を使いました）。$k = 0$ では $tilde(f)(0) = 2 a$ で、$k -> 0$ の極限 $2 a (sin k a) \/ (k a) -> 2 a$ と一致します。

  グラフ（図5.2の灰色）は、$k = 0$ に高い山があり、$k a = plus.minus pi, plus.minus 2 pi, dots$ で0になって、だんだん小さく振動します。

  まん中の山の幅は、$-pi \/ a$ から $pi \/ a$ までです。四角い山の幅 $2 a$ を半分にすると、まん中の山の幅は2倍になります。

  #strong[狭い形ほど、広い範囲の波数を含みます]。この関係は、第7節でくわしく調べます。
]

#example("read-9",title: [両側に減っていく指数関数の山])[
  $a > 0$ として、$f(x) = upright(e)^(-a |x|)$ のフーリエ変換を求めます（図5.3）。$x > 0$ と $x < 0$ に分けると
  $ tilde(f)(k) = integral_0^infinity upright(e)^(-(a + ii k) x) dif x + integral_(-infinity)^0 upright(e)^((a - ii k) x) dif x $
  です。1つ目は、$|upright(e)^(-(a + ii k) x)| = upright(e)^(-a x) -> 0$（$x -> infinity$）なので
  $ integral_0^infinity upright(e)^(-(a + ii k) x) dif x = [upright(e)^(-(a + ii k) x) / (-(a + ii k))]_0^infinity = 1 / (a + ii k) $
  です。2つ目も同じようにして $1 \/ (a - ii k)$ です。したがって
  $ tilde(f)(k) = 1 / (a + ii k) + 1 / (a - ii k) = (2 a) / (a^2 + k^2) $
  です。逆変換が $x = 0$ で $f(0) = 1$ に戻ることを確かめます。$u = k \/ a$ と置換すると
  $ integral_(-infinity)^infinity (2 a) / (a^2 + k^2) (dif k) / (2 pi) = 1 / pi integral_(-infinity)^infinity (dif u) / (1 + u^2) = 1 / pi [arctan u]_(-infinity)^infinity = 1 / pi (pi / 2 + pi / 2) = 1 $
  で、確かに1です。ここでは山の中心から片側だけを測ります。$f$ の高さが中心の $1 \/ upright(e)$ 倍になるまでの距離は $1 \/ a$。$tilde(f)$ の高さが中心の半分になるまでの距離は $a$ です。左右の半分の高さの点どうしの間隔なら $2a$ です。ここでも、狭い形ほど広い範囲の波数を含みます。
]

#zu("5.3", fig53, [$f(x) = upright(e)^(-a |x|)$（左）と、そのフーリエ変換 $tilde(f)(k) = 2 a \/ (a^2 + k^2)$（右）。$tilde(f)$ は $k = plus.minus a$ で、まん中の値 $2 \/ a$ の半分（破線）になる。])

#part[実数の関数、偶関数と奇関数]

#step(3, [フーリエ変換の対称性])[
  $f$ が実数の値なら、$tilde(f)(k)$ の共役をとると、$upright(e)^(-ii k x)$ が $upright(e)^(ii k x)$ に変わるので
  $ overline(tilde(f)(k)) = integral_(-infinity)^infinity f(x) upright(e)^(ii k x) dif x = tilde(f)(-k) $
  です。複素フーリエ級数の $overline(c_n) = c_(-n)$ と同じで、正と負の波数の成分が共役の組になり、重ね合わせると実数になります。

  さらに、$upright(e)^(-ii k x) = cos k x - ii sin k x$ と分けると
  - $f$ が偶関数なら、$f sin k x$ は奇関数で積分が0です。残る $cos$ の部分は、次の式で、実数で $k$ の偶関数です。
    $ tilde(f)(k) = 2 integral_0^infinity f(x) cos k x dif x $
  - $f$ が奇関数なら、$f cos k x$ は奇関数で積分が0です。残る $sin$ の部分は、次の式で、純虚数で $k$ の奇関数です。
    $ tilde(f)(k) = -2 ii integral_0^infinity f(x) sin k x dif x $
  四角い山と $upright(e)^(-a |x|)$ は偶関数なので、フーリエ変換は実数の偶関数でした。
]

#misread[
  「どんな関数にもフーリエ変換がある」は、この節の意味では誤りです。$f(x) = cos x$ や $f(x) = 1$ のように、遠くまで小さくならない関数では、$integral f upright(e)^(-ii k x) dif x$ が収束しません。

  いつまでもくり返す形は、第3節のように飛び飛びの波数の波だけでできていて（$cos x$ なら波数 $plus.minus 1$、$1$ なら波数0）、波数の分布 $tilde(f)(k)$ は、その点にすべてが集まった、ふつうの関数では書けないものになります。

  このようなものは、第8節のデルタ関数を使って扱います。
]

#stuck[
  #qa(
    [$integral_0^infinity upright(e)^(-(a + ii k) x) dif x$ の $x -> infinity$ の値は、どう決めればよいのですか。],
    [$upright(e)^(-(a + ii k) x) = upright(e)^(-a x) upright(e)^(-ii k x)$ と分けます。$upright(e)^(-ii k x)$ は大きさ1で回っているだけなので、全体の大きさは $upright(e)^(-a x)$ で、$a > 0$ なら0に近づきます。したがって、上端での値は0です。$a <= 0$ だと0に近づかず、積分は収束しません。],
  )
]

#summary[フーリエ変換 $tilde(f)(k) = integral f upright(e)^(-ii k x) dif x$ は、くり返さない形に含まれる波数の分布で、$f = integral tilde(f) upright(e)^(ii k x) dif k \/ 2 pi$ で戻ります。]

#exercise("E5-0", [変換の中心で何を測るか],kind:[例題])[
$a>0$ とします。$|x|<a$ で高さ3、ほかで0の山と、$|x|<2a$ で高さ $h$、ほかで0の山を比べます。フーリエ変換の $k=0$ での値が等しくなる $h$ を求めましょう。

そのとき $k=pi \/ (2a)$ でも等しくなりますか。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  $a > 0$ とします。$|x| < a$ で $f(x) = 1 - |x| \/ a$、ほかで0の三角形の山について、フーリエ変換が次の式になることを示しなさい。また、$k -> 0$ の極限が、山の面積に等しいことを確かめなさい。
  $ tilde(f)(k) = (2 (1 - cos k a)) / (a k^2) = (4 sin^2 (k a \/ 2)) / (a k^2) $
  さらに、この山を周期 $2 L$（$L > a$）でくり返した関数の係数 $c_n$ を $tilde(f)$ で表し、$L -> infinity$ で $c_n$ の級数が逆変換の積分になる理由を、$2 L c_n$ の点の並び方から説明しなさい。
]

#exercise("s5.2", [5.2])[
  $a > 0$ とし、$x > 0$ で $f(x) = upright(e)^(-a x)$、$x < 0$ で $f(x) = 0$ の関数を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　フーリエ変換 $tilde(f)(k)$ を求め、実部と虚部に分けなさい。],
    [(2)　$tilde(f)(k)$ の共役が $tilde(f)(-k)$ に等しいことを確かめ、$|tilde(f)(k)|^2$ を求めなさい。],
  )
]

#exercise("s5.3", [5.3])[
  $K > 0$ とします。フーリエ変換が、$|k| < K$ で $tilde(f)(k) = 1$、ほかで0の関数 $f(x)$ を、逆変換の式で求めなさい。$f(0)$ の値と、$x$ を0から正の向きに動かすとき、$f(x)$ が初めて0になる $x$ を答えなさい。
]

#exercise("s5.4", [5.4])[
  $a > 0$ とし、$x > 0$ で $f(x) = upright(e)^(-a x)$、$x < 0$ で $f(x) = -upright(e)^(a x)$ の奇関数のフーリエ変換を求め、純虚数で $k$ の奇関数であることを確かめなさい。
]

#deepdive[
  ここでは $x$ を位置としましたが、時刻 $t$ の関数を角振動数の成分に分けるときは、時間の振動の約束（$upright(e)^(-ii omega t)$）に合わせて、指数の符号を逆にしたフーリエ変換を使います（第10節）。

  3次元の空間の関数のフーリエ変換は、第27巻第7節「波動方程式のグリーン関数」で扱います。

  また、狭い光のすき間を通った光の広がり（回折）は、すき間の形のフーリエ変換で決まります（第24巻第5節「回折」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([周期を限りなく長くして、フーリエ変換と逆変換の式を導ける], [ステップ1・2、図5.1・5.2、フーリエ変換の定義、定理「フーリエ逆変換」、式を読む、確認問題5.1]),
  ([四角い山や指数関数の山のフーリエ変換を計算し、その意味を読める], [#study-ref("read-8")[解説例「四角い山」]、#study-ref("read-9")[解説例「両側に減っていく指数関数の山」]、図5.3、手が止まりやすいところ、確認問題5.1〜5.3]),
  ([関数が実数・偶関数・奇関数のときのフーリエ変換の性質を説明できる], [ステップ3、よくある誤解、確認問題5.2・5.4]),
)

#nextsec([第6節　フーリエ変換の性質])[
  この節では、フーリエ変換を定義どおりに積分して求めました。次の節では、関数をずらす・のばす・微分する・$x$ をかける、といった操作が、フーリエ変換ではどんな操作になるかを調べ、積分をくり返さずに変換を求める方法を作ります。
]
]
