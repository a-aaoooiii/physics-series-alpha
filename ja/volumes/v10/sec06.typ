#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：|x| < a だけ続く波の列 cos(k0 x)（上）と、そのフーリエ変換（下）。k0 a = 6π で描く
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // 上：波の列（a = 1）
  let sx = 2.0
  let sy = 0.55
  let y0 = 2.55
  line((-1.6 * sx, y0), (1.75 * sx, y0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.8 * sx, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  let k0 = 6 * calc.pi
  curve(x => (sx * x, y0 + sy * calc.cos(k0 * x)), -1, 1, n: 400, stroke: (paint: c.blue, thickness: 0.9pt))
  line((-1.5 * sx, y0), (-1 * sx, y0), stroke: (paint: c.blue, thickness: 0.9pt))
  line((1 * sx, y0), (1.5 * sx, y0), stroke: (paint: c.blue, thickness: 0.9pt))
  line((-1 * sx, y0 + sy), (1 * sx, y0 + sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((-1 * sx, y0 - sy), (1 * sx, y0 - sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((-1 * sx, y0 - sy - 0.08), anchor: "north", lab(size: 8pt, fill: c.sub)[$-a$])
  content((1 * sx, y0 - sy - 0.08), anchor: "north", lab(size: 8pt, fill: c.sub)[$a$])
  // 下：フーリエ変換 sin((k−k0)a)/(k−k0) + sin((k+k0)a)/(k+k0)
  let kx = 0.12
  let ky = 0.75
  let F(k) = {
    let s1 = if calc.abs(k - k0) < 1e-9 { 1 } else { calc.sin(k - k0) / (k - k0) }
    let s2 = if calc.abs(k + k0) < 1e-9 { 1 } else { calc.sin(k + k0) / (k + k0) }
    s1 + s2
  }
  line((-28 * kx, 0), (29 * kx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.35), (0, 1.25 * ky + 0.1), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((29.2 * kx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$k$])
  content((0, 1.25 * ky + 0.15), anchor: "south", lab(size: 8pt, fill: c.sub)[$tilde(f)(k)$])
  curve(k => (kx * k, ky * F(k)), -27, 27, n: 700, stroke: (paint: c.orange, thickness: 1.0pt))
  for (m, t) in ((1, [$k_0$]), (-1, [$-k_0$])) {
    line((m * k0 * kx, -0.05), (m * k0 * kx, 0.05), stroke: st)
    content((m * k0 * kx, -0.32), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  content((-0.08, ky), anchor: "east", lab(size: 8pt, fill: c.sub)[$a$])
  line((-0.05, ky), (0.05, ky), stroke: st)
  // 山の幅
  line(((k0 - calc.pi) * kx, 1.12 * ky), ((k0 + calc.pi) * kx, 1.12 * ky), stroke: (paint: c.red, thickness: 0.6pt),
    mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.35))
  content(((k0 + calc.pi) * kx + 0.08, 1.12 * ky), anchor: "west", lab(size: 8pt, fill: c.red)[$2 pi \/ a$])
})

// 図6.2：e^{−|x|}（青）と e^{−2|x|}（橙の破線）（左）、それぞれのフーリエ変換（右）
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 0.6
  let sy = 1.3
  line((-3.3 * sx, 0), (3.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 1.4 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.65 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  fplot(x => calc.exp(-calc.abs(x)), -3.2, 3.2, sx: sx, sy: sy, n: 160, stroke: (paint: c.blue, thickness: 1.1pt))
  fplot(x => calc.exp(-2 * calc.abs(x)), -3.2, 3.2, sx: sx, sy: sy, n: 160, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  content((-0.08, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  line((1.7 * sx, 1.2 * sy), (2.2 * sx, 1.2 * sy), stroke: (paint: c.blue, thickness: 1.1pt))
  content((2.3 * sx, 1.2 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$f(x)$])
  line((1.7 * sx, 0.95 * sy), (2.2 * sx, 0.95 * sy), stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  content((2.3 * sx, 0.95 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$f(2 x)$])
  let ox = 5.6
  let kx = 0.32
  let ky = 0.62
  line((ox - 6.4 * kx, 0), (ox + 6.8 * kx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, -0.1), (ox, 2.25 * ky), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 6.85 * kx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$k$])
  curve(k => (ox + kx * k, ky * 2 / (1 + k * k)), -6.2, 6.2, n: 200, stroke: (paint: c.blue, thickness: 1.1pt))
  curve(k => (ox + kx * k, ky * 4 / (4 + k * k)), -6.2, 6.2, n: 200, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  content((ox - 0.06, 2 * ky + 0.04), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$2$])
  content((ox - 0.06, ky - 0.1), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$1$])
  line((ox - 0.05, ky), (ox + 0.05, ky), stroke: st)
  line((ox - 0.05, 2 * ky), (ox + 0.05, 2 * ky), stroke: st)
})

#opener(no: 6, title: [フーリエ変換の性質], subtitle: [ずらす・のばす・微分する・$x$ をかける])

#goals(time: [80〜100分],
  [関数をずらす・のばす・$upright(e)^(ii k_0 x)$ をかける操作が、フーリエ変換でどう変わるかを示し、使える],
  [微分が $ii k$ のかけ算になることを部分積分で示し、変換の計算に使える],
  [#strong[積分記号下の微分]の意味と使える条件を説明し、$x f(x)$ の変換が $ii dif tilde(f) \/ upright(d) k$ になることを示せる],
)

#prereq[第5節（フーリエ変換、四角い山と指数関数の山の変換）、第3節（複素フーリエ級数の微分と平行移動）、第1巻第6節（置換積分、部分積分）、第4巻第6節（偏微分）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第5節では、フーリエ変換を、定義の積分を1つずつ計算して求めました。けれども、山の位置を少しずらしただけの関数や、幅を2倍にしただけの関数のたびに、積分をやり直すのは手間です。

第3節の複素フーリエ級数では、平行移動が位相のかけ算に、微分が $ii k_n$ のかけ算になりました。フーリエ変換でも同じことが言えれば、知っている変換から、新しい変換を計算なしに作れます。

物理では、微分がかけ算になる性質が、とくに大切です。波の方程式や熱の伝わり方の方程式に出てくる $x$ での微分が、波数ごとのかけ算に変わり、波数ごとに、時刻だけの微分方程式を解けばよくなるからです。

変数が $x$ だけの微分方程式なら、ふつうの方程式（代数の式）になります。この節では、フーリエ変換の主な性質を導き、そのために必要な、積分の中で微分する方法（積分記号下の微分）を作ります。

#recall(src: [第3節・第5節、第1巻第6節、第4巻第6節])[
  - フーリエ変換（第5節）：変換と逆変換は、次の式でした。
    $ tilde(f)(k) = integral_(-infinity)^infinity f(x) upright(e)^(-ii k x) dif x, quad f(x) = integral_(-infinity)^infinity tilde(f)(k) upright(e)^(ii k x) (dif k) / (2 pi) $
    $|x| < a$ で1の四角い山の変換は $2 sin(k a) \/ k$、$upright(e)^(-a |x|)$ の変換は $2 a \/ (a^2 + k^2)$、$x > 0$ で $upright(e)^(-a x)$、$x < 0$ で $-upright(e)^(a x)$ の奇関数の変換は $-2 ii k \/ (a^2 + k^2)$ でした。
  - 平行移動と微分（第3節）：周期関数を $x_0$ だけずらすと係数に $upright(e)^(-ii k_n x_0)$ がかかり、微分すると係数に $ii k_n$ がかかりました。
  - 置換積分と部分積分（第1巻第6節）：置換すると、$dif x$ も積分区間も書き直します。部分積分は次の式です。
    $ integral_a^b (dif F) / (dif x) G dif x = [F G]_a^b - integral_a^b F (dif G) / (dif x) dif x $
  - 偏微分（第4巻第6節）：2つの変数の関数 $g(x, k)$ で、$x$ を止めて $k$ だけで微分したものを、$partial g \/ partial k$ と書きます。
]

#part[ずらす・のばす]

#step(1, [足し算と数倍、平行移動])[
  積分は足し算と数倍をそのまま外に出せるので、$alpha f + beta g$ の変換は $alpha tilde(f) + beta tilde(g)$ です（$alpha$、$beta$ は定数）。

  次に、$f$ を右に $x_0$ だけずらした関数 $f(x - x_0)$ の変換を求めます。$u = x - x_0$ と置換すると、$x = u + x_0$ で、区間は $-infinity$ から $infinity$ のままなので
  $ integral_(-infinity)^infinity f(x - x_0) upright(e)^(-ii k x) dif x = integral_(-infinity)^infinity f(u) upright(e)^(-ii k (u + x_0)) dif u = upright(e)^(-ii k x_0) tilde(f)(k) $
  です。ずらしても、変換には大きさ1の数 $upright(e)^(-ii k x_0)$ がかかるだけで、$|tilde(f)(k)|$ は変わりません。どの波数がどれだけ含まれるかは、山の位置によらない、ということです。
]

#step(2, [$upright(e)^(ii k_0 x)$ をかけると、波数がずれる])[
  逆に、$f(x)$ に $upright(e)^(ii k_0 x)$（$k_0$ は定数）をかけた関数の変換は
  $ integral_(-infinity)^infinity upright(e)^(ii k_0 x) f(x) upright(e)^(-ii k x) dif x = integral_(-infinity)^infinity f(x) upright(e)^(-ii (k - k_0) x) dif x = tilde(f)(k - k_0) $
  です。変換のグラフが、$k$ の向きに $k_0$ だけずれます。

  たとえば、$|x| < a$ でだけ続く波の列 $cos k_0 x$（図6.1の上）は、四角い山 $r(x)$（$|x| < a$ で1）を使って $cos k_0 x dot r(x) = (upright(e)^(ii k_0 x) + upright(e)^(-ii k_0 x)) r(x) \/ 2$ と書けます。

  四角い山の変換 $2 sin(k a) \/ k$ を $plus.minus k_0$ だけずらして2で割ると
  $ tilde(f)(k) = (sin (k - k_0) a) / (k - k_0) + (sin (k + k_0) a) / (k + k_0) $
  です（図6.1の下）。$k = plus.minus k_0$ に山があり、山の幅（となりの0から0まで）は $2 pi \/ a$ です。波の列が長い（$a$ が大きい）ほど、波数は $k_0$ のまわりの狭い範囲に集まります。
]

#zu("6.1", fig61, [$|x| < a$ でだけ続く波の列 $cos k_0 x$（上、$k_0 a = 6 pi$）と、そのフーリエ変換（下）。$k = plus.minus k_0$ に山ができ、山の幅は $2 pi \/ a$（赤）。])

#step(3, [のばす・縮める])[
  正の定数 $c$ について、$f(c x)$ の変換を求めます。$u = c x$ と置換すると、$dif x$ は $dif u \/ c$ に変わるので
  $ integral_(-infinity)^infinity f(c x) upright(e)^(-ii k x) dif x = 1 / c integral_(-infinity)^infinity f(u) upright(e)^(-ii (k \/ c) u) dif u = 1 / c tilde(f)(k / c) $
  です。$c < 0$ なら、置換で積分の上端と下端が入れかわるので、$c$ の代わりに $|c|$ が出て、$(1 \/ abs(c)) tilde(f)(k \/ c)$ です。

  $c > 1$ なら、$f(c x)$ は $f$ を横に $c$ 分の1に縮めた形で、変換 $tilde(f)(k \/ c)$ は横に $c$ 倍に広がり、高さは $1 \/ c$ になります（図6.2）。

  #strong[形を縮めると、波数の分布は同じ割合で広がります]。
]

#zu("6.2", fig62, [$f(x) = upright(e)^(-|x|)$（青）と、横に半分に縮めた $f(2 x)$（橙の破線）（左）。それぞれの変換 $2 \/ (1 + k^2)$ と $4 \/ (4 + k^2)$（右）。縮めると、変換は横に2倍に広がり、高さは半分になる。])

#misread[
  「$f(2 x)$ は、$f(x)$ を横に2倍に広げた形」は誤りです。$f(2 x)$ が $x = 1$ でとる値は、$f$ の $x = 2$ での値なので、$f$ のグラフを横に半分に縮めた形です。

  $upright(e)^(-2 |x|)$ は、$upright(e)^(-|x|)$ より速く小さくなります（図6.2）。変換では逆に、$tilde(f)(k \/ 2)$ は横に2倍に広がります。
]

#part[微分と、$x$ をかけること]

#step(4, [微分すると、$ii k$ がかかる])[
  $f$ が微分でき、$x -> plus.minus infinity$ で $f -> 0$ とします。$f'$ の変換を部分積分すると
  $ integral_(-infinity)^infinity f'(x) upright(e)^(-ii k x) dif x = [f(x) upright(e)^(-ii k x)]_(-infinity)^infinity - integral_(-infinity)^infinity f(x) (-ii k) upright(e)^(-ii k x) dif x = ii k tilde(f)(k) $
  です（$|upright(e)^(-ii k x)| = 1$ なので、両端の項は0です）。$f'$ も遠くで0に近づくなら、同じことを $f'$ に使って、$f''$ の変換は $(ii k)^2 tilde(f) = -k^2 tilde(f)$ です。

  微分方程式の中の $f''$ は、変換すると $-k^2$ のかけ算になります。

  $f$ が連続で、微分できない角が有限個あるだけのときも、同じ結果になります。角で区切って区間ごとに部分積分すると、角の点での端の項は、左の区間と右の区間で同じ値が引かれ足されて、打ち消し合うからです。

  $x = 0$ に角のある $upright(e)^(-a |x|)$ で確かめます。導関数は、$x > 0$ で $-a upright(e)^(-a x)$、$x < 0$ で $a upright(e)^(a x)$ で、思い出そうの奇関数の $-a$ 倍です。

  その変換は $-a times (-2 ii k) \/ (a^2 + k^2) = 2 ii a k \/ (a^2 + k^2)$ で、$ii k$ に $2 a \/ (a^2 + k^2)$ をかけたものと一致します。
]

#step(5, [積分記号下の微分])[
  次に、$x f(x)$ の変換を考えます。$tilde(f)(k)$ を $k$ で微分すると、積分の中の $upright(e)^(-ii k x)$ を微分したところに $-ii x$ が出てきそうです。

  ただし、そのためには、$k$ での微分を、$x$ での積分の中に入れてよいことが必要です。

  一般に、$I(k) = integral g(x, k) dif x$ の差の割合は
  $ (I(k + Delta k) - I(k)) / (Delta k) = integral (g(x, k + Delta k) - g(x, k)) / (Delta k) dif x $
  です。$Delta k -> 0$ で、積分の中は $partial g \/ partial k$ に近づきます。積分の区間が有限で、$partial g \/ partial k$ が連続なら、積分の中で極限をとってよく、$dif I \/ upright(d) k = integral partial g \/ partial k dif x$ です。

  積分の区間が無限大まであるときは、遠くの $x$ の部分が、どの $k$ でもそろって小さいことが必要です。

  差の割合は $partial g \/ partial k$ を $k$ から $k + Delta k$ まで平均したものなので、$|partial g \/ partial k| <= h(x)$ なら大きさは $h(x)$ 以下で、$integral h dif x$ が有限なら、遠くの部分はどの $k$ でもそろって小さくなります。

  次の定理が知られています（この巻では証明しません）。
]

#theorem(title: [定理　積分記号下の微分])[
  $g(x, k)$ と $partial g \/ partial k$ が連続で、$integral g(x, k) dif x$ が有限とします。$k$ によらない関数 $h(x)$ があって、考える範囲のすべての $k$ で $|partial g \/ partial k| <= h(x)$、かつ $integral h(x) dif x$ が有限なら
  $ (dif) / (dif k) integral g(x, k) dif x = integral (partial g) / (partial k) dif x $
  が成り立ちます。これを#strong[積分記号下の微分]（differentiation under the integral sign）と呼びます。
]

