#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：シュヴァルツシルト解の成分を r/r_s の関数として。−g_tt = A = 1 − r_s/r（青）、g_rr = B = 1/(1 − r_s/r)（橙の破線、
// 縦 4 で切る）、積 AB = 1（灰の点線）。r → ∞ で A、B → 1、r → r_s で A → 0、B → ∞。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.45
  let sy = 0.85
  xy-axes(x0: 0, x1: 6.3, y0: 0, y1: 4.2, sx: sx, sy: sy, xt: (1, 2, 3, 4, 5, 6), yt: (1, 2, 3, 4), xl: [$r slash r_"s"$], yl: [成分])
  let An = range(0, 81).map(j => { let x = 1 + j * 5.2 / 80; (x * sx, (1 - 1 / x) * sy) })
  line(..An, stroke: 1.4pt + c.blue)
  let x0 = 4 / 3
  let Bn = range(0, 81).map(j => { let x = x0 + j * (6.2 - x0) / 80; (x * sx, 1 / (1 - 1 / x) * sy) })
  line(..Bn, stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  line((1 * sx, 1 * sy), (6.2 * sx, 1 * sy), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"))
  line((1 * sx, 0), (1 * sx, 4.1 * sy), stroke: (paint: c.red, thickness: 0.6pt, dash: "dashed"))
  content((6.25 * sx, (1 - 1 / 6.2) * sy - 0.05), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$-g_(t t) = A$])
  content((6.25 * sx, 1 / (1 - 1 / 6.2) * sy + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$g_(r r) = B$])
  content((2.1 * sx, 1 * sy + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$A B = 1$])
  content((0.95 * sx, 4.0 * sy), anchor: "east", lab(size: 8pt, fill: c.red)[$r = r_"s"$])
})

// 図3.2：バーコフの定理の例。左：球対称に脈打つ星（実線と破線は時刻の違う表面）。外の計量は質量 M の
// シュヴァルツシルト解のままで変わらない。右：球殻の中の空洞は平らな時空（ニュートンの球殻の定理に対応）。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  circle((0, 0), radius: 0.85, fill: c.orange.transparentize(70%), stroke: 0.9pt + c.orange)
  circle((0, 0), radius: 1.1, stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  for a in (30deg, 150deg, 270deg) {
    arr((0.88 * calc.cos(a), 0.88 * calc.sin(a)), (1.08 * calc.cos(a), 1.08 * calc.sin(a)), color: c.orange, s: 0.45)
  }
  content((0, 0), lab(size: 8pt)[星])
  content((0, -1.45), anchor: "north", lab(size: 8pt)[外：質量$M$のシュヴァルツシルト解])
  content((0, -1.85), anchor: "north", lab(size: 8pt)[（表面が動いても変わらない）])
  let x0 = 5.2
  circle((x0, 0), radius: 1.15, fill: c.blue.transparentize(65%), stroke: 0.8pt + c.blue)
  circle((x0, 0), radius: 0.85, fill: white, stroke: 0.8pt + c.blue)
  content((x0, 0), lab(size: 8pt)[平ら])
  content((x0 + 1.0, 1.0), anchor: "south-west", lab(size: 8pt, fill: c.blue)[球殻])
  content((x0, -1.45), anchor: "north", lab(size: 8pt)[殻の中の空洞：平らな時空])
  content((x0, -1.85), anchor: "north", lab(size: 8pt)[（外は質量$M$のシュヴァルツシルト解）])
})

#opener(no: 3, title: [シュヴァルツシルト解], subtitle: [球対称な真空の時空を、方程式から導く])

