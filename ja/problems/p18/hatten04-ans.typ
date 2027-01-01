#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：静止した座標系で見たイオンの軌道。(X0, Y0) = (0.5, 0.5) から静かに放した場合の、運動方程式の解
//   X = X0 cos μt + (Ω/λ) Y0 sinh λt、Y = −(Ω/μ) X0 sin μt + Y0 cosh λt（λ² = ω0² − Ω²、μ² = ω0² + Ω²、ω0 = 1）。Ω > ω0 では sinh・cosh が sin・cos になる
#let orbit(Om, T, n) = {
  let mu = calc.sqrt(1 + Om * Om)
  let nu = calc.sqrt(calc.abs(1 - Om * Om))
  let (x0, y0) = (0.5, 0.5)
  range(n + 1).map(i => {
    let t = T * i / n
    let (S, K) = if Om < 1 { (calc.sinh(nu * t), calc.cosh(nu * t)) } else { (calc.sin(nu * t), calc.cos(nu * t)) }
    let X = x0 * calc.cos(mu * t) + Om / nu * y0 * S
    let Y = -Om / mu * x0 * calc.sin(mu * t) + y0 * K
    (X * calc.cos(Om * t) - Y * calc.sin(Om * t), X * calc.sin(Om * t) + Y * calc.cos(Om * t))
  })
}
#let panel(Om, T, n, out) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 0.95
  let pts = orbit(Om, T, n).map(p => (k * p.at(0), k * p.at(1)))
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.95, 0), (1.95, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.95), (0, 1.95), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.0, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$x$])
  content((0, 2.0), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$y$])
  if out {
    line(..pts, stroke: (paint: c.red, thickness: 1.2pt), mark: (end: "stealth", fill: c.red, scale: 0.6))
  } else {
    line(..pts, stroke: (paint: c.blue, thickness: 0.9pt))
  }
  circle(pts.first(), radius: 0.07, fill: c.orange, stroke: none)
})

