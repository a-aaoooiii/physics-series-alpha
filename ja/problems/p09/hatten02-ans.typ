#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：Ω = 1.2 ω0、(0, 1) から静かにはなした玉の、回る座標系での道（ω0 = 1）。
// x = (Ω/α) b1 sin αt + (β/Ω) b2 sin βt、y = b1 cos αt + b2 cos βt、α² = Ω² − 1、β² = Ω² + 1、b1 = β²、b2 = −Ω²
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.55
  let W = 1.2
  let al = calc.sqrt(W * W - 1)
  let be = calc.sqrt(W * W + 1)
  let b1 = be * be
  let b2 = -W * W
  // 位置の部分の等高線 0.44 x² + 2.44 y² = 一定
  for C in (0.4, 1.6, 3.6, 6.4) {
    let ax = calc.sqrt(C / (al * al))
    let ay = calc.sqrt(C / (be * be))
    circle((0, 0), radius: (ax * s * 1.55, ay * s * 1.55), stroke: (paint: c.line, thickness: 0.7pt))
  }
  arr((-7.3 * s, 0), (7.4 * s, 0), color: c.sub, w: 0.5pt, s: 0.4)
  arr((0, -4.7 * s), (0, 4.8 * s), color: c.sub, w: 0.5pt, s: 0.4)
  content((7.5 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 4.9 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  let P(t) = (s * (W / al * b1 * calc.sin(al * t) + be / W * b2 * calc.sin(be * t)), s * (b1 * calc.cos(al * t) + b2 * calc.cos(be * t)))
  curve(P, 0, 18, n: 420, stroke: (paint: c.blue, thickness: 1.1pt))
  // 進む向きの矢印
  for t in (2.2, 6.6, 11.5) { arr(P(t), P(t + 0.12), color: c.blue, w: 1.1pt, s: 0.6) }
  // コリオリ力を除いた場合：x = 0、y = cosh βt
  line((0, s), (0, 4.45 * s), stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"), mark: (end: "stealth", fill: c.orange, scale: 0.55))
  circle((0, s), radius: 0.075, fill: c.red, stroke: none)
  content((-0.14, s), anchor: "east", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.red)[出発点]))
  content((-0.12, 4.25 * s), anchor: "east", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.orange)[コリオリ力がなければ]))
})

