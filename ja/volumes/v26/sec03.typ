#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：(a) 熱核 G(x, t)、(b) 段の形の初めの温度から広がる温度。長さは ℓ0、時刻は t0 = ℓ0²/(2D) を単位にする。
#let erf26(x) = {
  let sg = if x < 0 { -1 } else { 1 }
  let ax = calc.abs(x)
  let tt = 1 / (1 + 0.3275911 * ax)
  let yv = 1 - (((((1.061405429 * tt - 1.453152027) * tt) + 1.421413741) * tt - 0.284496736) * tt + 0.254829592) * tt * calc.exp(-ax * ax)
  sg * yv
}
#let g26(x, sg) = calc.exp(-x * x / (2 * sg * sg)) / (sg * calc.sqrt(2 * calc.pi))
// 縦軸を左の端に置く座標軸（曲線の山と目盛りの文字が重ならないように）
#let laxes31(sx, sy, y1, yt, xl, yl) = {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let xa = -4 * sx - 0.3
  line((xa, 0), (4 * sx + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((xa, -0.1), (xa, y1 * sy + 0.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4 * sx + 0.41, 0), anchor: "west", lab(size: 8pt, fill: c.sub, xl))
  content((xa, y1 * sy + 0.41), anchor: "south", lab(size: 8pt, fill: c.sub, yl))
  for k in (-4, -2, 0, 2, 4) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for k in yt {
    line((xa - 0.06, k * sy), (xa + 0.06, k * sy), stroke: st)
    content((xa - 0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
}
#let fig31a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.64
  let sy = 3.4
  laxes31(sx, sy, 0.85, (0.4, 0.8), [$x \/ ell_0$], [$G ell_0$])
  let cs = ((0.5, c.red, "solid"), (1, c.blue, "dashed"), (2, c.green, "solid"))
  for (sg, col, dsh) in cs {
    fplot(xx => g26(xx, sg), -4, 4, sx: sx, sy: sy, n: 120, stroke: (paint: col, thickness: 1.1pt, dash: dsh))
  }
  content((0.55 * sx + 0.08, g26(0.55, 0.5) * sy), anchor: "west", box(fill: white, inset: 1.2pt, lab(size: 8pt, fill: c.red)[$t_0 \/ 4$]))
  content((1.25 * sx, g26(1.25, 1) * sy + 0.05), anchor: "south-west", box(fill: white, inset: 1.2pt, lab(size: 8pt, fill: c.blue)[$t_0$]))
  content((2.6 * sx, g26(2.6, 2) * sy + 0.05), anchor: "south-west", box(fill: white, inset: 1.2pt, lab(size: 8pt, fill: c.green)[$4 t_0$]))
})
#let fig31b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.64
  let sy = 2.6
  laxes31(sx, sy, 1.1, (0.5, 1), [$x \/ ell_0$], [$u \/ U_0$])
  line((-4 * sx, sy), (0, sy), (0, 0), (4 * sx, 0), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"))
  let cs = ((0.5, c.red, "solid"), (1, c.blue, "dashed"), (2, c.green, "solid"))
  for (sg, col, dsh) in cs {
    fplot(xx => 0.5 * (1 - erf26(xx / (calc.sqrt(2) * sg))), -4, 4, sx: sx, sy: sy, n: 120, stroke: (paint: col, thickness: 1.1pt, dash: dsh))
  }
  circle((0, 0.5 * sy), radius: 0.05, fill: c.ink, stroke: none)
  content((0.14, 0.5 * sy + 0.1), anchor: "south-west", box(fill: white, inset: 1.2pt, lab(size: 8pt)[$U_0 \/ 2$]))
})
#let fig31 = grid(columns: (1fr, 1fr), column-gutter: 8pt, row-gutter: 6pt, align: center,
  fig31a, fig31b,
  lab(size: 8pt)[(a) 熱核 $G(x, t)$], lab(size: 8pt)[(b) 左半分だけ温度 $U_0$ の初めの分布から],
)

#opener(no: 3, title: [無限に長い棒の拡散], subtitle: [1点に置いた熱は、ガウス関数の形に広がる])

#goals(time: [80〜100分],
  [無限に長い棒の拡散方程式を $x$ についてフーリエ変換し、波数ごとの式から $tilde(u)(k, t) = tilde(f)(k) ee^(-D k^2 t)$ を導ける],
  [ガウス関数のフーリエ変換から#strong[熱核] $G(x, t)$ を導き、どんな初めの温度からの解も、熱核との畳み込みで書ける],
  [熱核の幅が $sqrt(2 D t)$ で広がり、面積が変わらないことを使って、熱や物質が広がる時間を見積もり、熱が限りなく速く伝わるように見える理由を説明できる],
)

