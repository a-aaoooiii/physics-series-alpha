#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：区間a ≤ x ≤ bの確率と、両端の確率流（模式図）。確率密度 |ψ|²（青）の、区間の部分を塗る。
// 左端aから入る流れj(a)、右端bから出る流れj(b)（橙の矢印）。区間の確率の増え方はj(a) − j(b)。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.0
  let sy = 2.2
  let g(x) = calc.exp(-calc.pow(x - 3.2, 2) / 1.6) * 0.9 + 0.08
  let a = 1.8
  let b = 4.0
  let pts = range(0, 41).map(i => { let x = a + (b - a) * i / 40; (x * sx, g(x) * sy) })
  line((a * sx, 0), ..pts, (b * sx, 0), close: true, fill: c.blue-l, stroke: none)
  line((0, 0), (6.9 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((7.0 * sx, 0), anchor: "west", lab(size: 8pt)[$x$])
  fplot(g, 0.2, 6.6, sx: sx, sy: sy, n: 160, stroke: 1.3pt + c.blue)
  content((4.45 * sx, g(4.45) * sy + 0.15), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$|psi|^2$])
  for (x, t) in ((a, [$a$]), (b, [$b$])) {
    line((x * sx, 0), (x * sx, -0.08), stroke: 0.5pt + c.sub)
    content((x * sx, -0.12), anchor: "north", lab(size: 8pt)[#t])
  }
  line(((a - 0.9) * sx, 0.45), ((a + 0.25) * sx, 0.45), stroke: 1.2pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.5))
  content(((a - 0.96) * sx, 0.45), anchor: "east", lab(size: 8pt, fill: c.orange)[$j(a)$])
  line(((b - 0.25) * sx, 0.45), ((b + 0.9) * sx, 0.45), stroke: 1.2pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.5))
  content(((b + 0.45) * sx, 0.22), anchor: "center", lab(size: 8pt, fill: c.orange)[$j(b)$])
  content(((a + b) / 2 * sx, 0.95), anchor: "center", lab(size: 8pt, fill: c.blue)[区間の確率])
})