#solution([2], level: "hatten", title: [回る鞍の上の玉は、なぜ落ちないか], aim: [回転座標系の運動方程式を固有値の問題に直し、固有値の実部と重なりから安定の条件を決めること。正定値の判定が何を保証し、何を言っていないかを、変わらない量から読みとること。], fuda: "9-1, 9-5, 9-6, 7-7", back: [第5節の正定値とつり合いの安定、第6節の連立線形微分方程式と複素数の固有値、第1節の固有方程式、第7巻第7節の遠心力とコリオリ力])[
  #plan[
    (1) は $U$ の行列の固有値の符号を見ます。負の固有値の向きに玉は離れます。

    (2) では、回転座標系の式を $x$ と $y$ の成分で書き、$upright(e)^(lambda t)$ の形の解を探します。零ベクトルでない解がある条件が $lambda$ の方程式になり、実部が正の $lambda$ があるか、$lambda$ が重なるかで、離れるかどうかが決まります。

    (3) は、運動方程式に速度をかけて足すという、エネルギーの式の作り方をそのまま使います。コリオリ力は速度に垂直なので、このとき消えます。
  ]
  #solve[
    #strong[(1)]　$U$ を行列で書くと、対角の行列になります。
    $ U = 1 / 2 mat(x, y) mat(m omega_0^2, 0; 0, -m omega_0^2) mat(x; y) $
    固有値は $m omega_0^2$（$x$ の向き）と $-m omega_0^2$（$y$ の向き）です。負の固有値があるので、$U$ は正定値ではありません。$y$ の向きにずれると $U$ が下がり、玉はさらに外へ押されるので、つり合いは安定ではありません。

    力は $F_x = -partial U \/ partial x = -m omega_0^2 x$、$F_y = -partial U \/ partial y = m omega_0^2 y$ なので、運動方程式は $x'' = -omega_0^2 x$ と $y'' = omega_0^2 y$ に分かれます。位置 $(x_0, y_0)$ で静かにはなすと
    $ x = x_0 cos omega_0 t, quad y = y_0 / 2 (upright(e)^(omega_0 t) + upright(e)^(-omega_0 t)) $
    です（2つ目は、$upright(e)^(omega_0 t)$ と $upright(e)^(-omega_0 t)$ の係数を、$y(0) = y_0$、$y'(0) = 0$ から決めました）。

    $x$ の向きには行き来するだけですが、$y$ の向きには、しばらくすると $upright(e)^(omega_0 t)$ に比例して離れていきます。$y_0 = 0$ ちょうどでなければ、どんなに小さなずれでも同じです。

    #kotae[$U$ の行列の固有値の1つが $-m omega_0^2 < 0$ なので、つり合いは安定でない。\ 玉は低いほう（$y$ の向き）へ、$upright(e)^(omega_0 t)$ に比例して離れる。]

    #strong[(2)]　#strong[成分で書く]。$bold(Omega) = (0, 0, Omega)$ なので、外積を計算すると $bold(Omega) times bold(r)' = (-Omega y', Omega x', 0)$ です。したがって、コリオリ力は $2 m Omega (y', -x')$ です。遠心力は軸から遠ざかる向きで $m Omega^2 (x, y)$ です。(1) の力と合わせ、$m$ で割ると、次の2つの式になります。
    $ x'' &= 2 Omega y' + (Omega^2 - omega_0^2) x \
      y'' &= -2 Omega x' + (Omega^2 + omega_0^2) y $

    #strong[固有値の問題に直す]。速度 $x'$、$y'$ も変数に加えると、これは4つの量 $(x, y, x', y')$ の連立線形微分方程式です。固有ベクトルの向きの成分は、それぞれ $upright(e)^(lambda t)$ 倍になるだけなので、$(x, y) = upright(e)^(lambda t) (a, b)$ とおいて、$lambda$ を探します。$x' = lambda x$、$x'' = lambda^2 x$（$y$ も同じ）を入れて、すべて左辺に集めると
    $ mat(lambda^2 - Omega^2 + omega_0^2, -2 Omega lambda; 2 Omega lambda, lambda^2 - Omega^2 - omega_0^2) mat(a; b) = mat(0; 0) $
    です。$(a, b)$ が零ベクトルでないためには、行列式が0でなければなりません。$lambda^2 - Omega^2$ を1つのまとまりと見て展開すると
    $ (lambda^2 - Omega^2)^2 - omega_0^4 + 4 Omega^2 lambda^2 = 0 $
    です。$(lambda^2 - Omega^2)^2 + 4 Omega^2 lambda^2 = (lambda^2 + Omega^2)^2$ なので、きれいにまとまります。
    $ (lambda^2 + Omega^2)^2 = omega_0^4, quad "つまり" quad lambda^2 = -Omega^2 + omega_0^2 quad "または" quad lambda^2 = -Omega^2 - omega_0^2 $
    2つ目の $lambda^2$ はいつも負です。1つ目の符号で場合を分けます。

    #strong[$Omega > omega_0$ のとき]。$lambda^2$ は2つとも負で、違う値です。固有値は
    $ lambda = plus.minus ii sqrt(Omega^2 - omega_0^2), quad plus.minus ii sqrt(Omega^2 + omega_0^2) $
    の4つで、すべて違います。違う固有値の固有ベクトルは1次独立なので、4つの固有ベクトルがそろい、どんな動きも、この4つの重ね合わせになります。どの $upright(e)^(lambda t)$ も大きさが1のままで、重ね合わせの係数は、はじめの位置と速度に比例します。したがって、小さな動きは、いつまでも小さなままです。玉は離れません。

    #strong[$Omega < omega_0$ のとき]。$lambda = sqrt(omega_0^2 - Omega^2)$ が正の実数になります。この $lambda$ では、$upright(e)^(lambda t)$ に比例して限りなく大きくなる動きがあるので、玉は離れます。

    #strong[$Omega = omega_0$ のとき]。$lambda = 0$ が重なるので、実部が0でも安心できません。運動方程式は
    $ x'' = 2 Omega y', quad y'' = -2 Omega x' + 2 Omega^2 y $
    です。$y$ が一定の値 $c$ のままの動きを探すと、2つ目の式から $x' = Omega c$ で、このとき1つ目の式も両辺が0で成り立ちます。$x = Omega c t$、$y = c$ は、どんなに小さい $c$ でも、時間に比例して離れていく動きです。玉は離れます。

    #strong[数値]。条件は $Omega > omega_0 = sqrt(g \/ R)$ です。$R = 0.20$~m では
    $ omega_0 = sqrt(9.8 / 0.20) = sqrt(49) = 7.0 "rad/s" $
    で、1回転は $2 pi$~rad なので、1秒に $7.0 \/ (2 pi) approx 1.1$ 回転です。

    #kotae[離れない条件は $Omega > omega_0 = sqrt(g \/ R)$（$Omega = omega_0$ は入らない）。\ $R = 0.20$~m では $7.0$~rad/s、1秒に約1.1回転より速く回す。]

    #strong[(3)]　#strong[変わらない量]。運動エネルギーの変わり方を調べるときと同じように、(2) の1つ目の式に $x'$、2つ目の式に $y'$ をかけて足します。コリオリ力の項は $2 Omega y' x' - 2 Omega x' y' = 0$ と打ち消し合い
    $ x' x'' + y' y'' = (Omega^2 - omega_0^2) x x' + (Omega^2 + omega_0^2) y y' $
    が残ります。左辺は $(x'^2 + y'^2) \/ 2$ の、右辺の $x x'$ と $y y'$ は $x^2 \/ 2$ と $y^2 \/ 2$ の時刻での微分です。右辺を左辺に移し、$m$ をかけると、次の量の微分が0になります。
    $ E_"r" = 1 / 2 m (x'^2 + y'^2) + 1 / 2 m [(omega_0^2 - Omega^2) x^2 - (omega_0^2 + Omega^2) y^2] $
    この $E_"r"$ は、時刻がたっても変わりません。位置だけで決まる後ろの部分は、鞍の $U$ に、遠心力から来る $-m Omega^2 (x^2 + y^2) \/ 2$ を足したものです。

    #strong[位置の部分の形]。$Omega > omega_0$ では、$x^2$ の係数も $y^2$ の係数も負です。位置の部分は、真ん中がいちばん高く、どの向きにずれても下がる、「山の頂上」の形です。回っていないときの鞍の形よりも、もっと離れやすそうに見えます。

    #strong[離れない理由]。「正定値なら安定」と言えるのは、変わらない量が、0以上の運動の部分と、位置の部分の和だからです。位置の部分がどの向きにも増えるなら、その値が $E_"r"$ をこえる遠くへは、けっして行けません。

    正定値でないときは、この理由が使えません。しかし、それは「遠くへ行ってもエネルギーの式に反しない」というだけで、「必ず遠くへ行く」とは言っていません。力が位置だけで決まるなら、玉は下がる向きへ押されて離れていきます。ここには、もう1つ、速度で決まるコリオリ力があります。

    コリオリ力は速度に垂直なので、仕事をせず、$E_"r"$ の式には現れません。けれども、玉が山を下り始めると、進む向きの右へ曲げます。速くなるほど強く曲げるので、玉はやがて上りのほうへ向きを変えられ、また真ん中の近くへもどります（図2）。$Omega > omega_0$ なら、この曲げる強さが足りるのです。

    #zu([2], fig2, [$Omega = 1.2 omega_0$ で、$y$ 軸の上（赤）から静かにはなした玉の道（青）。面といっしょに回る座標系から見たもの。灰色は、$E_"r"$ の位置の部分の等高線で、真ん中がいちばん高い。橙の破線は、遠心力だけを考えて、コリオリ力を除いた場合の動き。])

    #kotae[$E_"r" = m (x'^2 + y'^2) \/ 2 + m [(omega_0^2 - Omega^2) x^2 - (omega_0^2 + Omega^2) y^2] \/ 2$ が一定。位置の部分は「山の頂上」の形。\ 正定値は安定のための十分な条件で、必要な条件ではない。仕事をしないコリオリ力が、下り始めた玉を曲げてもどす。]
  ]
  #verify(
    unit: [$g \/ R$ は (m/s²)/m $=$ 1/s² なので、$omega_0$ は $Omega$ と同じ 1/s で、大きさを比べられます。$E_"r"$ の位置の部分は kg·(1/s²)·m² $=$ J で、運動の部分とそろいます。],
    limit: [$Omega -> 0$ とすると $lambda^2 = plus.minus omega_0^2$ となり、(1) の振動（$x$ の向き）と $upright(e)^(omega_0 t)$（$y$ の向き）に戻ります。$Omega$ を上から $omega_0$ に近づけると、遅いほうの角振動数 $sqrt(Omega^2 - omega_0^2)$ が0に近づき、もどってくるまでの時間が限りなくのびて、境目につながります。],
    number: [運動方程式を短い時間のきざみで追うと、$Omega = 1.2 omega_0$ で、真ん中から 1 mm のところ（$y$ 軸の上）で静かにはなした玉は、$x$ の向きに約 6.3 mm、$y$ の向きに約 3.9 mm の範囲から出ません。],
  )
  #pitfall[
    #slip([回る座標系で、遠心力だけを加えて、コリオリ力を忘れる], [$x'' = (Omega^2 - omega_0^2) x$、$y'' = (Omega^2 + omega_0^2) y$ となり、「どんなに速く回しても離れる。速いほどひどい」という答えになります。], [平らな面（$omega_0 = 0$）の上で、床から見て止まっている玉で試します。回る座標系から見ると円を描くだけのはずですが、この式では外へ飛んでいってしまいます。])
    #slip([実部が0だから、$Omega = omega_0$ でも離れないとする], [$lambda = 0$ が重なり、$upright(e)^(lambda t)$ の重ね合わせだけでは書けない、$t$ に比例する動きが現れます。], [$x = Omega c t$、$y = c$ が運動方程式を満たします。$Omega = 7.0$~rad/s なら、$c$ が 1 mm でも、10 s 後には 7 cm 離れます。])
    #slip([(3) で、位置の部分を鞍の $U$ のままにする], [回る座標系では遠心力も仕事をするので、その分 $-m Omega^2 (x^2 + y^2) \/ 2$ が要ります。], [時刻で微分すると、$m Omega^2 (x x' + y y')$ が残って0になりません。])
  ]
  #further[
    面と玉のあいだに弱い抵抗があると、$E_"r"$ は少しずつ減ります。山の頂上のまわりで値が減るので、玉はゆっくり外へ離れていきます。電荷のない場所では、静電場から決まるポテンシャルエネルギーは、お椀の形になれず、荷電粒子を1か所に留められません（第18巻第6節「ラプラス方程式の解の性質」）。鞍の形を時間とともに変え続けて粒子を留める方法は、イオンを空中に捕まえる装置に使われています。
  ]
]
