#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：(a) 平面 z = 0 の上の領域で、点 r' の源と、平面について折り返した点の像。平面の上の点では2つの距離が等しい。
// (b) 平面の上の値から空間のポテンシャルを作るときの重み z/(2π R³)（z = 1 と z = 2、横は平面の上の x'、y' = 0）。
#let fig61a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 平面
  line((-2.2, 0), (2.4, 0), stroke: 1pt + c.ink)
  for i in range(12) {
    let x0 = -2.1 + i * 0.38
    line((x0, 0), (x0 - 0.22, -0.22), stroke: 0.5pt + c.sub)
  }
  content((2.4, 0.07), anchor: "south-east", lab(size: 8pt)[$z = 0$])
  let sp = (-0.4, 1.2)
  let im = (-0.4, -1.2)
  let fp = (1.4, 0.75)
  let bp = (0.55, 0)
  circle(sp, radius: 0.07, fill: c.blue, stroke: none)
  circle(im, radius: 0.07, fill: white, stroke: 1pt + c.orange)
  circle(fp, radius: 0.05, fill: c.ink, stroke: none)
  content((sp.at(0) - 0.12, sp.at(1)), anchor: "east", lab(size: 8pt, fill: c.blue)[$bold(r)'$（源）])
  content((im.at(0) - 0.12, im.at(1)), anchor: "east", lab(size: 8pt, fill: c.orange)[像])
  content((fp.at(0) + 0.1, fp.at(1)), anchor: "west", lab(size: 8pt)[$bold(r)$])
  line(sp, fp, stroke: (paint: c.blue, thickness: 0.8pt))
  line(im, fp, stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  line(sp, bp, stroke: (paint: c.blue, thickness: 0.6pt, dash: "dotted"))
  line(im, bp, stroke: (paint: c.orange, thickness: 0.6pt, dash: "dotted"))
  circle(bp, radius: 0.045, fill: c.ink, stroke: none)
  line((-0.4, 1.2), (-0.4, -1.2), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
})
#let fig61b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.55
  let sy = 7.0
  xy-axes(x0: -4, x1: 4, y0: 0, y1: 0.17, sx: sx, sy: sy, xt: (-4, -2, 2, 4), yt: (), xl: [$x'$], yl: [重み])
  fplot(xx => 1 / (2 * calc.pi * calc.pow(xx * xx + 1, 1.5)), -4, 4, sx: sx, sy: sy, n: 120, stroke: 1.2pt + c.blue)
  fplot(xx => 2 / (2 * calc.pi * calc.pow(xx * xx + 4, 1.5)), -4, 4, sx: sx, sy: sy, n: 120, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  content((0.75 * sx, 0.12 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$z = 1$])
  content((2.2 * sx, 0.045 * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$z = 2$])
})
#let fig61 = grid(columns: (1fr, 1fr), column-gutter: 8pt, row-gutter: 6pt, align: center + bottom,
  fig61a, fig61b,
  lab(size: 8pt)[(a) 源と像], lab(size: 8pt)[(b) 平面の上の値にかける重み（$x = y = y' = 0$）],
)

#opener(no: 6, title: [ポアソン方程式のグリーン関数], subtitle: [点電荷のポテンシャルがグリーン関数。境界のある問題では、像がグリーン関数を作る])

#goals(time: [90〜110分],
  [$nabla^2 G = -delta^3 (bold(r) - bold(r)')$ の、遠くで0になる解 $1 \/ (4 pi abs(bold(r) - bold(r)'))$ から、ポアソン方程式の解をグリーン関数の積分で書ける],
  [グリーンの第2の恒等式を導き、境界でポテンシャルを決めた問題の解を、#strong[ポアソン方程式のグリーン関数]と境界の値の積分で書ける],
  [鏡像法で平面と球のグリーン関数を作り、平面の上のポテンシャルから、空間のポテンシャルを求められる],
)

#prereq[第15巻第7・8節（3次元のデルタ関数、$1 \/ r$ のラプラシアン）、第17巻第9節（ポアソン方程式、グリーンの恒等式、解の一意性）、第18巻第5・6節（鏡像法、平均値の性質）、第5節（グリーン関数）]

#part[なぜこれが必要？]

第17巻では、電荷の分布 $rho$ からポテンシャルを、点電荷のポテンシャルの重ね合わせとして求めました。

第5節の言葉で言えば、点電荷のポテンシャルがグリーン関数で、重ね合わせの積分が「グリーン関数との積分」です。

一方、第18巻の導体の問題では、境界の上でポテンシャルの値が決まっていました。そのときは、鏡像法がうまくいく形に限って解けました。

この節では、グリーン関数を使うと、境界の値をそのまま積分に取りこむ一般の式が作れること、そして鏡像法がそのグリーン関数を作る方法になっていることを見ます。

#recall(src: [第15巻第7・8節、第17巻第9節、第18巻第5・6節、第5節])[
  - 3次元のデルタ関数（第15巻第7・8節）：$integral f(bold(r)) delta^3 (bold(r) - bold(r)_0) dif V = f(bold(r)_0)$ です。また、$nabla^2 (1 \/ r) = -4 pi delta^3 (bold(r))$ です。
  - ポアソン方程式（第17巻第9節）：$nabla^2 phi = -rho \/ epsilon_0$ です。領域の中の電荷と、表面の上のポテンシャルの値を決めると、解はただ1つに決まります（解の一意性）。
  - グリーンの恒等式（第17巻第9節）：領域 $V$ と表面 $S$（法線は外向き）について、次の式です。
    $ integral.surf_S u (nabla v dot hat(bold(n))) dif S = integral_V (nabla u dot nabla v + u nabla^2 v) dif V $
  - 鏡像法（第18巻第5節）：接地した平面の前の電荷 $q$ には、平面について折り返した点に、像 $-q$ を置きます。そのとき平面に現れる面電荷密度は、電荷の高さを $d$、真下の点からの距離を $s$ として、次の式でした。
    $ sigma(s) = -(q d) / (2 pi (s^2 + d^2)^(3 \/ 2)) $
  - 平均値の性質（第18巻第6節）：電荷のない領域では、ポテンシャルの値は、その点を中心とする球面の上の平均に等しくなります。
  - グリーン関数（第5節）：1点の源 $delta$ への、境界の条件を満たす応答 $G$ を使うと、一般の源への応答は $G$ との積分です。
]

#part[境界のない空間]

#step(1, [点の源への応答は $1 \/ (4 pi abs(bold(r) - bold(r)'))$])[
  ポアソン方程式 $nabla^2 phi = -rho \/ epsilon_0$ に合わせて、グリーン関数を
  $ nabla^2 G(bold(r), bold(r)') = -delta^3 (bold(r) - bold(r)') $
  の解とします。$nabla^2$ は $bold(r)$ についての微分です。$nabla^2 (1 \/ r) = -4 pi delta^3 (bold(r))$ を、原点を $bold(r)'$ にずらして $4 pi$ で割ると、遠くで0になる解は
  $ G_0 (bold(r), bold(r)') = 1 / (4 pi abs(bold(r) - bold(r)')) $
  です。遠くで0になる解はこれだけです。2つあれば、差 $h$ はどこでもラプラス方程式を満たし、遠くで0です。

  平均値の性質（第18巻第6節）から、どの点の $h$ もその点を中心とする大きな球面の上の平均に等しく、球を大きくすると0に近づくので、$h = 0$ です。
]

