#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.1：ガウス型の波動関数の、位置の確率密度（左）と運動量の確率密度（右）。σx = 0.5（青）と σx = 1.0（橙）、
// 運動量の広がりは σp = ℏ/(2σx)で1.0と0.5（ℏ と長さの単位を1とする）。どちらも正規分布の形で、面積は1。
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.75
  let sy = 2.6
  let gs(x, s) = calc.exp(-x * x / (2 * s * s)) / (s * calc.sqrt(2 * calc.pi))
  for (ox, lbl, ttl) in ((0, [$x$], [位置]), (6.6, [$p$], [運動量])) {
    line((ox - 3.6 * sx, 0), (ox + 3.7 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
    content((ox + 3.75 * sx, 0), anchor: "west", lab(size: 8pt)[#lbl])
    content((ox, 0.88 * sy), anchor: "south", lab(size: 8pt)[#ttl])
    content((ox, -0.12), anchor: "north", lab(size: 8pt)[$0$])
  }
  fplot(x => gs(x, 0.5), -3.5, 3.5, sx: sx, sy: sy, n: 200, stroke: 1.3pt + c.blue)
  fplot(x => gs(x, 1.0), -3.5, 3.5, sx: sx, sy: sy, n: 200, stroke: 1.3pt + c.orange)
  line(..range(0, 201).map(i => { let p = -3.5 + 7.0 * i / 200; (6.6 + p * sx, gs(p, 1.0) * sy) }), stroke: 1.3pt + c.blue)
  line(..range(0, 201).map(i => { let p = -3.5 + 7.0 * i / 200; (6.6 + p * sx, gs(p, 0.5) * sy) }), stroke: 1.3pt + c.orange)
  content((-1.0 * sx, 0.62 * sy), anchor: "east", lab(size: 8pt, fill: c.blue)[狭い])
  content((-1.9 * sx, 0.3 * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[広い])
})

// 図8.2：いろいろな状態の σx σp（ℏ を単位）。ガウス型0.5、無限井戸n = 1、2：0.568、1.670、デルタ関数の束縛状態0.707、
// 調和振動子n = 0、1、2：0.5、1.5、2.5。破線は下限1/2。
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.2
  let h = 0.36
  let items = (([ガウス型], 0.5), ([デルタ関数の束縛状態], 0.707), ([無限井戸$n = 1$], 0.568), ([無限井戸$n = 2$], 1.670), ([調和振動子$n = 1$], 1.5), ([調和振動子$n = 2$], 2.5))
  let n = items.len()
  line((0, 0), (2.75 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((2.8 * sx, 0), anchor: "west", lab(size: 8pt)[$sigma_x sigma_p slash ℏ$])
  line((0, 0), (0, n * 0.55 + 0.1), stroke: 0.6pt + c.sub)
  for (v, t) in ((0.5, [$1 slash 2$]), (1, [$1$]), (2, [$2$])) {
    line((v * sx, 0), (v * sx, -0.08), stroke: 0.5pt + c.sub)
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt)[#t])
  }
  for (i, (name, v)) in items.enumerate() {
    let y = (n - i) * 0.55 - 0.2
    rect((0, y - h / 2), (v * sx, y + h / 2), fill: c.blue-l, stroke: 0.8pt + c.blue)
    content((-0.12, y), anchor: "east", lab(size: 8pt)[#name])
  }
  line((0.5 * sx, 0), (0.5 * sx, n * 0.55 + 0.1), stroke: (paint: c.red, thickness: 0.7pt, dash: "dashed"))
})

#opener(no: 8, title: [不確定性関係], subtitle: [位置と運動量の広がりは、同時には小さくできない])

#goals(time: [70〜90分],
  [位置と運動量の広がりの積に下限があること、#strong[不確定性関係] $sigma_x sigma_p >= ℏ slash 2$を、2#sym.wj;乗の積分が負にならないことから導ける],
  [下限を達成する波動関数がガウス型に限られることを示し、フーリエ変換の幅の反比例関係と結びつけられる],
  [不確定性関係から、閉じこめられた粒子のエネルギーの下限を見積もれる],
)

#prereq[第10巻第7節（幅の反比例関係）、第38巻第9節（演算子）、第38巻第10節（運動量表示）、第34巻第3節（分散）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第38巻第10節では、ガウス型の波束の位置の広がり$sigma$と運動量の広がり$ℏ slash (2 sigma)$の積が、ちょうど$ℏ slash 2$になることを見ました。

第38巻の無限井戸や、この巻の有限井戸と調和振動子でも、閉じこめるほど運動エネルギーが増え、いちばん低いエネルギーがポテンシャルの最小値まで下がらないことを、くり返し見てきました。

この節では、これらに共通する決まりを、ガウス型に限らずどんな波動関数でも成り立つ形で導きます。

位置と運動量の広がりの積は、$ℏ slash 2$より小さくなれません。この不確定性関係を使うと、方程式を解かなくても、閉じこめられた粒子のエネルギーの下限を見積もれます。

#recall(src: [第10巻第7節、第38巻第9節、第38巻第10節、第34巻第3節])[
  - 幅の反比例関係（第10巻第7節）：ガウス関数をフーリエ変換すると、幅が逆数の形になるガウス関数になります。$x$で狭い関数ほど、$k$で広がります。
  - 演算子と運動量表示（第38巻第9節、第38巻第10節）：運動量の期待値は$chevron.l p chevron.r = integral psi^* (-ii ℏ psi') dif x$です。運動量が$ℏ k$と$ℏ (k + dif k)$のあいだに見つかる確率は、フーリエ変換$tilde(psi)(k)$を使って$|tilde(psi)|^2 dif k slash (2 pi)$です。
  - 分散（第34巻第3節）：$sigma^2 = chevron.l (X - chevron.l X chevron.r)^2 chevron.r = chevron.l X^2 chevron.r - chevron.l X chevron.r^2$で、標準偏差$sigma$がばらつきの大きさです。
]

#part[2~つの広がり]

#step(1, [運動量の広がりを積分で書く])[
  規格化された$psi$で、位置と運動量の広がりを$sigma_x^2 = chevron.l (x - chevron.l x chevron.r)^2 chevron.r$、$sigma_p^2 = chevron.l (p - chevron.l p chevron.r)^2 chevron.r$とします。$hat(p)^2 = -ℏ^2 upright(d)^2 slash upright(d) x^2$なので、部分積分で（遠くで$psi -> 0$）
  $ chevron.l p^2 chevron.r = -ℏ^2 integral psi^* psi'' dif x = ℏ^2 integral |psi'|^2 dif x $
  です。$chevron.l p^2 chevron.r$は、$psi$の傾きが大きい（細かく変わる）ほど大きくなります。
]

#step(2, [中心を0にそろえる])[
  $psi(x)$を$psi(x + chevron.l x chevron.r)$にとりかえても、位置の分布は平行移動するだけで$sigma_x$は変わりません。さらに$ee^(-ii chevron.l p chevron.r x slash ℏ)$をかけると、$psi' $に$-(ii chevron.l p chevron.r slash ℏ) psi$の項が加わって、運動量の分布が$-chevron.l p chevron.r$だけずれるだけで、$sigma_p$は変わりません（確認問題8.2）。

  そこで、はじめから$chevron.l x chevron.r = 0$、$chevron.l p chevron.r = 0$として、$sigma_x^2 = chevron.l x^2 chevron.r$、$sigma_p^2 = chevron.l p^2 chevron.r$と考えます。
]

#step(3, [2乗の積分は負にならない])[
  実数$lambda$について、次の積分は負になりません。
  $ I(lambda) = integral |x psi + lambda psi'|^2 dif x >= 0 $
  2乗を展開すると
  $ I(lambda) = integral x^2 |psi|^2 dif x + lambda integral x (psi^* psi' + psi psi^*') dif x + lambda^2 integral |psi'|^2 dif x $
  です。まんなかの積分は、$psi^* psi' + psi psi^*' = (|psi|^2)'$なので、部分積分で
  $ integral x (|psi|^2)' dif x = [x |psi|^2]_(-infinity)^infinity - integral |psi|^2 dif x = 0 - 1 = -1 $
  です。ステップ1と合わせると
  $ I(lambda) = sigma_x^2 - lambda + (lambda^2 sigma_p^2) / ℏ^2 >= 0 $
  です。
]

#step(4, [判別式から下限を出す])[
  $I(lambda)$は$lambda$の2次式で、どんな$lambda$でも負にならないので、判別式は正になりません。
  $ 1 - (4 sigma_x^2 sigma_p^2) / ℏ^2 <= 0, quad sigma_x sigma_p >= ℏ / 2 $
  です。
]

#theorem(title: [定理　不確定性関係])[
  規格化されたどんな波動関数でも、位置の標準偏差$sigma_x$と運動量の標準偏差$sigma_p$は
  $ sigma_x sigma_p >= ℏ / 2 $
  を満たします。これを#strong[不確定性関係]（uncertainty relation）と呼びます。

  等号は、ガウス波$A ee^(-(x-x_0)^2 slash (2 b^2)) ee^(ii p_0 x slash ℏ)$のときだけ成り立ちます。ここで$b>0$、$x_0,p_0$は実数です。
]

#readeq[
  - #strong[等号]：等号では、$I(lambda) = 0$となる$lambda$があり、そこで$x psi + lambda psi' = 0$です。この解は$psi prop ee^(-x^2 slash (2 lambda))$で、ガウス型です（図8.2のいちばん上）。
  - #strong[フーリエ変換との関係]：運動量の分布は$tilde(psi)(k)$で決まり、$|tilde(psi)|^2$の標準偏差を$sigma_k$とすると$sigma_p = ℏ sigma_k$です。不確定性関係は$sigma_x sigma_k >= 1 slash 2$で、第10巻の幅の反比例関係が、ガウス型のときに等号で成り立つことを示しています（図8.1）。第10巻の積1は$psi$の山の幅で測った値で、2乗した分布の標準偏差はどちらもその$1 slash sqrt(2)$~倍です。
  - #strong[大きさ]：$ℏ$はとても小さいので、目に見える物では、位置も速さも十分に細かく決められます。原子の大きさの世界で、この下限を無視できなくなります。
]

#zu("8.1", fig81, [ガウス型の波動関数の位置の確率密度（左）と運動量の確率密度（右）。位置で狭い状態（青）は運動量で広く、位置で広い状態（橙）は運動量で狭い。積$sigma_x sigma_p$はどちらも$ℏ slash 2$。])

#zu("8.2", fig82, [いろいろな状態の$sigma_x sigma_p$（$ℏ$を単位）。どれも下限$1 slash 2$（赤の破線）以上で、下限にとどくのはガウス型（調和振動子の$n = 0$も同じ）だけ。])

#part[見積もりに使う]

#step(5, [ばねのいちばん低いエネルギー])[
  ばねのポテンシャル$V = m omega^2 x^2 slash 2$では、どんな状態のエネルギーの期待値も、$chevron.l p^2 chevron.r >= sigma_p^2$、$chevron.l x^2 chevron.r >= sigma_x^2$と、相加平均と相乗平均の関係$A + B >= 2 sqrt(A B)$から
  $ chevron.l E chevron.r = (chevron.l p^2 chevron.r) / (2 m) + (m omega^2 chevron.l x^2 chevron.r) / 2 >= sigma_p^2 / (2 m) + (m omega^2 sigma_x^2) / 2 >= omega sigma_x sigma_p >= (ℏ omega) / 2 $
  です。第5節の零点エネルギー$ℏ omega slash 2$が、不確定性関係だけから下限として出てきました。ガウス型の$phi_0$で、すべての等号が成り立ちます。
]

