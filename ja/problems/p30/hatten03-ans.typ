#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 粒子が止まって見える系 S0。光は反対の向きに同じだけ出て、運動量の和は0。右 S（粒子は右へ β = 0.6）。同じ光の運動量を変換した矢印で、和は進む向き
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 1.05
  let angs = (30, 75, 120, 165, 210, 255, 300, 345)
  let bt = 0.6
  let g = 1.25
  // 左
  content((0, 1.75), anchor: "south", lab(size: 8.5pt)[粒子が止まって見える系])
  for d in angs {
    let t = d * 1deg
    arr((0.14 * calc.cos(t), 0.14 * calc.sin(t)), (L * calc.cos(t), L * calc.sin(t)), color: c.orange, w: 1.0pt, s: 0.42)
  }
  circle((0, 0), radius: 0.1, fill: c.blue, stroke: none)
  content((0, -1.35), anchor: "north", lab(size: 8pt)[光の運動量の和は $bold(0)$])
  // 右
  let ox = 5.2
  content((ox + 0.6, 1.75), anchor: "south", lab(size: 8.5pt)[S（粒子は右へ動く）])
  for d in angs {
    let t = d * 1deg
    let px = g * (calc.cos(t) + bt) * L
    let py = calc.sin(t) * L
    let n = calc.sqrt(px * px + py * py)
    arr((ox + 0.14 * px / n, 0.14 * py / n), (ox + px, py), color: c.orange, w: 1.0pt, s: 0.42)
  }
  circle((ox, 0), radius: 0.1, fill: c.blue, stroke: none)
  content((ox + 0.6, -1.35), anchor: "north", lab(size: 8pt)[光の運動量の和は、進む向き])
})

