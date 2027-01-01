#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：いろいろな天体の表面での |Φ|（c = 1、単位のない数）を対数の目盛りで。地球 7.0e-10、太陽 2.1e-6、
// 白色矮星（シリウスB）2.7e-4、中性子星 0.17。0.01 より小さければニュートン極限がよく合う。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.75
  let bw = 0.9
  let lg(v) = calc.log(v, base: 10)
  // 縦軸：log10 |Φ| を −10 から 0 まで
  let sy = 0.3
  let y(v) = (lg(v) + 10) * sy
  line((0, 0), (0, 10.8 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0, 10.9 * sy), anchor: "south", lab(size: 8pt)[$|Phi|$])
  for e in (-10, -8, -6, -4, -2, 0) {
    line((0, (e + 10) * sy), (-0.08, (e + 10) * sy), stroke: 0.5pt + c.sub)
    content((-0.12, (e + 10) * sy), anchor: "east", lab(size: 7.5pt)[$10^(#e)$])
  }
  line((0, 0), (5.6, 0), stroke: 0.6pt + c.sub)
  let bars = (([地球], 7.0e-10), ([太陽], 2.1e-6), ([白色矮星], 2.7e-4), ([中性子星], 0.17))
  for (i, (nm, v)) in bars.enumerate() {
    let x0 = 0.4 + i * 1.3
    rect((x0, 0), (x0 + bw, y(v)), fill: c.blue.transparentize(35%), stroke: 0.6pt + c.blue)
    content((x0 + bw / 2, -0.1), anchor: "north", lab(size: 7.5pt)[#nm])
  }
  line((0, y(0.01)), (5.6, y(0.01)), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  content((5.65, y(0.01)), anchor: "west", lab(size: 7.5pt, fill: c.orange)[$0.01$：これより下は弱い重力])
})

// 図5.2：地球のまわりで、すぐ近くを自由落下する2つの物体の間隔 ξ（はじめの間隔を1とする）。縦に並べると
// ξ = cosh(ωt)（青、ω² = 2GM/r³）で広がり、横に並べると ξ = cos(ω' t)（橙、ω'² = GM/r³）で縮む。一様な重力なら間隔は変わらない（灰）。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.4
  let sy = 1.6
  line((0, 0), (1.6 * sx + 0.4, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((1.6 * sx + 0.45, 0), anchor: "west", lab(size: 8pt)[$omega t$])
  line((0, 0), (0, 2.6 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0, 2.65 * sy), anchor: "south", lab(size: 8pt)[間隔$xi slash xi_0$])
  for k in (1, 2) {
    line((0, k * sy), (-0.08, k * sy), stroke: 0.5pt + c.sub)
    content((-0.12, k * sy), anchor: "east", lab(size: 7.5pt)[#k])
  }
  for k in (1,) {
    line((k * sx, 0), (k * sx, -0.08), stroke: 0.5pt + c.sub)
    content((k * sx, -0.12), anchor: "north", lab(size: 7.5pt)[#k])
  }
  let up = range(0, 41).map(j => { let t = j * 1.5 / 40; (t * sx, calc.cosh(t) * sy) })
  let side = range(0, 41).map(j => { let t = j * 1.5 / 40; (t * sx, calc.cos(t / calc.sqrt(2)) * sy) })
  line(..up, stroke: 1.4pt + c.blue)
  line(..side, stroke: 1.4pt + c.orange)
  line((0, sy), (1.5 * sx, sy), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  content((1.52 * sx, calc.cosh(1.5) * sy), anchor: "west", lab(size: 7.5pt, fill: c.blue)[縦に並べた2つ：広がる])
  content((1.52 * sx, calc.cos(1.5 / calc.sqrt(2)) * sy), anchor: "west", lab(size: 7.5pt, fill: c.orange)[横に並べた2つ：縮む])
  content((1.52 * sx, sy + 0.12), anchor: "west", lab(size: 7.5pt, fill: c.sub)[一様な重力：変わらない])
})

#opener(no: 5, title: [ニュートン極限], subtitle: [測地線から、ニュートンの重力が戻ってくる])

#goals(time: [80〜100分],
  [重力が弱く動きがゆっくりした極限（#strong[ニュートン極限]）で、測地線方程式がニュートンの運動方程式になることを示せる],
  [計量の$g_(0 0)$と重力ポテンシャルの関係を使い、天体ごとに重力の強さを見積もれる],
  [潮汐力が、時空の曲率テンソルの成分$R^i""_(0 j 0)$と同じものであることを確かめられる],
)

#prereq[#box[第1節]（潮汐力）、#box[第3節]（$g_(0 0) approx -(1 + 2 Phi)$）、#box[第4節]（時空の測地線方程式）、#box[第6巻]#sym.wj;#box[第2節]（重力ポテンシャルエネルギー、脱出速度）、#box[第47巻]#sym.wj;#box[第4節]（クリストッフェル記号）、#box[第47巻]#sym.wj;#box[第7節]（リーマン曲率テンソル）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第4節]で、自由落下する物体は時空の測地線をたどることを見ました。これが正しいなら、太陽のまわりの惑星や、地上で落ちるリンゴの運動は、ニュートンの万有引力の法則と（ほぼ）同じでなければなりません。

この節では、重力が弱く、物体が光よりずっとゆっくり動くとき、測地線方程式がニュートンの運動方程式に戻ることを確かめます。

あわせて、#box[第1節]の潮汐力が、時空の曲率そのものであることを見ます。

#recall(src: [#box[第1・3・4節]、#box[第6巻]#sym.wj;#box[第2節]、#box[第47巻]#sym.wj;#box[第4・7節]])[
  - 時空の測地線方程式（#box[第4節]）：$upright(d)^2 x^lambda slash upright(d) tau^2 + Gamma^lambda_(alpha beta) u^alpha u^beta = 0$です。$u^mu = upright(d) x^mu slash upright(d) tau$、$Gamma^lambda_(alpha beta) = (1 slash 2) g^(lambda nu) (partial_alpha g_(beta nu) + partial_beta g_(alpha nu) - partial_nu g_(alpha beta))$（#box[第47巻]#sym.wj;#box[第4節]）です。
  - 弱い重力の$g_(0 0)$（#box[第3節]）：$c = 1$で$g_(0 0) approx -(1 + 2 Phi)$です（$Phi$は1~kgあたりの重力ポテンシャルエネルギーを$c^2$で割った、単位のない数）。
  - 重力ポテンシャルエネルギーと脱出速度（#box[第6巻]#sym.wj;#box[第2節]）：質量$M$の天体から距離$r$で$U = -G M m slash r$、表面からの脱出速度は$v_"esc" = sqrt(2 G M slash R)$です。
  - 潮汐力（#box[第1節]）：質量$M$から距離$r$では、縦に$Delta z$離れた2点の相対的な加速度は$2 G M Delta z slash r^3$（遠ざかる向き）、横に$Delta x$離れると$-G M Delta x slash r^3$です。
  - リーマン曲率テンソル（#box[第47巻]#sym.wj;#box[第7節]）：$R^i""_(j k l) = partial_k Gamma^i_(l j) - partial_l Gamma^i_(k j) + Gamma^i_(k m) Gamma^m_(l j) - Gamma^i_(l m) Gamma^m_(k j)$です。
]

#part[測地線からニュートンの法則へ]

#step(1, [弱い重力と、ゆっくりした運動])[
  計量を、ミンコフスキー計量からのずれ$h_(mu nu)$で$g_(mu nu) = eta_(mu nu) + h_(mu nu)$と書き、次の3~つを仮定します。
  - 重力が弱い：$h_(mu nu)$の成分は1よりずっと小さく、$h$の2~乗は落とします。
  - 時間とともに変わらない：$partial_0 h_(mu nu) = 0$です。
  - ゆっくり動く：$|upright(d) x^i slash upright(d) tau| << upright(d) t slash upright(d) tau$です（$c = 1$で、速さが1よりずっと小さい）。
  測地線方程式の空間の成分で、$alpha$、$beta$の和を$0$と空間の添字に分けると
  $ (dif^2 x^i) / (dif tau^2) + Gamma^i_(0 0) ((dif t) / (dif tau))^2 + (dots.c) = 0 $
  です。省略した各項には空間成分$upright(d) x^j slash upright(d) tau$が少なくとも1つ含まれます。速さが光速に比べて十分小さいので、ここではこれらの項を無視します。
]

#step(2, [$Gamma^i_(0 0)$を計算する])[
  #box[第47巻]#sym.wj;#box[第4節]の式から
  $ Gamma^i_(0 0) = 1 / 2 g^(i nu) (partial_0 g_(0 nu) + partial_0 g_(0 nu) - partial_nu g_(0 0)) $
  です。計量は時間に依存しないので、$partial_0$を含む2つの項は0です。残る微分はすでに$h$の1~次です。逆計量の補正をかけると2~次になるため、$g^(i nu)$には$eta^(i nu)$を使えます。$eta^(i j)=delta^(i j)$より
  $ Gamma^i_(0 0) approx -1 / 2 partial_i g_(0 0) = -1 / 2 partial_i h_(0 0) $
  です。ゆっくり動くときは$upright(d) t slash upright(d) tau approx 1$で、$tau$と$t$を区別しなくてよいので、空間の成分は
  $ (dif^2 x^i) / (dif t^2) = 1 / 2 partial_i h_(0 0) $
  になります。
]

#theorem(title: [定理　ニュートン極限])[
  重力が弱く、時間とともに変わらず、物体が光よりずっとゆっくり動く極限、つまり#strong[ニュートン極限]（Newtonian limit）では、計量の$0 0$~成分を$g_(0 0) = -(1 + 2 Phi)$と書くと、測地線方程式は
  $ (dif^2 bold(x)) / (dif t^2) = -nabla Phi $
  になります。$Phi$はニュートンの重力ポテンシャル（1~kgあたり、$c = 1$）で、天体のまわりでは$Phi = -G M slash r$です。
]

#readeq[
  - #strong[同じ$g_(0 0)$]：$h_(0 0) = -2 Phi$を入れると$partial_i h_(0 0) slash 2 = -partial_i Phi$です。#box[第3節]で時計の進み方から決めた$g_(0 0)$と、ここで落ちる運動から決めた$g_(0 0)$は、同じ式です。重力赤方偏移と、物体が落ちることは、時空の同じ性質から出てきます。
  - #strong[SIに戻す]：$Phi$を$Phi slash c^2$、$t$を$c t$に戻すと、$upright(d)^2 bold(x) slash upright(d) t^2 = -nabla Phi$のままで、$Phi = -G M slash r$です。
  - #strong[使える範囲]：物体がゆっくり動くことに加えて、#h(1.2pt)$|Phi|$が1にくらべて小さいことが条件です。脱出速度を使うと$|Phi| = v_"esc"^2 slash 2$（$c = 1$）なので、脱出速度が光速よりずっと小さい天体なら、ニュートンの重力がよく合います。
]

#example("read-5",split:false,title: [天体のまわりの重力の強さ])[
  表面での$|Phi| = G M slash (R c^2)$は、地球で$7.0 times 10^(-10)$、太陽で$2.1 times 10^(-6)$（#box[第2節]の確認問題2.3）、白色矮星のシリウスBで$2.7 times 10^(-4)$、中性子星で$0.17$です（図5.1）。

  地球の脱出速度11.2~#box[km/s]からも$|Phi| = (1.12 times 10^4 slash (3.0 times 10^8))^2 slash 2 approx 7.0 times 10^(-10)$が出ます。太陽系の中では、ニュートン極限はとてもよく合い、ずれは$10^(-6)$程度の小さな補正です。

  中性子星では補正が大きく、計量の全体（#box[第6節]）を使う必要があります。
]

#zu("5.1", fig51, [いろいろな天体の表面での$|Phi| = G M slash (R c^2)$（対数の目盛り）。#h(1.2pt)$|Phi|$が小さいほど、ニュートンの重力がよく合う。中性子星では、もうニュートン極限は使えない。])

#part[潮汐力は、時空の曲率]

#step(3, [近くの2~つの測地線])[
  すぐ近くを自由落下する2~つの物体の位置を、$x^i (t)$と$x^i (t) + xi^i (t)$とし、間隔$xi^i$は小さいとします。ニュートン極限の式を2~つ書いて引くと
  $ (dif^2 xi^i) / (dif t^2) = -partial_i Phi(bold(x) + bold(xi)) + partial_i Phi(bold(x)) approx -partial_i partial_j Phi thin xi^j $
  です（テイラー展開の1~次）。$Phi = -G M slash r$の点$(0, 0, r)$では、0でない2~階微分は
  $ partial_z^2 Phi = -(2 G M) / r^3, quad partial_x^2 Phi = partial_y^2 Phi = (G M) / r^3 $
  だけなので、縦の間隔は加速度$2 G M xi^z slash r^3$で広がり、横の間隔は$-G M xi^x slash r^3$で縮みます。#box[第1節]の潮汐力そのものです（図5.2）。
]

#step(4, [曲率テンソルの成分を計算する])[
  同じ極限で、曲率テンソルの成分$R^i""_(0 j 0)$を#box[第47巻]#sym.wj;#box[第7節]の定義から計算します。
  $ R^i""_(0 j 0) = partial_j Gamma^i_(0 0) - partial_0 Gamma^i_(j 0) + Gamma^i_(j lambda) Gamma^lambda_(0 0) - Gamma^i_(0 lambda) Gamma^lambda_(j 0) $
  です。計量が時間によらないので第2~項は0です。第3・4~項は、それぞれ$h$の1~次の量であるクリストッフェル記号を2つかけたものです。ここでは$h$の1~次まで残すので、第1~項だけを計算します。

  ステップ2の$Gamma^i_(0 0) = -partial_i h_(0 0) slash 2 = partial_i Phi$から
  $ R^i""_(0 j 0) = partial_j partial_i Phi $
  です。ステップ3の式とくらべると、次の定理になります。
]

#theorem(title: [定理　潮汐力と曲率])[
  ニュートン極限では、すぐ近くを自由落下する2~つの物体の間隔$xi^i$は
  $ (dif^2 xi^i) / (dif t^2) = -R^i""_(0 j 0) xi^j, quad R^i""_(0 j 0) = partial_i partial_j Phi $
  に従います。間隔の加速度を決めるのは、ポテンシャルを位置で2~回微分した量です。これは時空の曲率テンソルの成分にあたります。
]