#goals(time: [90〜110分],
  [時間によらない球対称な計量$-A(r) dif t^2 + B(r) dif r^2 + r^2 (dif theta^2 + sin^2 theta dif phi^2)$のクリストッフェル記号とリッチテンソルを計算できる],
  [真空のアインシュタイン方程式から$A$と$B$を求め、ニュートン極限で積分定数を決めて、#strong[シュヴァルツシルト解の導出]をやりとげられる],
  [時間によってもよい球対称な真空の解もシュヴァルツシルト解になること（#strong[バーコフの定理]）を示し、その意味を説明できる],
)

#prereq[#box[第2節]（真空のアインシュタイン方程式）、#box[第47巻]#sym.wj;#box[第4・5・8節]（クリストッフェル記号、$Gamma^i_(i k) = partial_k ln sqrt(|g|)$、リッチテンソル）、#box[第48巻]#sym.wj;#box[第3・6節]（弱い重力の$g_(0 0)$、シュヴァルツシルト計量）、#box[第6巻]#sym.wj;#box[第1節]（球殻の定理）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第48巻]では、球対称な天体のまわりの時空の計量として、シュヴァルツシルト計量を使いました。そこでは、計量を「与えられたもの」として、時計の進み方や惑星の軌道、光の曲がりを計算しました。

この節では、#box[第2節]の真空のアインシュタイン方程式$R_(mu nu) = 0$から、この計量を導きます。1915~年の暮れ、シュヴァルツシルトは、アインシュタインが方程式を発表してから約1か月で、この解を見つけ、翌年に発表しました。

計算の目標は、計量に含まれる2つの関数を求めることです。まず、#box[第47巻]の微分の公式で曲率を計算し、2つの関数の積が一定になることを示します。

#recall(src: [#box[第2節]、#box[第47巻]#sym.wj;#box[第4・5・8節]、#box[第48巻]#sym.wj;#box[第3・6節]])[
  - 真空のアインシュタイン方程式（#box[第2節]）：物質のない場所では$R_(mu nu) = 0$です。
  - クリストッフェル記号（#box[第47巻]#sym.wj;#box[第4・5節]）：計量から
    $ Gamma^lambda_(mu nu) = 1 / 2 g^(lambda sigma) (partial_mu g_(sigma nu) + partial_nu g_(sigma mu) - partial_sigma g_(mu nu)) $
    で決まり、下の2~つの添字について対称です。縮約すると$Gamma^i_(i k) = partial_k ln sqrt(|g|)$（$g$は計量の行列式）です。この節では、ローマ字の添字も$t, r, theta, phi$を動きます。
  - リッチテンソル（#box[第47巻]#sym.wj;#box[第8節]）：曲率テンソル
    $ R^i""_(j k l) = partial_k Gamma^i_(l j) - partial_l Gamma^i_(k j) + Gamma^i_(k m) Gamma^m_(l j) - Gamma^i_(l m) Gamma^m_(k j) $
    で、$k = i$として足したもの$R_(j l) = R^i""_(j i l)$です。
  - 弱い重力（#box[第48巻]#sym.wj;#box[第3節]）：遠くでは$g_(t t) approx -(1 + 2 Phi)$、$Phi = -G M slash r$です（$c = 1$）。
  - シュヴァルツシルト計量（#box[第48巻]#sym.wj;#box[第6節]）：$G = c = 1$の単位で
    $ upright(d) s^2 = -(1 - (2 M) / r) dif t^2 + (dif r^2) / (1 - 2 M slash r) + r^2 (dif theta^2 + sin^2 theta dif phi^2) $
    でした。この巻では$G$を残すので、#box[第48巻]の$M$は$G M$にあたります。
]

#part[計量の形とクリストッフェル記号]

#step(1, [計量の形を決める])[
  天体が球対称で、時間によらないとします。時間によらないので、計量の成分は$t$をふくみません。

  さらに、$t$を$-t$にしても同じ（止まった天体には、時間の向きがない）とすると、$dif t dif r$のように時間と空間をまぜる項はありません（このような時空を、静的と呼びます）。

  球対称なので、角の部分は球面の$r^2 (dif theta^2 + sin^2 theta dif phi^2)$の形で、$r$は、その点を通る球面の面積が$4 pi r^2$になるように選びます（#box[第48巻]と同じ$r$の決め方）。

  残る自由は、$dif t^2$と$dif r^2$の係数が$r$の関数であることだけです。
  $ upright(d) s^2 = -A(r) dif t^2 + B(r) dif r^2 + r^2 (dif theta^2 + sin^2 theta dif phi^2) quad (A > 0, B > 0) $
  以下、$'$は$r$での微分です。
]