#example("read-11",title: [積分記号下の微分で、積分を作る])[
  $lambda > 0$ について
  $ integral_0^infinity upright(e)^(-lambda x) dif x = [- upright(e)^(-lambda x) / lambda]_0^infinity = 1 / lambda $
  です。両辺を $lambda$ で微分します。左辺は、積分の中を $lambda$ で偏微分して $-x upright(e)^(-lambda x)$、右辺は $-1 \/ lambda^2$ なので
  $ integral_0^infinity x upright(e)^(-lambda x) dif x = 1 / lambda^2 $
  です。定理の条件は、$lambda >= lambda_0 > 0$ の範囲で $|partial g \/ partial lambda| = x upright(e)^(-lambda x) <= x upright(e)^(-lambda_0 x) = h(x)$ とおけば満たされます。$integral_0^infinity h dif x$ が有限なことは、この結果を使わずに、部分積分で確かめられます（確認問題6.3）。

  もう1回微分すると $integral_0^infinity x^2 upright(e)^(-lambda x) dif x = 2 \/ lambda^3$ で、$n$ 回微分すると
  $ integral_0^infinity x^n upright(e)^(-lambda x) dif x = (n!) / lambda^(n + 1) $
  です。部分積分を $n$ 回くり返す代わりに、微分するだけで求まりました。
]