#prereq[第2節（拡散方程式の変数分離）、第10巻第5〜9節（フーリエ変換とその性質、ガウス関数、デルタ関数、畳み込み）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第2節の棒には端がありました。けれども、端から十分に離れた場所で起きることは、端の影響を受けません。

長い金属の棒の真ん中を一瞬だけ熱したとき、その熱がどう広がるかは、端のない、限りなく長い棒の問題として考えられます。

棒を長くすると、第2節の波数 $k_n = n pi \/ L$ の間隔 $pi \/ L$ が0に近づき、すべての波数が使えるようになります。

そこで、フーリエ級数の代わりに、フーリエ変換を使います。この節では、1点に置いた熱が広がる形（熱核）を求め、どんな初めの温度も、この形の重ね合わせで書けることを見ます。

#recall(src: [第2節、第10巻第5〜9節])[
  - 拡散方程式（第2節）：温度 $u(x, t)$ は $partial u \/ partial t = D partial^2 u \/ partial x^2$ を満たします（$D$ は熱拡散率、単位 m²/s）。長さ $L$ の棒では、$sin k_n x$（$k_n = n pi \/ L$）の形の成分が $ee^(-D k_n^2 t) = ee^(-t \/ tau_n)$ のように、時定数 $tau_n = L^2 \/ (n^2 pi^2 D)$ で小さくなりました。
  - フーリエ変換（第10巻第5節）：変換とその逆変換は、次の式です。
    $ tilde(f)(k) = integral_(-infinity)^infinity f(x) ee^(-ii k x) dif x, quad f(x) = integral_(-infinity)^infinity tilde(f)(k) ee^(ii k x) (dif k) / (2 pi) $
  - 微分の性質（第10巻第6節）：$x -> plus.minus infinity$ で $f -> 0$ なら、$f'$ の変換は $ii k tilde(f)$ で、2回使うと、$f''$ の変換は $-k^2 tilde(f)$ です。$t$ での微分は、$x$ での積分の外に出せます（積分記号下の微分）。
  - ガウス関数（第10巻第7節）：$a > 0$ について $integral ee^(-a x^2) dif x = sqrt(pi \/ a)$（ガウス積分）で、$ee^(-a x^2)$ の変換は $sqrt(pi \/ a) ee^(-k^2 \/ (4 a))$ です。面積1のガウス関数 $g_sigma (x) = ee^(-x^2 \/ (2 sigma^2)) \/ (sigma sqrt(2 pi))$ は、幅が $sigma$ の山です。
  - デルタ関数（第10巻第8節）：$integral f(x') delta(x - x') dif x' = f(x)$ となるもので、面積1の山（たとえば $g_sigma$）の幅を0に近づけた極限です。
  - 畳み込み（第10巻第9節）：$(f * h)(x) = integral f(x') h(x - x') dif x'$ の変換は、変換の積 $tilde(f)(k) tilde(h)(k)$ です。
]

#part[波数ごとに分ける]

棒は $-infinity < x < infinity$ に広がり、初めの温度は $u(x, 0) = f(x)$ です。$x -> plus.minus infinity$ では、温度は十分速く0に近づくとします。

#step(1, [フーリエ変換する])[
  各時刻の温度の分布を、$x$ についてフーリエ変換します。
  $ tilde(u)(k, t) = integral_(-infinity)^infinity u(x, t) ee^(-ii k x) dif x $
  拡散方程式 $partial u \/ partial t = D partial^2 u \/ partial x^2$ の両辺を変換すると、左辺は $partial tilde(u) \/ partial t$、右辺は微分の性質で $-D k^2 tilde(u)$ になります。
  $ (partial tilde(u))/(partial t) = -D k^2 tilde(u) $
  偏微分方程式が、波数 $k$ ごとの、$t$ についての常微分方程式に変わりました。
]

#step(2, [波数ごとに解く])[
  $k$ を止めると、第2節のステップ3と同じ形の式です。解は
  $ tilde(u)(k, t) = tilde(u)(k, 0) ee^(-D k^2 t) = tilde(f)(k) ee^(-D k^2 t) $
  です。どの波数の成分も、ほかの成分と関係なく、時定数 $1 \/ (D k^2)$ で小さくなります。$k = n pi \/ L$ とおけば、第2節の $tau_n$ と同じです。
]