#step(6, [閉じこめの運動エネルギー])[
  粒子が幅$L$の範囲に閉じこめられていると、位置の分布の標準偏差は$L slash 2$をこえません（両端に半分ずつのときが最大）。

  すると$sigma_p >= ℏ slash (2 sigma_x) >= ℏ slash L$で、運動エネルギーの期待値は
  $ chevron.l K chevron.r = (chevron.l p^2 chevron.r) / (2 m) >= sigma_p^2 / (2 m) >= ℏ^2 / (2 m L^2) $
  です。幅$L$の無限井戸の$E_1 = pi^2 ℏ^2 slash (2 m L^2)$は、この下限の$pi^2 approx 10$~倍です。下限は大まかですが、閉じこめるほどエネルギーが$1 slash L^2$で増えることは、正しくとらえています。
]

#example("read-9",split:false,title: [原子と原子核の中の運動エネルギー])[
  電子を幅$L = 0.10$~nm（原子くらい）に閉じこめると
  $ ℏ^2 / (2 m L^2) = (1.055 times 10^(-34))^2 / (2 times 9.11 times 10^(-31) times (1.0 times 10^(-10))^2) "J" approx 6.1 times 10^(-19) "J" approx 3.8 "eV" $
  で、原子の中の電子のエネルギーが数eV程度になることと合います。陽子を原子核くらいの幅に閉じこめると、質量が電子の約1840~倍で、幅が1万分の1なので
  $ ℏ^2 / (2 m_"p" L^2) approx (3.8 times 10^8 "eV") / 1840 approx 0.21 "MeV" quad (L = 1.0 times 10^(-14) "m") $
  です。原子核の中の粒子のエネルギーがMeVの大きさになることがわかります。
]