#zu("5.2", fig52, [地球のまわりで、すぐ近くを自由落下する2~つの物体の間隔。縦に並べると広がり（青、$omega^2 = 2 G M slash r^3$）、横に並べると縮む（橙）。一様な重力（灰）では変わらない。$xi_0$ははじめの間隔。$r$を一定とみた曲線で、実際の落下によく合うのは$omega t$が1よりずっと小さいあいだ。])

#stuck[
  #qa(
    [ステップ2で、$g^(i nu)$を$eta^(i nu)$に置きかえてよいのはなぜですか。],
    [かっこの中の$partial_nu g_(0 0)$は、すでに$h$の1~次の小ささです。$g^(i nu) = eta^(i nu) + (h "の1次")$のずれをかけると$h$の2~次になり、弱い重力では落とせるからです。],
  )
]

#misread[
  「一般相対論では、重力は力ではないので、ニュートンの重力の式は使えない」は誤りです。重力が弱く、動きがゆっくりしていれば、測地線方程式はニュートンの運動方程式に戻ります。

  太陽系の運動の大部分は、ニュートンの重力で正しく計算でき、一般相対論はそこに小さな補正（#box[第7〜9節]）を加えます。
]

#summary[重力が弱く動きがゆっくりなら、測地線方程式はニュートンの法則に戻ります。\ 近くを落ちる2物体の間隔を変える潮汐力は、時空の曲率です。]