#step(2, [対角の計量のクリストッフェル記号])[
  計量が対角なら、逆行列も対角で$g^(lambda lambda) = 1 slash g_(lambda lambda)$なので、クリストッフェル記号の式は
  $ Gamma^lambda_(mu nu) = 1 / (2 g_(lambda lambda)) (partial_mu g_(lambda nu) + partial_nu g_(lambda mu) - partial_lambda g_(mu nu)) quad (lambda "について和をとらない") $
  です。$g_(lambda nu)$は$nu = lambda$のときだけ0でないので、0でないのは次の2~種類だけです。
  $ Gamma^lambda_(mu mu) = -(partial_lambda g_(mu mu)) / (2 g_(lambda lambda)) quad (lambda != mu), quad Gamma^mu_(mu nu) = Gamma^mu_(nu mu) = (partial_nu g_(mu mu)) / (2 g_(mu mu)) $
  3~つの添字がすべて違うものは0です。ステップ1の計量に使うと、0でないものは
  $ Gamma^t_(t r) = A' / (2 A), quad Gamma^r_(t t) = A' / (2 B), quad Gamma^r_(r r) = B' / (2 B), quad Gamma^r_(theta theta) = -r / B, quad Gamma^r_(phi phi) = -(r sin^2 theta) / B $
  $ Gamma^theta_(r theta) = Gamma^phi_(r phi) = 1 / r, quad Gamma^theta_(phi phi) = -sin theta cos theta, quad Gamma^phi_(theta phi) = cot theta $
  と、下の添字を入れかえたものです。行列式は$g = -A B r^4 sin^2 theta$なので
  $ partial_r ln sqrt(|g|) = A' / (2 A) + B' / (2 B) + 2 / r, quad partial_theta ln sqrt(|g|) = cot theta $
  です。
]

#part[リッチテンソルを計算する]

#step(3, [リッチテンソルの式])[
  曲率テンソルの式で$k = i$として足し、第2~項と第3~項に$Gamma^i_(i k) = partial_k ln sqrt(|g|)$を使うと
  $ R_(j l) = underbrace(partial_i Gamma^i_(l j), "第1項") - underbrace(partial_l partial_j ln sqrt(|g|), "第2項") + underbrace((partial_m ln sqrt(|g|)) Gamma^m_(l j), "第3項") - underbrace(Gamma^i_(l m) Gamma^m_(i j), "第4項") $
  です。この計量では、$j != l$の成分はすべて0になります（$R_(t r)$などは各項に0の$Gamma$か$t$での微分がかかり、$R_(r theta)$は第3~項と第4~項が打ち消し合います）。
]

#step(4, [$R_(theta theta)$])[
  4~つの項を1~つずつ求めます。第1~項は、$Gamma^i_(theta theta)$で0でないのが$i = r$だけなので、#h(1.2pt)$partial_r (-r slash B) = -1 slash B + r B' slash B^2$です。第2~項は、#h(1.2pt)$-partial_theta cot theta = 1 slash sin^2 theta$です。

  第3~項は、$Gamma^m_(theta theta)$で0でないのが$m = r$だけなので
  $ (A' / (2 A) + B' / (2 B) + 2 / r) (-r / B) = -(r A') / (2 A B) - (r B') / (2 B^2) - 2 / B $
  です。第4~項の$Gamma^i_(theta m) Gamma^m_(i theta)$で0でないのは、$(i, m)$が$(r, theta)$、$(theta, r)$、$(phi, phi)$の3~つで、和は
  $ Gamma^r_(theta theta) Gamma^theta_(r theta) + Gamma^theta_(theta r) Gamma^r_(theta theta) + Gamma^phi_(theta phi) Gamma^phi_(phi theta) = -r / B dot 1 / r times 2 + cot^2 theta = -2 / B + cot^2 theta $
  です。第4~項にはマイナスをつけて足し、$1 slash sin^2 theta - cot^2 theta = 1$を使うと
  $ R_(theta theta) = 1 - 1 / B + r / (2 B) (B' / B - A' / A) $
  です。
]