#stuck[
  #qa(
    [不確定性関係は、位置を測ると運動量が乱されるから成り立つのですか。],
    [この節で導いたのは、1~つの状態がもつ性質です。同じ状態に用意した粒子をたくさん集め、半分で位置を、残りで運動量を測ると、2~つの測定値のばらつきの積が$ℏ slash 2$以上になる、という意味です。測ることが状態をどう変えるかは、別の問題です（深追い注意）。],
  )
]

#misread[
  「不確定性関係があるので、電子の位置は決して正確に測れない」は誤りです。位置の標準偏差$sigma_x$が小さい状態では、位置の測定値が狭い範囲に集まります。

  そのかわり、その状態では運動量が大きく広がります。下限があるのは、1~つの状態での2~つの広がりの積です。
]

#summary[どんな波動関数でも$sigma_x sigma_p >= ℏ slash 2$で、等号はガウス型のときだけ成り立ちます。\ 閉じこめるほど運動量が広がり、エネルギーに下限が生まれます。]

#part[確認問題]

#exercise("s8.1", [8.1])[
  いろいろな状態で、不確定性関係を確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$b > 0$として、$psi prop ee^(-x^2 slash (2 b^2))$の$|psi|^2$と$|tilde(psi)|^2$の標準偏差$sigma_x$、$sigma_k$を求め、$sigma_x sigma_p = ℏ slash 2$を確かめなさい。第10巻第7節の幅の積$b times (1 slash b) = 1$と値が違うのはなぜですか。],
    [(2)　第6節のデルタ関数の束縛状態$sqrt(kappa) ee^(-kappa abs(x))$で、$sigma_x sigma_p$を求めなさい。],
    [(3)　調和振動子の$phi_n$で$sigma_x sigma_p = (n + 1 slash 2) ℏ$になることを、$chevron.l x^2 chevron.r=(n+1 slash 2) ℏ slash (m omega)$と$chevron.l V chevron.r = chevron.l K chevron.r$から示しなさい。],
  )
]

