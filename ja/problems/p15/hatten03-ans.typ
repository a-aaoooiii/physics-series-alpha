#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 雲の中の流れ（どこでも H r）。右 R(t)。境目の雲と同じ時刻に同じ R・同じ密度で、H だけを変えた3つ（R₀ = 1、GM = 1/2、境目の速さ1）
#let fig1a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  circle((0, 0), radius: 1.55, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt))
  for i in range(8) {
    let a = i * 45deg + 22.5deg
    for r in (0.5, 1.0, 1.5) {
      arr((r * calc.cos(a), r * calc.sin(a)), (r * 1.42 * calc.cos(a), r * 1.42 * calc.sin(a)), color: c.orange, w: 0.9pt, s: 0.32)
    }
  }
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((0.0, -0.09), anchor: "north", lab(size: 8pt)[O])
})
// R'' = −1/(2R²)、R(0) = 1、R'(0) = v0 を小さな刻みで追う
#let track(v0, t1, n: 1200) = {
  let dt = t1 / n
  let (R, v) = (1.0, v0)
  let pts = ((0.0, 1.0),)
  for i in range(n) {
    let vm = v - dt / 2 * 0.5 / (R * R)
    R = R + dt * vm
    if R < 0.12 { break }
    v = vm - dt / 2 * 0.5 / (R * R)
    if calc.rem(i, 12) == 11 { pts.push(((i + 1) * dt, R)) }
  }
  pts
}
#let fig1b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.72
  let sy = 0.72
  xy-axes(x0: 0, x1: 6, y0: 0, y1: 4.4, sx: sx, sy: sy, xt: (), yt: (), xl: [$t$], yl: [$R$], pad: 0.3)
  let go(v0, t1, col, w, dash) = line(..track(v0, t1).map(p => (p.at(0) * sx, p.at(1) * sy)), stroke: (paint: col, thickness: w, dash: dash))
  go(1.25, 3.7, c.blue, 1.1pt, "solid")
  go(1.0, 5.6, c.red, 1.4pt, "dashed")
  go(0.7, 4.6, c.orange, 1.1pt, "solid")
  content((2.75 * sx, 4.05 * sy), anchor: "east", lab(size: 8pt, fill: c.blue)[境目より速い])
  content((4.75 * sx, 3.45 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[境目])
  content((3.4 * sx, 1.55 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[境目より遅い])
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$R_0$])
})

