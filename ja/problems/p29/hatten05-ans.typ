#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：屈折率 n と角振動数の関係（模式図）。実験室の ω と、流れと一緒に動く系の ω′ = ω(1 − βn)。n(ω′) は n(ω) より小さい
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  line((-0.2, 0), (6.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 2.5), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[角振動数])
  content((0, 2.56), anchor: "south", lab(size: 8pt, fill: c.sub)[屈折率])
  let g(x) = 0.7 + 0.05 * x * x
  curve(x => (x, g(x)), 0.4, 5.5, n: 80, stroke: (paint: c.blue, thickness: 1.3pt))
  let a = 2.7
  let b = 4.4
  for (x, col, tx, ty) in ((a, c.orange, [$omega'$], [$n(omega')$]), (b, c.ink, [$omega$], [$n(omega)$])) {
    line((x, 0), (x, g(x)), stroke: dot)
    line((0, g(x)), (x, g(x)), stroke: dot)
    circle((x, g(x)), radius: 0.07, fill: col, stroke: none)
    content((x, -0.12), anchor: "north", lab(size: 8pt, fill: col, tx))
    content((-0.1, g(x)), anchor: "east", lab(size: 8pt, fill: col, ty))
  }
  content((a, -0.46), anchor: "north", lab(size: 8pt, fill: c.orange)[流れと一緒の系])
  content((b, -0.46), anchor: "north", lab(size: 8pt)[実験室])
  arr((b - 0.1, g(b) + 0.12), (a + 0.05, g(a) + 0.16), color: c.orange, w: 1pt)
})

