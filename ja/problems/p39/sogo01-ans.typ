#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

#let ch(q) = (calc.exp(q) + calc.exp(-q)) / 2
#let sh(q) = (calc.exp(q) - calc.exp(-q)) / 2

// 図1：帯の底（u = 1.3068。各区間で cosh κ(x − まんなか)）と上の端（w = 2.5747。各区間で sin k(x − まんなか)、区間ごとに符号が逆）。
// 原子の位置を黒い丸で示す。原子での値を1にそろえた。
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.0
  let sy = 0.72
  let st = (paint: c.sub, thickness: 0.5pt)
  for (oy, bottom, col, ttl) in ((0, true, c.blue, [底（$K a = 0$、$-0.72$~eV）]), (-2.2, false, c.orange, [上の端（$K a = pi$、2.8 eV）])) {
    line((-0.55 * sx, oy), (5.6 * sx, oy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((5.6 * sx + 0.06, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    for i in range(6) {
      line((i * sx, oy), (i * sx, oy + (if bottom or calc.rem(i, 2) == 0 { 1 } else { -1 }) * sy), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
    }
    let f(x) = {
      let n = calc.floor(x)
      let z = x - n - 0.5
      if bottom { ch(1.3068 * z) / ch(0.6534) } else { (if calc.rem(n + 20, 2) == 0 { -1 } else { 1 }) * calc.sin(2.5747 * z) / calc.sin(1.28735) }
    }
    line(..range(0, 601).map(i => { let x = -0.45 + 5.9 * i / 600; (x * sx, oy + f(x) * sy) }), stroke: 1.4pt + col)
    for i in range(6) { circle((i * sx, oy), radius: 0.085, fill: c.ink, stroke: none) }
    content((-0.75 * sx, oy + (if bottom { 1.18 } else { 1.18 }) * sy), anchor: "south-west", lab(size: 8pt, fill: col, ttl))
  }
  content((0 * sx, -0.16), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
  content((1 * sx, -0.16), anchor: "north", lab(size: 8pt, fill: c.sub)[$a$])
  content((2 * sx, -0.16), anchor: "north", lab(size: 8pt, fill: c.sub)[$2 a$])
})

// 図2：20個のデルタ関数の列の、下から3つの状態の |φ|²（正確に解いた値）。κ0 = 2.5 /nm、a = 0.30 nm。
// エネルギー −0.714180、−0.688071、−0.644632 eV（checks の値）から、左の端の原子で値1、傾き κ として右へつなぐ。
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.55
  let sy = 0.95
  let st = (paint: c.sub, thickness: 0.5pt)
  for (oy, e, n) in ((0, 0.7141798552628092, 1), (-1.45, 0.6880713095803078, 2), (-2.9, 0.6446317771213222, 3)) {
    let q = calc.sqrt(e / 0.0381)
    let vals = ()
    let f = 1.0
    let d = q
    for i in range(8) { let x = -0.8 + 0.1 * i; vals.push((x, calc.exp(q * x))) }
    for j in range(20) {
      d = d - 5.0 * f
      if j < 19 {
        for i in range(12) { let z = 0.3 * i / 12; vals.push((0.3 * j + z, f * ch(q * z) + d * sh(q * z) / q)) }
        let (cc, ss) = (ch(q * 0.3), sh(q * 0.3))
        let g = f * cc + d * ss / q
        d = f * q * ss + d * cc
        f = g
      }
    }
    for i in range(9) { let z = 0.1 * i; vals.push((5.7 + z, f * calc.exp(-q * z))) }
    let mx = calc.max(..vals.map(p => p.at(1) * p.at(1)))
    line((-0.95 * sx, oy), (6.75 * sx, oy), stroke: st)
    line(..vals.map(p => (p.at(0) * sx, oy + p.at(1) * p.at(1) / mx * sy)), stroke: 1.1pt + c.blue)
    for j in range(20) { circle((0.3 * j * sx, oy), radius: 0.045, fill: c.ink, stroke: none) }
    content((-1.05 * sx, oy + 0.35 * sy), anchor: "east", lab(size: 8pt, fill: c.blue)[$n = #n$])
  }
  line((2.85 * sx, -3.0), (2.85 * sx, 1.05 * sy), stroke: (paint: c.red, thickness: 0.6pt, dash: "dashed"))
  content((2.85 * sx, 1.08 * sy), anchor: "south", lab(size: 8pt, fill: c.red)[列のまんなか])
})

#solution([1], level: "sogo", title: [原子を1つずつ並べて、電子の帯をのぞく], aim: [しみ出し・トンネル効果・振動子・束縛状態・節・帯・不確定性関係を、1つの実験を読むために順に使うこと。1個の原子の準位から、列の帯と有限の列の準位までをつなぐこと。], fuda: "39", back: [第1節のしみ出し、第2節の厚い壁の式、第5節の零点エネルギー、第3・6節の束縛状態、第7節の帯の条件、第4節の節定理、第8節の閉じこめの見積もり])[
  #plan[
    (1)〜(3) は針の性能です。壁の中の減り方の定数 $kappa_upright(s)$ から電流の敏感さを出し、つかんだ原子のゆれの大きさとくらべます。

    (4)〜(6) は列の電子です。1個の原子をデルタ関数におきかえて $kappa_0$ を求め、それを帯の条件に入れます。$K a = 0$ と $pi$ では、半分の角の公式で条件が短くなります。

    (7) は節の数とパリティで状態を見分け、列を1つの長い井戸とみなします。(8) は、狭く閉じこめたときの運動エネルギーと、広がったときのエネルギーをくらべます。
  ]
  #solve[
    #strong[(1)]　エネルギーがポテンシャルエネルギーより $3.81$~eV 低い場所では、$phi'' = kappa_upright(s)^2 phi$ で、$kappa_upright(s)^2 = (2 m \/ ℏ^2) times 3.81$~eV です。$ℏ^2 \/ (2 m) = 0.0381 space "eV·nm"^2$ で割ると
    $ kappa_upright(s) = sqrt(3.81 / 0.0381) space "nm"^(-1) = sqrt(100) space "nm"^(-1) = 10 space "nm"^(-1) $
    です。確率密度は $abs(phi)^2 prop ee^(-2 kappa_upright(s) z)$ なので、$1 \/ ee$ になる深さは $1 \/ (2 kappa_upright(s)) = 0.050$~nm です。原子の大きさの半分もありません。

    #kotae[$kappa_upright(s) = 10 space "nm"^(-1)$、確率密度が $1 \/ ee$ になる深さは 0.050 nm。]

    #strong[(2)]　厚い壁の透過率は、厚さを $z$ として $ee^(-2 kappa_upright(s) z)$ に比例し、前の係数は厚さによりません。針を $Delta z = 0.10$~nm 遠ざけると、電流は
    $ ee^(-2 kappa_upright(s) Delta z) = ee^(-2 times 10 times 0.10) = ee^(-2) approx 0.14 $
    倍になります。電流が 1.02 倍になる高さの差は、$ee^(2 kappa_upright(s) Delta z) = 1.02$ の両辺の自然対数をとって
    $ Delta z = (ln 1.02) / (2 kappa_upright(s)) = 0.020 / 20 "nm" = 0.0010 "nm" = 1.0 "pm" $
    です。原子の間隔の300分の1の高さの違いを見分けられます。

    #kotae[電流は約 0.14 倍。針の高さは約 1.0 pm まで決められる。]

    #strong[(3)]　ばねにつながれた原子のエネルギーは $(n + 1 \/ 2) ℏ omega$ です。間隔は
    $ ℏ omega = (1.055 times 10^(-34) times 1.0 times 10^13) / (1.60 times 10^(-19)) "eV" approx 6.6 times 10^(-3) "eV" $
    です。5.0 K では $k_upright(B) T = 4.3 times 10^(-4)$~eV なので、$ℏ omega \/ (k_upright(B) T) approx 15$ です。$n = 1$ の状態にいる確率は、基底状態の $ee^(-15) approx 3 times 10^(-7)$ 倍しかありません。原子は、ほとんど基底状態にいます。

    基底状態では $chevron.l x^2 chevron.r = ℏ \/ (2 M omega)$ です。平均の位置は0なので、標準偏差は
    $ sigma_x = sqrt(ℏ / (2 M omega)) = sqrt((1.055 times 10^(-34)) / (2 times 1.0 times 10^(-25) times 1.0 times 10^13)) "m" approx 7.3 times 10^(-12) "m" $
    で、7.3 pm です。針の高さは 1.0 pm まで決められるのに、つかんだ原子は、絶対零度に近くてもその7倍ほどゆれています。電流が見ているのは、このゆれをならした平均の位置です。

    標準偏差を 1.0 pm にすると、不確定性関係から $sigma_p >= ℏ \/ (2 sigma_x)$ です。運動エネルギーの期待値は $chevron.l p^2 chevron.r \/ (2 M) >= sigma_p^2 \/ (2 M)$ なので
    $ (chevron.l p^2 chevron.r) / (2 M) >= ℏ^2 / (8 M sigma_x^2) = (1.055 times 10^(-34))^2 / (8 times 1.0 times 10^(-25) times (1.0 times 10^(-12))^2) "J" approx 1.4 times 10^(-20) "J" $
    で、約 0.087 eV です。基底状態の運動エネルギー $ℏ omega \/ 4 approx 0.0016$~eV の約50倍です。

    #kotae[$n = 1$ にいる確率は基底状態の $3 times 10^(-7)$ 倍ほど。$sigma_x approx 7.3$~pm。\ 1.0 pm に閉じこめると、運動エネルギーの期待値は 0.087 eV 以上。]

    #strong[(4)]　幅 $2 b = 0.10$~nm、深さ $V_0 = 1.905$~eV とします。井戸の大きさを表す数は
    $ R^2 = (2 m V_0 b^2) / ℏ^2 = (1.905 times 0.050^2) / 0.0381 = 0.125, quad R approx 0.35 $
    です。有限井戸の束縛状態の数は、$2 R \/ pi approx 0.23$ 以上の最小の整数なので、1つだけです。

    面積の等しいデルタ関数の強さは $alpha = 1.905 times 0.10 = 0.1905$~eV·nm です。束縛状態は $phi prop ee^(-kappa_0 abs(x))$ で、$x = 0$ での傾きのとび $-2 kappa_0 phi(0)$ が $-(2 m alpha \/ ℏ^2) phi(0)$ に等しいことから
    $ kappa_0 = (m alpha) / ℏ^2 = alpha / (2 times 0.0381 space "eV·nm"^2) = 0.1905 / 0.0762 space "nm"^(-1) = 2.5 space "nm"^(-1) $
    です。エネルギーは
    $ E = -(ℏ^2 kappa_0^2) / (2 m) = -0.0381 times 2.5^2 "eV" approx -0.24 "eV" $
    です。広がり $1 \/ kappa_0 = 0.40$~nm は井戸の幅 0.10 nm より大きいので、細かい形を忘れて点とみなしても、大きくは違いません。四角い井戸のまま解くと約 $-0.20$~eV です。

    #kotae[$R approx 0.35$ で束縛状態は1つだけ。$alpha = 0.1905$~eV·nm から $kappa_0 = 2.5 space "nm"^(-1)$、$E approx -0.24$~eV。]

    #strong[(5)]　$K a = 0$ では左辺が1なので、条件は $cosh u - 1 = kappa_0 a sinh u \/ u$ です。半分の角の公式 $cosh u - 1 = 2 sinh^2 (u \/ 2)$ と $sinh u = 2 sinh(u \/ 2) cosh(u \/ 2)$ を使うと
    $ 2 sinh^2 u / 2 = (kappa_0 a) / u dot 2 sinh u / 2 cosh u / 2 $
    です。$u > 0$ なので $2 sinh(u \/ 2)$ は0でなく、両辺を割れます。さらに $cosh(u \/ 2)$ で割って $u$ をかけると
    $ u tanh u / 2 = kappa_0 a $
    です。左辺は $u$ とともに増えるので、解は1つです。それより $u$ が大きい（$E$ が低い）と、$cos K a$ にあたる右辺は1をこえ、とれるエネルギーはありません。だから、これが帯の底です。

    $kappa_0 a = 2.5 times 0.30 = 0.75$ です。$u = 1.307$ では $1.307 times 0.574 approx 0.750$ で、たしかに解です。$kappa = u \/ a = 1.307 \/ 0.30 approx 4.36 space "nm"^(-1)$ なので
    $ E = -0.0381 times (1.307 / 0.30)^2 "eV" approx -0.72 "eV" $
    です。原子1個のときの $-0.24$~eV より、0.48 eV も低くなりました。

    #kotae[$cosh u - 1 = 2 sinh^2(u \/ 2)$ から $u tanh(u \/ 2) = kappa_0 a = 0.75$。$u = 1.307$、底は $-0.72$~eV。]

    #strong[(6)]　$K a = pi$ では左辺が $-1$ なので、条件は $cos w + 1 = kappa_0 a sin w \/ w$ です。半分の角の公式 $cos w + 1 = 2 cos^2 (w \/ 2)$ と $sin w = 2 sin(w \/ 2) cos(w \/ 2)$ を使うと
    $ 2 cos^2 w / 2 = (kappa_0 a) / w dot 2 sin w / 2 cos w / 2 $
    です。$cos(w \/ 2) = 0$、つまり $w = pi$ も解ですが、これは1つ上の帯の下の端です。$cos(w \/ 2) != 0$ で割ると、それより低いほうの端が
    $ w cot w / 2 = kappa_0 a $
    と決まります。$w = 2.575$ では $2.575 times 0.291 approx 0.749$ で、$0.75$ とほぼ等しくなります。エネルギーは
    $ E = 0.0381 times (2.575 / 0.30)^2 "eV" approx 2.8 "eV" $
    です。帯は $-0.72$~eV から 2.8 eV までで、幅は約 3.5 eV です。

    #strong[波の形]。底では $K a = 0$ なので、区間を1つ進んでも $phi$ は変わりません。区間のまんなかについて対称な $cosh kappa(x - a \/ 2)$ が、どの区間でもくり返されます。原子の位置で山になってとがり、どこでも0になりません。

    上の端では、区間を1つ進むと $phi$ の符号が変わります。区間のまんなかで0になる $sin k(x - a \/ 2)$ が、符号を変えながら続きます。どちらも、引力のある原子の位置で、電子がいちばん見つかりやすくなっています（図1）。

    #zu([1], fig1, [帯の底と上の端の $phi$（黒い丸が原子）。底では節がなく、上の端では、となりの原子と符号が逆で、原子と原子のまんなかに節がある。])

    #kotae[$cos w + 1 = 2 cos^2 (w \/ 2)$ から $w cot(w \/ 2) = kappa_0 a$。上の端は約 2.8 eV。$phi$ の図は図1。]

    #strong[(7)]　20個の列でも、帯の底の近くの状態は、列の両側の外で0に近づく束縛状態です。節定理から、低いほうから $n$ 番目の状態は、節を $n - 1$ 個もちます。節のところでは電子が見つからず、暗く見えます。列は $n - 1$ 個の節で $n$ 個の部分に分けられるので、明るい部分が $n$ 個並びます（図2）。

    列は左右対称なので、状態のパリティは決まっていて、$(-1)^(n - 1)$ です。$n$ が偶数なら奇関数で、まんなかで $phi = 0$ です。だから、列のまんなかが暗くなります。$n$ が奇数なら偶関数で、まんなかは節になりません。

    #zu([2], fig2, [20個の列の、低いほうから3つの状態の確率密度（正確に解いた値。黒い点が原子）。細かいぎざぎざは原子ごとの山で、全体は、無限井戸の $n = 1$、$2$、$3$ の形に近い。$n = 2$ では、列のまんなかが暗い。])

    幅 $D$ の無限井戸では $E_n = n^2 pi^2 ℏ^2 \/ (2 m D^2)$ です。明るい部分が3つの状態は $n = 3$、1つの状態は $n = 1$ なので
    $ E_3 - E_1 = (8 pi^2) / D^2 times 0.0381 space "eV·nm"^2 = 0.070 "eV" $
    です。$D$ について解くと
    $ D = sqrt((8 times 9.87 times 0.0381) / 0.070) "nm" approx 6.6 "nm" $
    です。原子1個の受け持ちを $a = 0.30$~nm とすると、列の長さは $20 times 0.30 = 6.0$~nm です。電子は、列の両側へ $1 \/ kappa approx 1 \/ 4.36 approx 0.23$~nm ずつしみ出します。合わせると約 6.5 nm で、$D$ とほぼ合います。準位の間隔から、電子が列全体に広がっていることがわかります。

    #kotae[$n$ 番目の状態は節が $n - 1$ 個なので、明るい部分が $n$ 個。$n$ が偶数なら奇関数で、まんなかが節になる。\ $D approx 6.6$~nm で、列の長さ 6.0 nm に両側へのしみ出しを足した 6.5 nm とほぼ合う。]

    #strong[(8)]　(3) と同じ不確定性関係で、質量を電子の $m$ にします。$ℏ^2 \/ (8 m sigma_x^2)$ は $ℏ^2 \/ (2 m)$ を $4 sigma_x^2$ で割ったものなので
    $ (chevron.l p^2 chevron.r) / (2 m) >= 0.0381 / (4 times 0.15^2) "eV" approx 0.42 "eV" $
    です。原子1個の束縛状態のエネルギーは $-0.24$~eV、列の底は $-0.72$~eV です。電子を1個の原子の受け持ちの範囲に閉じこめると、運動エネルギーだけで 0.42 eV 以上かかります。この大きさは、1個の原子が電子を引きとめるエネルギー 0.24 eV をこえています。

    列に広がった電子は、$phi$ の変化がゆるやかなので、運動エネルギーが小さくて済みます。しかも、広がっても原子から離れるわけではありません。1個だけの原子では、広がると引力の届かない場所へ出てしまいますが、列では、広がった先にも、いつも近くに原子があります。

    実際に平均を計算すると、原子1個の束縛状態では、運動エネルギーが 0.24 eV、ポテンシャルエネルギーが $-0.48$~eV です。列の底では 0.10 eV と $-0.82$~eV です。列に広がると、運動エネルギーが減るだけでなく、引力も多く受けられます。だから、列全体に広がるほうが、エネルギーが低くなります。

    #kotae[運動エネルギーの期待値は 0.42 eV 以上。\ 1個の原子のまわりに閉じこめると、この運動エネルギーがかかる。列に広がると、運動エネルギーを減らしながら、どこにいても近くの原子に引かれるので、$-0.24$~eV より低い $-0.72$~eV になる。]
  ]
  #verify(
    unit: [$alpha \/ (ℏ^2 \/ 2 m)$ は (eV·nm) ÷ (eV·nm²) $=$ 1/nm で、$kappa_0$ の単位です。$kappa_0 a$、$u$、$w$ は、どれも単位のない数です。$ℏ^2 \/ (8 M sigma_x^2)$ は J²·s² ÷ (kg·m²) $=$ J です。],
    limit: [原子の間隔を広げて $kappa_0 a >> 1$ とすると、$tanh(u \/ 2) -> 1$ で $u -> kappa_0 a$、つまり $kappa -> kappa_0$ となり、底は原子1個の $-0.24$~eV に戻ります。間隔を縮めて $kappa_0 a << 1$ とすると、$tanh(u \/ 2) approx u \/ 2$ から $E approx -alpha \/ a$ で、引力を一様にならした値になります。],
    number: [20個のデルタ関数の列を正確に解くと、下から3つの準位は $-0.714$、$-0.688$、$-0.645$~eV です。どれも (5) の帯の底 $-0.72$~eV より上にあり、3番目と1番目の差は 0.070 eV になります。],
  )
  #pitfall[
    #slip([(2) で、電流が $ee^(-kappa_upright(s) z)$ に比例するとする], [$ee^(-kappa_upright(s) z)$ は波動関数の減り方です。電流は確率の流れなので、振幅の2乗で減ります。], [0.10 nm で $ee^(-1) approx 0.37$ 倍となります。(1) の、確率密度が 0.050 nm で $1 \/ ee$ になることとくらべると、0.10 nm なら $1 \/ ee^2$ のはずなので気づけます。])
    #slip([(5) で、列の底も原子1個と同じ $-0.24$~eV とする], [となりの原子へしみ出した $phi$ が重なり合うので、$phi$ の形もエネルギーも変わります。], [$kappa = kappa_0$ なら $u = 0.75$ ですが、$u tanh(u \/ 2) approx 0.27$ で、右辺の 0.75 に合わないことで気づけます。])
    #slip([(7) で、$E_3 - E_1$ に $9 pi^2 ℏ^2 \/ (2 m D^2)$ を使う], [それは $E_3$ だけの値です。測ったのは差なので、$n^2$ の差 $9 - 1 = 8$ を使います。], [$D approx 7.0$~nm となり、列の長さにしみ出しを足した 6.5 nm から離れます。])
  ]
  #further[
    金の原子を1つずつ並べ、帯ができていくようすを、走査型トンネル顕微鏡で見た実験があります（ここでの深さや間隔は、計算しやすく選んだ値です）。原子の束縛状態を重ね合わせて帯を作る考え方は、第53巻第4節「強束縛近似」で見ます。
  ]
]