#step(6, [$x$ をかけると、$k$ での微分になる])[
  $g(x, k) = f(x) upright(e)^(-ii k x)$ とすると、$partial g \/ partial k = -ii x f(x) upright(e)^(-ii k x)$ で、その大きさは $|x f(x)|$ です。$integral |x f(x)| dif x$ が有限なら、$h(x) = |x f(x)|$ として定理が使えて（$f$ の値が飛ぶ点があれば、そこで積分を区切って、区間ごとに使います）
  $ (dif tilde(f)) / (dif k) = integral_(-infinity)^infinity (-ii x) f(x) upright(e)^(-ii k x) dif x $
  です。右辺は $x f(x)$ の変換の $-ii$ 倍なので、両辺に $ii$ をかけると、$x f(x)$ の変換は $ii dif tilde(f) \/ upright(d) k$ です。$x$ をかけることが、変換では $k$ での微分になります。

  微分と $x$ をかけることが、$x$ と $k$ の世界で入れかわっています。
]

#theorem(title: [まとめ　フーリエ変換の性質])[
  $f(x)$ の変換を $tilde(f)(k)$ とします（$x_0$、$k_0$、$c != 0$ は定数）。
  #table(columns: (1fr, 1fr), stroke: 0.4pt + c.line, inset: 5pt, align: center + horizon,
    [関数], [フーリエ変換],
    [$f(x - x_0)$], [$upright(e)^(-ii k x_0) tilde(f)(k)$],
    [$upright(e)^(ii k_0 x) f(x)$], [$tilde(f)(k - k_0)$],
    [$f(c x)$], [$1 \/ abs(c) dot tilde(f)(k \/ c)$],
    [$f'(x)$], [$ii k tilde(f)(k)$],
    [$x f(x)$], [$ii dif tilde(f) \/ upright(d) k$],
  )
  微分の行では $f$ が連続で、$x -> plus.minus infinity$ で $f -> 0$ であること、最後の行では $integral |x f| dif x$ が有限であることが条件です。
]