// 図5.2：右向きの波と、振幅が半分の左向きの波を重ねた ψ = A(e^(ikx) + 0.5 e^(−ikx))の確率密度 |ψ|²/|A|² = 1.25 + cos 2kx（青）と、
// 確率流j/(ℏk|A|²/m) = 1 − 0.25 = 0.75（橙）。灰色の破線は、右向きの波だけのときの値1（密度・流れとも）。横は0〜2λ。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.2
  let sy = 1.0
  line((0, 0), (2.15 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((2.2 * sx, 0), anchor: "west", lab(size: 8pt)[$x$])
  line((0, 0), (0, 2.55 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  for v in (1, 2) {
    line((0, v * sy), (-0.08, v * sy), stroke: 0.5pt + c.sub)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt)[#v])
  }
  for (v, t) in ((0.5, [$lambda slash 2$]), (1, [$lambda$]), (1.5, [$3 lambda slash 2$]), (2, [$2 lambda$])) {
    line((v * sx, 0), (v * sx, -0.08), stroke: 0.5pt + c.sub)
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt)[#t])
  }
  line((0, 1 * sy), (2 * sx, 1 * sy), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  fplot(x => 1.25 + calc.cos(4 * calc.pi * x), 0, 2, sx: sx, sy: sy, n: 200, stroke: 1.3pt + c.blue)
  line((0, 0.75 * sy), (2 * sx, 0.75 * sy), stroke: 1.4pt + c.orange)
  content((2.05 * sx, 2.25 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$|psi|^2 slash abs(A)^2$])
  content((2.05 * sx, 0.75 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$j slash (ℏ k |A|^2 slash m)$])
})

#opener(no: 5, title: [確率の保存], subtitle: [確率の密度と流れが、連続の式を満たす])

#goals(time: [70〜90分],
  [シュレディンガー方程式に従うと、時間がたっても規格化が保たれることを示せる],
  [#strong[確率流]を導き、#strong[確率の連続の式]を確かめられる],
  [平面波や、2~つの向きの波を重ねた波、実数の波動関数の確率流を計算し、その意味を説明できる],
)

#prereq[第15巻第9節（連続の式）、第4節（シュレディンガー方程式）、第2節（規格化）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第2節で、波動関数を$integral |psi|^2 dif x = 1$と規格化しました。けれども、波動関数は時間とともに変わります。時間がたつと全体の確率が1でなくなるようでは、確率解釈が成り立ちません。

この節では、シュレディンガー方程式が、全体の確率を1のまま保つことを確かめます。

さらに、確率が場所から場所へどう移っていくかも調べます。電荷やエネルギーと同じように、確率の密度と流れは連続の式を満たします。

この確率の流れは、粒子が壁ではね返ったり、すり抜けたりする割合を計算するときの道具にもなります。

#recall(src: [第15巻第9節、第4節、第2節])[
  - 連続の式（第15巻第9節）：保存する量の密度を$rho$、流れの密度を$bold(j)$とすると、$partial rho slash partial t + op("div") bold(j) = 0$が成り立ちます。1~次元では$partial rho slash partial t + partial j slash partial x = 0$で、区間$a <= x <= b$の量は、両端の流れの差$j(a) - j(b)$の割合で増えます。
  - シュレディンガー方程式（第4節）：$ii ℏ partial psi slash partial t = -(ℏ^2 slash (2 m)) partial^2 psi slash partial x^2 + V psi$。ポテンシャルエネルギー$V$は実数です。
  - 規格化（第2節）：$integral_(-infinity)^infinity |psi|^2 dif x = 1$で、$|psi|^2 = psi^* psi$です。複素数$z$について、$z + z^* = 2 op("Re") z$、$z - z^* = 2 ii op("Im") z$です。
]

#part[確率密度の変わり方]

#step(1, [確率密度を時刻で微分する])[
  確率密度$rho = psi^* psi$を時刻で微分すると、積の微分で
  $ (partial rho) / (partial t) = psi^* (partial psi) / (partial t) + psi (partial psi^*) / (partial t) $
  です。シュレディンガー方程式を$ii ℏ$で割った式と、その両辺の共役をとった式（$V$は実数なので$V^* = V$）
  $ (partial psi) / (partial t) = (ii ℏ) / (2 m) (partial^2 psi) / (partial x^2) - ii / ℏ V psi, quad (partial psi^*) / (partial t) = -(ii ℏ) / (2 m) (partial^2 psi^*) / (partial x^2) + ii / ℏ V psi^* $
  を入れると、$V$の項は$-(ii slash ℏ) V psi^* psi + (ii slash ℏ) V psi psi^* = 0$で打ち消し合い
  $ (partial rho) / (partial t) = (ii ℏ) / (2 m) (psi^* (partial^2 psi) / (partial x^2) - psi (partial^2 psi^*) / (partial x^2)) $
  が残ります。
]

#step(2, [微分の形にまとめる])[
  右辺のかっこの中は、ある量の$x$での微分になっています。実際、積の微分で
  $ partial / (partial x) (psi^* (partial psi) / (partial x) - psi (partial psi^*) / (partial x)) = psi^* (partial^2 psi) / (partial x^2) - psi (partial^2 psi^*) / (partial x^2) $
  です（$(partial psi^* slash partial x)(partial psi slash partial x)$の項は打ち消し合います）。したがって
  $ j = -(ii ℏ) / (2 m) (psi^* (partial psi) / (partial x) - psi (partial psi^*) / (partial x)) $
  とおくと、$partial rho slash partial t = -partial j slash partial x$です。$psi (partial psi^* slash partial x)$は$psi^* (partial psi slash partial x)$の共役なので、かっこの中は$2 ii op("Im")(psi^* partial psi slash partial x)$で、$j = (ℏ slash m) op("Im")(psi^* partial psi slash partial x)$と書けます。
]

#definition(title: [定義　確率流と確率の連続の式])[
  波動関数$psi(x, t)$から作る実数の量
  $ j(x, t) = ℏ / m op("Im") (psi^* (partial psi) / (partial x)) $
  を、#strong[確率流]（probability current）と呼びます。確率密度$|psi|^2$と確率流は
  $ (partial |psi|^2) / (partial t) + (partial j) / (partial x) = 0 $
  を満たします。これを#strong[確率の連続の式]と呼びます。
]

#readeq[
  - #strong[単位]：1~次元では、$|psi|^2$の単位は1/m、$j$の単位は1/sです。$j(x)$は、点$x$を左から右へ1~秒あたりに通り抜ける確率です。
  - #strong[実数のポテンシャル]：$V$が実数なので、$V$は確率流に入りません。$V$が虚数の部分をもつと、確率は保存しません（確認問題5.2）。
  - #strong[3~次元]：第4節の3~次元の方程式で、ステップ1・2を$x$、$y$、$z$の成分ごとに行って足すと、$bold(j) = (ℏ slash m) op("Im")(psi^* nabla psi)$で$partial |psi|^2 slash partial t + op("div") bold(j) = 0$です。
]