#solution([3], level: "hatten", title: [輪を回る電子が失うエネルギー], aim: [止まって見える系で正しい式を、4元ベクトルの変換と内積で、どの慣性系でも使える形に直し、力の向きによる違いを読み取ること。], fuda: "30-1, 30-2, 30-5, 28-5", back: [第2節の4元速度、第1節の変換と内積、第5節の運動方程式と双曲線運動、第28巻第5節のラーモアの公式])[
  #plan[
    ラーモアの公式は、その瞬間に粒子が止まって見える系でなら使えます。そこで、短い固有時のあいだに出る光の4元運動量をその系で書き、S へ変換します。光の運動量の和が0であることをここで使います。

    $a_0$ は、止まって見える系を瞬間ごとに選ばないと測れない量です。4元速度の微分の内積に直せば、S のままで計算できます。あとは、円を回る場合、前へ押す場合、横へ押す場合の $a_0$ を求めて比べます。
  ]
  #solve[
    #strong[(1)]　#strong[光の4元運動量]　ある瞬間に粒子が止まって見える慣性系を $upright(S)_0$ とします。$upright(S)_0$ では粒子は遅いので、ラーモアの公式が使えます。1秒あたりに出る光のエネルギーを
    $ P_0 = (q^2 a_0^2) / (6 pi epsilon_0 c^3) $
    と書きます。粒子の時計で短い時間 $dif tau$ のあいだに出る光は、$upright(S)_0$ でエネルギー $P_0 dif tau$ をもち、運動量の和は0です。光子の4元運動量を足した和も4元ベクトルで、$upright(S)_0$ での成分は次のとおりです。
    $ ((P_0 dif tau) / c, thin 0, thin 0, thin 0) $

    #strong[S へ変換する]　S での粒子の速さを $u$ とし、進む向きに $x$ 軸をとります。$upright(S)_0$ から S への変換の時間成分は、$gamma_u times$（時間成分 $+ (u \/ c) times$ $x$ 成分）です。$x$ 成分は0なので、S で測った光のエネルギーは
    $ upright(d) E_"光" = gamma_u P_0 dif tau $
    です。いっぽう、このあいだに S で過ぎる時間は $upright(d) t = gamma_u dif tau$ です。割り算をすると、$gamma_u$ が消えます。
    $ (dif E_"光") / (dif t) = P_0 = (q^2 a_0^2) / (6 pi epsilon_0 c^3) $
    エネルギーも時間も同じ $gamma_u$ 倍になるので、1秒あたりのエネルギーは、S でも $upright(S)_0$ でも同じ値です。

    #zu([1], fig1, [短い時間に出た光の運動量の矢印。左：粒子が止まって見える系では、反対の向きどうしが打ち消し合う。右：同じ光を S で見ると（粒子の速さが $0.60 c$ の場合）、矢印は前へかたより、和は粒子の進む向きになる。])

    #strong[$a_0$ を内積で書く]　$upright(S)_0$ では、その瞬間に $U^mu = (c, 0, 0, 0)$ です。どの慣性系でも $U_mu U^mu = -c^2$ なので、固有時で微分すると
    $ U_mu (dif U^mu) / (dif tau) = 0 $
    です。$upright(S)_0$ の成分で書くと $-c (dif U^0 \/ upright(d) tau) = 0$ なので、時間成分の微分は0です。

    空間成分は $bold(U) = gamma_u bold(u)$ です。時間成分 $U^0 = gamma_u c$ の微分が0なので、この瞬間には $gamma_u$ は変わらず1のままです。また、$gamma_u = 1$ なので $dif tau$ は $dif t$ と同じです。したがって、空間成分の微分は、$upright(S)_0$ で測った加速度そのものです。

    つまり、$upright(S)_0$ で $dif U^mu \/ upright(d) tau$ は $(0, bold(a)_0)$ で、自分自身との内積は $a_0^2$ です。内積はどの慣性系でも同じなので、S の成分で計算してもかまいません。
    $ a_0^2 = (dif U_mu) / (dif tau) (dif U^mu) / (dif tau) $

    #kotae[1秒あたり $q^2 a_0^2 \/ (6 pi epsilon_0 c^3)$（粒子が止まって見える系と同じ値）。\ $a_0^2 = (dif U_mu \/ upright(d) tau)(dif U^mu \/ upright(d) tau)$。]

    #strong[(2)]　#strong[$a_0$]　S での4元速度は $U^mu = gamma_u (c, bold(u))$ です。円運動では速さが一定なので、$gamma_u$ は変わりません。$dif t \/ upright(d) tau = gamma_u$ を使うと
    $ (dif U^mu) / (dif tau) = gamma_u dif / (dif t) (gamma_u c, thin gamma_u bold(u)) = (0, thin gamma_u^2 bold(a)) $
    です。$bold(a)$ は S で測った加速度で、大きさは $u^2 \/ r$ です。内積をとって平方根にすると、$a_0 = gamma_u^2 u^2 \/ r$ です。

    #strong[1周で失うエネルギー]　1周の時間 $2 pi r \/ u$ をかけます。
    $ W = (q^2) / (6 pi epsilon_0 c^3) dot (gamma_u^4 u^4) / r^2 dot (2 pi r) / u = (q^2 gamma_u^4 beta^3) / (3 epsilon_0 r) $

    #strong[数値]　どちらの粒子も光とほとんど同じ速さなので、$beta = 1$ とします。$q = e$ のとき、$W$ を J で求めて $e$ で割ると eV の値になります。
    $ W / e = e / (3 epsilon_0 r) gamma_u^4, quad e / (3 epsilon_0 r) = (1.60 times 10^(-19)) / (3 times 8.85 times 10^(-12) times 3000) = 2.009 times 10^(-12) "V" $
    $gamma_u$ は、エネルギーを静止エネルギーで割った値です。
    #align(center, table(columns: 4, align: center + horizon, inset: (x: 9pt, y: 4pt), stroke: 0.5pt + c.line,
      [], [$gamma_u$], [$gamma_u^4$], [1周で失うエネルギー],
      [電子（100~GeV）], [$1.957 times 10^5$], [$1.467 times 10^21$], [$2.9 times 10^9$~eV],
      [陽子（7.0~TeV）], [$7.46 times 10^3$], [$3.10 times 10^15$], [$6.2 times 10^3$~eV],
    ))

    電子は、1周で、もっているエネルギーの2.9%を失います。陽子は、70倍のエネルギーをもちながら、失うのは約47万分の1です。

    #kotae[$W = q^2 gamma_u^4 beta^3 \/ (3 epsilon_0 r)$。電子は $2.9 times 10^9$~eV（2.9~GeV）、陽子は $6.2 times 10^3$~eV（6.2~keV）。]

    #strong[(3)]　#strong[前へ押すとき]　進む向きを $x$ とします。運動方程式 $dif p \/ upright(d) t = F$ と、仕事率の式 $dif E \/ upright(d) t = F u$ を使います。$p = m U^1$、$E \/ c = m U^0$ なので
    $ (dif U^1) / (dif tau) = gamma_u F / m, quad (dif U^0) / (dif tau) = gamma_u F / m u / c $
    です。内積では、時間成分の2乗にマイナスがつきます。
    $ a_0^2 = gamma_u^2 (F / m)^2 (1 - u^2 / c^2) = (F / m)^2 $
    $a_0 = F \/ m$ で、どんなに速くなっても変わりません。双曲線運動で、乗っている人が感じる加速度がいつも $F \/ m$ であることと同じです。

    #strong[横へ押すとき]　力は仕事をしないので $dif U^0 \/ upright(d) tau = 0$ です。空間成分は大きさ $gamma_u F \/ m$ なので、$a_0 = gamma_u F \/ m$ です。1秒あたりに出す光のエネルギーは $a_0^2$ に比例するので、同じ大きさの力でも、前へ押すときの $gamma_u^2$ 倍になります。

    #strong[数値]　$F \/ m = 1.6 times 10^(-12) \/ (9.11 times 10^(-31)) = 1.76 times 10^18 space "m/s"^2$ です。前へ押すとき、1秒あたりに失うエネルギーは
    $ ((1.60 times 10^(-19))^2 times (1.76 times 10^18)^2) / (6 pi times 8.85 times 10^(-12) times (3.0 times 10^8)^3) "W" = 1.8 times 10^(-17) "W" $
    です。力からもらうエネルギーは、1秒あたり $F u approx F c = 4.8 times 10^(-4)$~W です。失うのは、その $3.7 times 10^(-14)$ 倍で、まったく問題になりません。横へ押すときは、$gamma_u^2 = 3.83 times 10^10$ をかけて $6.7 times 10^(-7)$~W です。

    #strong[どちらが向いているか]　失うエネルギーの点では、まっすぐな装置です。前へ押す力は、もらったエネルギーのほとんど全部を電子に残します。輪では、曲げるための横向きの力が、エネルギーを増やさないのに、光だけを出させます。そのかわり、まっすぐな装置では、同じ場所を1回しか通れないので、長い装置が要ります。

    #strong[輪のままなら]　1周で失う割合は、$W$ をエネルギー $gamma_u m c^2$ で割ったものです。$beta = 1$ として
    $ W / (gamma_u m c^2) = (q^2) / (3 epsilon_0 m c^2) dot gamma_u^3 / r $
    なので、エネルギーの3乗に比例し、半径に反比例します。エネルギーを2倍にして割合を保つには、半径を $2^3 = 8$ 倍（24~km）にします。

    #kotae[前へ押すと $1.8 times 10^(-17)$~W（もらうエネルギーの $3.7 times 10^(-14)$ 倍）、横へ押すと $gamma_u^2$ 倍の $6.7 times 10^(-7)$~W。高いエネルギーの電子には、まっすぐな装置が向く。輪のままなら、半径を8倍にする。]
  ]
  #verify(
    unit: [$q^2 \/ (epsilon_0 r)$ は、2つの電荷の静電ポテンシャルエネルギーと同じ形で、J です。$gamma_u$ と $beta$ には単位がないので、$W$ は J です。],
    limit: [$u << c$ では $gamma_u -> 1$、$a_0 -> u^2 \/ r$ で、(2) の $W$ は、ラーモアの公式の電力に1周の時間 $2 pi r \/ u$ をかけた $q^2 beta^3 \/ (3 epsilon_0 r)$ に戻ります。],
    number: [(2) の電子を輪に保つ力は、ほぼ $E \/ r$ です。$E = 1.6 times 10^(-8)$~J、$r = 3000$~m から $5.33 times 10^(-12)$~N で、(3) の横向きの力の3.33倍です。(3) の値を $3.33^2$ 倍した約 $7.5 times 10^(-6)$~W に、1周の時間 $6.3 times 10^(-5)$~s をかけると $4.7 times 10^(-10)$~J $= 2.9$~GeV で、(2) と一致します。],
  )
  #pitfall[
    #slip([S で測った加速度 $u^2 \/ r$ を、そのままラーモアの公式に入れる], [ラーモアの公式は、遅い電荷の式です。使えるのは、止まって見える系で測った $a_0$ だけです。], [電子の $W$ が $2.0 times 10^(-12)$~eV になります。輪のエネルギーをいくら上げても、失うエネルギーが変わらないことになり、おかしいと気づけます。])
    #slip([S では時間が $gamma_u$ 倍にのびるから、1秒あたりのエネルギーは $1 \/ gamma_u$ 倍になるとする], [光のエネルギーも $gamma_u$ 倍になることを忘れています。], [電子の $W$ が $1.5 times 10^4$~eV になります。(1) で、光の4元運動量の時間成分も変換したかを見直すと気づけます。])
    #slip([前へ押すとき、$a_0^2$ の時間成分のマイナスを落とす], [内積の時間成分にはマイナスがつきます。], [かっこの中が $1 + u^2 \/ c^2$ になり、失うエネルギーは約 $1.3 times 10^(-6)$~W と、$2 gamma_u^2$ 倍近くになります。一定の力で前へ押すとき、乗っている人の感じる加速度が一定であることと合わないので、気づけます。])
  ]
  #further[
    輪を回る電子が出す光は、図1の右の矢印のように、進む向きに集まります。電子が速いほど細く集まるので、この光を X線の強い光源として使う施設があります。失われるエネルギーが、ここでは役に立ちます。
  ]
]
