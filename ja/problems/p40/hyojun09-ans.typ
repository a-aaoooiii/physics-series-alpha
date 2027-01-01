#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：硬いばねの中での位置の確率密度。横は ℓ を単位（1ℓ = 0.72 cm）、縦は t = 0 の山の高さを 0.62 cm。t = 0 と T'/2 は幅 ℓ/√2、T'/4 は幅が 1/4・高さが 4 倍。灰色は硬いばねのポテンシャル（形だけ）
#let fig-breath = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.72
  let h = 0.62
  let panel(ox, w, col, title) = {
    let st = (paint: c.sub, thickness: 0.5pt)
    curve(u => (ox + u * sx, 0.72 * u * u), -1.95, 1.95, n: 60, stroke: 0.9pt + c.line)
    line((ox - 1.75, 0), (ox + 1.75, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    curve(u => (ox + u * sx, h / w * calc.exp(-calc.pow(u / w, 2))), -2.3 * calc.min(1, w + 0.2), 2.3 * calc.min(1, w + 0.2), n: 120, stroke: 1.5pt + col)
    content((ox, -0.3), lab(size: 8.5pt, title))
  }
  panel(0, 1, c.blue, [$t = 0$])
  panel(4.1, 0.25, c.orange, [$t = T' \/ 4$])
  panel(8.2, 1, c.blue, [$t = T' \/ 2$])
  content((10.02, 0.0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
})

#solution([9], level: "hyojun", title: [ばねを急に硬くして、また戻す], aim: [2つの振動子の消滅演算子を結びつけ、同じ状態を別のはしごで読み直すこと。急な変化で増えたエネルギーを取り戻せるかどうかを、広がりの動きで説明すること。], fuda: "40-7, 40-8, 40-9, 14-8", back: [第9節の生成消滅演算子とはしご、第8節のハイゼンベルクの運動方程式（ばね）、第7節の一般の不確定性関係の等号、第14巻第8節の断熱不変量])[
  #plan[
    ばねの硬さを変えても、$hat(x)$ と $hat(p)$ は同じ演算子です。だから、$hat(x)$ と $hat(p)$ を仲立ちにすれば、$hat(b)$ を $hat(a)$ と $hat(a)^dagger$ で書けます。

    状態は変わらないのに、測るものさし（はしご）が変わるので、段の数もエネルギーも変わります。(4) では、はしごではなく、位置と運動量の広がりを追います。硬いばねの中で、広がりは伸び縮みをくり返します。
  ]
  #solve[
    #strong[(1)]　$hat(x) = ell (hat(a) + hat(a)^dagger) \/ sqrt(2)$、$hat(p) = ii ℏ (hat(a)^dagger - hat(a)) \/ (sqrt(2) ell)$ です。$1 \/ ell' = 2 \/ ell$、$ell' = ell \/ 2$ なので
    $ hat(x) / ell' = sqrt(2) (hat(a) + hat(a)^dagger), quad (ii ell' hat(p)) / ℏ = 1 / (2 sqrt(2)) (hat(a) - hat(a)^dagger) $
    です。足して $sqrt(2)$ で割ります。
    $ hat(b) = (hat(a) + hat(a)^dagger) + 1 / 4 (hat(a) - hat(a)^dagger) = 5 / 4 hat(a) + 3 / 4 hat(a)^dagger $
    交換子は、$[hat(a), hat(a)^dagger] = 1$、$[hat(a)^dagger, hat(a)] = -1$ から
    $ [hat(b), hat(b)^dagger] = [5 / 4 hat(a) + 3 / 4 hat(a)^dagger, 5 / 4 hat(a)^dagger + 3 / 4 hat(a)] = 25 / 16 - 9 / 16 = 1 $
    で、たしかに消滅演算子の関係を満たします。
    #kotae[$hat(b) = (5 \/ 4) hat(a) + (3 \/ 4) hat(a)^dagger$。$[hat(b), hat(b)^dagger] = 25 \/ 16 - 9 \/ 16 = 1$。]

    #strong[(2)]　$hat(a) |0 chevron.r = 0$ なので、$hat(b) |0 chevron.r = (3 \/ 4) hat(a)^dagger |0 chevron.r = (3 \/ 4) |1 chevron.r$ です。$hat(b)^dagger hat(b)$ の期待値は、このケットの大きさの2乗です。エネルギーは $ℏ omega' = 4 ℏ omega$ を使って求めます。
    $ chevron.l 0|hat(b)^dagger hat(b)|0 chevron.r = 9 / 16, quad chevron.l E chevron.r = 4 ℏ omega (9 / 16 + 1 / 2) = 17 / 4 ℏ omega $

    別の方法でも求めます。もとの $|0 chevron.r$ では、運動エネルギーとポテンシャルエネルギーの期待値は、どちらも $ℏ omega \/ 4$ です。状態は変わらないので、運動エネルギーはそのままです。ポテンシャルエネルギー $m omega^2 x^2 \/ 2$ は、角振動数が4倍になった瞬間に16倍になります。
    $ chevron.l E chevron.r = (ℏ omega) / 4 + 16 times (ℏ omega) / 4 = 17 / 4 ℏ omega $
    で、一致します。

    エネルギー÷角振動数は、$ℏ \/ 2$ から $(17 \/ 4) ℏ omega \/ (4 omega) = 17 ℏ \/ 16$ へ、$17 \/ 8$ 倍に増えました。古典の振動子をゆっくり変えるときは、この値が変わらないので、エネルギーは4倍の $2 ℏ omega$ で済みます。何度も往復するあいだに、振れ幅が、ばねの硬さに合わせて縮んでいくからです。一瞬で変えると、広がりが縮むひまがなく、ポテンシャルエネルギーがそのまま16倍になります。
    #kotae[$chevron.l hat(b)^dagger hat(b) chevron.r = 9 \/ 16$、エネルギーは $(17 \/ 4) ℏ omega$。\ エネルギー÷角振動数は $17 \/ 8$ 倍。ゆっくりなら、振れ幅が縮んで1倍のまま。]

    #strong[(3)]　$hat(b)^dagger = (5 \/ 4) hat(a)^dagger + (3 \/ 4) hat(a)$ です。$hat(a)^dagger$ を消すために、$hat(b)$ の $5 \/ 4$ 倍から $hat(b)^dagger$ の $3 \/ 4$ 倍を引くと、$(25 \/ 16 - 9 \/ 16) hat(a) = hat(a)$ が残ります。
    $ hat(a) = 5 / 4 hat(b) - 3 / 4 hat(b)^dagger $
    $hat(a) |0 chevron.r = 0$ に入れて4倍すると、$5 hat(b) |0 chevron.r = 3 hat(b)^dagger |0 chevron.r$ です。$|0 chevron.r = sum_n c_n |overline(n) chevron.r$ として、$|overline(n) chevron.r$ の係数を比べます。$hat(b)$ は1つ上の段から $sqrt(n + 1)$ 倍で、$hat(b)^dagger$ は1つ下の段から $sqrt(n)$ 倍で、$|overline(n) chevron.r$ を作るので
    $ 5 sqrt(n + 1) c_(n + 1) = 3 sqrt(n) c_(n - 1), quad c_(n + 1) = 3 / 5 sqrt(n / (n + 1)) c_(n - 1) $
    です。$n = 0$ とすると $c_1 = 0$ で、漸化式から、奇数の係数はすべて0です。

    $c_0$ は、2つのばねの基底状態の重なりです。$omega_1 = omega$、$omega_2 = 4 omega$ を与えられた式に入れると、$c_0^2 = 2 times 2 \/ 5 = 4 \/ 5$ です。漸化式を2乗して、順に求めます。
    $ c_2^2 = 9 / 25 dot 1 / 2 dot 4 / 5 = 0.144, quad c_4^2 = 9 / 25 dot 3 / 4 dot 0.144 approx 0.039 $

    パリティでも読めます。$|0 chevron.r$ の波動関数は偶関数です。硬いばねの固有関数は、$n$ が偶数なら偶関数、奇数なら奇関数です。偶関数と奇関数の積は、積分すると0なので、奇数の段との重なりはありません。
    #kotae[$c_(n + 1) = (3 \/ 5) sqrt(n \/ (n + 1)) thin c_(n - 1)$。確率は順に 0.8、0、0.144、0、0.039。\ $|0 chevron.r$ は偶関数なので、奇関数の段は出ない。]

    #strong[(4)]　$T' \/ 2$ だけ待つ場合。$|overline(n) chevron.r$ の成分には、時間がたつと $ee^(-ii (n + 1 \/ 2) omega' t)$ がかかります。$omega' t = pi$ を入れると
    $ ee^(-ii (n + 1 \/ 2) pi) = ee^(-ii n pi) ee^(-ii pi \/ 2) = ee^(-ii pi \/ 2) $
    です（$n$ は偶数だけなので、$ee^(-ii n pi) = 1$ です）。どの成分にも同じ数がかかるだけなので、状態は $|0 chevron.r$ のままです。角振動数を戻すと、$|0 chevron.r$ が確率1で見つかります。

    $T' \/ 4$ だけ待つ場合。硬いばねの中では、ハイゼンベルクの運動方程式の解は、古典のばねと同じ形です。
    $ hat(x)_"H" (t) = hat(x) cos omega' t + hat(p) / (m omega') sin omega' t, quad hat(p)_"H" (t) = hat(p) cos omega' t - m omega' hat(x) sin omega' t $
    $omega' t = pi \/ 2$ とすると、余弦が0、正弦が1なので、位置と運動量の役が入れかわります。
    $ hat(x)_"H" = hat(p) / (4 m omega), quad hat(p)_"H" = -4 m omega hat(x) $
    はじめの広がりは $sigma_x = ell \/ sqrt(2)$、$sigma_p = ℏ \/ (sqrt(2) ell) = m omega ell \/ sqrt(2)$ です。したがって、位置の広がりは $1 \/ 4$ 倍に、運動量の広がりは4倍になります（図1）。積は $ℏ \/ 2$ のままです。

    不確定性関係の等号が成り立つのは、$(hat(x) + ii lambda hat(p)) psi = 0$（$lambda$ は実数）を満たすとき、つまりガウス型のときだけです（平均はどちらも0です）。だから、この状態は、長さの目安が $ell \/ 4$ のばねの基底状態と同じです。長さの目安は角振動数の平方根に反比例するので、角振動数は $16 omega$ です。もとのばねの $|0 chevron.r$ との重なりの2乗は、与えられた式から
    $ (2 sqrt(omega dot 16 omega)) / (omega + 16 omega) = 8 / 17 approx 0.47 $
    です。戻したあとのエネルギーは、もとのばねでの運動エネルギーが $4^2 = 16$ 倍、ポテンシャルエネルギーが $1 \/ 4^2 = 1 \/ 16$ 倍です。$ℏ omega (chevron.l hat(a)^dagger hat(a) chevron.r + 1 \/ 2)$ と等しいとおくと、段の平均も出ます。
    $ (ℏ omega) / 4 (16 + 1 / 16) = 257 / 64 ℏ omega, quad chevron.l hat(a)^dagger hat(a) chevron.r = 257 / 64 - 1 / 2 = 225 / 64 approx 3.5 $

    違いは、戻す瞬間の広がりから来ます。$T' \/ 2$ では、位置の広がりがはじめと同じなので、硬くしたときに加えたエネルギーを、戻すときにそっくり取り返します。$T' \/ 4$ では、波がまんなかに細く集まっています。ポテンシャルエネルギーが小さいので、ばねをゆるめてもエネルギーはほとんど減らず、大きな運動エネルギーが残ります。
    #zu([1], fig-breath, [硬いばね（灰色はポテンシャルの形）の中での、位置の確率密度。$T' \/ 4$ で幅が $1 \/ 4$、高さが4倍になり、$T' \/ 2$ ではじめの形にもどる。])
    #kotae[$T' \/ 2$ では確率1。$T' \/ 4$ では $8 \/ 17 approx 0.47$ で、$chevron.l hat(a)^dagger hat(a) chevron.r = 225 \/ 64 approx 3.5$。\ $T' \/ 2$ では広がりがもとにもどり、$T' \/ 4$ では $1 \/ 4$ に縮んで運動エネルギーが残る。]
  ]
  #verify(
    unit: [$hat(b)$ も $hat(b)^dagger hat(b)$ も単位のない数で、エネルギーは $ℏ omega$（J）の数倍です。エネルギー÷角振動数は J·s で、$ℏ$ と同じ単位です。],
    limit: [角振動数を $r^2$ 倍にすると、同じ計算で $hat(b) = [(r + 1 \/ r) hat(a) + (r - 1 \/ r) hat(a)^dagger] \/ 2$ です。$r = 2$ で (1) になり、$r = 1$（変えない）では $hat(b) = hat(a)$ にもどります。],
    number: [(3) の確率の和は $0.8 + 0.144 + 0.039 = 0.983$ で、残りは $n = 6$ から上です。(4) の $T' \/ 4$ を、エネルギーの出入りでも確かめます。戻す直前のポテンシャルエネルギーは、硬くした直後の $4 ℏ omega$ の $1 \/ 16$ で $ℏ omega \/ 4$、戻すと $ℏ omega \/ 64$ です。$17 \/ 4 - (1 \/ 4 - 1 \/ 64) = 257 \/ 64$ で、合います。],
  )
  #pitfall[
    #slip([状態は変わらないので、$n = 0$ のままで、エネルギーは $ℏ omega' \/ 2 = 2 ℏ omega$ だと考える], [変わらないのは状態で、「何番目の段か」はばねによります。$|0 chevron.r$ と $|overline(0) chevron.r$ は、幅の違う別の状態です。], [硬くした直後のポテンシャルエネルギーだけで $4 ℏ omega$ あり、もう $2 ℏ omega$ をこえています。])
    #slip([(3) で $hat(a) = (5 \/ 4) hat(b) + (3 \/ 4) hat(b)^dagger$ とする], [もとの式を $hat(a)$ について解くと、$hat(b)^dagger$ の係数はマイナスになります。], [$c_2$ の符号が変わるだけで、確率は同じになるので、答えからは気づけません。$hat(b)$ の式を代入して、右辺が $hat(a)$ にもどるかを確かめます。])
    #slip([(4) の4分の1周期を、もとのばねの周期 $2 pi \/ omega$ で数える], [待っているあいだ、粒子を動かしているのは硬いばねです。], [もとの周期の4分の1は $T'$ と等しいので、答えが「確率1」になってしまいます。広がりが $1 \/ 4$ に縮む時刻と合わないことで気づけます。])
  ]
  #further[
    ばねをゆっくり硬くすると、状態は、いつもその瞬間のばねのいちばん低い状態についていきます（第43巻第11節「断熱近似」）。急に硬くしても、待ち時間を選んでから戻せば、$|0 chevron.r$ にもどせます。$T' \/ 2$ の整数倍だけ待てばよく、(4) はその例です。
  ]
]