#solution([5], level: "hatten", title: [流れる物質の中の光：色で変わる屈折率まで入れる], display: [流れる物質の中の光：\ 色で変わる屈折率まで入れる], aim: [波の角振動数と波数の変換を導き、流れる物質の中の光の、位相速度と群速度を求めること。測る系が変わると色も変わることを、屈折率に反映させること。], fuda: "29-3, 29-7, 23-7", back: [第3節のローレンツ変換、第7節の速度の合成（流れる水の中の光）とドップラー効果、第23巻の光の分散と群速度])[
  #plan[
    屈折率がわかっているのは、物質が止まっている S′ だけです。そこで、S′ での $omega'$ と $k'$ を、S の $omega$ と $k$ に直す式を先に作ります。$k x - omega t$ がどの系でも同じ値になることが、その式を決めます。

    (2) は、S′ の屈折率 $n(omega')$ を、実験室で測った $omega$ での値に直すところが要です。$omega'$ と $omega$ の差は $V$ の1次なので、無視できません。(3) は、$omega$ と $k$ を、どちらも $omega'$ の関数とみて微分します。
  ]
  #solve[
    $beta = V \/ c$、$gamma = 1 \/ sqrt(1 - beta^2)$ とします。

    #strong[(1)]　$k' x' - omega' t'$ に、ローレンツ変換 $x' = gamma (x - V t)$、$t' = gamma (t - V x \/ c^2)$ を入れ、$x$ と $t$ でまとめます。
    $ k' x' - omega' t' &= gamma k' (x - V t) - gamma omega' (t - (V x) / c^2) \
      &= gamma (k' + (V omega') / c^2) x - gamma (omega' + V k') t $
    これが、どの $x$、$t$ でも $k x - omega t$ と等しいので、$x$ と $t$ の係数がそれぞれ等しくなります。
    $ omega = gamma (omega' + V k'), quad k = gamma (k' + (V omega') / c^2) $

    $n = 1$ では $k' = omega' \/ c$ です。$omega$ の式に入れ、$gamma (1 + beta)$ を整理します。
    $ omega = gamma (1 + beta) omega' = sqrt((1 + beta) / (1 - beta)) omega' $
    S′ に止まった光源から前へ出た光を、S に止まった人が受けるときの式です。光源は、まっすぐ近づいてきます。

    #kotae[$omega = gamma (omega' + V k')$、$k = gamma (k' + V omega' \/ c^2)$。物質がなければ、まっすぐ近づく光源のドップラー効果の式。]

    #strong[(2)]　(1) の2つの式の比をとると、$gamma$ が約分されます。分母と分子を $k'$ で割り、S′ での位相速度 $omega' \/ k' = c \/ n(omega')$ を入れます。
    $ omega / k = (omega' + V k') / (k' + V omega' \/ c^2) = (c \/ n(omega') + V) / (1 + V \/ (n(omega') c)) $
    $V$ の1次まで求めます。$1 \/ (1 + epsilon) approx 1 - epsilon$ を使って展開し、$V^2$ の項を落とします。
    $ omega / k approx c / n(omega') + V (1 - 1 / n^2) $
    2つめの項は、はじめから $V$ がかかっています。その中の $n$ は、$omega$ での値でも $omega'$ での値でも、違いは $V^2$ の大きさなので、$omega$ での値 $n$ と書きました。

    1つめの項では、$n(omega')$ と $n(omega)$ の違いが、$V$ の1次で現れます。(1) から、$V$ の1次までで $omega approx omega' (1 + beta n)$ です。これを $omega'$ について解きます。
    $ omega' approx omega (1 - beta n) $
    流れと一緒に動く系では、光は少し低い角振動数で測られます。$n$ を $omega$ のまわりで1次まで展開します。
    $ n(omega') approx n + (omega' - omega) (dif n) / (dif omega) = n - beta n omega (dif n) / (dif omega) $
    逆数をとると、$n$ の減った分だけ速さが増えます。
    $ c / n(omega') approx c / n (1 + beta omega (dif n) / (dif omega)) = c / n + V omega / n (dif n) / (dif omega) $

    2つの項を合わせると、位相速度が決まります。
    $ omega / k approx c / n + V (1 - 1 / n^2 + omega / n (dif n) / (dif omega)) $

    数値を入れるために、波長での微分に直します。真空中の波長は $lambda = 2 pi c \/ omega$ で、これを $omega$ で微分すると $-2 pi c \/ omega^2 = -lambda \/ omega$ です。合成関数の微分を使うと、符号が変わります。
    $ omega (dif n) / (dif omega) = omega (dif n) / (dif lambda) (-lambda / omega) = -lambda (dif n) / (dif lambda) = 0.020 $
    $V$ にかかる数は、次のとおりです。
    $ 1 - 1 / 1.333^2 + 0.020 / 1.333 = 0.437 + 0.015 = 0.452 $
    $n$ が振動数によらないなら、最後の項がないので 0.437 倍です。屈折率が色で変わることを入れると、約3%大きくなります。

    #kotae[位相速度は $c \/ n + V [1 - 1 \/ n^2 + (omega \/ n)(upright(d) n \/ upright(d) omega)]$。\
    水では $V$ の 0.452 倍だけ速くなる。$n$ が振動数によらないとした 0.437 倍より大きい。]

    #strong[(3)]　$omega$ も $k$ も、$omega'$ の関数です。(1) の2つの式を $omega'$ で微分します。
    $ (dif omega) / (dif omega') = gamma (1 + V (dif k') / (dif omega')), quad (dif k) / (dif omega') = gamma ((dif k') / (dif omega') + V / c^2) $
    群速度は、この2つの比です。$gamma$ を約分し、分母と分子に $v'_upright(g) = upright(d) omega' \/ upright(d) k'$ をかけます。
    $ (dif omega) / (dif k) = (1 + V \/ v'_upright(g)) / (1 \/ v'_upright(g) + V \/ c^2) = (v'_upright(g) + V) / (1 + V v'_upright(g) \/ c^2) $
    近似を使わずに、速度の合成の式そのものになりました。

    位相速度は、(2) のはじめの式で、すでに同じ形になっています。S′ での位相速度を $v'_upright(p) = c \/ n(omega')$ と書くと、次のとおりです。
    $ omega / k = (v'_upright(p) + V) / (1 + V v'_upright(p) \/ c^2) $

    つまり、山の速さも、パルスの速さも、速度の合成の式に正確に従います。では、(2) の余分な項はどこから来たのでしょうか。合成の式に入れるのは、S′ で測った速さです。S′ では、光の角振動数は $omega$ ではなく $omega'$ なので、使う屈折率も $n(omega')$ です。

    流れと一緒に動く人は、光と同じ向きに動いているので、1 s に受ける山の数が、実験室の人より少なくなります。光は、少し赤い側の色として測られます。水では、角振動数が小さいほど屈折率が小さい（図2）ので、流れの中の光は $c \/ n(omega)$ より少し速く進みます。

    #zu([2], fig2, [屈折率と角振動数の関係（模式図。ずれは大きく描いた）。流れと一緒に動く系では、光の角振動数は $omega$ より小さい $omega'$ なので、使う屈折率は $n(omega')$。])

    この速さの違いが、$V omega (upright(d) n \/ upright(d) omega) \/ n$ の項です。$omega$ での屈折率をそのまま合成の式に入れると、この項が落ちて、$n$ が一定のときの答えになります。

    #kotae[群速度は $(v'_upright(g) + V) \/ (1 + V v'_upright(g) \/ c^2)$ で、位相速度も同じ形（$v'_upright(g)$ のかわりに $c \/ n(omega')$）。\
    合成に入れるのは、流れと一緒に動く系の、ずれた色 $omega'$ での速さ。$n(omega')$ と $n(omega)$ の差が、余分な項になる。]
  ]
  #verify(
    unit: [$V omega' \/ c^2$ は $("m/s") times "s"^(-1) \/ ("m/s")^2 = "m"^(-1)$ で、波数と同じです。$omega (upright(d) n \/ upright(d) omega)$ では、かけた $omega$ と、割った $upright(d) omega$ の単位が消えるので、単位のない数です。],
    limit: [$V -> 0$ では $omega = omega'$、$k = k'$ で、位相速度は $c \/ n$ に戻ります。$n = 1$ で一定なら、(2) のかっこの中は $1 - 1 + 0 = 0$ で、物質のない空間の光は、系によらず速さ $c$ です。],
    number: [近似を使わない式を、切りのよい数で確かめます。$V = 0.50 c$、$n(omega') = 1.5$ とすると、(1) から $omega \/ k = c (1 + 0.75) \/ (1.5 + 0.50) = 0.875 c$ です。速度の合成でも $(2 \/ 3 + 1 \/ 2) c \/ (1 + 1 \/ 3) = 0.875 c$ となり、一致します。],
  )
  #pitfall[
    #slip([(2) で、$c \/ n(omega)$ を速度の合成の式に入れて終わりにする], [S′ で測った光の角振動数は $omega'$ で、屈折率もその値を使います。$omega'$ と $omega$ の差は $V$ の1次なので、残す項と同じ大きさです。], [0.437 倍となり、$upright(d) n \/ upright(d) omega$ が答えに現れません。$n(omega')$ と $n$ の差が $V$ の何次かを計算すると気づけます。])
    #slip([$omega' approx omega (1 + beta n)$ と、ずれの向きを逆にする], [流れと一緒に動く人は、光と同じ向きに動くので、受ける山の数は減ります。], [最後の項の符号が逆になり、0.422 倍となります。$n$ が一定のときより小さくなるのは、赤い側ほど速いこととつじつまが合いません。])
    #slip([$omega (upright(d) n \/ upright(d) omega)$ に、$lambda (upright(d) n \/ upright(d) lambda) = -0.020$ をそのまま入れる], [波長が長いほど角振動数は小さいので、2つの微分は符号が逆です。], [これも 0.422 倍になります。上の誤りと重なると、符号が2回変わって、偶然 0.452 が出てしまうので、答えの数だけでは気づけません。2つの符号は、別々に確かめます。])
  ]
  #further[
    $omega \/ c$ と $k$ の組は、$c t$ と $x$ の組とまったく同じ式で変換されます。このような量の組は、第30巻第1節「4元ベクトル」でまとめて扱います。流れが光と逆向きなら、どの式でも $V$ を $-V$ にするだけで、位相速度は、同じ倍率だけ遅くなります。
  ]
]