#definition(title: [定義　ポアソン方程式のグリーン関数])[
  領域 $V$ の中の点 $bold(r)'$ について、$nabla^2 G = -delta^3 (bold(r) - bold(r)')$ を満たし、$V$ の表面で決まった条件を満たす $G(bold(r), bold(r)')$ を、#strong[ポアソン方程式のグリーン関数]と呼びます。

  境界がなく無限遠で0になる解を $G_0 = 1 \/ (4 pi abs(bold(r) - bold(r)'))$、表面 $S$ 上で0になる解を $G_"D"$ と書きます。Dはディリクレ条件（第26巻第1節）の頭文字です。
]

境界のない空間では、第5節と同じ重ね合わせで、次の式になります。
$ phi(bold(r)) = 1 / epsilon_0 integral G_0 (bold(r), bold(r)') rho(bold(r)') dif V' = integral (rho(bold(r)')) / (4 pi epsilon_0 abs(bold(r) - bold(r)')) dif V' $
第17巻で、点電荷のポテンシャルを重ね合わせて求めた式そのものです。

#readeq[
  - #strong[意味]：$G_0$ は、電荷 $epsilon_0$ を $bold(r)'$ に置いたときの、$bold(r)$ のポテンシャルです（点電荷のポテンシャルの式で $q \/ epsilon_0 = 1$ としたもの）。
  - #strong[符号]：$nabla^2 G = -delta^3$ のマイナスで、$G_0 > 0$（正の電荷と同じ）です。
  - #strong[単位]：$delta^3$ は 1/m³、$nabla^2$ は 1/m² なので $G$ は 1/m で、$1 \/ (4 pi abs(bold(r) - bold(r)'))$ と合います。
]

#part[境界のある領域]

#step(2, [グリーンの第2の恒等式])[
  グリーンの恒等式で、$u$ と $v$ の役を入れかえた式を書き、もとの式から引きます。$nabla u dot nabla v$ の項は打ち消し合うので
  $ integral_V (u nabla^2 v - v nabla^2 u) dif V = integral.surf_S (u (partial v) / (partial n) - v (partial u) / (partial n)) dif S $
  です。$partial \/ partial n = hat(bold(n)) dot nabla$ は、外向きの法線の向きの微分です。これを、グリーンの第2の恒等式と呼びます。
]

