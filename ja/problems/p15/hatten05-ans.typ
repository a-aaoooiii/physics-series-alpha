#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 棒の温度のずれ u と、x < 0 へ折り返して広げた関数。右 cos(πx/L) と cos(2πx/L) の消え方（J は γ と 4γ）
#let fig1a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.9
  let u(x) = 0.62 * calc.cos(x * 180deg) - 0.3 * calc.cos(2 * x * 180deg) + 0.16 * calc.cos(3 * x * 180deg)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-2.25, 0), (2.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.25), (0, 1.15), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.21), anchor: "south", lab(size: 8pt, fill: c.sub)[$u$])
  for (p, t) in ((-1, [$-L$]), (1, [$L$])) {
    line((p * sx, -0.06), (p * sx, 0.06), stroke: st)
    content((p * sx, 0.12), anchor: "south", lab(size: 8pt, fill: c.sub, t))
  }
  curve(x => (x * sx, u(x)), 0, 1, stroke: (paint: c.red, thickness: 1.5pt))
  curve(x => (x * sx, u(x)), -1, 0, stroke: (paint: c.red, thickness: 1.1pt, dash: "dashed"))
  content((1.15, 0.62), anchor: "west", lab(size: 8pt, fill: c.red)[棒の $u$])
  content((-1.15, 0.62), anchor: "east", lab(size: 8pt, fill: c.red)[折り返し])
})
#let fig1b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.2
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.2, 0), (sx + 0.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.25), (0, 1.15), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((sx + 0.46, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((sx, -0.06), (sx, 0.06), stroke: st)
  content((sx - 0.02, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$L$])
  curve(x => (x * sx, calc.cos(x * 180deg)), 0, 1, stroke: (paint: c.red, thickness: 1.5pt))
  curve(x => (x * sx, calc.cos(2 * x * 180deg)), 0, 1, stroke: (paint: c.blue, thickness: 1.1pt, dash: "dashed"))
  content((0.33 * sx, 0.62), anchor: "south-west", lab(size: 8pt, fill: c.red)[$n = 1$])
  content((0.5 * sx, -1.08), anchor: "north", lab(size: 8pt, fill: c.blue)[$n = 2$])
})