#step(3, [全体の確率は変わらない])[
  区間$a <= x <= b$で連続の式を積分すると
  $ dif / (dif t) integral_a^b |psi|^2 dif x = -integral_a^b (partial j) / (partial x) dif x = j(a) - j(b) $
  です。区間の中の確率は、左端から入る確率流と右端から出る確率流の差の割合で増えます（図5.1）。

  区間を$x$のすべての範囲に広げると、波動関数とその空間微分が遠くで十分速く0に近づき、$j$も0に近づくとき
  $ dif / (dif t) integral_(-infinity)^infinity |psi|^2 dif x = 0 $
  です。1回規格化した波動関数は、時間がたっても規格化されたままです。
]

#zu("5.1", fig51, [区間$a <= x <= b$に見つかる確率（塗った部分）は、左端から入る確率流$j(a)$と、右端から出る確率流$j(b)$の差の割合で増える。])

#part[いろいろな波の確率流]

#step(4, [平面波の確率流])[
  平面波$psi = A ee^(ii (k x - omega t))$では、$partial psi slash partial x = ii k psi$なので$psi^* partial psi slash partial x = ii k |A|^2$です。確率流は
  $ j = ℏ / m op("Im")(ii k |A|^2) = (ℏ k) / m |A|^2 = v |A|^2 $
  で、確率密度$|A|^2$と粒子の速さ$v = ℏ k slash m$（第3節の群速度）の積です。電荷密度と速さの積が電流になるのと同じ形です。
]

#step(5, [実数の波動関数は、流れない])[
  $psi(x, t) = f(x) ee^(ii alpha(t))$のように、実数の関数$f(x)$に、場所によらない位相をかけた形なら、$psi^* partial psi slash partial x = f f'$は実数なので、$j = 0$です。

  第4節確認問題4.1の$A cos(k x) ee^(-ii omega t)$や、第4節ステップ6の、古典的に入れない場所の$A ee^(-kappa x) ee^(-ii omega t)$では、確率は流れていません。

  確率流は、波動関数の位相が場所によって変わるときに生まれます。
]

#example("read-5",split:false,title: [右向きと左向きの波を重ねた波])[
  $k > 0$として、右向きと左向きの平面波を重ねた
  $ psi = (A ee^(ii k x) + B ee^(-ii k x)) ee^(-ii omega t) $
  の確率流を求めます。$partial psi slash partial x = ii k (A ee^(ii k x) - B ee^(-ii k x)) ee^(-ii omega t)$なので、$z = A^* B ee^(-2 ii k x)$とおくと
  $ psi^* (partial psi) / (partial x) = ii k (|A|^2 - |B|^2 + z^* - z) = ii k (|A|^2 - |B|^2) + 2 k op("Im") z $
  です（$z^* - z = -2 ii op("Im") z$）。最後の項は実数なので、確率流は
  $ j = (ℏ k) / m (|A|^2 - |B|^2) $
  で、右向きの波の流れから、左向きの波の流れを引いたものです。一方、確率密度$|psi|^2 = |A|^2 + |B|^2 + 2 op("Re")(A^* B ee^(-2 ii k x))$は干渉で波打ちます（図5.2）。

  密度は場所で変わっても、流れはどこでも同じです。$|A| = |B|$なら、流れは0です。
]

#zu("5.2", fig52, [右向きの波と、振幅が半分の左向きの波を重ねたときの確率密度（青）と確率流（橙）。灰色の破線は、右向きの波だけのときの値。密度は干渉で波打つが、流れは$1 - 0.5^2 = 0.75$で一定。])

#stuck[
  #qa(
    [確率流$j$が負になることはありますか。],
    [あります。$j$は「左から右へ」通り抜ける確率なので、確率が右から左へ流れている場所では負になります。#study-ref("read-5")[解説例「右向きと左向きの波を重ねた波」]で$|B| > |A|$なら、$j < 0$です。],
  )
]