#solution([4], level: "hatten", title: [回る鞍なら、電荷をつかまえられる], aim: [時間とともに変わる電場の中の運動を、電極といっしょに回る座標系に移って、係数が一定の運動方程式に直すこと。定理が何を前提にしているかを読み直すこと。], fuda: "18-5, 18-6, 7-7", back: [第5節の境界値問題と一意性、第6節のアーンショーの定理、第7巻第7節の遠心力とコリオリ力。指数関数を代入して解く方法は第3巻第6節の特性方程式])[
  #plan[
    (1) のポテンシャルは、電極の表面の式 $x^2 - y^2 = plus.minus r_0^2$ をそのまま使って見当をつけ、境界値問題の条件を満たすことを確かめます。

    (2) では、止まった座標系で見ると、イオンにはたらく力が時刻とともに変わり、運動方程式を解きにくくなります。電極といっしょに回る座標系に移ると、電場は時刻によらなくなり、かわりに遠心力とコリオリ力が加わります。

    すると係数が一定の線形の式になるので、$ee^(lambda t)$ を代入して $lambda$ を求めます。$lambda$ に正の実数があれば離れ、すべて虚数なら振動を続けます。
  ]
  #solve[
    #strong[(1)]　#strong[ポテンシャル]。電極の表面では $x^2 - y^2$ が一定なので、$x^2 - y^2$ に比例する式を試します。$x^2 - y^2 = r_0^2$ で $V_0 \/ 2$ になるように係数を決めると
    $ phi = (V_0 (x^2 - y^2)) / (2 r_0^2) $
    です。境界値問題の条件を確かめます。
    - $nabla^2 phi = (V_0 \/ (2 r_0^2))(2 - 2) = 0$ なので、電極のあいだで、ラプラス方程式を満たします。
    - $x^2 - y^2 = r_0^2$ の面で $+V_0 \/ 2$、$x^2 - y^2 = -r_0^2$ の面で $-V_0 \/ 2$ なので、電極の上の値も合っています。
    領域の中の電荷（0）と、境界の上のポテンシャルが決まれば、解はただ1つです。したがって、これが求めるポテンシャルです。

    #strong[イオンの運動]。力は $-q nabla phi$ なので、運動方程式を $m$ で割ると
    $ dot.double(x) = -(q V_0) / (m r_0^2) x = -omega_0^2 x, quad dot.double(y) = +(q V_0) / (m r_0^2) y = +omega_0^2 y $
    です。解は、$A$、$B$、$D$、$F$ を定数として
    $ x = A cos omega_0 t + B sin omega_0 t, quad y = D ee^(omega_0 t) + F ee^(-omega_0 t) $
    です。$x$ の向きには振動しますが、$y$ の向きに少しでもずれや速さがあると、ふつうは $D != 0$ で、$ee^(omega_0 t)$ の項が限りなく大きくなります。イオンは $y$ の向きの電極へ逃げていくので、安定には止まれません。

    #kotae[$phi = V_0 (x^2 - y^2) \/ (2 r_0^2)$。解の一意性から、正しい解はこれだけ。\ $x$ は角振動数 $omega_0$ で振動するが、$y$ は $ee^(omega_0 t)$ に比例して離れるので、安定に止まれない。]

    #strong[(2)]　#strong[回る座標系に移る]。電極に固定され、電極といっしょに回る座標軸で測ったイオンの位置を $(X, Y)$ とします。この座標系では、電極はいつも同じ位置にあるので、ポテンシャルは時刻によらず $phi = V_0 (X^2 - Y^2) \/ (2 r_0^2)$ です。

    かわりに、2つの慣性力が加わります。角速度ベクトルを $bold(omega) = (0, 0, Omega)$、回る座標系で見た速度を $bold(v)' = (dot(X), dot(Y), 0)$ とします。
    - 遠心力は、軸から遠ざかる向きで、$m Omega^2 (X, Y, 0)$ です。
    - コリオリ力は $-2 m bold(omega) times bold(v)' = (2 m Omega dot(Y), -2 m Omega dot(X), 0)$ です。
    電場の力と合わせて、運動方程式を $m$ で割ると
    $ dot.double(X) &= (Omega^2 - omega_0^2) X + 2 Omega dot(Y) \
      dot.double(Y) &= (Omega^2 + omega_0^2) Y - 2 Omega dot(X) $
    で、係数はどれも定数です。

    #strong[$ee^(lambda t)$ を代入する]。$X = A ee^(lambda t)$、$Y = B ee^(lambda t)$ とおいて代入し、$ee^(lambda t)$ で割ると
    $ (lambda^2 - Omega^2 + omega_0^2) A - 2 Omega lambda B &= 0 \
      2 Omega lambda A + (lambda^2 - Omega^2 - omega_0^2) B &= 0 $
    です。$A$ と $B$ の少なくとも一方が0でない解があるのは、係数の行列式が0のときです。
    $ (lambda^2 - Omega^2)^2 - omega_0^4 + 4 Omega^2 lambda^2 = 0 $
    $(lambda^2 - Omega^2)^2 + 4 Omega^2 lambda^2 = (lambda^2 + Omega^2)^2$ なので、$(lambda^2 + Omega^2)^2 = omega_0^4$、つまり
    $ lambda^2 = -Omega^2 + omega_0^2 quad "または" quad lambda^2 = -Omega^2 - omega_0^2 $
    です。2つめは、いつも負です。1つめの符号で場合を分けます。

    #strong[$Omega < omega_0$ のとき]。$lambda = plus.minus sqrt(omega_0^2 - Omega^2)$ は実数です。正の $lambda$ の解は指数関数で大きくなり、一般の始め方ではこの解が混ざるので、イオンは離れていきます。

    #strong[$Omega > omega_0$ のとき]。$lambda^2$ は2つとも負で、値も違うので、4つの異なる虚数の $lambda$ があります。どの運動も、角振動数 $sqrt(Omega^2 - omega_0^2)$ と $sqrt(Omega^2 + omega_0^2)$ の振動の重ね合わせで、振れ幅は、はじめのずれと速さで決まる一定の値をこえません。軸からの距離は回る座標系でも同じなので、イオンは軸の近くにとどまります（図2）。

    #zu([2], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 14mm, row-gutter: 5pt, align: center + bottom,
        panel(0.8, 3.2, 120, true), panel(1.2, 40, 900, false),
        [(a) $Omega = 0.8 omega_0$], [(b) $Omega = 1.2 omega_0$],
      )
    }, [止まった座標系で見たイオンの軌道。どちらも、同じ点（橙）から静かに放した。(a) 遅い回転では離れていく。(b) 速い回転では、長い時間がたっても軸の近くにとどまる。])

    #strong[$Omega = omega_0$ のとき]。1つめの式は $lambda^2 = 0$ で、指数関数では解を2つつくれません。運動方程式は
    $ dot.double(X) = 2 omega_0 dot(Y), quad dot.double(Y) = 2 omega_0^2 Y - 2 omega_0 dot(X) $
    です。$u$ を定数として、$X = u t$、$Y = u \/ omega_0$ を代入すると、どちらの式も両辺が0になり、解であることがわかります。どんなに小さい $u$ でも、時間に比例して離れていくので、境目ちょうどでは、とどまりません。

    #kotae[条件は $Omega > omega_0 = sqrt(q V_0 \/ (m r_0^2))$。\ ちょうど $Omega = omega_0$ では、時間に比例して離れる解があるので、条件に入らない。]

    #strong[(3)]　数値を入れると
    $ omega_0^2 = (1.6 times 10^(-19) times 66) / (6.6 times 10^(-26) times (1.0 times 10^(-3))^2) = 1.6 times 10^14 space "s"^(-2), quad omega_0 approx 1.3 times 10^7 "rad/s" $
    です。1回転は $2 pi$ rad なので、毎秒の回転の数は
    $ omega_0 / (2 pi) = (1.26 times 10^7) / 6.28 approx 2.0 times 10^6 $
    です。毎秒 $2.0 times 10^6$ 回転より速く回せば、イオンは軸の近くにとどまります。

    #strong[定理と矛盾しない理由]。アーンショーの定理は、「止まっているほかの電荷」がつくる静電場についての定理です。そのとき、イオンのポテンシャルエネルギー $q phi$ は時刻によらない位置の関数で、その極小が、電荷のない場所にはないことを使っています。

    回る電極では、電極の電荷が動き、止まった座標系で見た $phi$ は時刻とともに変わります。どの瞬間にも $phi$ は鞍の形で、極小はありません。けれども、鞍が回るので、ある向きに逃げ始めたイオンは、少しあとには、もとに戻される向きの斜面にのります。「時刻によらないポテンシャルの極小」がなくても、とどまれるのです。

    回る座標系で見ると、もう1つのことがわかります。この座標系では電場は時刻によりませんが、電場の力のほかに遠心力とコリオリ力があります。電場の力と遠心力を合わせると、$Omega > omega_0$ では $X$ にも $Y$ にも外向きです。それでもとどまるのは、速度で決まるコリオリ力が、逃げる動きを横へ曲げ続けるからです。

    #kotae[毎秒 $2.0 times 10^6$ 回転より速く回す。\ 定理は、止まったほかの電荷がつくる、時刻によらない静電場についてのもの。回る電極の電場は時刻とともに変わるので、前提が違う。]
  ]
  #verify(
    unit: [$q V_0$ は J $=$ $"kg" dot "m"^2"/s"^2$ で、$m r_0^2$ は $"kg" dot "m"^2$ です。割ると $1 \/ "s"^2$ なので、$omega_0$ は角振動数の単位になります。],
    limit: [$Omega -> 0$ では $lambda^2 = plus.minus omega_0^2$ となり、(1) の振動と指数関数に戻ります。$V_0 -> 0$（電場がない）では $omega_0 = 0$ で、$lambda = plus.minus ii Omega$ が2重に出ます。まっすぐ進むイオンを、回る座標系から見た運動です。],
    number: [$x$ 軸の上の $(d, 0)$ から静かに放した運動は、$mu = sqrt(Omega^2 + omega_0^2)$ として $X = d cos mu t$、$Y = -(Omega \/ mu) d sin mu t$ です。$dot.double(X) = -mu^2 X$、$2 Omega dot(Y) = -2 Omega^2 X$ なので、1つめの運動方程式の両辺は、どちらも $-(Omega^2 + omega_0^2) X$ で一致します。],
  )
  #pitfall[
    #slip([コリオリ力を忘れて、遠心力だけを加える], [回る座標系で動く物体には、速度に比例するコリオリ力もはたらきます。], [式は $dot.double(X) = (Omega^2 - omega_0^2) X$、$dot.double(Y) = (Omega^2 + omega_0^2) Y$ となり、どんな $Omega$ でも $Y$ が離れていきます。電場がない場合に、止まっているはずのイオンまで外へ飛び出すことになり、おかしいと気づけます。])
    #slip([電場を平均すると0になるので、速く回しても力ははたらかず、とどまれないとする], [電場の向きが変わるあいだに、イオンも少し動きます。動いた先の電場は、もとの場所の電場と少し違うので、1周のあいだの力の平均は0になりません。], [求めた角振動数 $sqrt(Omega^2 - omega_0^2)$ は、$Omega$ が大きくても $Omega$ そのものとは違います。止まった座標系で見ると、その差の $omega_0^2 \/ (2 Omega)$ ほどの角振動数で、ゆっくり戻ってくる運動が残ります。])
    #slip([特別な始め方を1つ試し、とどまったので安定だとする], [条件は、どんなずれと速さから始めても、とどまることです。], [確かめの「数値」の運動は、$Omega$ がどんなに小さくても、振れ幅が $d$ をこえません。けれども、$y$ 軸の上の $(0, d)$ から静かに放すと、$Omega < omega_0$ では $Y = d cosh (sqrt(omega_0^2 - Omega^2) t)$ で離れていきます。])
  ]
  #further[
    電極を機械で毎秒200万回も回すのは無理ですが、電極のポテンシャルを時間とともに変えれば、同じように鞍の向きを変えられます。イオンをつかまえる実際の装置では、鞍を回すかわりに、$V_0$ の符号をくり返し入れかえます。そのときの運動方程式は係数が時刻とともに変わりますが、「速く入れかえるととどまる」という性質は同じです。
  ]
]
