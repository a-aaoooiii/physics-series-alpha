#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：四角い壁（0 < x < a）を通り抜ける定常状態の確率密度 |φ|²。E = 0.8 V0、κa = 1.5（kを1とする単位で κ = 0.5、a = 3）。
// 横軸は来る波の波長 λ = 2π/kを単位にとる（a = 0.477λ）。定数はchecks/gen_fig21.pyで求めた値：
// |r| = 0.936109、arg r = −0.974399、|C|² = 2.927861、|D|² = 3.298960、Re(C*D) = −3.098014、T = 0.123699。
#let ch(q) = (calc.exp(q) + calc.exp(-q)) / 2
#let sh(q) = (calc.exp(q) - calc.exp(-q)) / 2
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.0
  let sy = 0.6
  let aa = 3.0 / (2 * calc.pi)
  rect((0, 0), (aa * sx, 4.3 * sy), fill: c.gray-l, stroke: none)
  line((-1.55 * sx, 0), (1.6 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((1.63 * sx, 0), anchor: "west", lab(size: 8pt)[$x$])
  line((-1.5 * sx, 0), (-1.5 * sx, 4.4 * sy), stroke: 0.5pt + c.sub)
  for (v, t) in ((1, [$1$]), (2, [$2$]), (3, [$3$])) {
    line((-1.5 * sx, v * sy), (-1.5 * sx - 0.08, v * sy), stroke: 0.5pt + c.sub)
    content((-1.5 * sx - 0.12, v * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  content((-1.5 * sx, 4.5 * sy), anchor: "south", lab(size: 8pt)[$|phi|^2$])
  for (v, t) in ((-1, [$-lambda$]), (0, [$0$]), (1, [$lambda$])) {
    line((v * sx, 0), (v * sx, -0.08), stroke: 0.5pt + c.sub)
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt)[#t])
  }
  content((aa * sx, -0.12), anchor: "north", lab(size: 8pt)[$a$])
  content((aa * sx / 2, 4.2 * sy), anchor: "north", lab(size: 8pt, fill: c.sub)[壁])
  fplot(x => 1.876300 + 1.872218 * calc.cos(-0.974399 - 4 * calc.pi * x), -1.5, 0, sx: sx, sy: sy, n: 300, stroke: 1.3pt + c.blue)
  fplot(x => { let q = calc.pi * x; 2.927861 * calc.pow(ch(q), 2) + 3.298960 * calc.pow(sh(q), 2) - 2 * 3.098014 * ch(q) * sh(q) }, 0, aa, sx: sx, sy: sy, n: 60, stroke: 1.3pt + c.blue)
  fplot(x => 0.123699, aa, 1.5, sx: sx, sy: sy, n: 10, stroke: 1.3pt + c.blue)
})

// 図2.2：四角い壁の透過率TをE/V0の関数として描く（√(2mV0) a/ℏ = 3の壁）。青が量子力学、灰色の破線が古典的な粒子（E < V0で0、E > V0で1）。
// E < V0：T = 1/(1 + sinh²(3√(1 − ε))/(4ε(1 − ε)))、E > V0：T = 1/(1 + sin²(3√(ε − 1))/(4ε(ε − 1)))、ε = 1では1/(1 + 9/4)。
#let tun(e) = {
  if e < 0.999 { let q = 3 * calc.sqrt(1 - e); 1 / (1 + calc.pow(sh(q), 2) / (4 * e * (1 - e))) }
  else if e > 1.001 { let q = 3 * calc.sqrt(e - 1); 1 / (1 + calc.pow(calc.sin(q), 2) / (4 * e * (e - 1))) }
  else { 1 / (1 + 9 / 4) }
}
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.5
  let sy = 3.0
  line((0, 0), (4.35 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((4.4 * sx, 0), anchor: "west", lab(size: 8pt)[$E slash V_0$])
  line((0, 0), (0, 1.2 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0, 1.25 * sy), anchor: "south", lab(size: 8pt)[$T$])
  for v in (1, 2, 3, 4) {
    line((v * sx, 0), (v * sx, -0.08), stroke: 0.5pt + c.sub)
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt)[$#v$])
  }
  content((0, -0.12), anchor: "north", lab(size: 8pt)[$0$])
  for (v, t) in ((0.5, [$0.5$]), (1, [$1$])) {
    line((0, v * sy), (-0.08, v * sy), stroke: 0.5pt + c.sub)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  line((0, 0), (1 * sx, 0), (1 * sx, 1 * sy), (4 * sx, 1 * sy), stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"))
  fplot(e => tun(e), 0.002, 4, sx: sx, sy: sy, n: 500, stroke: 1.3pt + c.blue)
  content((2.6 * sx, 0.62 * sy), anchor: "north", lab(size: 8pt, fill: c.blue)[量子力学])
  content((3.4 * sx, 1.04 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[古典的な粒子])
})

#opener(no: 2, title: [トンネル効果], subtitle: [越えられないはずの壁を、粒子が通り抜ける])

#goals(time: [80〜100分],
  [幅が有限の壁で、3~つの場所の解を境目でつなぎ、透過率の式を導ける],
  [#strong[トンネル効果]の透過率が、壁の厚さ・高さと粒子の質量に指数関数でよることを説明し、見積もれる],
  [壁より高いエネルギーでも粒子がはね返ることと、すべて通り抜ける条件を説明できる],
)

#prereq[第1節（階段ポテンシャル）、第24巻第3・#box[4節]（エバネッセント波、薄膜干渉）、第2巻第7節（双曲線関数）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第1節では、どこまでも続く段に$E < V_0$の粒子が来ると、段の中にしみ出しながらも、すべてはね返ることを見ました。

では、高い部分が有限の幅で終わり、その先がまた低くなっていたら、どうでしょうか。しみ出した波は、壁の向こう側に届くかもしれません。

光では、同じことがすでに起きていました。第24巻第3節で見たように、全反射の境目のすぐ近くに別のガラスを置くと、エバネッセント波がそこに届き、光の一部がすき間を通り抜けます。

粒子でも、エネルギーが足りないのに壁を通り抜けることが起こります。この#strong[トンネル効果]は、原子核の崩壊や星の中の核融合、原子を1~つずつ見る顕微鏡など、多くの現象のもとになっています。

#recall(src: [第1節、第24巻第3節、第2巻第7節])[
  - 階段ポテンシャル（第1節）：境目では$phi$と$phi'$がつながります。$E < V_0$の段の中では$phi prop ee^(-kappa x)$（$kappa = sqrt(2 m (V_0 - E)) slash ℏ$）で、確率流は0です。
  - エバネッセント波（第24巻第3節）：全反射のとき、境目の向こう側には振幅が$ee^(-kappa z)$で減る波があり、エネルギーは時間平均で向こうへ流れません。すぐ近くに別のガラスを置くと、光の一部が通り抜けます。
  - 双曲線関数（第2巻第7節）：$cosh x = (ee^x + ee^(-x)) slash 2$、$sinh x = (ee^x - ee^(-x)) slash 2$で、$cosh^2 x - sinh^2 x = 1$、$(cosh x)' = sinh x$、$(sinh x)' = cosh x$です。$x$が大きいと$cosh x approx sinh x approx ee^x slash 2$です。
]

#part[壁を通り抜ける]

#step(1, [3~つの場所の波])[
  $0 < x < a$で$V = V_0$、その外で$V = 0$の壁に、左から$E < V_0$の粒子が来るとします。$k = sqrt(2 m E) slash ℏ$、$kappa = sqrt(2 m (V_0 - E)) slash ℏ$として、定常状態を
  $ phi(x) = cases(ee^(ii k x) + r ee^(-ii k x) & quad (x < 0), C cosh kappa x + D sinh kappa x & quad (0 < x < a), t ee^(ii k (x - a)) & quad (x > a)) $
  とおきます。壁の中では、$ee^(kappa x)$と$ee^(-kappa x)$の両方が使えます。幅が有限なので、$ee^(kappa x)$も限りなく大きくはならないからです。

  $cosh$と$sinh$で書いたのは、$x = 0$での値と傾きがすぐ読めるからです。$x > a$の波を$ee^(ii k (x - a))$と書いたのは、$x = a$での値が$t$になるようにするためで、$|t|$は変わりません。
]

#step(2, [左の境目])[
  $x = 0$では$cosh 0 = 1$、$sinh 0 = 0$なので、$phi$と$phi'$がつながる条件は
  $ 1 + r = C, quad ii k (1 - r) = kappa D $
  です。
]

#step(3, [右の境目])[
  $x = a$では
  $ C cosh kappa a + D sinh kappa a = t, quad kappa (C sinh kappa a + D cosh kappa a) = ii k t $
  です。1~つめに$cosh kappa a$をかけ、2~つめを$kappa$で割って$sinh kappa a$をかけたものを引くと、$cosh^2 - sinh^2 = 1$から$C$だけが残ります。$D$も同じように求めると
  $ C = t (cosh kappa a - (ii k) / kappa sinh kappa a), quad D = t ((ii k) / kappa cosh kappa a - sinh kappa a) $
  です。
]

#step(4, [通り抜ける割合])[
  ステップ2の2~つの式から$r$を消すと（2~つめを$ii k$で割って足す）
  $ 2 = C + kappa / (ii k) D = C - (ii kappa) / k D $
  です。ステップ3の$C$、$D$を入れると、$t$の係数は$2 cosh kappa a + ii (kappa slash k - k slash kappa) sinh kappa a$になるので
  $ t = 1 / (cosh kappa a + ii (kappa^2 - k^2) / (2 k kappa) sinh kappa a) $
  です。壁の両側で波数は同じ$k$なので、透過率は$T = |t|^2$です。分母の絶対値の2乗を、$cosh^2 = 1 + sinh^2$を使って書きかえると
  $ 1 / T = 1 + (1 + (kappa^2 - k^2)^2 / (4 k^2 kappa^2)) sinh^2 kappa a = 1 + (kappa^2 + k^2)^2 / (4 k^2 kappa^2) sinh^2 kappa a $
  です。$kappa^2 + k^2 = 2 m V_0 slash ℏ^2$、$k^2 kappa^2 = (2 m slash ℏ^2)^2 E (V_0 - E)$を入れると
  $ 1 / T = 1 + (V_0^2 sinh^2 kappa a) / (4 E (V_0 - E)) $
  が得られます。壁を通り抜ける定常状態の確率密度を、図2.1に描きました。
]