#misread[
  「確率密度が大きい場所ほど、確率流も大きい」は誤りです。先ほどのように右向きと左向きの平面波を重ねると、確率密度は場所で大きく変わりますが、確率流はどこでも同じです。

  確率流は、密度と位相の変わり方の両方で決まります（確認問題5.1(3)）。この場合、密度の大きい場所ほど位相がゆっくり変わり、2~つの積が一定です。
]

#summary[確率流$j = (ℏ slash m) op("Im")(psi^* partial psi slash partial x)$と$|psi|^2$は、確率の連続の式を満たします。\ そのため、規格化した波動関数は、時間がたっても規格化されたままです。]

#exercise("E5-0", [区間の両端を通る流れ],kind:[例題])[
ある区間に粒子が見つかる確率は初め0.40です。その後の2.0~sにわたり、右向きを正とした確率流は左端で$0.030 space "s"^(-1)$、右端で$-0.020 space "s"^(-1)$でした。

粒子の生成や消滅はありません。最後の確率を求めてください。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  $a$、$sigma$、$k$を正の定数として、ある時刻の波動関数を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$psi = a ee^(ii k x) ee^(-x^2 slash (2 sigma^2))$の確率流を求め、$j = (ℏ k slash m) |psi|^2$となることを示しなさい。],
    [(2)　$psi = a ee^(-x^2 slash (2 sigma^2))$の確率流を求めなさい。],
    [(3)　実数の関数$R(x) >= 0$、$phi(x)$を使って$psi = R ee^(ii phi)$と書くと、$j = (ℏ slash m) R^2 phi'$となることを示しなさい。],
  )
]

#exercise("s5.2", [5.2])[
  ポテンシャルエネルギーが、虚数の部分をもつ定数$V = V_0 - ii Gamma slash 2$（$V_0$、$Gamma$は実数で、$Gamma > 0$）だとします。$ℏ = 6.58 times 10^(-16)$~eV·sを使いなさい。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$partial |psi|^2 slash partial t + partial j slash partial x = -(Gamma slash ℏ) |psi|^2$を示しなさい（$j$は定義の式のまま）。],
    [(2)　$t = 0$で規格化した$psi$について、全体の確率$P(t) = integral |psi|^2 dif x$が$P(t) = ee^(-Gamma t slash ℏ)$となることを示しなさい（遠くでは$psi$も$j$も0）。],
    [(3)　$Gamma = 1.0 times 10^(-7)$~eVのとき、$P$が$1 slash ee$になる時間を求めなさい。],
  )
]

#exercise("s5.3", [5.3])[
  $x = 0$でポテンシャルエネルギーが変わる場所に、左から粒子が来ます。時間の因子$ee^(-ii omega t)$を省いて、$x < 0$で$psi = ee^(ii k x) + r ee^(-ii k x)$、$x > 0$で$psi = t ee^(ii k' x)$と書きます（$k$、$k'$は正）。

  $t$は時刻ではなく、通り抜ける波の振幅です。$r$と$t$は、$x = 0$で波がなめらかにつながる条件から決まり、$r = (k - k') slash (k + k')$、$t = 2 k slash (k + k')$です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$x < 0$と$x > 0$の確率流を、それぞれ求めなさい。],
    [(2)　2~つの確率流が等しいことを示しなさい。],
    [(3)　$k' = k slash 2$のとき、来た流れのうち、はね返る割合$|r|^2$と、通り抜ける割合$(k' slash k) |t|^2$を求めなさい。],
  )
]

#deepdive[
  確認問題5.3の$r$と$t$の求め方と、確率流から決まる反射率と透過率は、第39巻第1節「階段ポテンシャル」で扱います。

  磁場があるときは、確率流にベクトルポテンシャルの項が加わります（第41巻第9節「磁場中の荷電粒子」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([時間がたっても規格化が保たれることを示せる], [ステップ3、図5.1、確認問題5.2]),
  ([確率流を導き、確率の連続の式を確かめられる], [ステップ1・2、定義（確率流と確率の連続の式）、式を読む、確認問題5.1・5.2]),
  ([平面波、2~つの向きの波、実数の波動関数の確率流を計算できる], [ステップ4・5、#study-ref("read-5")[解説例「右向きと左向きの波を重ねた波」]、図5.2、手が止まりやすいところ、よくある誤解、確認問題5.1・5.3]),
)

#nextsec([第6節　定常状態])[
  確率密度が時間とともに変わらない、エネルギーの決まった状態を探し、シュレディンガー方程式を時刻と場所に分けて解きます。
]
]