#step(5, [$R_(t t)$と$R_(r r)$])[
  $R_(t t)$の第1~項は$partial_r Gamma^r_(t t)=(A' slash (2 B))'$です。計量は$t$によらないので第2~項は0です。第3~項は$(partial_r ln sqrt(|g|)) Gamma^r_(t t)$です。第4~項では$(i,m)=(t,r)$と$(r,t)$が同じ積を与えます。合わせて$2 Gamma^t_(t r) Gamma^r_(t t)$を引くと
  $ R_(t t) = (A' / (2 B))' + A' / (2 B) (A' / (2 A) + B' / (2 B) + 2 / r) - 2 A' / (2 A) A' / (2 B) = A'' / (2 B) - (A' B') / (4 B^2) - A'^2 / (4 A B) + A' / (r B) $
  です。同じように計算すると（確認問題3.1）
  $ R_(r r) = -A'' / (2 A) + (A' B') / (4 A B) + A'^2 / (4 A^2) + B' / (r B) $
  です。$R_(phi phi) = sin^2 theta R_(theta theta)$で、新しい式は出ません。
]

#part[方程式を解く]

#step(6, [$A B$は一定])[
  真空では$R_(t t)=R_(r r)=R_(theta theta)=0$です。最初の2式で$A''$の係数を比べてください。$R_(t t)$を$B slash A$~倍して$R_(r r)$に足すと、$A''$だけでなく$A' B'$と$A'^2$の項も消えます。残るのは
  $ B / A R_(t t) + R_(r r) = 1 / r (A' / A + B' / B) = (A B)' / (r A B) = 0 $
  です。積$A B$の微分が0なので、積はどの半径でも同じです。無限遠では時空が平らになり、$A$も$B$も1に近づきます。

  したがって$A B = 1$、つまり$B = 1 slash A$です。
]

#step(7, [$A$を求める])[
  $B = 1 slash A$なら$B' slash B = -A' slash A$なので、$R_(theta theta) = 0$は
  $ 1 - A + (r A) / 2 (-2 A' / A) = 1 - A - r A' = 1 - (r A)' = 0 $
  となります。微分して1になる関数は$r$に定数を加えたものです。積分定数を$-r_"s"$と書くと$r A=r-r_"s"$なので、
  $ A = 1 - r_"s" / r, quad B = 1 / (1 - r_"s" slash r) $
  です。$B = 1 slash A$を$R_(t t)$に入れると、$B' slash B^2 = -A'$なので$A' B' slash (4 B^2)$と$A'^2 slash (4 A B)$が打ち消して
  $ R_(t t) = (A A'') / 2 + (A A') / r = A / (2 r) (r A)'' $
  になります。$(r A)'' = 0$なので、$R_(t t) = 0$も満たされます。
]

#step(8, [積分定数を決める])[
  遠方では$g_(t t)=-(1-r_"s" slash r)$が弱い重力の式$-(1+2 Phi)$に一致します。$Phi=-G M slash r$を代入し、$1 slash r$の係数を比べると$r_"s"=2 G M$です。質量$M$は遠くの惑星の公転からケプラーの法則を使って測れます。
]

#theorem(title: [定理　シュヴァルツシルト解])[
  時間によらず、遠くで平らになる球対称な時空で、真空の方程式の解は
  $ upright(d) s^2 = -(1 - (2 G M) / r) dif t^2 + (dif r^2) / (1 - 2 G M slash r) + r^2 (dif theta^2 + sin^2 theta dif phi^2) $
  です（$c = 1$）。ステップ1から8までが、#strong[シュヴァルツシルト解の導出]です。
]

#zu("3.1", fig31, [シュヴァルツシルト解の成分。#h(1.2pt)$-g_(t t) = A$（青）と$g_(r r) = B$（橙の破線）は、遠くで1に近づき、$r = r_"s"$で$A -> 0$、$B -> infinity$になる。積はどこでも$A B = 1$（灰）。])

#readeq[
  - #strong[意味]：$M$は、遠くで測る天体の質量です。この解は天体の外（真空の部分）だけで使え、星の中は物質のある方程式で別に解きます（確認問題3.2）。
  - #strong[符号]：$A < 1$なので止まった時計は遅れ、$B > 1$なので動径方向の距離は$dif r$より長くなります（#box[第48巻]#sym.wj;#box[第6節]）。
  - #strong[単位]：$G M$は$c = 1$の単位で長さです。SIでは$r_"s" = 2 G M slash c^2$で、太陽は2.95~kmです。
  - #strong[確かめ]：$M = 0$なら、平らな時空を球座標で書いたものに戻ります（図3.1）。
]