#definition(title: [定義　トンネル効果])[
  $E < V_0$の粒子が、高さ$V_0$、幅$a$の壁を通り抜けることを、#strong[トンネル効果]（tunnel effect）と呼びます。通り抜ける割合（透過率）は
  $ T = (1 + (V_0^2 sinh^2 kappa a) / (4 E (V_0 - E)))^(-1), quad kappa = sqrt(2 m (V_0 - E)) / ℏ $
  です。
]

#readeq[
  - #strong[厚い壁]：$kappa a >> 1$では$sinh kappa a approx ee^(kappa a) slash 2$で、1は無視できるので
    $ T approx (16 E (V_0 - E)) / V_0^2 ee^(-2 kappa a) $
    です。$ee^(-2 kappa a)$は、しみ出す波の確率密度が、壁の厚さ$a$のあいだに減る割合です。
  - #strong[敏感さ]：壁を$Delta a$厚くすると、$T$はおよそ$ee^(-2 kappa Delta a)$~倍になります。$kappa prop sqrt(m (V_0 - E))$なので、重い粒子や高い壁では、通り抜ける割合が極端に小さくなります。
  - #strong[流れ]：壁の中の確率流は$(ℏ kappa slash m) op("Im")(C^* D)$で、場所によらず$(ℏ k slash m) T$に等しくなります（確認問題2.1）。$ee^(-kappa x)$だけでは流れは0でした（第1節）が、$ee^(kappa x)$と$ee^(-kappa x)$が両方あり、$C^* D$の虚部が0でなければ流れが生まれます。
]