#step(3, [積を、畳み込みに戻す])[
  $tilde(u)$ は、$tilde(f)(k)$ と $ee^(-D k^2 t)$ の積です。$ee^(-D k^2 t)$ を変換にもつ関数を $G(x, t)$ と書くと、畳み込み定理から、$u$ は $f$ と $G$ の畳み込みです。
  $ u(x, t) = integral_(-infinity)^infinity G(x - x', t) f(x') dif x' $
]

#step(4, [ガウス関数を探す])[
  $ee^(-a x^2)$ の変換は $sqrt(pi \/ a) ee^(-k^2 \/ (4 a))$ でした。指数が $-D k^2 t$ に一致するように $1 \/ (4 a) = D t$、つまり $a = 1 \/ (4 D t)$ とおくと
  $ ee^(-x^2 \/ (4 D t)) quad "の変換は" quad sqrt(4 pi D t) ee^(-D k^2 t) $
  です。両辺を $sqrt(4 pi D t)$ で割れば、変換が $ee^(-D k^2 t)$ になる関数が得られます。
]

#definition(title: [定義　熱核])[
  $t > 0$ で
  $ G(x, t) = 1 / sqrt(4 pi D t) ee^(-x^2 \/ (4 D t)) $
  を、拡散方程式の#strong[熱核]（heat kernel）と呼びます。無限に長い棒の、初めの温度 $f(x)$ からの解は、熱核との畳み込み $u(x, t) = integral G(x - x', t) f(x') dif x'$ です。
]

#readeq[
  - #strong[意味]：$G(x - x', t)$ は、時刻0に点 $x'$ に集めた「面積1の熱」（$integral u dif x = 1$ になる温度）が、時刻 $t$ に点 $x$ につくる温度です。解は、各点 $x'$ の初めの温度 $f(x')$ を重みにして、この形を重ね合わせたものです。
  - #strong[符号]：$G > 0$ です。どこかを温めると、ほかのどの点も温まります。冷たくなる点はありません。
  - #strong[単位]：$sqrt(D t)$ は長さなので、$G$ の単位は 1/m です。$dif x'$（m）をかけて積分するので、$u$ は $f$ と同じ単位になります。
  - #strong[確かめ]：ガウス積分で $a = 1 \/ (4 D t)$ とおくと、$integral ee^(-x^2 \/ (4 D t)) dif x = sqrt(4 pi D t)$ なので、面積 $integral G dif x$ はいつも1です（熱の量が保たれる）。$sigma^2 = 2 D t$ とおくと、$G$ は面積1のガウス関数 $g_sigma$ そのものです。$t -> +0$ で幅が0に近づくので、$G(x - x', t)$ はデルタ関数 $delta(x - x')$ に近づき、解は初めの温度 $f(x)$ に戻ります。
]

#zu("3.1", fig31, [(a) 熱核 $G(x, t)$。時刻0に原点に集めた熱が、時間とともに低く広くなっていく。どの時刻でも面積は1。(b) 左半分だけ温度 $U_0$ の初めの分布（点線）から広がる温度。境目 $x = 0$ の温度は、いつも $U_0 \/ 2$（黒丸）。どちらも、赤の実線が $t = t_0 \/ 4$、青の破線が $t_0$、緑の実線が $4 t_0$。$ell_0$ は長さの単位、$t_0 = ell_0^2 \/ (2 D)$ で、幅 $sqrt(2 D t)$ は $t = t_0$ のとき $ell_0$。])

#part[熱核の広がり方]

#step(5, [幅は時間の平方根で広がる])[
  $G$ は幅 $sigma = sqrt(2 D t)$ の山で、高さは $1 \/ (sigma sqrt(2 pi))$ です。時間が4倍になると、幅は2倍、高さは半分になります（図3.1 (a)）。

  熱が2倍の距離に広がるには、4倍の時間がかかります。第2節の「時間は長さの2乗に比例する」と同じことです。
]