#stuck[
  #qa(
    [ステップ6で、$R_(t t)$に$B slash A$をかけて足すことを、どうやって思いつくのですか。],
    [2~階微分$A''$をふくむ項を消すためです。$R_(t t)$の$A'' slash (2 B)$と$R_(r r)$の$-A'' slash (2 A)$を打ち消すには、$R_(t t)$に$B slash A$をかければよい、と係数から決まります。消してみると、ほかの項も消えて、1~階微分だけの簡単な式が残ります。],
  )
]

#part[バーコフの定理]

#step(9, [時間によってもよいとき])[
  天体が球対称のまま脈打ったり縮んだりする場合も考えます。時間の座標を選びなおして$dif t dif r$の項を消し（この巻では示しません）、ステップ1で$A(t, r)$、$B(t, r)$としてよいことにして同じ計算をすると、こんどは$R_(t r)$が0でなくなり
  $ R_(t r) = (partial_t B) / (r B) $
  です（確認問題3.3）。真空では$R_(t r) = 0$なので、$B$は$t$によりません。すると、ほかの成分の式は、#h(1.2pt)$partial_t A$をふくむ項が打ち消し合って、$t$をただの数とみたステップ4〜6の式と同じです。

  ステップ6から$A B$は$r$によらない$f(t)$になり、ステップ7から$A = f(t)(1 - r_"s" slash r)$です。時間を$upright(d) T = sqrt(f(t)) dif t$で測りなおすと、#h(1.2pt)$-A dif t^2 = -(1 - r_"s" slash r) dif T^2$で、時間によらないシュヴァルツシルト解に戻ります。
]

#theorem(title: [定理　バーコフの定理])[
  球対称な時空の真空の部分では、天体が時間とともに変わっていても、計量はシュヴァルツシルト解になります。

  これを#strong[バーコフの定理]（Birkhoff's theorem）と呼びます。
]

#zu("3.2", fig32, [バーコフの定理の例。左：球対称に脈打つ星の外の時空は、質量が同じなら変わらない。右#sym.wj;：球殻の中の空洞では、時空は平ら（ニュートンの球殻の定理の相対論版）。])

#example("read-5",split:false,title: [球殻の中は平ら])[
  質量が球殻の形に分布しているとき、殻の中の空洞も球対称な真空です。バーコフの定理から、空洞の計量は、定数$k$と$a$を使って$A = k (1 - a slash r)$、$B = 1 slash (1 - a slash r)$の形です（$k$は、外と時間の測り方をつなぐ定数で、1とはかぎりません）。

  球殻の内側には中心にも物質がありません。中心で$A$と$B$が有限で0にもならないためには$a=0$が必要です。したがって$A=k$、$B=1$です。

  時間を$sqrt(k) thin t$で測りなおせば、空洞の中は平らな時空です。#box[第6巻]の「一様な球殻の中では万有引力が0」の、相対論での姿です。

  外の時空は、殻の質量$M$のシュヴァルツシルト解です（図3.2）。同じ理由で、球対称に脈打つ星は、外に重力波を出しません（#box[第7節]）。
]

#misread[
  「シュヴァルツシルト解は、止まった点の質量のまわりの解」は不正確です。バーコフの定理から、星が大きくても、回転しない球対称の形のまま膨らんだり縮んだりしていても、外の時空は同じ解です。外から測れるのは、全体の質量$M$だけです。
]

#summary[静的で球対称な真空の方程式を解くと、$A = 1 slash B = 1 - 2 G M slash r$になります。\ 時間によってもよい球対称な真空でも、解は同じです（バーコフの定理）。]

#exercise("E3-0", [面積と時計から質量を測る],kind:[例題])[
静的で球対称な星の外に、星と同心の球面を考えます。面積は$3600 pi$~km²です。球面上に静止した時計が4~秒進む間に無限遠の時計は5~秒進みます。