#solution([3], level: "hatten", title: [一様なままふくらむ雲], aim: [「密度が一様なまま」という条件を連続の式に入れて、流れの形を導くこと。1つの粒の運動を調べるだけで、雲全体の行く末を決めること。], fuda: "15-3, 15-6, 15-9, 6-2", back: [第9節の連続の式、第6節の球対称な場の発散、第3節の発散、第6巻第2節の脱出速度])[
  #plan[
    (1) は、連続の式に「密度が場所によらない」ことを入れます。すると、発散も場所によらなくなり、球対称な場の発散の式を積分すれば、$f$ の形が決まります。

    (2) では、粒が受ける重力が、球殻の定理から、粒より内側の質量だけで決まることを使います。「すべての粒が、中心からの距離の比を保ったまま動く」という動き方を考え、それがどの粒の運動方程式も満たすことを確かめます。広がり続けるかどうかは、表面の粒のエネルギーで決まります。

    (3) は、境目の条件を $R$ の微分方程式にして、変数分離で解きます。
  ]
  #solve[
    #strong[(1)]　ちりの質量は保存するので、流れの密度を $rho bold(v)$ として、連続の式が成り立ちます。$rho$ は場所によらないので、発散の外へ出せます。
    $ (dif rho) / (dif t) + rho op("div") bold(v) = 0 quad "つまり" quad op("div") bold(v) = -1 / rho (dif rho) / (dif t) $
    右辺は時刻だけで決まり、場所によりません。そこで、これを $3 a(t)$ とおきます（3 をつけるのは、あとの積分の式を簡単にするためです）。

    流れは球対称なので、球対称な場の発散の式が使えます。時刻を止めて考えると
    $ 1 / r^2 partial / (partial r) (r^2 f) = 3 a $
    です。両辺に $r^2$ をかけて $r$ で積分すると、$b(t)$ を $r$ によらない量として
    $ r^2 f = a r^3 + b quad "つまり" quad f = a r + b / r^2 $
    です。$f$ は O の近くでも有限なので $b = 0$、$f = a r$ です。

    $a$ が $H$ と同じものであることを確かめます。表面のちりの速さは $f(R, t) = a R$ で、これが表面の広がる速さ $dif R \/ upright(d) t = H R$ です。だから $a = H$ で
    $ f(r, t) = H(t) r, quad (dif rho) / (dif t) = -3 H rho $
    です。2つ目の式は、$3 a$ の決め方 $3 a = -(1 \/ rho) dif rho \/ upright(d) t$ に、$a = H$ を入れたものです。

    #kotae[$f(r, t) = H(t) r$、$dif rho \/ upright(d) t = -3 H rho$。]

    #strong[(2)]　#strong[粒が受ける重力。] 密度が一様なとき、O から距離 $r$ にある粒を考えます。球殻の定理から、粒より外側の殻は力をおよぼさず、内側の質量は、O に集まっているのと同じ力をおよぼします。内側の質量は、体積の比から $M r^3 \/ R^3$ なので、粒の加速度は、O の向きに
    $ G / r^2 dot (M r^3) / R^3 = (G M r) / R^3 $
    です。$r$ に比例するのが、ここでの要点です。

    #strong[動き方の候補。] 問題の時刻の半径を $R_0$ とし、そのとき距離 $r_0$ にいた粒の、比 $lambda = r_0 \/ R_0$ を考えます。すべての粒が、この比を保ったまま
    $ r(t) = lambda R(t) $
    と動くとしてみます。$R(t)$ は、表面の粒が重力だけを受けて動くときの半径で
    $ (dif^2 R) / (dif t^2) = -(G M) / R^2 $
    に従い、はじめの半径は $R_0$、はじめの速さは $H R_0$（$H$ は問題の時刻の値）です。この動き方が、どの粒についても正しいことを、3つに分けて確かめます。

    - はじめの条件：はじめの位置は $lambda R_0 = r_0$、はじめの速さは $lambda H R_0 = H r_0$ で、(1) の形と合っています。
    - 密度：すべての距離が同じ割合で伸びるので、密度は一様なままです。粒が追いこし合うこともありません。
    - 運動方程式：加速度は $lambda thin upright(d)^2 R \/ upright(d) t^2 = -lambda G M \/ R^2$ です。重力の式に $r = lambda R$ を入れると $-G M lambda R \/ R^3 = -lambda G M \/ R^2$ で、一致します。

    力とはじめの条件が決まれば、運動は1つに決まるので、雲は本当にこのように動きます。そのとき、どの粒の速さも $lambda dif R \/ upright(d) t = (r \/ R) dif R \/ upright(d) t = H r$ で、流れは (1) の形のままです。

    #strong[広がり続ける条件。] 表面の粒の、質量 1 kg あたりのエネルギー
    $ E = 1 / 2 ((dif R) / (dif t))^2 - (G M) / R $
    は、時間とともに変わりません。

    $E >= 0$ のとき、$(dif R \/ upright(d) t)^2 = 2 E + 2 G M \/ R$ は0になりません。はじめに広がっていれば、ずっと広がり続けます。もし、$R$ がある値 $R_1$ をこえられないとすると、広がる速さはいつも $sqrt(2 G M \/ R_1)$ 以上なので、いつかは $R_1$ をこえてしまい、つじつまが合いません。だから、限りなく広がります。

    $E < 0$ のとき、運動エネルギーは0以上なので $G M \/ R >= abs(E)$、つまり $R <= G M \/ abs(E)$ です。限りなく広がることはできません。

    そこで、条件は $E >= 0$ です。$E$ を、問題の時刻の $H$ と $rho$ で書きます。$dif R \/ upright(d) t = H R$ と $M = (4 pi \/ 3) rho R^3$ を入れると、$R^2$ が両辺から消えて、条件は次のようになります。
    $ 1 / 2 H^2 R^2 >= (4 pi G) / 3 rho R^2 quad "つまり" quad rho <= (3 H^2) / (8 pi G) $

    #strong[大きさによらない理由。] 表面の速さは $R$ に比例するので、運動エネルギーは $R^2$ に比例します。雲の質量は $R^3$ に比例するので、$G M \/ R$ も $R^2$ に比例します。雲が大きいほど、逃げる勢いも引きとめる重力も、同じ割合で強くなるので、どちらが勝つかに大きさは関係しません（図1）。

    #zu([1], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 8mm, row-gutter: 5pt, align: center + bottom,
        fig1a, fig1b,
        [速さは O からの距離に比例], [半径と時刻],
      )
    }, [左：雲の中の流れ $bold(v) = H bold(r)$。右：同じ半径 $R_0$、同じ密度で、広がる速さだけが違う3つの雲。境目（赤の破線）より遅い雲は、いったん広がってから縮む。])

    #kotae[すべての粒が $r = lambda R(t)$ と動くので、一様で、$bold(v) = H bold(r)$ のまま。限りなく広がる条件は $rho <= 3 H^2 \/ (8 pi G)$。運動エネルギーも $G M \/ R$ も $R^2$ に比例するので、大きさによらない。]

    #strong[(3)]　境目では $E = 0$ なので、$dif R \/ upright(d) t > 0$ から
    $ (dif R) / (dif t) = sqrt((2 G M) / R) $
    です。変数を分けると $sqrt(R) dif R = sqrt(2 G M) dif t$ です。$t = 0$ で $R = 0$ なので、0から積分して
    $ 2 / 3 R^(3\/2) = sqrt(2 G M) t quad "つまり" quad R = ((9 G M) / 2)^(1\/3) t^(2\/3) $
    です。$R$ は $t^(2\/3)$ に比例します。$dif R \/ upright(d) t = (2 \/ 3) R \/ t$ なので、$R$ で割って
    $ H = 2 / (3 t) $
    です。これを境目の密度の式に入れると、次のようになります。
    $ rho = (3 H^2) / (8 pi G) = 3 / (8 pi G) dot 4 / (9 t^2) = 1 / (6 pi G t^2) $

    数値を求めます。$H$ は、表面の速さを半径で割って
    $ H = (1.0 times 10^3) / (1.0 times 10^17) = 1.0 times 10^(-14) "/s" $
    です。境目の密度と、ふくらみ始めてからの時間は
    $ rho &= (3 times (1.0 times 10^(-14))^2) / (8 times 3.14 times 6.67 times 10^(-11)) approx 1.8 times 10^(-19) space "kg/m"^3 \
      t &= 2 / (3 H) = 2 / (3.0 times 10^(-14)) approx 6.7 times 10^13 "s" $
    です。時間を $3.16 times 10^7$ で割ると、およそ $2.1 times 10^6$ 年です。

    #kotae[$H = 2 \/ (3 t)$、$rho = 1 \/ (6 pi G t^2)$。\ 密度は $1.8 times 10^(-19) space "kg/m"^3$、時間は約 $2.1 times 10^6$ 年。]
  ]
  #verify(
    unit: [$H$ は (m/s)/m $=$ 1/s です。$G rho$ の単位も 1/s² なので、$H^2 \/ G$ は密度の単位 kg/m³ になります。],
    limit: [重力がない（$G -> 0$）とすると、境目の密度 $3 H^2 \/ (8 pi G)$ は限りなく大きくなり、どんな雲も広がり続けます。(3) の答えを (1) の式に入れると、$dif rho \/ upright(d) t = -2 rho \/ t$、$-3 H rho = -3 dot 2 \/ (3 t) dot rho = -2 rho \/ t$ で、一致します。],
    number: [(3) の雲の質量は $(4 pi \/ 3) rho R^3 approx 7.5 times 10^32$~kg です。表面からの脱出速度 $sqrt(2 G M \/ R)$ は $1.0 times 10^3$~m/s で、表面の広がる速さ 1.0 km/s とちょうど等しくなります。],
  )
  #pitfall[
    #slip([$op("div") (H r hat(bold(r))) = upright(d) (H r) \/ upright(d) r = H$ とする], [$r$ の向きにのびる分だけを数えて、球面の面積が広がる分を落としています。$dif rho \/ upright(d) t = -H rho$ となり、密度は $1 \/ R$ に比例して減ることになります。], [$rho R^3$ が一定にならず、質量が保存しないことで気づけます。])
    #slip([ふくらみ始めてからの時間を、$R$ を今の速さで割って $1.0 times 10^14$~s（約 $3.2 times 10^6$ 年）とする], [雲は重力で遅くなってきたので、昔はもっと速く広がっていました。], [$t = 2 \/ (3 H)$ と比べると 1.5 倍です。「ずっと同じ速さ」という仮定が、重力のある (3) では成り立たないことで気づけます。])
    #slip([境目の条件を、円軌道の速さ $H R = sqrt(G M \/ R)$ で考える], [円軌道の速さでは $E = -G M \/ (2 R) < 0$ で、まだ逃げきれません。境目の密度が $3.6 times 10^(-19) space "kg/m"^3$ と、2倍になります。], [脱出速度は、円軌道の速さの $sqrt(2)$ 倍です。「数値」の確かめで、表面の速さが脱出速度に届かないことで気づけます。])
  ]
  #further[
    $bold(v) = H bold(r)$ の流れでは、中心にいない粒（位置 $bold(r)'$）から見ても、まわりの粒の速度は $H bold(r) - H bold(r)' = H (bold(r) - bold(r)')$ で、同じ形です。どの粒も「自分のまわりが、距離に比例した速さで遠ざかる」と見ます。広がる宇宙を表す第49巻第9節「フリードマン方程式」には、(2) と同じ $3 H^2 \/ (8 pi G)$ が出てきます。
  ]
]