#example("read-7",split:false,title: [熱と砂糖は、どれくらいで 1 cm 広がるか])[
  熱核の幅 $sigma = sqrt(2 D t)$ が 1 cm になるまでの時間は、$t = sigma^2 \/ (2 D)$ です。静かな水の中の熱（$D approx 1.4 times 10^(-7)$~m²/s）では
  $ t = (10^(-2) "m")^2 / (2 times 1.4 times 10^(-7) space "m"^2"/s") approx 3.6 times 10^2 "s" $
  で、6分ほどです。第15巻第9節では $L^2 \/ D approx 7 times 10^2$~s と見積もりました。幅 $sigma$ で測るとその半分になります。

  同じ式は、水に溶けた物質の濃さの広がりにも使えます。水に溶けた砂糖の分子では、$D$ にあたる値がおよそ $5 times 10^(-10)$~m²/s なので、$t approx 10^(-4) \/ (2 times 5 times 10^(-10)) = 10^5$~s で、丸1日以上かかります。紅茶に入れた砂糖をかき混ぜるのは、このためです。
]

#step(6, [温度の違う2本の棒をつなぐ])[
  初めの温度が、$x < 0$ で $U_0$、$x > 0$ で0の場合を考えます。温度の違う2本の長い棒を、端どうしでつないだ場面です。

  熱核の式で、積分は $x' < 0$ の部分だけです。この $f$ は $x -> -infinity$ で0になりませんが、$G$ が拡散方程式を満たすので、熱核の式はそのまま解になります。
  $ u(x, t) = U_0 integral_(-infinity)^0 G(x - x', t) dif x' = U_0 integral_x^infinity G(y, t) dif y $
  2つ目の式では $y = x - x'$ とおきました（$x' = 0$ で $y = x$、$x' -> -infinity$ で $y -> infinity$、$dif x' = -upright(d) y$）。$x = 0$ では、$G$ が偶関数で面積が1なので、$integral_0^infinity G dif y = 1 \/ 2$ です。

  2本が同じ材料なら、つないだ点の温度は、$t > 0$ のどの時刻でも $U_0 \/ 2$ です。
  さらに $y = sqrt(4 D t) thin w$ と置換すると
  $ u(x, t) = U_0 / sqrt(pi) integral_(x \/ sqrt(4 D t))^infinity ee^(-w^2) dif w $
  で、$u$ は $x \/ sqrt(4 D t)$ だけで決まります。温度の分布は、時間がたつと、同じ形のまま $x$ の向きに $sqrt(t)$ に比例してのびていきます（図3.1 (b)）。
]

#stuck[
  #qa(
    [第2節のフーリエ級数と、この節のフーリエ変換は、どうつながっていますか。],
    [長さ $L$ の棒で使えた波数は $k_n = n pi \/ L$ で、間隔は $pi \/ L$ でした。$L -> infinity$ でこの間隔が0に近づくと、$n$ についての和は、$k$ についての積分に変わります。第10巻第5節で、フーリエ級数からフーリエ変換を作ったのと同じ極限です。どちらでも、波数 $k$ の成分は $ee^(-D k^2 t)$ で小さくなります。],
  )
  #qa(
    [熱核の式は、$t = 0$ では分母が0になって使えません。初めの条件は、どう満たされるのですか。],
    [時刻 $t$ を正のまま0に近づけたときの、極限として満たされます。そのとき $G(x - x', t)$ は、面積が1のまま細く高くなり、デルタ関数 $delta(x - x')$ に近づきます。デルタ関数の性質から、畳み込みは $f(x)$ に近づきます。],
  )
]

#misread[
  「熱の届く先端があり、一定の速さで進む」は誤りです。$t > 0$ なら、熱核はどの $x$ でも正なので、拡散方程式では、熱は一瞬でどこにでも届いています。第1節で見た、放物型の方程式の性質です。

  ただし、中心から $10 sigma$ 離れた点の値は、中心の $ee^(-50) approx 2 times 10^(-22)$ 倍しかありません。目に見えて温まるのは、$sigma = sqrt(2 D t)$ の数倍までで、その距離は $t$ ではなく $sqrt(t)$ に比例してのびます。
]

#summary[波数 $k$ の成分は $ee^(-D k^2 t)$ で小さくなり、解は熱核との畳み込みです。\ 熱核は面積1、幅 $sqrt(2 D t)$ のガウス関数で、熱は $sqrt(t)$ に比例して広がります。]

#exercise("E3-0", [原点から離れた点の最高温度],kind:[例題])[
無限に長い棒の温度を $u(x,t)=H G(x,t)$ とします。$H>0$、熱拡散率 $D>0$ で、熱核は $G(x,t)=ee^(-x^2 \/ (4 D t)) \/ sqrt(4 pi D t)$ です。これは時刻0に原点だけを熱したときの解です。

