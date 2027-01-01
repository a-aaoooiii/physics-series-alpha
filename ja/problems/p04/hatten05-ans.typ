#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：γ = 0.2 ω0 のときの玉の道（静かにはなす）。左 Ω = 0.5 ω0、右 Ω = 1.5 ω0。
// Z = C1 e^{λ1 t} + C2 e^{λ2 t}（ω0 = 1 の単位。λ と C の値は検算で確かめた）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let pos(l1, l2, c1, c2, t) = {
    let term(l, cc) = {
      let e = calc.exp(l.at(0) * t)
      let co = calc.cos(l.at(1) * t)
      let si = calc.sin(l.at(1) * t)
      (e * (cc.at(0) * co - cc.at(1) * si), e * (cc.at(0) * si + cc.at(1) * co))
    }
    let a = term(l1, c1)
    let b = term(l2, c2)
    (a.at(0) + b.at(0), a.at(1) + b.at(1))
  }
  let one(ox, l1, l2, c1, c2, T, col, title) = {
    let k = 1.3
    line((ox - 1.7, 0), (ox + 1.8, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -1.45), (ox, 1.5), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 1.86, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    content((ox, 1.56), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
    let P(t) = { let p = pos(l1, l2, c1, c2, t); (ox + k * p.at(0), k * p.at(1)) }
    line(..range(501).map(i => P(T * i / 500)), stroke: (paint: col, thickness: 1pt))
    circle(P(0), radius: 0.08, fill: c.blue, stroke: none)
    let (a, b) = (P(T - 0.05), P(T))
    arr(a, b, color: col, w: 1pt, s: 0.6)
    content((ox, -1.55), anchor: "north", lab(size: 8.5pt, fill: col, title))
  }
  one(0, (-0.0498119, 0.9962524), (-0.1501881, -0.9962524), (0.5025219, -0.0500610), (0.4974781, 0.0500610), 36, c.blue, [$Omega = 0.5 omega_0$：しずまる])
  one(5.6, (0.0490912, 1.0060955), (-0.2490912, -1.0060955), (0.1775222, -0.0170202), (0.1724778, 0.0170202), 36, c.orange, [$Omega = 1.5 omega_0$：育つ])
})