#readeq[
  - #strong[意味]：位置をずらすと位相だけが変わり、波数をずらすと分布がずれ、形を縮めると分布が広がります。微分は細かい形（大きな $|k|$）ほど強める操作なので、変換では $k$ に比例する重みがかかります。
  - #strong[符号]：右へずらす（$x_0 > 0$）と、$upright(e)^(-ii k x_0)$ がかかります。マイナスは、変換の式の $upright(e)^(-ii k x)$ から来ます。$x f$ の行の $ii$ は、$k$ で微分して出る $-ii x$ の $-ii$ を打ち消すためのものです。
  - #strong[単位]：$f'$ の単位は $f$ の単位を m で割ったもので、$ii k$（rad/m）がその分を表しています。$x f$ の行では、$x$ の m の分を、$dif \/ upright(d) k$（1/(rad/m)）が表しています。
  - #strong[確かめ]：$f(c x)$ の行で $c = 1$ なら変換は変わらず、$f(x - x_0)$ の行で $x_0 = 0$ なら $upright(e)^0 = 1$ で、どちらももとに戻ります。
]

#stuck[
  #qa(
    [積分記号下の微分の条件の $h(x)$ は、どうやって見つければよいのですか。],
    [$partial g \/ partial k$ の大きさを、$k$ を含まない式で上からおさえます。$upright(e)^(-ii k x)$ を含む積分では、$|upright(e)^(-ii k x)| = 1$ なので、$k$ が消えて $h(x) = |x f(x)|$ のような形がそのまま使えます。$upright(e)^(-lambda x)$ を含む積分では、$lambda$ の範囲の小さいほうの端 $lambda_0$ でおさえます（#study-ref("read-11")[解説例「積分記号下の微分で、積分を作る」]）。],
  )
]