#solution([5], level: "hatten", title: [温度の凹凸は、必ず消える], aim: [解を求めずに、解のもつ性質を導くこと。ガウスの定理で表面の条件を使い、フーリエ級数で「どんな形でも成り立つ」不等式の、いちばんよい係数を決めること。], fuda: "15-4, 15-8, 15-9, 10-4", back: [第9節の拡散方程式、第8節のラプラシアン、第4節のガウスの定理、第10巻第4節のパーセバルの等式])[
  #plan[
    (1) は、$J$ を時刻で微分し、拡散方程式で時間微分をラプラシアンに直します。ラプラシアンは勾配の発散なので、ガウスの定理で表面の積分に移せます。表面では熱の出入りがないので、そこが0になります。

    (2) では、減る速さが勾配の2乗の合計で決まります。そこで、「勾配の2乗の合計は、ずれの2乗の合計の何倍以上か」を調べます。ずれを $cos$ の級数に分け、パーセバルの等式で2つの合計を係数の和に直すと、比べられるようになります。

    (3) は、(2) の式の数値と、$J$ が減る向きにしか変わらないことの意味を読みます。
  ]
  #solve[
    #strong[(1)]　#strong[平均。] $V$ の体積を $V_0$ と書くと、$overline(T) = (1 \/ V_0) integral_V T dif V$ です。時刻で微分し、拡散方程式と $nabla^2 T = op("div") (nabla T)$ を使い、最後にガウスの定理で表面 $S$ の積分に直します。
    $ (dif overline(T)) / (dif t) = 1 / V_0 integral_V (partial T) / (partial t) dif V = D / V_0 integral_V op("div") (nabla T) dif V = D / V_0 integral.surf_S (nabla T dot hat(bold(n))) dif S $
    表面では $nabla T dot hat(bold(n)) = 0$ なので、右辺は0です。$overline(T)$ は変わりません。

    #strong[$J$ の減る速さ。] $u = T - overline(T)$ とおきます。$overline(T)$ は場所にも時刻にもよらないので、$nabla u = nabla T$ で、$u$ も同じ拡散方程式 $partial u \/ partial t = D nabla^2 u$ に従います。$J = integral_V u^2 dif V$ を時刻で微分すると
    $ (dif J) / (dif t) = integral_V 2 u (partial u) / (partial t) dif V = 2 D integral_V u nabla^2 u dif V $
    です。$u nabla^2 u$ を発散の形に直すため、$u nabla u$ の発散を成分で計算します。$x$ 成分の分は、積の微分で
    $ partial / (partial x) (u (partial u) / (partial x)) = ((partial u) / (partial x))^2 + u (partial^2 u) / (partial x^2) $
    です。$y$、$z$ の分も同じ形なので、3つを足すと
    $ op("div") (u nabla u) = abs(nabla u)^2 + u nabla^2 u $
    です。$u nabla^2 u$ について解いて、$dif J \/ upright(d) t$ の式に入れます。発散の積分は、ガウスの定理で表面の積分になります。
    $ (dif J) / (dif t) = 2 D integral.surf_S u (nabla u dot hat(bold(n))) dif S - 2 D integral_V abs(nabla u)^2 dif V $
    表面では $nabla u dot hat(bold(n)) = nabla T dot hat(bold(n)) = 0$ なので、1つ目の項は0です。
    $ (dif J) / (dif t) = -2 D integral_V abs(nabla T)^2 dif V $

    右辺の積分の中身は、どこでも0以上です。もし、ある点で $nabla T != bold(0)$ なら、$nabla T$ は急に跳ばないので、その点のまわりでも0でなく、積分は正になります。だから $dif J \/ upright(d) t = 0$ となるのは、$V$ のどこでも $nabla T = bold(0)$ のときだけです。

    物体はひとつながりなので、どの2点も物体の中の道で結べます。$nabla T = bold(0)$ なら、道に沿って温度は変わらないので、温度はどこも同じです。それ以外のときは $dif J \/ upright(d) t < 0$ で、$J$ は減り続けます。

    #kotae[$dif overline(T) \/ upright(d) t = 0$。$dif J \/ upright(d) t = -2 D integral_V abs(nabla T)^2 dif V$ で、0になるのは温度が一様なときだけ。]

    #strong[(2)]　棒では、温度が $x$ と $t$ だけで決まるので、(1) の計算が $x$ についての積分だけで成り立ちます。端では $partial T \/ partial x = 0$ なので
    $ (dif J) / (dif t) = -2 D integral_0^L ((partial u) / (partial x))^2 dif x $
    です。右辺を $J = integral_0^L u^2 dif x$ と比べます。

    #strong[級数に分ける。] 時刻を1つ止めて考えます。$u$ を $x < 0$ へ折り返して、$u(-x) = u(x)$ の偶関数として $-L <= x <= L$ に広げ、周期 $2 L$ でくり返します（図1の左）。$u$ の両端での傾きは0なので、つなぎ目でも傾きがつながります。偶関数なので、フーリエ級数は $cos$ だけです。
    $ u = sum_(n = 1)^infinity a_n cos (n pi x) / L, quad a_n = 2 / L integral_0^L u cos (n pi x) / L dif x $
    定数の項 $a_0 \/ 2$ は $u$ の平均です。$u$ は平均からのずれなので、0です。

    #zu([1], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 9mm, row-gutter: 5pt, align: center + bottom,
        fig1a, fig1b,
        [折り返して、偶関数にする], [はじめの2つの凹凸],
      )
    }, [左：棒の上の $u$（実線）を $x < 0$ へ折り返す（破線）。端の傾きが0なので、なめらかにつながる。右：$cos (pi x \/ L)$（赤）が、端の条件に合ういちばんゆるやかな凹凸。$n = 2$（青の破線）は、4倍速く消える。])

    #strong[傾きの係数。] $partial u \/ partial x$ は奇関数なので、フーリエ級数は $sin$ だけです。その係数 $b_n$ を、部分積分で $a_n$ と結びます。
    $ b_n &= 2 / L integral_0^L (partial u) / (partial x) sin (n pi x) / L dif x \
      &= 2 / L [u sin (n pi x) / L]_0^L - 2 / L dot (n pi) / L integral_0^L u cos (n pi x) / L dif x = -(n pi) / L a_n $
    $sin$ は $x = 0$ でも $x = L$ でも0なので、角かっこの項は消えました。

    #strong[2つの合計を比べる。] パーセバルの等式は、周期 $2 L$ の関数 $f$ の2乗を $-L$ から $L$ まで積分して $L$ で割ると、係数の2乗の和になるという式です。$u^2$ も $(partial u \/ partial x)^2$ も偶関数で、$-L$ から $L$ までの積分は、0から $L$ までの2倍なので
    $ 2 / L integral_0^L u^2 dif x = sum_(n = 1)^infinity a_n^2, quad 2 / L integral_0^L ((partial u) / (partial x))^2 dif x = sum_(n = 1)^infinity (n^2 pi^2) / L^2 a_n^2 $
    です。右の和では、どの $n$ でも $n^2 >= 1$ なので、$n^2$ を1に置きかえると小さくなるか、同じです。したがって
    $ integral_0^L ((partial u) / (partial x))^2 dif x >= pi^2 / L^2 integral_0^L u^2 dif x = pi^2 / L^2 J $
    です。等号は、$n >= 2$ の $a_n$ がすべて0のとき、つまり $u = a_1 cos (pi x \/ L)$ のときだけ成り立ちます。

    #strong[$J$ をおさえる。] $gamma_1 = 2 pi^2 D \/ L^2$ とおくと、$dif J \/ upright(d) t <= -gamma_1 J$ です。$J upright(e)^(gamma_1 t)$ を時刻で微分すると
    $ dif / (dif t) (J upright(e)^(gamma_1 t)) = ((dif J) / (dif t) + gamma_1 J) upright(e)^(gamma_1 t) <= 0 $
    で、ふえることはありません。だから $J(t) upright(e)^(gamma_1 t) <= J(0)$、つまり $J(t) <= J(0) upright(e)^(-gamma_1 t)$ です。

    #strong[これより大きい $gamma$ はない。] はじめのずれが $A cos (pi x \/ L)$（$A$ は0でない定数）の形なら
    $ u(x, t) = A upright(e)^(-pi^2 D t \/ L^2) cos (pi x) / L $
    が、拡散方程式も端の条件も満たします。$J$ は $u$ の振幅の2乗に比例するので
    $ J(t) = J(0) upright(e)^(-2 pi^2 D t \/ L^2) = J(0) upright(e)^(-gamma_1 t) $
    で、等号が成り立ち続けます。$gamma$ を $gamma_1$ より大きくすると、この温度で不等式が破れます。よって、いちばん大きい $gamma$ は $gamma_1$ です。

    #kotae[いちばん大きい $gamma$ は $2 pi^2 D \/ L^2$。等号が成り立ち続けるのは、はじめの $T - overline(T)$ が $cos (pi x \/ L)$ の定数倍のとき。]

    #strong[(3)]　(2) の式の両辺の平方根をとると、$sqrt(J(t)) <= sqrt(J(0)) upright(e)^(-pi^2 D t \/ L^2)$ です。右辺がはじめの $1 \/ upright(e)$ になるのは、$pi^2 D t \/ L^2 = 1$ のときで
    $ t = L^2 / (pi^2 D) = 0.10^2 / (3.14^2 times 2.0 times 10^(-5)) approx 51 "s" $
    です。どんな温度の形でも、遅くともこの時刻までに、$sqrt(J)$ は $1 \/ upright(e)$ 以下になります。桁の見積もり $L^2 \/ D = 0.010 \/ (2.0 times 10^(-5)) = 500$~s は、この $pi^2 approx 10$ 倍です。時間が $L^2 \/ D$ に比例することは合っていますが、因子 $pi^2$ の分だけ長めに出ます。

    #strong[逆向きの変化。] (1) で示したとおり、拡散方程式に従い、表面から熱が出入りしない物体では、$J$ はふえません。録画を逆向きに再生すると、$J$ がふえていく変化、つまり、ならされた温度からひとりでに凹凸が育つ変化になります。これは (1) と合わないので、起こりません。

    このことは、式の形にも表れています。拡散方程式で $t$ を $-t$ に置きかえると、左辺だけ符号が変わって、別の式になります。
    $ (partial T) / (partial t) = -D nabla^2 T $
    ばねにつながれた物体の運動方程式は、時刻で2回微分するので、$t$ を $-t$ に置きかえても同じ式です。だから、そちらは逆再生しても、起こりうる運動に見えます。

    #kotae[長くて約 51 s。$L^2 \/ D = 500$~s の約10分の1。\ 逆再生では、凹凸の目安 $J$ がふえることになる。(1) から $J$ は減るだけなので、起こらない。]
  ]
  #verify(
    unit: [$D$ は m²/s なので、$gamma = 2 pi^2 D \/ L^2$ の単位は 1/s で、$upright(e)$ の指数 $gamma t$ には単位がありません。],
    limit: [$L$ を2倍にすると、時間は4倍になります。$L -> infinity$ では $gamma -> 0$ です。長い棒には、いくらでもゆるやかな凹凸を作れるので、決まった速さで必ず消えるとは言えなくなります。],
    number: [$u = cos (2 pi x \/ L)$ では、$J$ は $upright(e)^(-8 pi^2 D t \/ L^2)$ に比例し、$sqrt(J)$ が $1 \/ upright(e)$ になるのは約 13 s です。51 s より短く、「長くて 51 s」と合います。],
  )
  #pitfall[
    #slip([両端の値がそろう波だけを考えて、いちばん長く残る凹凸を $cos (2 pi x \/ L)$ とする], [端の条件は「傾きが0」で、「両端の値が同じ」ではありません。$cos (pi x \/ L)$ は、両端の値の符号が逆ですが、傾きはどちらも0です。], [時間の上限は $L^2 \/ (4 pi^2 D)$、約 13 s になります。ところが、$cos (pi x \/ L)$ の温度では、その時刻の振幅は $upright(e)^(-1\/4) approx 0.78$ 倍で、まだ $1 \/ upright(e)$ まで減っていません。])
    #slip([$J$ と $sqrt(J)$ を取り違えて、$t = 1 \/ gamma approx 25$~s と答える], [$J$ は凹凸の2乗なので、$J$ が $1 \/ upright(e)$ になっても、$sqrt(J)$ は $upright(e)^(-1\/2) approx 0.61$ 倍までしか減っていません。], [$cos (pi x \/ L)$ の振幅 $upright(e)^(-pi^2 D t \/ L^2)$ と見比べると、2倍の違いに気づけます。])
    #slip([平均を引かずに、$T$ そのもので (2) の不等式を使う], [$T$ がどこも $20 degree$C なら、左辺は0、右辺は正で、不等式は成り立ちません。$a_0 = 0$ が要るからです。], [「どこも同じ温度」という、いちばん簡単な場合を入れると気づけます。])
  ]
  #further[
    3次元の物体でも、$J(t) <= J(0) upright(e)^(-gamma t)$ となる $gamma > 0$ があり、その値は物体の形と大きさで決まります。くびれのある物体では、くびれの両側の温度の差がなかなか消えないので、$gamma$ が小さくなります。棒の温度を、はじめの形からすべて求める方法は、第26巻第2節「拡散方程式を解く」で学びます。
  ]
]