#solution([5], level: "hatten", title: [回る風は、ゆれを育てるか、しずめるか], aim: [保存力でない力が、1周ごとにエネルギーを出し入れすることを仕事率で読み、同じ運動を複素数の式で解いて、ゆれが育つ・しずまるの境目を決めること。], fuda: "4-5, 4-10, 4-11, 3-6", back: [第11節の、運動方程式に速度をかける計算と仕事率、第10節の保存力の条件、第5節の成分に分けた運動方程式、第3巻第6節の特性方程式])[
  #plan[
    (1) は、運動方程式と速度の内積をとります。もどす力の分は $E$ の変化に入るので、右辺には空気の力の仕事率だけが残ります。

    (2) では、$x$ の式に $y$ が、$y$ の式に $x$ が入って、別々には解けません。$Z = x + ii y$ とおくと1つの式にまとまり、$upright(e)^(lambda t)$ の代入で2次方程式になります。知りたいのは $lambda$ の実部の符号なので、平方根を書かずに、実部だけの式で大小を比べます。

    (3) では、小さい量を捨てて $lambda$ を近似し、(1) のエネルギーの式と照らします。
  ]
  #solve[
    #strong[(1)]　運動方程式は、次のとおりです。
    $ m (dif bold(v)) / (dif t) = -k bold(r) - b bold(v) + b Omega (-y, x) $
    両辺と $bold(v)$ の内積をとります。左辺は $(1 \/ 2) m abs(bold(v))^2$ の変わる速さです。$-k bold(r) dot bold(v)$ は $(1 \/ 2) k abs(bold(r))^2$ の変わる速さにマイナスをつけたものなので、左辺へ移すと
    $ (dif E) / (dif t) = -b abs(bold(v))^2 + b Omega (-y, x) dot bold(v) = -b (v_x^2 + v_y^2) + b Omega (x v_y - y v_x) $
    です。第1項は抵抗が $E$ を減らす分、第2項は風が押してする仕事の分です。

    玉が半径 $R$ の円に沿って、反時計回りに角速度 $omega$ で動く瞬間の速度は、$bold(v) = omega (-y, x)$ です。$x^2 + y^2 = R^2$ なので、$abs(bold(v))^2 = omega^2 R^2$、$(-y, x) dot bold(v) = omega R^2$ です。したがって
    $ (dif E) / (dif t) = -b omega^2 R^2 + b Omega omega R^2 = b R^2 omega (Omega - omega) $
    です。$omega > 0$ なので、$E$ が増えるのは $omega < Omega$、つまり玉が風より遅く回っているときです。

    次に、1周するときの仕事を考えます。もどす力 $-k bold(r)$ は保存力なので、その仕事は0です。いっぽう、風が押す力を $bold(F) = b Omega (-y, x)$ とすると、成分の偏微分は
    $ (partial F_x) / (partial y) = -b Omega, quad (partial F_y) / (partial x) = b Omega $
    で、2つが等しくないので、保存力ではありません。この力は、円の上ではいつも反時計回りの接線の向きで、大きさが $b Omega R$ です。反時計回りに1周するあいだの仕事は $b Omega R times 2 pi R = 2 pi b Omega R^2$ で、0になりません。

    つまり、玉は1周するたびに、回る空気からエネルギーを受け取ります。空気を回し続けている装置が、そのエネルギーの出どころです。

    #kotae[$dif E \/ upright(d) t = -b (v_x^2 + v_y^2) + b Omega (x v_y - y v_x)$。円に沿う瞬間は $b R^2 omega (Omega - omega)$ なので、$0 < omega < Omega$ のとき増える。\ 風が押す力は保存力でなく、1周で $2 pi b Omega R^2$ の仕事をするから、もとの位置にもどっても $E$ が変わる。]

    #strong[(2)]　運動方程式を $m$ で割って、成分に分けます。
    $ (dif^2 x) / (dif t^2) = -omega_0^2 x - gamma (dif x) / (dif t) - gamma Omega y, quad (dif^2 y) / (dif t^2) = -omega_0^2 y - gamma (dif y) / (dif t) + gamma Omega x $
    2つ目の式を $ii$ 倍して、1つ目に足します。最後の項は $-y + ii x = ii (x + ii y) = ii Z$ とまとまるので
    $ (dif^2 Z) / (dif t^2) + gamma (dif Z) / (dif t) + (omega_0^2 - ii gamma Omega) Z = 0 $
    です。$Z = upright(e)^(lambda t)$ を代入すると、$lambda$ の2次方程式になります（左の式）。平方の形に直すと、右の式になります。
    $ lambda^2 + gamma lambda + omega_0^2 - ii gamma Omega = 0, quad (lambda + gamma / 2)^2 = gamma^2 / 4 - omega_0^2 + ii gamma Omega $

    $A$、$B$ を実数として $lambda + gamma \/ 2 = (A + ii B) \/ 2$ とおきます。左の2乗は $(A^2 - B^2) \/ 4 + ii A B \/ 2$ なので、実部と虚部を比べて
    $ A^2 - B^2 = gamma^2 - 4 omega_0^2, quad A B = 2 gamma Omega $
    です。$A B > 0$ なので、$A$ と $B$ は同じ符号です。どちらも正の組を $(A, B)$ とすると、もう1つの解は、符号を両方変えた $(-A, -B)$ です。したがって
    $ lambda_1 = (A - gamma) / 2 + (ii B) / 2, quad lambda_2 = -(A + gamma) / 2 - (ii B) / 2 $
    です。$lambda_1 != lambda_2$ なので、一般解は $Z = C_1 upright(e)^(lambda_1 t) + C_2 upright(e)^(lambda_2 t)$ です。複素数の定数 $C_1$、$C_2$ は、はじめの位置と速度で決まります。

    オイラーの公式から、$upright(e)^(ii B t \/ 2)$ をかけることは、平面の上で角 $B t \/ 2$ だけ反時計回りに回すことです。そこで、2つの項の意味が読めます。
    - $C_1 upright(e)^(lambda_1 t)$：角速度 $B \/ 2$ で反時計回りに回り、半径が $upright(e)^((A - gamma) t \/ 2)$ に比例して変わる部分
    - $C_2 upright(e)^(lambda_2 t)$：角速度 $B \/ 2$ で時計回りに回り、半径が $upright(e)^(-(A + gamma) t \/ 2)$ に比例して縮む部分

    2つ目は、いつも消えていきます。だから、どう動き出しても原点へもどるのは、1つ目も縮む $A < gamma$ のときです。$A$ と $gamma$ の大小を調べるために、$B = 2 gamma Omega \/ A$ を入れて $B$ を消します。
    $ A^2 - (4 gamma^2 Omega^2) / A^2 = gamma^2 - 4 omega_0^2 $
    左辺を $G(A)$ とおきます。$A > 0$ では、$A$ が大きいほど $A^2$ は大きく、引く数は小さくなるので、$G(A)$ は増え続けます。そこで、$A$ と $gamma$ の大小は、$G(A)$ と $G(gamma)$ の大小と同じです。
    $ G(A) = gamma^2 - 4 omega_0^2, quad G(gamma) = gamma^2 - 4 Omega^2 $
    2つを比べると、$A < gamma$ となるのは $omega_0^2 > Omega^2$、つまり $Omega < omega_0$ のときです。

    $Omega > omega_0$ のときは $A > gamma$ で、1つ目の部分の半径が大きくなり続けます。時計回りの部分は消えるので、玉は、反時計回りに回りながら、半径が $upright(e)^((A - gamma) t \/ 2)$ に比例して大きくなる、うずまきの運動に近づきます。半径は、同じ時間がたつごとに同じ倍率で大きくなります（図2の右。$C_1$ がちょうど0になる特別な動き出しだけは別です）。境目の $Omega = omega_0$ では $A = gamma$、$B = 2 omega_0$ で、半径の変わらない円運動に近づきます。

    #zu([2], fig2, [静かにはなした玉の道を真上から見た図（青い点が出発点。$gamma = 0.2 omega_0$ の場合）。左：風が遅いと原点へもどる。右：風が速いと、反時計回りのうずまきになる。])

    #kotae[$Z'' + gamma Z' + (omega_0^2 - ii gamma Omega) Z = 0$（$'$ は時刻での微分）。\ どう動き出しても原点へもどるのは $Omega < omega_0$ のとき。$Omega > omega_0$ では、反時計回りに回りながら、半径が時間の指数関数で大きくなる、うずまきの運動に近づく。]

    #strong[(3)]　$A^2 - B^2 = gamma^2 - 4 omega_0^2$ と $A B = 2 gamma Omega$ を、$gamma$ の1次まで解きます。(2) と同じ $G$ を使うと
    $ G((gamma Omega) / omega_0) = (gamma^2 Omega^2) / omega_0^2 - 4 omega_0^2 $
    です。(2) で求めた $G(A) = gamma^2 - 4 omega_0^2$、$G(gamma) = gamma^2 - 4 Omega^2$ と大小を比べると、$Omega > omega_0$ のときは
    $ G(gamma) < G(A) < G((gamma Omega) / omega_0) $
    で、$Omega < omega_0$ のときは不等号の向きがすべて逆です。$G$ は増え続ける関数なので、$A$ は、いつも $gamma$ と $gamma Omega \/ omega_0$ のあいだにあります。$Omega$ は $omega_0$ と同じくらいなので、$A$ は $gamma$ と同じくらい小さい量です。

    すると $B^2 = 4 omega_0^2 + (A^2 - gamma^2)$ のかっこの中は、小さい量の2乗なので、1次までの近似では捨てられます。よって
    $ B approx 2 omega_0, quad A = (2 gamma Omega) / B approx (gamma Omega) / omega_0 $
    です。どちらの部分も、角速度はほぼ $omega_0$ です。半径の変わる割合は、次のようになります。
    $ sigma_"反時計" = (A - gamma) / 2 approx gamma / 2 (Omega / omega_0 - 1), quad sigma_"時計" = -(A + gamma) / 2 approx -gamma / 2 (Omega / omega_0 + 1) $

    #strong[エネルギーで確かめます。]反時計回りの部分だけの運動は、ほぼ、半径 $R$、角速度 $omega_0$ の円運動です。$m omega_0^2 = k$ なので、エネルギーは
    $ E = 1 / 2 m R^2 omega_0^2 + 1 / 2 k R^2 = k R^2 $
    です。(1) の式で $omega = omega_0$ とし、$b \/ k = gamma \/ omega_0^2$ を使うと
    $ 1 / E (dif E) / (dif t) = (b R^2 omega_0 (Omega - omega_0)) / (k R^2) = gamma (Omega / omega_0 - 1) $
    です。$E$ は $R^2$ に比例するので、$R$ が $upright(e)^(sigma t)$ に比例すれば、$E$ は $upright(e)^(2 sigma t)$ に比例します。上の割合の半分が $sigma$ で、$sigma_"反時計"$ と一致します。

    数値では $omega_0 = sqrt(10 \/ 0.10) = 10$~rad/s、$gamma = 0.020 \/ 0.10 = 0.20$~/s です。
    $ sigma_"反時計" approx 0.10 times (1.5 - 1) = 0.050 "/s", quad sigma_"時計" approx -0.10 times (1.5 + 1) = -0.25 "/s" $
    $upright(e)$ 倍になる時間は $1 \/ 0.050 = 20$~s、$1 \/ upright(e)$ 倍になる時間は $1 \/ 0.25 = 4.0$~s です。静かにはなした玉の道は、はじめの 10 s ほどで反時計回りの円に近づき、そのあと、ゆっくり大きくなります。時計回りの部分は、10 s たつと、反時計回りの部分の約 $1 \/ 20$ です。

    #kotae[反時計回りは $sigma approx (gamma \/ 2)(Omega \/ omega_0 - 1)$、時計回りは $sigma approx -(gamma \/ 2)(Omega \/ omega_0 + 1)$。\ 数値では、反時計回りの部分が $upright(e)$ 倍になるのに 20 s、時計回りの部分が $1 \/ upright(e)$ 倍になるのに 4.0 s。]
  ]
  #verify(
    unit: [$b$ の単位は N ÷ (m/s) = kg/s なので、$gamma = b \/ m$ は 1/s です。$Omega \/ omega_0$ は単位のない数で、$sigma$ は 1/s になり、$sigma t$ に単位が残りません。$b R^2 omega (Omega - omega)$ は kg/s × m² × 1/s² = J/s で、仕事率です。],
    limit: [風がないとき（$Omega -> 0$）は、どちらの $sigma$ も $-gamma \/ 2$ になります。これは、弱い抵抗を受ける減衰振動の振れ幅 $upright(e)^(-gamma t \/ 2)$ と同じで、知っている結果に戻ります。],
    number: [2次方程式の解と係数の関係から、$lambda_1 + lambda_2 = -gamma$ のはずです。虚部は打ち消し合い、実部の和は $0.050 - 0.25 = -0.20$~/s で、$-gamma$ と一致します。],
  )
  #pitfall[
    - 風が回っていれば、どんなに遅い風でもゆれが育つとする誤り：玉は、ほぼ角速度 $omega_0$ で回ります。風がそれより遅ければ、玉にとって風は向かい風です。$Omega = 5$~rad/s では $sigma_"反時計" approx -0.050$~/s で、しずまります。(1) の $omega (Omega - omega)$ の符号で気づけます。
    - エネルギーの増える割合を、そのまま半径の増える割合とする誤り：数値では 0.10 /s となり、$upright(e)$ 倍になる時間が 10 s になってしまいます。$E$ が半径の2乗に比例することと、(2) の $lambda_1$ の実部 0.050 /s に合わないことで気づけます。
    - $Z$ の式の $-ii gamma Omega$ の符号を逆にする誤り：$ii (x + ii y) = -y + ii x$ を取りちがえると、育つのが時計回りの部分になります。風と逆向きに回る玉にはいつも向かい風なので、そちらが育つはずはないことで気づけます。
  ]
  #further[
    ゆれが大きくなると、空気の力も棒の力も比例の形からずれるので、いつまでも育つわけではありません。育つゆれが決まった大きさに落ち着くしくみは、第61巻第3節「リミットサイクル」で扱います。$x$ と $y$ の結びついた式を行列で解く方法は、第9巻第6節「連立微分方程式と行列」で扱います。
  ]
]