#summary[ずらすと位相がかかり、縮めると分布が広がり、微分は $ii k$ のかけ算、$x$ をかけるのは $ii dif \/ upright(d) k$ です。$x f$ の性質は、積分記号下の微分で導きます。]

#part[確認問題]

#exercise("s6.1", [6.1])[
  $upright(e)^(-|x|)$ の変換は $2 \/ (1 + k^2)$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　のばす・縮める性質を使って、$upright(e)^(-a |x|)$（$a > 0$）の変換を求め、第5節の結果と一致することを確かめなさい。],
    [(2)　$upright(e)^(-|x - 3|)$ の変換を求め、その大きさが $upright(e)^(-|x|)$ の変換と同じであることを確かめなさい。],
    [(3)　$upright(e)^(ii k_0 x)$ をかける性質を使って、$upright(e)^(-|x|) cos 2 x$ の変換を求めなさい。],
  )
]

#exercise("s6.2", [6.2])[
  $a > 0$ とします。$|x| < a$ で $f(x) = 1 - |x| \/ a$、ほかで0の三角形の山の変換は、$tilde(f)(k) = 2 (1 - cos k a) \/ (a k^2)$ です（第5節確認問題5.1）。$f'$ の変換を、定義の積分で直接求め、$ii k tilde(f)(k)$ と一致することを確かめなさい。
]

