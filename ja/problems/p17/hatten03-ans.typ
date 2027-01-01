#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：同じ全電荷 Q をもつ、半径 b と 2b の一様な球。どちらも同じ球面 S（半径 3b）の中にある
#let ball(rb, tx) = cetz.canvas(length: 0.42cm, {
  import cetz.draw: *
  circle((0, 0), radius: 3, stroke: (paint: c.blue, thickness: 1pt, dash: "dashed"))
  circle((0, 0), radius: rb, stroke: (paint: c.red, thickness: 0.8pt), fill: if rb < 1.5 { c.red.lighten(45%) } else { c.red.lighten(82%) })
  for k in range(8) {
    let a = 45deg * k + 22.5deg
    arr((3 * calc.cos(a), 3 * calc.sin(a)), (4.1 * calc.cos(a), 4.1 * calc.sin(a)), color: c.orange, w: 0.8pt)
  }
  line((0, 0), (rb, 0), stroke: (paint: c.ink, thickness: 0.6pt))
  circle((0, 0), radius: 0.08, fill: c.ink, stroke: none)
  content((rb / 2, 0.12), anchor: "south", lab(size: 8pt, tx))
  content((-2.0, 2.55), anchor: "south-east", lab(fill: c.blue)[$S$])
})

#solution([3], level: "hatten", title: [面の上だけ測って、中の双極子を言い当てる], aim: [グリーンの恒等式に入れる2つの関数を自分で選び、体積の中の知りたい量を、表面の値に移すこと。「できない」ことは、見分けのつかない2つの例を作って示すこと。], fuda: "17-4, 17-9, 17-10, 15-8", back: [第9節のグリーンの恒等式とポアソン方程式、第10節の双極子のポテンシャルと電場、第4節の全電荷と流束、第15巻第8節の調和関数])[
  #plan[
    ガウスの法則は、$integral rho dif V$ を、面の上の $E_n$ の積分に移す式でした。ここでは、$rho$ に $z$ がかかった積分を面に移します。2つの関数の積を扱い、面の積分と体積の積分を結ぶ式は、グリーンの恒等式です。

    1つの恒等式では、中の $nabla z dot nabla phi$ という、測れない項が残ります。そこで、$z$ と $phi$ の役を入れかえた式をもう1つ書いて引き、この項を消します。(3) は、(1) の計算で $z$ の何を使ったかを見直します。
  ]
  #solve[
    #strong[(1)]　2つのなめらかな関数 $u$、$v$ についての、グリーンの恒等式を思い出します。
    $ integral.surf_S u (nabla v dot hat(bold(n))) dif S = integral_V (nabla u dot nabla v + u nabla^2 v) dif V $

    まず、$u = z$、$v = phi$ とおきます。
    $ integral.surf_S z (nabla phi dot hat(bold(n))) dif S = integral_V (nabla z dot nabla phi + z nabla^2 phi) dif V $
    右辺に $z nabla^2 phi$ があり、ポアソン方程式 $nabla^2 phi = -rho \/ epsilon_0$ を使えば、ほしい $z rho$ になります。けれども、$nabla z dot nabla phi$ は、$V$ の中の電場がわからないと計算できません。

    そこで、役を入れかえて、$u = phi$、$v = z$ とおきます。
    $ integral.surf_S phi (nabla z dot hat(bold(n))) dif S = integral_V (nabla phi dot nabla z + phi nabla^2 z) dif V $
    右辺に、同じ $nabla phi dot nabla z$ が出ました。1つ目の式から2つ目の式を引くと、この項が消えます。
    $ integral.surf_S (z nabla phi dot hat(bold(n)) - phi nabla z dot hat(bold(n))) dif S = integral_V (z nabla^2 phi - phi nabla^2 z) dif V $

    右辺の $nabla^2 z$ は0です。$z$ を2回微分すると0になるからです。残った $z nabla^2 phi$ に、ポアソン方程式を入れます。左辺では、$nabla phi dot hat(bold(n)) = -bold(E) dot hat(bold(n)) = -E_n$ と、$nabla z = bold(e)_z$ から $nabla z dot hat(bold(n)) = n_z$（法線ベクトルの $z$ 成分）を使います。
    $ -integral.surf_S (z E_n + phi n_z) dif S = -1 / epsilon_0 integral_V z rho dif V $
    両辺に $-epsilon_0$ をかけると
    $ p_z = epsilon_0 integral.surf_S (z E_n + phi n_z) dif S $
    です。面の形がわかっていれば $z$ と $n_z$ はわかるので、右辺は、$S$ の上で測った値だけで計算できます。$z$ は、$p_z$ を決めるときと同じ原点から測ります。ポテンシャルの基準を変えて $phi$ に定数を足しても、結果は変わりません。2つ目の恒等式で $phi$ を定数とすると、$integral.surf_S n_z dif S = 0$ が出るからです。

    外の電荷について考えます。上の計算で使ったのは、「$V$ の中のどこでも $nabla^2 phi = -rho \/ epsilon_0$」だけです。この $rho$ は $V$ の中の電荷密度で、外の電荷は入っていません。外の電荷がつくるポテンシャル $phi_"外"$ は、$V$ の中では $nabla^2 phi_"外" = 0$ を満たすので、体積の積分に何も加えないのです。

    外の電荷は、$S$ の上の $phi$ と $E_n$ の値を、どちらも変えます。それでも、組み合わせ $z E_n + phi n_z$ を面全体で足すと、外の電荷の分はちょうど0になります。

    #kotae[$p_z = epsilon_0 integral.surf_S (z E_n + phi n_z) dif S$（$n_z$ は $hat(bold(n))$ の $z$ 成分）。\
    外の電荷のポテンシャルは $V$ の中で $nabla^2 phi = 0$ を満たすので、外の電荷による面積分の値は0。]

    #strong[(2)]　球面の上の $phi$ と $E_n$ を書きます。$z$ 軸からの角を $theta$ とします。双極子のポテンシャルは $p cos theta \/ (4 pi epsilon_0 r^2)$、一様な電場のポテンシャルは $-E_0 z = -E_0 r cos theta$ です（基準は原点の高さにとります）。球面では $hat(bold(n)) = hat(bold(r))$ なので、$E_n$ は $E_r = -partial phi \/ partial r$ です。$r = R$ での値は
    $ phi = ((p) / (4 pi epsilon_0 R^2) - E_0 R) cos theta, quad E_n = ((2 p) / (4 pi epsilon_0 R^3) + E_0) cos theta $
    です。球面の上では $z = R cos theta$、$n_z = cos theta$ なので、どちらの項にも $cos^2 theta$ が出ます。

    先に $cos^2 theta$ の積分を計算しておきます。球面を、幅 $R dif theta$、周の長さ $2 pi R sin theta$ の帯に分けて足します。
    $ integral.surf_S cos^2 theta dif S = 2 pi R^2 integral_0^pi cos^2 theta sin theta dif theta = 2 pi R^2 [-(cos^3 theta) / 3]_0^pi = (4 pi R^2) / 3 $

    $E_n$ がかかわる部分は
    $ epsilon_0 integral.surf_S z E_n dif S = epsilon_0 R ((2 p) / (4 pi epsilon_0 R^3) + E_0) (4 pi R^2) / 3 = 2 / 3 p + (4 pi) / 3 epsilon_0 R^3 E_0 $
    です。$phi$ がかかわる部分は
    $ epsilon_0 integral.surf_S phi n_z dif S = epsilon_0 (p / (4 pi epsilon_0 R^2) - E_0 R) (4 pi R^2) / 3 = 1 / 3 p - (4 pi) / 3 epsilon_0 R^3 E_0 $
    です。2つを足すと、$E_0$ の項が打ち消し合い、$2 \/ 3 + 1 \/ 3 = 1$ なので、$p$ になります。

    $E_n$ がかかわる部分だけでは、外の電場 $E_0$ の分が残ります。しかも、$E_0 = 0$ のときでも $2 p \/ 3$ で、正しい値になりません。$phi$ の測定も、欠かせないのです。

    #kotae[2つの部分の和は $p$。$E_n$ がかかわる部分だけでは $(2 \/ 3) p + (4 pi \/ 3) epsilon_0 R^3 E_0$。]

    #strong[(3)]　(1) の計算の $z$ を、なめらかな関数 $w$ におきかえます。引き算をしたところまでは同じで
    $ integral.surf_S (w nabla phi dot hat(bold(n)) - phi nabla w dot hat(bold(n))) dif S = integral_V (w nabla^2 phi - phi nabla^2 w) dif V $
    です。ポアソン方程式を入れ、両辺に $-epsilon_0$ をかけて整理すると、次の式になります。
    $ integral_V w rho dif V = epsilon_0 integral.surf_S (w E_n + phi nabla w dot hat(bold(n))) dif S - epsilon_0 integral_V phi nabla^2 w dif V $

    最後の項には、$V$ の中の $phi$ が入っています。中は測れないので、この項が消えてくれなければなりません。$V$ の中のどこでも $nabla^2 w = 0$、つまり $w$ が $V$ の中で調和関数なら、面の上の値だけで計算できます。$w = 1$ ならガウスの法則そのもの、$w = x$、$y$、$z$ なら双極子モーメントで、$w = x y$ や $w = x^2 - y^2$ でもできます。

    $w = x^2 + y^2 + z^2$ では $nabla^2 w = 2 + 2 + 2 = 6$ で、0ではありません。このやり方では計算できませんが、別のうまいやり方があるかもしれません。それもないことを示すには、「$S$ の上の値がすべて同じなのに、$integral w rho dif V$ の値が違う」2つの電荷の並びを作ればよいのです。

    #zu([2], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 18mm, row-gutter: 5pt, align: center + bottom,
        ball(1, [$b$]), ball(2, [$2 b$]),
        [全電荷 $Q$、半径 $b$], [全電荷 $Q$、半径 $2 b$],
      )
    }, [中心も全電荷も同じで、半径の違う2つの一様な球（赤）。球の外の電場（橙）とポテンシャルは同じなので、面 $S$（青の破線）の上で測っても、見分けられない。])

    $S$ の中に、全電荷 $Q$ が一様に広がった半径 $b$ の球を置きます。もう1つの並びとして、中心が同じで、同じ全電荷 $Q$ が一様に広がった半径 $2 b$ の球を考えます（図2。どちらも $S$ の中に収まるように $b$ を選びます）。球の外では、どちらの電場もポテンシャルも、中心に置いた点電荷 $Q$ と同じです。$S$ は両方の球の外にあるので、$S$ の上の $phi$ と $E_n$ は、すべての点で同じ値です。

    いっぽう、球の中心を原点にとると、半径 $b$ の球では、電荷密度が $3 Q \/ (4 pi b^3)$ なので
    $ integral_V r^2 rho dif V = (3 Q) / (4 pi b^3) integral_0^b r^2 dot 4 pi r^2 dif r = (3 Q) / b^3 dot b^5 / 5 = 3 / 5 Q b^2 $
    です。半径 $2 b$ の球では、$b$ を $2 b$ におきかえて $(12 \/ 5) Q b^2$ で、4倍違います。

    $S$ の上の値から計算する方法は、どんな方法でも、同じ値を入れれば同じ答えを出します。ところが、正しい答えは2つの並びで違います。だから、$S$ の上の値からこの積分を計算する方法はありません。

    #kotae[$V$ の中のどこでも $nabla^2 w = 0$（$w$ が調和関数）のとき。\
    $w = x^2 + y^2 + z^2$ では、同じ $Q$ の半径 $b$ と $2 b$ の一様な球が、$S$ の上で同じ値になるのに、積分は $(3 \/ 5) Q b^2$ と $(12 \/ 5) Q b^2$ で違う。]
  ]
  #verify(
    unit: [$epsilon_0$ の単位は $"C"^2"/(N" dot "m"^2")"$ です。1つ目の項では、これに $z$ の m、$E_n$ の N/C、面積の m² をかけるので、C·m になります。2つ目の項でも、$phi$ の $"V" = "N" dot "m/C"$ と面積の m² をかけて、C·m になります。どちらも、双極子モーメントの単位です。],
    limit: [(2) で $p = 0$（中に電荷がない）とすると、2つの部分は $plus.minus (4 pi \/ 3) epsilon_0 R^3 E_0$ で打ち消し合い、$p_z = 0$ です。外の電場がどんなに強くても、中に電荷がなければ0という、正しい答えになります。],
    number: [点 $(0, 0, plus.minus d \/ 2)$ の電荷 $plus.minus q$ を、半径 $R = d$ の球面で囲みます。この近さでは、双極子の近似の式は使えません。それでも、点電荷の正確な $phi$ と $E_n$ を (1) の式に入れて数値で積分すると、$1.000 q d$ になります。],
  )
  #pitfall[
    #slip([(1) で、恒等式を1つだけ書いて、$integral_V nabla z dot nabla phi dif V$ を0とみなす], [この項は $-integral_V E_z dif V$ で、中の電場の合計です。一般に0ではありません。], [出てくる式は $p_z = epsilon_0 integral.surf z E_n dif S$ で、(2) で計算すると $(2 \/ 3) p + (4 pi \/ 3) epsilon_0 R^3 E_0$ になります。$p$ に合わないことで気づけます。])
    #slip([(1) で、$E_n = nabla phi dot hat(bold(n))$ と、符号を落とす], [$bold(E) = -nabla phi$ なので、$E_n = -nabla phi dot hat(bold(n))$ です。], [式が $p_z = epsilon_0 integral.surf (phi n_z - z E_n) dif S$ となり、(2) では $-p \/ 3 - (8 pi \/ 3) epsilon_0 R^3 E_0$ で、$E_0$ が消えません。外の電荷によらないはず、という条件に合わないことで気づけます。])
    #slip([(3) で、「$nabla^2 w = 0$ でないから計算できない」とだけ答える], [それで言えるのは、(1) のやり方が使えないことだけです。ほかの方法がないことは、まだ示していません。], [「どう組み合わせても」という問いに答えたかを見直します。見分けられない2つの例があって、はじめて言い切れます。])
  ]
  #further[
    面の上の値だけからわかるのは、調和関数 $w$ をかけた積分です。$w = 1$ が全電荷、$w = x$、$y$、$z$ が双極子モーメントで、その先の $x y$ や $x^2 - y^2$ の組も、遠くのポテンシャルを順に細かく決めていきます（第18巻第7節「多重極展開」）。
  ]
]
