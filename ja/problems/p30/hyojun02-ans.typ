#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：A、光、B の位置と、エネルギーの中心（緑の破線）。ずれは見やすいように大きく描いた（ε = 0.25 Mc²、D = 6 cm）。
// 上から ct = 0、ct = D/2、ct = 1.8D。A の速さ v_A = ε/(Mc² − ε) = 1/3（c 単位）、B の速さ v_B = ε/(Mc² + ε) = 1/5
#let fig-center = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 6.0
  let (va, vb) = (1 / 3, 1 / 5)
  let rows = ((0.0, 0.0, [はじめ]), (-1.25, 0.5, [光が飛んでいる]), (-2.5, 1.6, [届いたあと]))
  line((d / 2, 0.55), (d / 2, -3.0), stroke: (paint: c.green, thickness: 1pt, dash: "dashed"))
  content((d / 2, -3.05), anchor: "north", lab(size: 8pt, fill: c.green)[エネルギーの中心 $X = D \/ 2$])
  for (y, ct, tx) in rows {
    line((-4.2, y), (d + 1.6, y), stroke: (paint: c.line, thickness: 0.6pt))
    let xa = -va * ct * d
    let xb = if ct > 1 { d + vb * (ct - 1) * d } else { d }
    circle((xa, y), radius: 0.2, fill: c.blue-l, stroke: 0.8pt + c.blue)
    content((xa, y), lab(size: 8pt, fill: c.blue)[A])
    circle((xb, y), radius: 0.2, fill: c.orange-l, stroke: 0.8pt + c.orange)
    content((xb, y), lab(size: 8pt, fill: c.orange)[B])
    if ct > 0 { arr((xa - 0.25, y), (xa - 0.95, y), color: c.blue, w: 1.0pt) }
    if ct > 1 { arr((xb + 0.25, y), (xb + 0.75, y), color: c.orange, w: 1.0pt) }
    if ct > 0 and ct < 1 {
      let xs = ct * d
      line(..range(0, 41).map(i => (xs - 0.95 + 0.7 * i / 40, y + 0.09 * calc.sin(2 * calc.pi * 3 * i / 40))), stroke: (paint: c.purple, thickness: 1pt))
      arr((xs - 0.25, y), (xs, y), color: c.purple, w: 1.0pt)
      content((xs - 0.5, y + 0.16), anchor: "south-east", lab(size: 8pt, fill: c.purple)[光 $epsilon$])
    }
    content((-4.3, y), anchor: "east", lab(size: 8pt, fill: c.sub)[#tx])
  }
})