#exercise("s6.3", [6.3])[
  $lambda > 0$ として、$integral_0^infinity x upright(e)^(-lambda x) dif x = 1 \/ lambda^2$ を、部分積分で直接確かめなさい。また、$integral_0^infinity x^3 upright(e)^(-2 x) dif x$ の値を求めなさい。
]

#exercise("s6.4", [6.4])[
  $x f(x)$ の性質が使える条件を確かめてから、その性質で $x upright(e)^(-a |x|)$（$a > 0$）のフーリエ変換を求めなさい。結果が純虚数で $k$ の奇関数であることを、関数の偶奇から説明しなさい。
]

#deepdive[
  微分が $ii k$ のかけ算になる性質を使うと、無限に長い棒を伝わる熱の方程式（拡散方程式）が、波数ごとのふつうの微分方程式になって解けます（第26巻第3節「無限に長い棒の拡散」）。

  量子力学では、位置の関数 $psi(x)$ の変換が運動量の分布を表し、$x$ をかけることと $k$ で微分することの入れかわりが、位置と運動量の関係の土台になります（第38巻第10節「運動量表示と波束」）。

  積分記号下の微分は、統計力学で、温度を含む積分を微分して、エネルギーの平均を求める計算にも使います（第36巻第5節「等分配則」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ずらす・のばす・$upright(e)^(ii k_0 x)$ をかける操作の変換を示し、使える], [ステップ1〜3、図6.1・6.2、よくある誤解、まとめ「フーリエ変換の性質」、確認問題6.1]),
  ([微分が $ii k$ のかけ算になることを示し、計算に使える], [ステップ4、式を読む、確認問題6.2]),
  ([積分記号下の微分の意味と条件を説明し、$x f(x)$ の変換を導ける], [ステップ5・6、定理「積分記号下の微分」、#study-ref("read-11")[解説例「積分記号下の微分で、積分を作る」]、手が止まりやすいところ、確認問題6.3・6.4]),
)

#nextsec([第7節　ガウス関数と幅])[
  この節で、形を縮めると波数の分布が広がることを見ました。次の節では、ガウス関数 $upright(e)^(-a x^2)$ の積分とフーリエ変換を、この節の $k$ での微分を使って求めます。

  ガウス関数の変換はまたガウス関数で、$x$ での幅と $k$ での幅の積が、幅によらない一定の値になることを確かめます。
]
]