シュヴァルツシルト半径と、質量を長さで表した$G M slash c^2$を求めてください。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  リッチテンソルの計算を確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ステップ3の式の4~つの項を求め、ステップ5の$R_(r r)$を導きなさい。],
    [(2)　ステップ5の$R_(t t)$と$R_(r r)$から、$(B slash A) R_(t t) + R_(r r) = (A B)' slash (r A B)$を確かめなさい。],
    [(3)　$Gamma^mu_(mu r) = Gamma^t_(t r) + Gamma^r_(r r) + Gamma^theta_(theta r) + Gamma^phi_(phi r)$が$partial_r ln sqrt(|g|)$に等しいことを確かめなさい。],
  )
]

#exercise("s3.2", [3.2])[
  解を確かめ、星の中にも広げます（$c = 1$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$A = 1 - r_"s" slash r$、$B = 1 slash A$が$R_(r r) = 0$を満たすことを確かめなさい。],
    [(2)　物質があると、$G^t""_t = -(1 slash r^2) upright(d)(r (1 - 1 slash B)) slash upright(d) r$が$8 pi G T^t""_t = -8 pi G rho$に等しくなります。密度$rho$が一様な星の中で、$B = 1 slash (1 - 2 G m(r) slash r)$、$m(r) = (4 pi slash 3) rho r^3$を導きなさい（$r -> 0$で、$B$は0にも無限大にもならない）。],
    [(3)　（2）の$B$が、星の表面$r = R$で外のシュヴァルツシルト解の$B$とつながることを確かめなさい（$M = m(R)$）。],
  )
]

#exercise("s3.3", [3.3])[
  球対称な星にバーコフの定理を適用します。星の外側は真空で、球対称だとします。時間による変化も許して、計量を
  $ upright(d) s^2=-A(t,r) dif t^2+B(t,r) dif r^2+r^2 dif Omega^2 $
  と書きます。$dif Omega^2=upright(d) theta^2+sin^2 theta dif phi^2$です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ステップ3の式から$R_(t r)=(partial_t B) slash (r B)$を導きなさい。計量が時間に依存すると、次の成分も現れます。
      $ Gamma^t_(t t)=frac(partial_t A,2 A), quad Gamma^r_(t r)=frac(partial_t B,2 B), quad Gamma^t_(r r)=frac(partial_t B,2 A) $
    ],
    [(2)　$B=1 slash (1-r_"s" slash r)$、$A=f(t)(1-r_"s" slash r)$で$f(t)>0$とします。$dif T=sqrt(f(t)) dif t$で時刻を取り直すと、時間によらないシュヴァルツシルト解になることを示しなさい。],
    [(3)　球対称のまま収縮する星を遠くから見ると、重力の強さ（たとえば遠くの衛星の公転周期）は変わりますか。質量は変わらないとして答えなさい。],
  )
]

#deepdive[
  星の中でアインシュタイン方程式を解くと、圧力の差と重力のつり合いの式に、相対論の補正が加わった式（トールマン-オッペンハイマー-ヴォルコフ方程式）になります。

  圧力も重力の源になる（#box[第2節]）ため、重い星では、圧力を上げるほど重力も強まり、中性子星の質量に上限が生まれます。

  中性子星は、#box[第58巻]#sym.wj;#box[第7節]「白色矮星と中性子星」で扱います。回転するブラックホールのまわりの真空の解（カー解、1963~年）は球対称ではなく、まわりの時空を回転の向きに引きずります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([静的で球対称な計量のクリストッフェル記号とリッチテンソルを計算できる], [ステップ1〜5、確認問題3.1]),
  ([真空の方程式から$A$、$B$を求め、積分定数を決めて、シュヴァルツシルト解を導ける], [ステップ6〜8、手が止まりやすいところ、定理（シュヴァルツシルト解）、図3.1、式を読む、確認問題3.2]),
  ([バーコフの定理を示し、その意味を説明できる], [ステップ9、定理（バーコフの定理）、図3.2、#study-ref("read-5")[解説例「球殻の中は平ら」]、よくある誤解、確認問題3.3]),
)

#nextsec([第4節　ブラックホール])[
  シュヴァルツシルト解では、$r = 2 G M$で$g_(t t)$が0、$g_(r r)$が無限大になります。天体がこの半径より小さく縮んだとき、この面で何が起きているのかを、光と落ちる物体で調べます。
]
]