#exercise("E5-0", [重力が消える点の両側],kind:[例題])[
$c=1$とし、原点の近くで弱い重力のポテンシャルが$Phi=k(x^2-y^2) slash 2$だとします。$k>0$です。原点での加速度を求め、原点の両側に等距離だけ離して静かに放した2つの粒子の間隔が、初めにどう変わるかを$x$#sym.wj;軸と$y$#sym.wj;軸で比べてください。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  ニュートン極限を確かめます（$c = 1$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　地表の近くで$Phi = g z$とすると、ニュートン極限の式から、落ちる加速度が$g$になることを確かめなさい。],
    [(2)　測地線方程式の$t$#sym.wj;成分から、$E = (1 + 2 Phi) upright(d) t slash upright(d) tau$が一定であることを示しなさい（$g_(0 0) = -(1 + 2 Phi)$、$g_(0 i) = 0$、$Phi$は時間によらない）。],
    [(3)　規格化$(1 + 2 Phi) dot(t)^2 - dot(bold(x))^2 = 1$を使い、$Phi$と速さの2~乗の1~次までで$E approx 1 + Phi + v^2 slash 2$を示しなさい。$E - 1$の保存は、何の保存則ですか。],
  )
]

#exercise("s5.2", [5.2])[
  重力の強さを見積もります（$c = 3.0 times 10^8$~#box[m/s]）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　木星の表面からの脱出速度59.5~#box[km/s]から、木星の表面の$|Phi|$を求めなさい。],
    [(2)　太陽の表面の時計は、遠くの時計にくらべて、1~年（$3.16 times 10^7$~s）で何s遅れますか（#h(1.2pt)$|Phi| = 2.1 times 10^(-6)$）。],
    [(3)　$|Phi| = 0.5$になる天体の脱出速度は、光速の何倍ですか。],
  )
]

