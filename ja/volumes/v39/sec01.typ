#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：階段ポテンシャルの反射率R（青）と透過率T（橙）を、E/V0の関数として描く（0〜4）。
// E < V0ではR = 1、T = 0。E > V0ではs = √(1 − V0/E)としてR = ((1 − s)/(1 + s))²、T = 1 − R。
#let rstep(e) = if e <= 1 { 1.0 } else { let s = calc.sqrt(1 - 1 / e); calc.pow((1 - s) / (1 + s), 2) }
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.5
  let sy = 3.0
  line((0, 0), (4.35 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((4.4 * sx, 0), anchor: "west", lab(size: 8pt)[$E slash V_0$])
  line((0, 0), (0, 1.2 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  for v in (1, 2, 3, 4) {
    line((v * sx, 0), (v * sx, -0.08), stroke: 0.5pt + c.sub)
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt)[$#v$])
  }
  content((0, -0.12), anchor: "north", lab(size: 8pt)[$0$])
  for (v, t) in ((0.5, [$0.5$]), (1, [$1$])) {
    line((0, v * sy), (-0.08, v * sy), stroke: 0.5pt + c.sub)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  line((1 * sx, 0), (1 * sx, 1.1 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  fplot(e => rstep(e), 0, 4, sx: sx, sy: sy, n: 400, stroke: 1.3pt + c.blue)
  fplot(e => 1 - rstep(e), 0, 4, sx: sx, sy: sy, n: 400, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  content((2.6 * sx, 0.2 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[反射率$R$])
  content((2.6 * sx, 0.84 * sy), anchor: "north", lab(size: 8pt, fill: c.orange)[透過率$T$])
  content((0.5 * sx, 1.08 * sy), anchor: "south", lab(size: 8pt)[すべて反射])
})

// 図1.2：確率密度 |φ|²。横軸は来る波の波長 λ = 2π/kを単位にとる（−2〜1）。x > 0の段を灰色で示す。
// (a) E = 2V0：k′ = k/√2、r = 3 − 2√2、x < 0で1 + r² + 2r cos 2kx、x > 0でt² = (1 + r)²。
// (b) E = V0/2：κ = k、δ = π/4、x < 0で4cos²(kx + δ)、x > 0で(4E/V0)e^(−2κx) = 2e^(−2κx)。
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.75
  let sy = 0.75
  let r = 3 - 2 * calc.sqrt(2)
  for (ox, ttl) in ((0, [(a) $E = 2 V_0$]), (6.4, [(b) $E = V_0 slash 2$])) {
    rect((ox, 0), (ox + 1.0 * sx, 4.4 * sy), fill: c.gray-l, stroke: none)
    line((ox - 2.05 * sx, 0), (ox + 1.15 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
    content((ox + 1.18 * sx, 0), anchor: "west", lab(size: 8pt)[$x$])
    line((ox, 0), (ox, 4.6 * sy), stroke: 0.6pt + c.sub)
    content((ox, -0.12), anchor: "north", lab(size: 8pt)[$0$])
    for (v, t) in ((-2, [$-2 lambda$]), (-1, [$-lambda$])) {
      line((ox + v * sx, 0), (ox + v * sx, -0.08), stroke: 0.5pt + c.sub)
      content((ox + v * sx, -0.12), anchor: "north", lab(size: 8pt)[#t])
    }
    for (v, t) in ((1, [$1$]), (2, [$2$]), (4, [$4$])) {
      line((ox - 2.0 * sx, v * sy), (ox - 2.0 * sx - 0.08, v * sy), stroke: 0.5pt + c.sub)
      content((ox - 2.0 * sx - 0.12, v * sy), anchor: "east", lab(size: 8pt)[#t])
    }
    line((ox - 2.0 * sx, 0), (ox - 2.0 * sx, 4.5 * sy), stroke: 0.5pt + c.sub)
    content((ox - 0.5 * sx, 4.75 * sy), anchor: "south", lab(size: 8pt)[#ttl])
    content((ox + 0.5 * sx, 4.1 * sy), anchor: "north", lab(size: 8pt, fill: c.sub)[段])
  }
  fplot(x => 1 + r * r + 2 * r * calc.cos(4 * calc.pi * x), -2, 0, sx: sx, sy: sy, n: 300, stroke: 1.3pt + c.blue)
  fplot(x => calc.pow(1 + r, 2), 0, 1, sx: sx, sy: sy, n: 10, stroke: 1.3pt + c.blue)
  let ox = 6.4
  line(..range(0, 301).map(i => { let x = -2 + 2 * i / 300; (ox + x * sx, 4 * calc.pow(calc.cos(2 * calc.pi * x + calc.pi / 4), 2) * sy) }), stroke: 1.3pt + c.blue)
  line(..range(0, 101).map(i => { let x = i / 100; (ox + x * sx, 2 * calc.exp(-4 * calc.pi * x) * sy) }), stroke: 1.3pt + c.blue)
})

#opener(no: 1, title: [階段ポテンシャル], subtitle: [エネルギーが足りていても、粒子ははね返る])

#goals(time: [70〜90分],
  [#strong[階段ポテンシャル]で、境目で$phi$と$phi'$がつながる条件を説明し、反射と透過の振幅を求められる],
  [確率流から反射率と透過率を求め、$E > V_0$でもはね返る#strong[量子的な反射]を説明できる],
  [$E < V_0$ではすべてはね返ることを示し、段の中にしみ出す深さと、位相のずれを求められる],
)

#prereq[第38巻第6節（定常状態）、第38巻第5節（確率流）、第11巻第8節（反射率と透過率）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第38巻では、ポテンシャルが一定の場所で、波長が変わったり（$E > V$）、波が減っていったり（$E < V$）することを見ました。

では、ポテンシャルが途中で急に変わると、何が起こるでしょうか。

古典的な粒子なら、答えは簡単です。段の高さよりエネルギーが大きければ必ず乗り越え、小さければ必ずはね返されます。

ところが波は、性質の違う場所との境目で、一部がはね返ります（第11巻第8節の、太さの違う弦のつなぎ目）。

この節では、粒子の波動関数でも同じことが起こり、エネルギーが足りていても粒子がはね返されることを確かめます。

金属の表面ではね返る電子や、物質の壁ではね返る中性子を考える出発点になります。

#recall(src: [第38巻第6節・第5節、第11巻第8節])[
  - 定常状態（第38巻第6節）：$V$が時刻によらないとき、$psi = phi(x) ee^(-ii E t slash ℏ)$の$phi$は$-(ℏ^2 slash (2 m)) phi'' + V phi = E phi$を満たします。$V$が一定の場所では、$E > V$なら$k = sqrt(2 m (E - V)) slash ℏ$として$ee^(plus.minus ii k x)$、$E < V$なら$kappa = sqrt(2 m (V - E)) slash ℏ$として$ee^(plus.minus kappa x)$が解です。
  - 確率流（第38巻第5節）：$j = (ℏ slash m) op("Im")(psi^* partial psi slash partial x)$です。定常状態では時間の因子が消えて、$phi$で計算できます。$A ee^(ii k x) + B ee^(-ii k x)$では$j = (ℏ k slash m)(|A|^2 - |B|^2)$で、右向きの流れから左向きの流れを引いたものです。
  - 反射率と透過率（第11巻第8節）：波のインピーダンスが$Z_1$の弦から$Z_2$の弦へ進む波は、つなぎ目で振幅の比$(Z_1 - Z_2) slash (Z_1 + Z_2)$ではね返り、$2 Z_1 slash (Z_1 + Z_2)$で通り抜けます。運ぶ仕事率の割合が反射率$R$と透過率$T$で、$R + T = 1$です。固定端（$Z_2 -> infinity$）では端が定在波の節に、自由端（$Z_2 -> 0$）では腹になります。
]

#part[段を越えるとき]

#step(1, [段に向かう波])[
  $x < 0$で$V = 0$、$x > 0$で$V = V_0$（$> 0$）のポテンシャルに、左から粒子が来るとします。まず$E > V_0$の場合を考えます。

  定常状態の$phi$は、$x < 0$では$k = sqrt(2 m E) slash ℏ$、$x > 0$では$k' = sqrt(2 m (E - V_0)) slash ℏ$の平面波で書けます。$x < 0$には、来る波$ee^(ii k x)$と、はね返る波$r ee^(-ii k x)$があります。

  $x > 0$には、通り抜けた波$t ee^(ii k' x)$だけがあります。
  $ phi(x) = cases(ee^(ii k x) + r ee^(-ii k x) & quad (x < 0), t ee^(ii k' x) & quad (x > 0)) $
  来る波の振幅を1にしたので、$r$と$t$は、来る波に対する、はね返る波と通り抜ける波の振幅の比です（ここでの$t$は時刻ではありません）。
]

#step(2, [境目のつなぎ方])[
  $phi$は、境目$x = 0$でどうつながるでしょうか。方程式を$phi'' = (2 m slash ℏ^2)(V - E) phi$と書くと、右辺は$x = 0$で$V$といっしょにとびますが、有限です。

  この式を$-epsilon$から$epsilon$まで積分すると
  $ phi'(epsilon) - phi'(-epsilon) = (2 m) / ℏ^2 integral_(-epsilon)^epsilon (V - E) phi dif x $
  で、右辺は$epsilon -> 0$で0になります。したがって$phi'$は$x = 0$でつながり、$phi'$が有限なので$phi$もつながります。

  $x = 0$の左右で$phi$と$phi'$をそろえると
  $ 1 + r = t, quad ii k (1 - r) = ii k' t $
  です。2~つめの式は$1 - r = (k' slash k) t$なので、1~つめと足して$t$を求め、$r = t - 1$を計算すると
  $ r = (k - k') / (k + k'), quad t = (2 k) / (k + k') $
  です。
]

#step(3, [流れで割合を決める])[
  確率流の大きさは、来る波が$ℏ k slash m$、はね返る波が（左向きに）$(ℏ k slash m) |r|^2$、通り抜ける波が$(ℏ k' slash m) |t|^2$です。来る流れに対する割合は
  $ R = |r|^2 = ((k - k') / (k + k'))^2, quad T = k' / k |t|^2 = (4 k k') / (k + k')^2 $
  です。$(k - k')^2 + 4 k k' = (k + k')^2$なので、$R + T = 1$です。これは、$x < 0$の確率流$(ℏ k slash m)(1 - |r|^2)$と、$x > 0$の確率流$(ℏ k' slash m) |t|^2$が等しいこと（確率の保存）と同じ内容です。
]

#definition(title: [定義　階段ポテンシャルと量子的な反射])[
  $x < 0$で$V = 0$、$x > 0$で$V = V_0$のように、ある点で一定の値から別の一定の値に変わるポテンシャルを、#strong[階段ポテンシャル]（step potential）と呼びます。

  左から来る粒子の反射率と透過率は、$E > V_0$では
  $ R = ((k - k') / (k + k'))^2, quad T = (4 k k') / (k + k')^2 quad (k = sqrt(2 m E) / ℏ, quad k' = sqrt(2 m (E - V_0)) / ℏ) $
  です。古典的な粒子なら必ず通り抜ける$E > V_0$でも$R > 0$で、粒子がはね返されることがあります。これを#strong[量子的な反射]（quantum reflection）と呼びます。
]

#readeq[
  - #strong[弦との対応]：第11巻第8節の反射率と透過率で、インピーダンス$Z_1$、$Z_2$を$k$、$k'$に置きかえた形です。波数が、インピーダンスの役をしています。
  - #strong[大きさ]：$R$は比$k' slash k = sqrt(1 - V_0 slash E)$だけで決まります。$E -> V_0$では$k' -> 0$で$R -> 1$です。$E >> V_0$では$k - k' approx k V_0 slash (2 E)$なので、$R approx (V_0 slash (4 E))^2$と、すぐに小さくなります（図1.1）。
  - #strong[向き]：$R$は$k$と$k'$を入れかえても変わりません。段を下りる粒子も、同じ割合ではね返ります（確認問題1.1）。
]

#zu("1.1", fig11, [階段ポテンシャルの反射率$R$（青の実線）と透過率$T$（橙の破線）。$E < V_0$ではすべてはね返る。$E > V_0$でも$R$は0にならず、$E$が$V_0$に近いほど大きい。])

#example("read-1",split:false,title: [段を越える電子])[
  段の高さを$V_0 = 4.0$~eVとし、$E = 5.0$~eVの電子が来るとします。
  $ k' / k = sqrt(1 - 4.0 / 5.0) approx 0.447, quad R = ((1 - 0.447) / (1 + 0.447))^2 approx 0.15 $
  で、$T approx 0.85$です。古典的な粒子ならすべて通り抜けるところを、15%がはね返されます。同じ段に$E = 40$~eVの電子が来ると、$k' slash k = sqrt(0.9) approx 0.949$で、$R approx 7 times 10^(-4)$まで小さくなります。
]

#part[段を越えられないとき]

#step(4, [すべてはね返る])[
  $E < V_0$では、$x > 0$の$phi$は$ee^(kappa x)$と$ee^(-kappa x)$の重ね合わせです（$kappa = sqrt(2 m (V_0 - E)) slash ℏ$）。$ee^(kappa x)$は奥へ行くほど限りなく大きくなり、粒子が段の奥深くほど見つかりやすいことになってしまうので、物理的な解ではありません。

  $ee^(-kappa x)$だけを残して$x > 0$で$phi = t ee^(-kappa x)$とおくと、つなぎの条件は、ステップ2の$ii k'$を$-kappa$に置きかえた
  $ 1 + r = t, quad ii k (1 - r) = -kappa t $
  で、同じように解くと
  $ r = (k - ii kappa) / (k + ii kappa), quad t = (2 k) / (k + ii kappa) $
  です。$r$の分子と分母は共役な複素数なので、$|r| = 1$です。来た粒子は、すべてはね返ります。
]

#step(5, [しみ出しと位相のずれ])[
  $k + ii kappa = sqrt(k^2 + kappa^2) ee^(ii delta)$（$tan delta = kappa slash k$）と書くと、$r = ee^(-2 ii delta)$です。$x < 0$の$phi$は
  $ phi = ee^(ii k x) + ee^(-2 ii delta) ee^(-ii k x) = 2 ee^(-ii delta) cos(k x + delta) $
  で、定在波になります。$kappa -> infinity$（限りなく高い壁）では$delta -> pi slash 2$で、$phi(0) = 0$の固定端と同じです。壁が有限だと$delta < pi slash 2$で、定在波は、固定端のときより段の側へ$(pi slash 2 - delta) slash k$だけずれます。$x > 0$では
  $ |phi|^2 = |t|^2 ee^(-2 kappa x) = (4 k^2) / (k^2 + kappa^2) ee^(-2 kappa x) = (4 E) / V_0 ee^(-2 kappa x) $
  で、粒子は段の中にしみ出します（図1.2）。$phi$が$1 slash ee$になる深さは$1 slash kappa$、確率密度なら$1 slash (2 kappa)$です。

  それでも、$x > 0$の$phi$は定数$t$と実数の関数の積なので、確率流は0です。しみ出した確率は奥へ流れていかず、そこにとどまっています。
]

#zu("1.2", fig12, [確率密度$|phi|^2$（灰色が段、横軸の単位は来る波の波長$lambda$）。(a) $E = 2 V_0$：来る波とはね返る波の干渉で少し波打ち、段の上では一定。(b) $E = V_0 slash 2$：すべてはね返って定在波になり、段の中に指数関数でしみ出す。])

#example("read-2",split:false,title: [段の中にしみ出す電子])[
  $E = 2.0$~eVの電子が、高さ$V_0 = 8.0$~eVの段に来るとします。$V_0 - E = 6.0$~eVなので
  $ kappa = sqrt(2 times 9.11 times 10^(-31) times 6.0 times 1.60 times 10^(-19)) / (1.055 times 10^(-34)) space "m"^(-1) approx 1.25 times 10^10 space "m"^(-1) $
  で、しみ出す深さ$1 slash kappa$は約0.080~nmです。$tan delta = kappa slash k = sqrt(6.0 slash 2.0) = sqrt(3)$なので$delta = pi slash 3$で、$x = 0$の確率密度は$4 E slash V_0 = 1.0$です（定在波の山の高さ4の4分の1）。
]

#stuck[
  #qa(
    [通り抜ける割合は、$|t|^2$ではないのですか。],
    [$|t|^2$は1より大きくなることもあります（$k' < k$なら$t > 1$）。段の上では粒子が遅くなり、同じ流れを運ぶのに大きな密度がいるからです。割合は流れで比べるので、速さの比$k' slash k$をかけた$T = (k' slash k) |t|^2$です。第11巻の弦でも、透過波の振幅は1より大きくなれました。],
  )
]

#misread[
  「段の中にしみ出すのだから、$E < V_0$の粒子も少しは通り抜ける」は誤りです。段がどこまでも続くなら、しみ出した部分の確率流は0で、粒子はすべてはね返ります。

  段の幅が有限なら通り抜けられることを、第2節で見ます。
]

#summary[境目のつなぎ方から反射率が決まり、$E > V_0$でも粒子ははね返ります。\ $E < V_0$では、段の中にしみ出しながら、すべてはね返ります。]

#exercise("E1-0", [反射率から段の高さを求める],kind:[例題])[
質量が一定の粒子が、左からエネルギー9.0~eVで段に入射します。ポテンシャルは左で0、右で一定の正の値$V_0$です。

入射した粒子の4%が反射しました。段の高さと、入射振幅を1としたときの境界での透過振幅を求めてください。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  左から振幅1の波を入射させます。(1)と(2)では$x<0$で$V=0$、$x>0$で$V=V_0>0$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$E > V_0$の段で、$R + T = 1$を、$R$と$T$の式から確かめなさい。],
    [(2)　$E = 2 V_0$のときの$R$と$T$を求めなさい。],
    [(3)　$x < 0$で$V = 0$、$x > 0$で$V = -V_0$の下りの段に、左から$E = V_0 slash 8$の粒子が来ます。$x = 0$で$phi$と$phi'$をつないで$r$、$t$を求め、反射率と透過率を古典的な粒子とくらべなさい。],
  )
]

#exercise("s1.2", [1.2])[
  $x=0$で0から$V_0$に上がる段に、左から振幅1、エネルギー$0<E<V_0$の波を入射させます。$0<delta<pi slash 2$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$|r| = 1$を示し、$tan delta = kappa slash k$として$r = ee^(-2 ii delta)$と書けることを確かめなさい。],
    [(2)　$x < 0$で、段にいちばん近い確率密度の山の位置を、$delta$と$k$で表しなさい。],
    [(3)　$E -> V_0$と$E -> 0$で、$delta$と、$x = 0$の確率密度はどうなりますか。第11巻の自由端・固定端とくらべなさい。],
  )
]

#exercise("s1.3", [1.3])[
  ある物質の表面は、中性子（$m = 1.675 times 10^(-27)$~kg）にとって高さ$V_0 = 2.5 times 10^(-7)$~eVの段になります。表面に垂直に当たる中性子について答えなさい（$ℏ = 1.055 times 10^(-34)$~J·s、1~eV $= 1.60 times 10^(-19)$~J）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　すべてはね返る、いちばん大きな速さを求めなさい。],
    [(2)　速さ5.0~m/sの中性子で、確率密度が境界の値の$1 slash ee$になるまでしみ出す深さを求めなさい。],
    [(3)　速さ10~m/sの中性子の反射率を求めなさい。],
  )
]

#deepdive[
  段の高さが0に近づけば、左右の波数がそろい、反射率は0に近づきます。反対に、右側の波数が0に近づくと、透過振幅は2に近づいても透過率は0に近づきます。振幅だけでは流れの大きさは決まりません。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([階段ポテンシャルの境目のつなぎ方を説明し、反射と透過の振幅を求められる], [ステップ1・2、確認問題1.1]),
  ([確率流から反射率と透過率を求め、量子的な反射を説明できる], [ステップ3、定義（階段ポテンシャルと量子的な反射）、式を読む、図1.1、#study-ref("read-1")[解説例「段を越える電子」]、手が止まりやすいところ、確認問題1.1・1.3]),
  ([$E < V_0$ですべてはね返ることを示し、しみ出す深さと位相のずれを求められる], [ステップ4・5、図1.2、#study-ref("read-2")[解説例「段の中にしみ出す電子」]、よくある誤解、確認問題1.2・1.3]),
)

#nextsec([第2節　トンネル効果])[
  幅が有限の壁なら、しみ出した波が向こう側に届き、粒子が通り抜けられることを見ます。
]
]