#step(3, [解を、源と境界の値で書く])[
  $V$ の中で $nabla^2 phi = -f$（$f = rho \/ epsilon_0$）とします。点 $bold(r)$ を $V$ の中に決め、積分の変数を $bold(r)'$ にして、$u = phi(bold(r)')$、$v = G(bold(r)', bold(r))$（源が $bold(r)$ のグリーン関数）を第2の恒等式に入れます。

  $bold(r)'$ での微分を $nabla'$ と書くと、$nabla'^2 v = -delta^3 (bold(r)' - bold(r))$、$nabla'^2 u = -f$ なので、左辺は
  $ integral_V (-phi(bold(r)') delta^3 (bold(r)' - bold(r)) + G f) dif V' = -phi(bold(r)) + integral_V G f dif V' $
  です。右辺と合わせて $phi(bold(r))$ について解くと
  $ phi(bold(r)) = integral_V G(bold(r)', bold(r)) f(bold(r)') dif V' - integral.surf_S (phi (partial G) / (partial n') - G (partial phi) / (partial n')) dif S' $
  です。
]

右辺の面の積分には、表面の上の $phi$ と $partial phi \/ partial n'$ の両方が入っています。ところが解の一意性から、$phi$ の値だけで解は決まるはずです。

そこで、表面の上で0になる $G_"D"$ を使うと、$G$ の項が消えて、次の式になります。
$ phi(bold(r)) = integral_V G_"D" f dif V' - integral.surf_S phi (partial G_"D") / (partial n') dif S' $
こうして、表面の値 $phi$ だけで解が書けます。$G_"D" (bold(r)', bold(r))$ は、$bold(r)$ に電荷 $epsilon_0$ を置き、表面 $S$ を接地した導体にしたときのポテンシャルです。

$G_"D"$ は2つの点を入れかえても同じです。第5節ステップ5と同じく、第2の恒等式に $G_"D" (dot, bold(r)_1)$ と $G_"D" (dot, bold(r)_2)$ を入れると示せます。

#part[鏡像法でグリーン関数を作る]

#step(4, [平面より上の領域])[
  領域を $z > 0$、表面を平面 $z = 0$ とします。$bold(r)' = (x', y', z')$ を平面について折り返した点を $overline(bold(r))' = (x', y', -z')$ とすると
  $ G_"D" (bold(r), bold(r)') = 1 / (4 pi) (1 / abs(bold(r) - bold(r)') - 1 / abs(bold(r) - overline(bold(r))')) $
  です。平面の上の点（$z = 0$）では2つの距離が等しいので、$G_"D" = 0$ です（図6.1 (a)）。像は領域の外にあるので、領域の中では $nabla^2 G_"D" = -delta^3 (bold(r) - bold(r)')$ だけが残ります。

  これは、第18巻第5節の、接地した平面の前の電荷とその像です。
]

#step(5, [平面の上の値から、空間のポテンシャルを作る])[
  領域に電荷はなく（$f = 0$）、平面の上の値 $phi(x', y', 0)$ が決まっているとします。領域から見た平面の外向きの法線は、$z$ の負の向きなので、$partial \/ partial n' = -partial \/ partial z'$ です。

  $R^2 = (x - x')^2 + (y - y')^2 + z^2$ と書くと、2つの項の $z'$ での微分は、$z' = 0$ でどちらも $z \/ R^3$ なので
  $ (partial G_"D") / (partial n') = -1 / (4 pi) ((z) / R^3 + (z) / R^3) = -z / (2 pi R^3) $
  です。遠くの半球では $partial G_"D" \/ partial n'$ は距離の3乗に反比例し、面積は2乗に比例します。したがって $phi$ の絶対値に上限があれば、この面での積分は0に近づきます。ステップ3の式から
  $ phi(x, y, z) = z / (2 pi) integral.double (phi(x', y', 0)) / ((x - x')^2 + (y - y')^2 + z^2)^(3 \/ 2) dif x' dif y' $
  です。平面の上の値に、重み $z \/ (2 pi R^3)$ をかけて足し合わせた形です（図6.1 (b)）。
]

#zu("6.1", fig61, [(a) 平面 $z=0$ 上の黒い点から源と逆符号の像までの距離は等しく、2つのポテンシャルの和は0です。(b) 平面の値にかける重み $z \/ (2 pi R^3)$ です。平面から離れるほど広い範囲の値を平均します。])

#readeq[
  - #strong[意味]：重み $z \/ (2 pi R^3)$ は、点 $bold(r)$ に電荷 $q$ を置いたとき、接地した平面に現れる面電荷密度 $sigma$ の $-1 \/ q$ 倍です。第18巻第5節の $sigma(s) = -q d \/ (2 pi (s^2 + d^2)^(3 \/ 2))$ で $d = z$ とした $-sigma \/ q$ と同じです。
  - #strong[符号]：重みはどこでも正で、平面の上の値を上げると空間の値も上がります。
  - #strong[単位]：重みは 1/m² で、$dif x' dif y'$（m²）をかけると単位がなくなります。
  - #strong[確かめ]：平面全体が同じ値 $V_0$ なら、空間も $V_0$ のはずです。真下の点からの距離 $s$ を使い、半径 $s$、幅 $dif s$ の輪に分けると、重みの積分は
    $ z / (2 pi) integral_0^infinity (2 pi s dif s) / (s^2 + z^2)^(3 \/ 2) = z times 1 / z = 1 $
    で、$phi = V_0$ です。
]