点 $x=a>0$ で温度が最も高くなる時刻を求め、そのときの幅 $sqrt(2 D t)$ と $a$ を比べてください。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  実数 $x$、時刻 $t>0$、熱拡散率 $D>0$ とします。熱核は $G(x,t)=ee^(-x^2 \/ (4 D t)) \/ sqrt(4 pi D t)$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$partial G \/ partial t$ と $partial^2 G \/ partial x^2$ を計算し、$G$ が拡散方程式を満たすことを、直接確かめなさい。],
    [(2)　$t > 0$ では、$G$ がどの $x$ でも正であることを確かめなさい。また、中心から $3 sigma$（$sigma = sqrt(2 D t)$）離れた点の $G$ が中心の何倍かを求め、熱は一瞬でどこにでも届くのに、目に見えて温まるのが中心の近くだけである理由を説明しなさい。],
  )
]

#exercise("s3.2", [3.2])[
  熱源はなく、熱拡散率は $D>0$、$U_0>0$ とします。フーリエ変換は $tilde(f)(k)=integral_(-infinity)^infinity f(x) ee^(-ii k x) dif x$ とします。逆変換では指数の符号を変え、$dif k \/ (2 pi)$ で積分します。
  無限に長い棒の初めの温度が、ガウス関数 $f(x) = U_0 ee^(-x^2 \/ (2 s_0^2))$ です（$s_0 > 0$ は定数）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$tilde(f)(k)$ を求め、$tilde(u)(k, t)$ から $u(x, t)$ を求めなさい。結果は、$s^2 = s_0^2 + 2 D t$ を使って書きなさい。],
    [(2)　中央 $x = 0$ の温度が初めの半分になる時刻を求めなさい。鉄（$D = 2.0 times 10^(-5)$~m²/\u{2060}s）で $s_0 = 1.0$~cm のときの値も求めなさい。],
    [(3)　$integral u dif x$ が時刻によらないことを確かめなさい。],
  )
]

#exercise("s3.3", [3.3])[
  左半分 $x<0$ が $U_0>0$、右半分 $x>0$ が0 ℃の同じ材質の棒を時刻0に原点でつなぎます。両側に無限に長く、熱源はなく、熱拡散率は $D>0$ です。熱核は $G(x,t)=ee^(-x^2 \/ (4 D t)) \/ sqrt(4 pi D t)$ です。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　時刻 $t$ までに、つないだ点を通って右側（$x > 0$）へ移った温度の積分 $integral_0^infinity u(x, t) dif x$ を求めなさい。積分の順序を入れかえるとよいです（第5巻第6節）。],
    [(2)　(1) の量は、時間とともにどう変わりますか。つないだ点を通る熱の流れは、時間とともにどうなりますか。],
  )
]

#deepdive[
  熱核は、でたらめに右か左へ1歩ずつ進む粒子の位置の分布として、まったく別の道からも出てきます（第34巻第8節「ランダムウォーク」）。

  $N$ 歩で届くのは歩幅の $N$ 倍までなので、それより遠くの熱核のすそは、たくさんの歩みをならした近似から出てくるものです。

  実際の熱を運ぶ分子や電子も有限の速さで動くので、熱が限りなく速く届くことはありません。水に浮かぶ小さな粒子がふらふら動くブラウン運動の広がり方も、同じ式で表されます（第36巻第8節「輸送とブラウン運動」）。

  量子力学の自由な粒子の波束が広がる式は、$D$ を虚数にした拡散方程式の形をしていて、熱核と同じ計算で解けます（第38巻第10節「運動量表示と波束」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([拡散方程式をフーリエ変換し、各波数の成分が $ee^(-D k^2 t)$ で小さくなることを導ける], [ステップ1・2、手が止まりやすいところ]),
  ([熱核を導き、解を熱核との畳み込みで書ける], [ステップ3・4、定義、式を読む、確認問題3.1・3.2]),
  ([熱核の幅と面積から、広がる時間を見積もり、熱が限りなく速く伝わるように見える理由を説明できる], [ステップ5・6、#study-ref("read-7")[解説例「熱と砂糖は、どれくらいで 1 cm 広がるか」]、図3.1、よくある誤解、確認問題3.1〜3.3]),
)

#nextsec([第4節　長方形のラプラス方程式])[
  拡散方程式で十分に時間がたつと、温度は変わらなくなり、$nabla^2 u = 0$ を満たします。次の節からは、時刻のないラプラス方程式を、境界の形に合わせて変数分離します。まずは長方形です。
]
]