#zu("2.1", fig21, [壁（灰色）を通り抜ける定常状態の確率密度（$E = 0.8 V_0$、$kappa a = 1.5$、$T approx 0.12$）。左では来る波とはね返る波が干渉し、壁の中で減って、右には一定の小さな密度が残る。])

図の右側は、波が進んでも密度が変わりません。左側で密度が波打つのは、入射波と反射波が重なるからです。左右で波数が同じなので、右側の密度を入射波だけの密度で割ると透過率になります。

#example("read-3",split:false,title: [原子1~個ぶんのすき間])[
  $E = 1.0$~eVの電子が、高さ$V_0 = 5.0$~eV、幅$a = 0.50$~nmの壁に、左から来るとします。$V_0 - E = 4.0$~eVなので
  $ kappa = sqrt(2 times 9.11 times 10^(-31) times 4.0 times 1.60 times 10^(-19)) / (1.055 times 10^(-34)) space "m"^(-1) approx 1.024 times 10^10 space "m"^(-1) $
  で、$kappa a approx 5.12$です。厚い壁の式で
  $ T approx (16 times 1.0 times 4.0) / 5.0^2 ee^(-2 times 5.12) approx 9.1 times 10^(-5) $
  です。幅が0.60~nmになると$T approx 1.2 times 10^(-5)$で、0.1~nm（原子1~個の大きさよりも小さい）広がるだけで、約8分の1になります。

  金属の針と表面のすき間を流れる電流は、このように距離に敏感なので、表面の原子の凹凸を読み取れます（走査型トンネル顕微鏡）。

  同じ壁に陽子（質量は電子の1836~倍）が来ると、$kappa a approx 219$で、$T$は$10^(-190)$ほどしかありません。
]