#example("read-12",split:false,title: [円板の電極の、軸の上のポテンシャル])[
  平面 $z = 0$ の上で、半径 $a$ の円板だけをポテンシャル $V_0$ にし、ほかの部分は0にします。円板の中心の真上（$x = y = 0$）では、円板を半径 $s$、幅 $dif s$ の輪に分けると、輪の面積は $2 pi s dif s$ なので
  $ phi(0, 0, z) = (z V_0) / (2 pi) integral_0^a (2 pi s dif s) / (s^2 + z^2)^(3 \/ 2) = z V_0 [-1 / sqrt(s^2 + z^2)]_0^a = V_0 (1 - z / sqrt(z^2 + a^2)) $
  です。$z -> 0$ で $V_0$、$z$ が $a$ より十分大きいと $1 - (1 + a^2 \/ z^2)^(-1 \/ 2) approx a^2 \/ (2 z^2)$ なので、$phi approx V_0 a^2 \/ (2 z^2)$ で小さくなります。$z = a$ では $V_0 (1 - 1 \/ sqrt(2)) approx 0.29 V_0$ です。
]

#step(6, [球の中の領域])[
  半径 $R$ の球の中では、第18巻第5節の球の像を使います。中の点 $bold(r)'$（$r' < R$）に対して、像を球の外の点 $(R^2 \/ r'^2) bold(r)'$ に、大きさ $R \/ r'$ 倍の逆符号で置くと
  $ G_"D" (bold(r), bold(r)') = 1 / (4 pi) (1 / abs(bold(r) - bold(r)') - (R \/ r') / abs(bold(r) - (R^2 \/ r'^2) bold(r)')) $
  です。球面の上（$r = R$）では、$r^2 = R^2$ を使って
  $ abs(bold(r) - R^2 / r'^2 bold(r)')^2 = R^2 - 2 R^2 / r'^2 bold(r) dot bold(r)' + R^4 / r'^2 = R^2 / r'^2 abs(bold(r) - bold(r)')^2 $
  なので、2つの項は打ち消し合い、$G_"D" = 0$ です。
]

#stuck[
  #qa(
    [像は、どこに置いてもよいのですか。],
    [いいえ。領域の外に置く必要があります。領域の中に置くと、$nabla^2 G_"D"$ にもう1⁠つデルタ関数が加わり、グリーン関数の式を満たさなくなります。平面では折り返した点、球では $R^2 \/ r'$ の点が、領域の外で、しかも境界の上で0にできる場所です。],
  )
  #qa(
    [ステップ3では $G(bold(r)', bold(r))$（源が $bold(r)$）を使いました。$G(bold(r), bold(r)')$ と違ってもよいのですか。],
    [2つは一致します。$G_0$ も $G_"D"$ も、2つの点を入れかえても同じなので、どちらで書いても同じです。入れかえて同じになることは、第5節ステップ5と同じ考え方で示せます（ステップ3のあとの段落）。],
  )
]