#exercise("s5.3", [5.3])[
  潮汐力と曲率を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$Phi = -G M slash r$の、点$(0, 0, r)$での$partial_i partial_j Phi$をすべて求め、3~つの対角成分の和が0であることを確かめなさい。],
    [(2)　間隔の式から、縦に並べた2~つの物体の間隔が$xi_0 cosh(omega t)$（$omega^2 = 2 G M slash r^3$）で広がることを示しなさい（はじめは同じ速さで、$r$は一定とみます）。],
    [(3)　地表（$G M slash R^3 = 1.54 times 10^(-6) space "s"^(-2)$）で、1~m縦に離して同時に静かに落とした2~つの物体は、3~s後に何m余分に離れますか。],
  )
]

#deepdive[
  確認問題5.3（1）で、真空の中では$partial_i partial_i Phi = 0$でした。物質があると、重力のポテンシャルは、電場のポアソン方程式（#box[第17巻]#sym.wj;#box[第9節]「ポアソン方程式」）と同じ形の$nabla^2 Phi = 4 pi G rho$を満たします。

  $R^i""_(0 i 0) = nabla^2 Phi$はリッチテンソルの成分$R_(0 0)$なので、この式は「リッチテンソルが物質の密度で決まる」と読めます。

  これを相対論の形に仕上げたのが、#box[第49巻]#sym.wj;#box[第2節]「アインシュタイン方程式」です。一般の測地線のあいだの間隔の式（測地線偏差の式）は$D^2 xi^mu slash upright(d) tau^2 = -R^mu""_(alpha nu beta) u^alpha xi^nu u^beta$です。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ニュートン極限で、測地線方程式がニュートンの運動方程式になることを示せる], [ステップ1・2、定理（ニュートン極限）、式を読む、手が止まりやすいところ、よくある誤解、確認問題5.1]),
  ([$g_(0 0)$と重力ポテンシャルの関係を使い、天体ごとに重力の強さを見積もれる], [#study-ref("read-5")[解説例「天体のまわりの重力の強さ」]、図5.1、確認問題5.2]),
  ([潮汐力が、曲率テンソルの成分と同じであることを確かめられる], [ステップ3・4、定理（潮汐力と曲率）、図5.2、確認問題5.3]),
)

#nextsec([第6節　シュヴァルツシルト時空])[
  球対称な天体のまわりの時空の計量（シュヴァルツシルト計量）を使い、重力が強くても使える時計の進み方と、空間の曲がり方を調べます。質量を長さで測る$G = 1$の単位も導入します。
]
]