#part[壁より高いエネルギー]

#step(5, [壁を越えるエネルギーでの透過率])[
  $E > V_0$では、壁の中の$phi$は、$k' = sqrt(2 m (E - V_0)) slash ℏ$の波です。ステップ1〜4の計算は、$kappa$を$ii k'$に置きかえれば、そのまま使えます。

  $sinh(ii theta) = (ee^(ii theta) - ee^(-ii theta)) slash 2 = ii sin theta$なので、$sinh^2 kappa a = -sin^2 k' a$、$V_0 - E = -(E - V_0)$となり
  $ T = (1 + (V_0^2 sin^2 k' a) / (4 E (E - V_0)))^(-1) $
  です。古典的な粒子ならすべて通り抜けるエネルギーでも、一般に$T < 1$で、はね返りが残ります。ところが$k' a = n pi$（$n = 1, 2, dots$）、つまり壁の幅が、壁の中の半波長の整数倍のときは、$sin k' a = 0$で$T = 1$になります（図2.2）。

  壁の両端ではね返る波が、ちょうど打ち消し合うからで、膜の上の面と下の面で反射した光が打ち消し合う、第24巻第4節の薄膜干渉と同じしくみです。
]

#zu("2.2", fig22, [四角い壁の透過率（$sqrt(2 m V_0) a slash ℏ = 3$の壁）。$E < V_0$でも少し通り抜け（トンネル効果）、$E > V_0$でもはね返りが残る。$E approx 2.1 V_0$で、すべて通り抜ける。灰色の破線は古典的な粒子。])

#stuck[
  #qa(
    [壁の中で見つかった粒子は、運動エネルギーが負なのですか。],
    [位置を測って、壁の中に粒子を見つけることはできます。けれども、しみ出す深さ$1 slash kappa$より細かく位置を決めると、運動量に$ℏ kappa$くらいのばらつきが生まれ、運動エネルギーは$ℏ^2 kappa^2 slash (2 m) = V_0 - E$くらい、つまりちょうど足りない分だけ増えてしまいます（第38巻第10節の幅の反比例関係です）。「エネルギーが足りないのに壁の中にいる」という矛盾は、測っていない波動関数に、古典的な粒子の絵を当てはめたときに生まれます。],
  )
]

#misread[
  「壁を通り抜けた粒子は、エネルギーを使って遅くなっている」は誤りです。定常状態のエネルギーはどこでも$E$で、通り抜けた波の波数は、来る波と同じ$k$です。減るのは、通り抜ける確率です。
]