#misread[
  「境界があっても、グリーン関数は $1 \/ (4 pi abs(bold(r) - bold(r)'))$ のまま」は誤りです。$G_0$ をステップ3の式に使うこと自体はできますが、そのときは表面の上の $phi$ と $partial phi \/ partial n$ の両方が必要になり、両方を勝手に決めると、一般には解が存在しません。

  境界の条件に合わせた $G_"D"$（$G_0$ に、領域の中で調和な関数を足したもの）を使うと、表面の値 $phi$ だけで足ります。
]

#summary[$nabla^2 G = -delta^3$ の解は、境界がなければ $1 \/ (4 pi abs(bold(r) - bold(r)'))$ です。\ 境界で0になる $G_"D"$ を像で作ると、解は $integral G_"D" f dif V' - integral.surf phi thin partial G_"D" \/ partial n' dif S'$ です。]

#part[確認問題]

#exercise("s6.1", [6.1])[
  平面（2次元）のポアソン方程式 $nabla^2 G = -delta^2 (bold(r) - bold(r)')$ を考えます（$delta^2 = delta(x) delta(y)$）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$G$ が $s = abs(bold(r) - bold(r)')$ だけの関数なら、源を中心とする半径 $s$ の円について、$integral.cont nabla G dot hat(bold(n)) dif ell = -1$ となることを、平面のガウスの定理から説明しなさい。],
    [(2)　(1) から $G = -(1 \/ (2 pi)) ln s$（定数を除く）を導き、真空中の直線状の電荷の線密度を $lambda$ としたときのポテンシャルの形と比べなさい。],
  )
]