#exercise("s8.2", [8.2])[
  ステップ2の「ずらしても広がりは変わらない」と、ステップ3・4の下限を確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$psi_2 (x) = psi(x + x_0)$では、$chevron.l x chevron.r$が$x_0$だけ減り、$sigma_x$が変わらないことを示しなさい。],
    [(2)　$psi_3 (x) = ee^(-ii p_0 x slash ℏ) psi(x)$では、$chevron.l p chevron.r$が$p_0$だけ減ることを示しなさい。],
    [(3)　(2)で、$chevron.l p^2 chevron.r$がどう変わるかを求め、$sigma_p$が変わらないことを示しなさい。],
    [(4)　$I(lambda)=sigma_x^2-lambda+lambda^2 sigma_p^2 slash ℏ^2$がいちばん小さくなる$lambda$を求め、そこで$I >= 0$を使うと$sigma_x sigma_p >= ℏ slash 2$が出ることを示しなさい。],
  )
]

#exercise("s8.3", [8.3])[
  広がりは標準偏差を指します。$ℏ = 1.055 times 10^(-34)$~J·s、1~eV $= 1.60 times 10^(-19)$~Jとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　電子（$m = 9.11 times 10^(-31)$~kg）の位置の広がりが0.10~nmのとき、運動量の広がりの最小値と、それによる運動エネルギーの下限（eV）を求めなさい。],
    [(2)　質量1.0~mgのちりの位置の広がりを1.0~µmにすると、速度の広がりは最小でいくらになりますか。],
    [(3)　(1)と(2)をくらべ、量子力学の効果が目に見える物で気にならない理由を説明しなさい。],
  )
]

#deepdive[
  確率密度の形だけで等号を判定することはできません。位置に応じて位相が変わると、密度が変わらなくても微分$psi'$が変わるからです。

  位相が位置の1次式なら、変わるのは平均運動量だけです。確認問題8.2で、2乗の平均から平均の2乗を引くと何が消えるか確かめましょう。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([不確定性関係を、2乗の積分が負にならないことから導ける], [ステップ1〜4、定理（不確定性関係）、手が止まりやすいところ、よくある誤解、確認問題8.2]),
  ([等号を満たす波動関数がガウス型に限られることを示し、幅の反比例関係と結びつけられる], [式を読む、図8.1・8.2、確認問題8.1]),
  ([閉じこめられた粒子のエネルギーの下限を見積もれる], [ステップ5・6、#study-ref("read-9")[解説例「原子と原子核の中の運動エネルギー」]、確認問題8.3]),
)

#nextsec([第40巻　量子力学Ⅲ])[
  物理量を演算子で表し、測ったときに何がどんな確率で出るかの約束を決めます。波動関数を状態ベクトルの成分と見直して、量子力学を線形代数の言葉で書き直し、この節の不確定性関係を、交換関係を使う一般の形に広げます。
]
]