#summary[$E < V_0$でも、厚い壁を、$ee^(-2 kappa a)$に比例する割合で通り抜けます（トンネル効果）。\ 壁より高いエネルギーでは、壁の幅が半波長の整数倍のとき、すべて通り抜けます。]

#exercise("E2-0", [透過率を10分の1にする厚さ],kind:[例題])[
左右でポテンシャルが0の長方形の壁に、高さより低い一定のエネルギーの粒子を当てます。壁の中の減衰定数は$kappa=8.0 space "nm"^(-1)$、初めの幅は0.75~nmです。

厚い壁の近似で、透過率を初めの10分の1にするには幅を何nm増やせばよいですか。$ln 10 approx 2.30$とします。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  $0<x<a$で高さ$V_0$、外側で0の壁に、左から振幅1の波が入射します。$0<E<V_0$、$k=sqrt(2 m E) slash ℏ$、$kappa=sqrt(2 m (V_0-E)) slash ℏ$です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　壁の中の$phi = C cosh kappa x + D sinh kappa x$の確率流が$(ℏ kappa slash m) op("Im")(C^* D)$で、場所によらないことを示しなさい。],
    [(2)　左端で$C=1+r$、$kappa D=ii k(1-r)$です。この式を使って、(1)の確率流が$(ℏ k slash m)(1 - |r|^2)$に等しいことを示しなさい。],
    [(3)　$E = V_0 slash 2$、$kappa a = 2.0$のとき、正確な式と厚い壁の式で$T$を求め、くらべなさい。],
  )
]

#exercise("s2.2", [2.2])[
  電子（質量$m = 9.11 times 10^(-31)$~kg）が、エネルギー2.0~eVで、高さ3.0~eVの壁に来ます（$ℏ = 1.055 times 10^(-34)$~J·s、1~eV $= 1.60 times 10^(-19)$~J）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　幅$a = 1.0$~nmのとき、$kappa a$と$T$を求めなさい。],
    [(2)　幅を2.0~nmにすると、$T$は何倍になりますか。],
    [(3)　幅1.0~nmのまま、壁の高さを3.5~eVに上げると、$T$は何倍になりますか。],
  )
]

#exercise("s2.3", [2.3])[
  幅$a$、高さ$V_0>0$の長方形の壁に、エネルギー$E>V_0$の粒子が入射します。外側のポテンシャルは0で、壁の中の波数は$k'=sqrt(2 m(E-V_0)) slash ℏ$です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$T = 1$になる条件$k' a = n pi$を、壁の中の波長$lambda' = 2 pi slash k'$を使って言いかえなさい。],
    [(2)　$sqrt(2 m V_0) a slash ℏ = 3$の壁で、$T = 1$になるいちばん低いエネルギーは$V_0$の何倍ですか。],
    [(3)　$E -> V_0$で$T$は$1 slash (1 + m V_0 a^2 slash (2 ℏ^2))$に近づくことを示し、(2)の壁で値を求めなさい。],
  )
]

#deepdive[
  壁を厚くする極限と、粒子のエネルギーを壁の高さに近づける極限を区別しましょう。幅を固定したまま$E$を$V_0$に近づけると、$kappa a$は小さくなります。厚い壁の近似は使えないので、確認問題2.3では正確な式から出発します。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([3~つの場所の解を境目でつなぎ、透過率の式を導ける], [ステップ1〜4、図2.1、確認問題2.1]),
  ([トンネル効果の透過率が、壁の厚さ・高さと質量に指数関数でよることを説明し、見積もれる], [定義（トンネル効果）、式を読む、#study-ref("read-3")[解説例「原子1~個ぶんのすき間」]、手が止まりやすいところ、よくある誤解、確認問題2.1・2.2]),
  ([壁より高いエネルギーでもはね返ることと、すべて通り抜ける条件を説明できる], [ステップ5、図2.2、確認問題2.3]),
)

#nextsec([第3節　有限の深さの井戸])[
  向きを逆にした壁、つまり有限の深さの井戸に粒子を閉じこめ、とびとびのエネルギーを求めます。
]
]