#exercise("s6.2", [6.2])[
  $z>0$ の領域で、遠くでも絶対値に上限がある解を考えます。$s^2=(x-x')^2+(y-y')^2+z^2$ として、平面全体での積分 $phi=(z \/ (2 pi)) integral phi(x',y',0) s^(-3) dif x' dif y'$ を使います。
  平面 $z = 0$ の上で、$x > 0$ の半分をポテンシャル $V_0$、$x < 0$ の半分を0にします。$z > 0$ には電荷がありません。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　まず $y'$ について積分しなさい。$integral_(-infinity)^infinity dif y' \/ (A^2 + y'^2)^(3 \/ 2) = 2 \/ A^2$ を使ってかまいません。],
    [(2)　$phi(x, z) = (V_0 \/ pi) (pi \/ 2 + arctan(x \/ z))$ を示し、境目の真上（$x = 0$）の値と、$z -> 0$ での値を確かめなさい。],
  )
]

#exercise("s6.3", [6.3])[
  半径 $R$ の球の中に電荷がなく、球面の上の点 $bold(r)'$（$r' = R$）のポテンシャル $phi(bold(r)')$ が決まっているとします。

  $0<r<R$ とします。$-nabla'^2 G_"D"=delta^3 (bold(r)'-bold(r))$ で球面上で0になる解を、像を使って次のように書きます。
  $ G_"D" (bold(r)',bold(r))=1/(4 pi)(1/abs(bold(r)'-bold(r))-(R \/ r)/abs(bold(r)'-(R^2 \/ r^2)bold(r))) $
  電荷のない球内では $phi=-integral.surf phi(bold(r)') (partial G_"D" \/ partial n') dif S'$ です。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　源を中の点 $bold(r)$ に置いた $G_"D" (bold(r)', bold(r))$ を考えます。$ell = abs(bold(r)' - bold(r))$ として、$r' = R$ での外向きの微分が $-(R^2 - r^2) \/ (4 pi R ell^3)$ になることを示しなさい。球面の上では、$abs(bold(r)' - (R^2 \/ r^2) bold(r)) = (R \/ r) ell$ を使ってかまいません。],
    [(2)　(1) から、$phi(bold(r)) = (R (R^2 - r^2) \/ (4 pi)) integral.surf phi(bold(r)') \/ ell^3 dif Omega'$ を導き、中心の値が球面の上の平均になることを確かめなさい。],
  )
]

#deepdive[
  表面の上で $partial phi \/ partial n$（電場の法線成分の $-1$ 倍）を決める問題（ノイマン条件）では、ガウスの定理から、表面の上の $partial G \/ partial n$ をどこでも0にはできず、一定の値にしたグリーン関数を使います。

  境界の形が複雑なときは、ステップ3の面の積分の式を、表面の上の未知の値についての方程式とみて計算機で解く方法（境界要素法）が使われます。

  時間を含む波動方程式のグリーン関数は、次の節で求めます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([$G_0 = 1 \/ (4 pi abs(bold(r) - bold(r)'))$ を導き、ポアソン方程式の解を $G_0$ との積分で書ける], [ステップ1、定義、式を読む（境界のない空間）、確認問題6.1]),
  ([第2の恒等式から、源と境界の値で解を書く式を導き、$G_"D"$ を使う理由を説明できる], [ステップ2・3、よくある誤解、手が止まりやすいところ]),
  ([像で平面と球の $G_"D"$ を作り、平面の上の値から空間のポテンシャルを求められる], [ステップ4〜6、図6.1、#study-ref("read-12")[解説例「円板の電極の、軸の上のポテンシャル」]、確認問題6.2・6.3]),
)

#nextsec([第7節　波動方程式のグリーン関数])[
  時間とともに変わる源には、波動方程式のグリーン関数を使います。1点で一瞬だけ光った源からの波は、光の速さで広がる球面の上にだけ届きます。3次元のフーリエ変換と留数定理で、それを導きます。
]
]