#solution([2], level: "hyojun", title: [光が運ぶ質量：エネルギーの中心は動かない], aim: [4元テンソルの保存から、エネルギーの中心が一定の速度で動くことを導き、光が質量を運ぶことを、質量の変化と中心の動きの両方で確かめること。], fuda: "30-1, 30-4, 30-6, 5-3", back: [第1節の4元テンソル、第4節の4元運動量保存、第6節の光子の4元運動量、第5巻第3節の重心])[
  #plan[
    ニュートン力学の重心は、質量の重みをつけた位置の平均でした。相対論では、光のように質量0のものも運動量を運ぶので、質量の代わりにエネルギーの重みをつけます。

    まず、$L^(mu nu)$ が粒子の動きの中で変わらないことを示します。鍵は、力を受けない粒子の位置 $x^mu$ が、$p^mu$ と同じ向きに動くことです。$L^(1 0)$ の和が一定だという式を読みかえると、中心 $X$ の動きがわかります。(4) では、同じことを、質量の変化まで計算して確かめます。
  ]
  #solve[
    #strong[(1)]　原点を共通にとっているので、$x^mu$ も $p^mu$ も4元ベクトルで、$x'^mu = Lambda^mu""_rho x^rho$、$p'^nu = Lambda^nu""_sigma p^sigma$ と変わります。
    $ L'^(mu nu) = x'^mu p'^nu - x'^nu p'^mu = Lambda^mu""_rho Lambda^nu""_sigma x^rho p^sigma - Lambda^nu""_sigma Lambda^mu""_rho x^sigma p^rho $
    2つめの項では、和をとる添字に、$p$ のほうへ $rho$、$x$ のほうへ $sigma$ の名前を選びました。係数がそろうので、まとめられます。
    $ L'^(mu nu) = Lambda^mu""_rho Lambda^nu""_sigma (x^rho p^sigma - x^sigma p^rho) = Lambda^mu""_rho Lambda^nu""_sigma L^(rho sigma) $
    これは4元テンソルの変わり方です。

    成分は、$x^1 = x$、$x^2 = y$、$x^0 = c t$、$p^0 = E \/ c$ を入れて
    $ L^(1 2) = x p_y - y p_x, quad L^(1 0) = (x E) / c - c t p_x $
    です。$L^(1 2)$ は、原点のまわりの角運動量の $z$ 成分です。
    #kotae[$L'^(mu nu) = Lambda^mu""_rho Lambda^nu""_sigma L^(rho sigma)$。$L^(1 2) = x p_y - y p_x$（角運動量の $z$ 成分）、\ $L^(1 0) = x E \/ c - c t p_x$。]

    #strong[(2)]　時間が $Delta t$ たつあいだに、粒子の位置は $(c Delta t, bold(u) Delta t)$ だけ変わります。$bold(u) = bold(p) c^2 \/ E$ を使うと
    $ Delta x^mu = (c Delta t, (bold(p) c^2) / E Delta t) = (c^2 Delta t) / E (E / c, bold(p)) = k p^mu quad (k = (c^2 Delta t) / E) $
    で、$p^mu$ に比例します。力を受けないので $p^mu$ は一定です。$L^(mu nu)$ の変化は
    $ Delta L^(mu nu) = k p^mu p^nu - k p^nu p^mu = 0 $
    で、どの成分も変わりません。質量は使っていないので、光子でも同じです。

    同じできごとで出会うときは、どの粒子の $x^mu$ も同じです。和の外へくくり出すと
    $ sum L^(mu nu) = x^mu sum p^nu - x^nu sum p^mu $
    です。4元運動量の保存から、$sum p^mu$ は出会いの前と後で同じなので、$sum L^(mu nu)$ も変わりません。
    #kotae[力を受けない粒子は $p^mu$ の向きに動くので $Delta L^(mu nu) = 0$。出会いでは $x^mu$ が共通で、\ $sum p^mu$ が保存するので、$sum L^(mu nu)$ も保存する。]

    #strong[(3)]　集まりの粒子のすべてについて、同じ時刻 $t$ での $L^(1 0)$ を足します。(2) から、この和は、時間がたっても変わりません。
    $ sum L^(1 0) = 1 / c sum E x - c t P_x = "一定" $
    $sum E x = E_"全" X$ を入れ、両辺に $c \/ E_"全"$ をかけて $X$ について解きます。$E_"全"$ と $P_x$ は保存するので、定数です。
    $ X = "定数" + (P_x c^2) / E_"全" t $
    $X$ は一定の速度 $P_x c^2 \/ E_"全"$ で動きます。運動量の和が0の系では、$X$ は動きません。
    #kotae[$X$ は一定の速度 $P_x c^2 \/ E_"全"$ で動く。]

    #strong[(4)]　光は $+x$ の向きに運動量 $epsilon \/ c$ を運びます。A と B の、あとの4元運動量の時間成分と $x$ 成分は、保存則から
    $ "A：" (M c - epsilon / c, -epsilon / c), quad "B：" (M c + epsilon / c, epsilon / c) $
    です。質量は、4元運動量の自分自身との内積で決まります。A では $p_mu p^mu = -M_A^2 c^2$ から
    $ M_A^2 c^2 = (M c - epsilon / c)^2 - epsilon^2 / c^2 = M^2 c^2 - 2 M epsilon $
    で、$epsilon^2 \/ c^2$ が打ち消し合います。B では $epsilon$ の1次の項の符号だけが逆です。
    $ M_A = M sqrt(1 - (2 epsilon) / (M c^2)), quad M_B = M sqrt(1 + (2 epsilon) / (M c^2)) $

    次に、$X$ を計算します。全エネルギーは $2 M c^2$ です。A の速度は $bold(p) c^2 \/ E$ から $-epsilon c \/ E_A$ なので、位置は $-epsilon c t \/ E_A$ です。エネルギー $E_A$ をかけると、分母が消えて $-epsilon c t$ になります。
    - 光が飛んでいるあいだ：光は $x = c t$ にいるので、$sum E x = -epsilon c t + epsilon c t + M c^2 D = M c^2 D$ です。
    - 届いたあと：B の位置は $D + (epsilon c \/ E_B)(t - D \/ c)$、エネルギーは $E_B = M c^2 + epsilon$ なので、かけると $(M c^2 + epsilon) D + epsilon c t - epsilon D = M c^2 D + epsilon c t$ です。A の分 $-epsilon c t$ を足すと、やはり $M c^2 D$ です。

    どちらも $2 M c^2$ で割ると、$X = D \/ 2$ です（図1）。
    #zu([1], fig-center, [A、B、光の動き。A は光を出して左へ、B は光を受けて右へ動く。光のエネルギーも数えた中心（緑の破線）は、ずっと動かない。ずれを見やすくするため、$epsilon = 0.25 M c^2$ として描いた。])
    #kotae[$M_A = M sqrt(1 - 2 epsilon \/ (M c^2))$、$M_B = M sqrt(1 + 2 epsilon \/ (M c^2))$。$sum E x$ はいつも $M c^2 D$ なので、$X = D \/ 2$ のまま。]

    #strong[(5)]　質量が $M$ のままなら、A の速度は $-epsilon \/ (M c)$、光を受けたあとの B の速度は $+epsilon \/ (M c)$ です。届いたあとの重心は
    $ 1 / 2 [-epsilon / (M c) t + D + epsilon / (M c) (t - D / c)] = D / 2 - (epsilon D) / (2 M c^2) $
    です。$t$ が消えるので、重心は $epsilon D \/ (2 M c^2)$ だけ A の側にずれたまま止まっています。外から何も押していないのに、はじめ止まっていた重心が別の場所へ移ったことになり、運動量の保存と食いちがいます。

    ずれをなくすには、質量の一部が、A から B へ距離 $D$ だけ運ばれていればよいことになります。運ばれた質量を $mu$ とすると、全体の質量 $2 M$ の重心は $mu D \/ (2 M)$ だけ B の側へ動きます。これがずれ $epsilon D \/ (2 M c^2)$ に等しい条件から
    $ mu = epsilon / c^2 $
    です。(4) の質量も、$epsilon$ が $M c^2$ よりずっと小さければ $M_A approx M - epsilon \/ c^2$、$M_B approx M + epsilon \/ c^2$ で、同じ量だけ減り、ふえています。1.0~MJ のときの値を求めます。
    $ epsilon / c^2 = (1.0 times 10^6) / (9.0 times 10^16) "kg" approx 1.1 times 10^(-11) "kg" $

    「光には質量がない」のほうは、まちがいではありません。光子の質量は0のままです。まちがいは、「だから A と B の質量も変わらない」のほうです。光がエネルギー $epsilon$ を A からもち去って B に届けるので、A は軽くなり、B は重くなります。「光が質量 $epsilon \/ c^2$ を運んだ」は、この結果を言いかえたものです。
    #kotae[重心が $D \/ 2$ から A の側へ $epsilon D \/ (2 M c^2)$ ずれたままになる。質量 $epsilon \/ c^2$ が\ A から B へ移ったとすれば、ずれは消える。1.0 MJ で約 $1.1 times 10^(-11)$~kg。]
  ]
  #verify(
    unit: [$L^(1 0)$ の $x E \/ c$ は m·J·s/m = J·s、$c t p_x$ は m·kg·m/s = J·s で、角運動量と同じ単位です。$P_x c^2 \/ E_"全"$ は（kg·m/s）×（m²/s²）÷ J で、m/s です。],
    limit: [どの粒子も遅いとき、$E approx m c^2$ なので、$X approx sum m x \/ sum m$ で、ふつうの重心に戻ります。速度 $P_x c^2 \/ E_"全"$ も $P_x \/ sum m$ に戻ります。],
    number: [$epsilon = 0.25 M c^2$ なら、A のエネルギーは $0.75 M c^2$、速さは $c$ の $0.25 \/ 0.75 = 1 \/ 3$ 倍です。時刻 $D \/ (2 c)$ には、A は $-D \/ 6$、光は $D \/ 2$ にいます。$sum E x$ は、B の分も入れて $0.75 times (-1 \/ 6) + 0.25 times 1 \/ 2 + 1 = 1$（$M c^2 D$ が単位）となり、はじめと同じです。],
  )
  #pitfall[
    #slip([$L^(1 0)$ で $p^0 = E \/ c$ と $x^0 = c t$ を取りちがえ、$x E - t p_x$ とする], [$x^mu p^nu$ は、位置の成分と運動量の成分の積です。時間成分には、それぞれ $c$ が、かけ算とわり算で入ります。], [$x E$ は m·J、$t p_x$ は kg·m で、単位がそろいません。])
    #slip([(4) で、光が出たあとの A の質量を $M - epsilon \/ c^2$ とする], [減ったエネルギー $epsilon$ のほかに、A は動き出して運動エネルギーをもちます。静止エネルギーの減りは $epsilon$ より大きくなります。], [$epsilon = 0.25 M c^2$ では $0.75 M$ になりますが、正しくは $sqrt(0.5) M approx 0.71 M$ です。$epsilon << M c^2$ では差が見えないので、気づけません。])
    #slip([光が飛んでいるあいだの中心を、A と B だけで計算する], [エネルギーは光ももっています。光の分を落とすと、保存しない量を調べることになります。], [光が届いた瞬間に、中心がとつぜん右へ跳びます。$epsilon = 0.25 M c^2$ なら、$0.43 D$ から $0.50 D$ への跳びです。])
  ]
  #further[
    A と B を箱の両はしの壁にすると、「箱の中で光を飛ばすだけで、箱が動く」ように見える、よく知られた問いになります。答えは、この問題と同じで、光がエネルギーを運ぶので、全体の中心は動きません。ただし箱の壁は、光が当たったことを、すぐには反対側の壁へ伝えられません。箱をかたい1つの物体として扱うと、別の食いちがいが出てきます。ここで A と B をつながなかったのは、そのためです。
  ]
]
