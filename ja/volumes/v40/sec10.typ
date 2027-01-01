#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図10.1：コヒーレント状態のnの分布P(n) = e^(−λ) λ^n / n!（ポアソン分布）。λ = |α|² = 2（青、n − 0.15にずらす）と8（橙、n + 0.15）。n = 0〜16。
#let pois(lam, n) = { let p = calc.exp(-lam); for k in range(1, n + 1) { p = p * lam / k }; p }
#let fig101 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.42
  let sy = 10.0
  line((-0.3, 0), (17.2 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((17.3 * sx, 0), anchor: "west", lab(size: 8pt)[$n$])
  line((-0.3, 0), (-0.3, 0.32 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((-0.3, 0.33 * sy), anchor: "south", lab(size: 8pt)[$P(n)$])
  for (v, t) in ((0.1, [$0.1$]), (0.2, [$0.2$])) {
    line((-0.36, v * sy), (-0.24, v * sy), stroke: 0.5pt + c.sub)
    content((-0.4, v * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  for n in (0, 4, 8, 12, 16) { content((n * sx, -0.1), anchor: "north", lab(size: 8pt)[$#n$]) }
  for n in range(17) {
    let p2 = pois(2, n)
    let p8 = pois(8, n)
    line(((n - 0.15) * sx, 0), ((n - 0.15) * sx, p2 * sy), stroke: 1.6pt + c.blue)
    line(((n + 0.15) * sx, 0), ((n + 0.15) * sx, p8 * sy), stroke: 1.6pt + c.orange)
  }
  content((3.0 * sx, 0.285 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$|alpha|^2 = 2$])
  content((9.6 * sx, 0.15 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$|alpha|^2 = 8$])
})

// 図10.2：コヒーレント状態の確率密度 |ψ(x, t)|²を、ωt = 0、π/6、…、π の7~つの時刻で縦にずらして描く（上から下へ時間が進む）。
// 中心は ⟨x⟩ = A cos ωt（A = 3ℓ、|α| = 3/√2）、幅 σ = ℓ/√2はどの時刻でも同じ。破線は中心の動き。横はx/ℓ（−5〜5）。
#let fig102 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.62
  let dy = 0.44
  let hgt = 0.44
  let A = 3.0
  let g(x, c0) = calc.exp(-calc.pow(x - c0, 2))
  for k in range(7) {
    let th = calc.pi * k / 6
    let y0 = -k * dy
    let c0 = A * calc.cos(th)
    line((-5 * sx, y0), (5 * sx, y0), stroke: 0.4pt + c.line)
    line(..range(0, 201).map(i => { let x = -5 + 10 * i / 200; (x * sx, y0 + hgt * g(x, c0)) }), stroke: 1.1pt + c.blue)
    content((5.1 * sx, y0 + 0.08), anchor: "west", lab(size: 8pt)[#if k == 0 [$omega t = 0$] else if k == 3 [$pi slash 2$] else if k == 6 [$pi$] else []])
  }
  line(..range(0, 61).map(i => { let th = calc.pi * i / 60; (A * calc.cos(th) * sx, -6 * dy * i / 60 + hgt) }), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  for (v, t) in ((-3, [$-3$]), (0, [$0$]), (3, [$3$])) {
    content((v * sx, -6 * dy - 0.1), anchor: "north", lab(size: 8pt)[#t])
  }
  content((0, -6 * dy - 0.5), anchor: "north", lab(size: 8pt)[$x slash ell$])
})

#opener(no: 10, title: [コヒーレント状態], subtitle: [形を崩さずに往復する、いちばん古典に近い波束])

#goals(time: [80〜100分],
  [消滅演算子の固有状態として#strong[コヒーレント状態]$|alpha chevron.r$を作り、$n$の分布がポアソン分布になることを示せる],
  [コヒーレント状態の時間発展が$alpha -> alpha ee^(-ii omega t)$となり、位置と運動量の期待値が古典的なばねと同じに振動することを示せる],
  [位置の広がりが時間によらず$ell slash sqrt(2)$で、不確定性関係の等号を満たすことを示し、振幅が大きいと古典に近づく理由を説明できる],
)

#prereq[第7節（一般の不確定性関係）、第8節（時間発展演算子）、第9節（生成消滅演算子）、第34巻第5節（ポアソン分布）、第14巻第3節（相空間）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第9節の#study-ref("read-10")[解説例「重ね合わせの状態の振動」]では、$(|0 chevron.r + |1 chevron.r) slash sqrt(2)$の位置の期待値が、古典的なばねと同じ角振動数$omega$で振動しました。けれども、振幅は$ell slash sqrt(2)$しかなく、#box[波動関数の広がり]と同じくらいです。

古典的なばねにつけたおもりは、小さな塊のまま、大きな振幅で往復します。量子力学の状態のうち、これにいちばん近いのはどれでしょうか。

この節では、その答えが消滅演算子$hat(a)$の固有状態（コヒーレント状態）だと示します。この状態は、ガウス型の波束の形を保ったまま、古典的な運動とまったく同じように往復します。

#recall(src: [第7〜9節、第34巻第5節、第14巻第3節])[
  - 生成消滅演算子（第9節）：消滅演算子は$hat(a) |n chevron.r = sqrt(n) |n - 1 chevron.r$、生成演算子は$hat(a)^dagger |n chevron.r = sqrt(n + 1) |n + 1 chevron.r$で、$[hat(a), hat(a)^dagger] = 1$、$hat(H) = ℏ omega (hat(N) + 1 slash 2)$です。位置と運動量は、$ell = sqrt(ℏ slash (m omega))$として、$hat(x) = ell (hat(a) + hat(a)^dagger) slash sqrt(2)$、$hat(p) = ii ℏ (hat(a)^dagger - hat(a)) slash (sqrt(2) ell)$です。
  - 時間発展（第8節）：$|psi(t) chevron.r = ee^(-ii hat(H) t slash ℏ) |psi(0) chevron.r$で、$|n chevron.r$の成分には$ee^(-ii E_n t slash ℏ)$がかかります。
  - 不確定性関係（第7節）：$sigma_x sigma_p >= ℏ slash 2$です。
  - ポアソン分布（第34巻第5節）：$P(n) = lambda^n ee^(-lambda) slash n!$で、期待値も分散も$lambda$です。
  - 相空間（第14巻第3節）：単振動の点$(x, p)$は、楕円を時計回りに回ります。
]

#part[消滅演算子の固有状態]

#step(1, [展開の係数を決める])[
  $hat(a) |alpha chevron.r = alpha |alpha chevron.r$となる状態を探します。$hat(a)$はエルミートではないので、固有値$alpha$は複素数でかまいません。

  $|alpha chevron.r = sum_n c_n |n chevron.r$と展開すると
  $ hat(a) |alpha chevron.r = sum_(n >= 1) c_n sqrt(n) |n - 1 chevron.r = sum_(n >= 0) c_(n + 1) sqrt(n + 1) |n chevron.r $
  です（番号を1~つずらしました）。これが$alpha sum_n c_n |n chevron.r$に等しいので、係数をくらべて$c_(n + 1) = alpha c_n slash sqrt(n + 1)$です。くり返すと$c_n = c_0 alpha^n slash sqrt(n!)$です。規格化は、指数関数のテイラー級数から
  $ sum_n |c_n|^2 = |c_0|^2 sum_n (|alpha|^2)^n / n! = |c_0|^2 ee^(|alpha|^2) = 1 $
  なので、$c_0 = ee^(-|alpha|^2 slash 2)$にとれます。どんな複素数$alpha$でも、固有状態があります。
]

#definition(title: [定義　コヒーレント状態])[
  消滅演算子の固有状態
  $ |alpha chevron.r = ee^(-|alpha|^2 slash 2) sum_(n = 0)^infinity alpha^n / sqrt(n!) |n chevron.r, quad hat(a) |alpha chevron.r = alpha |alpha chevron.r $
  を、#strong[コヒーレント状態]（coherent state）と呼びます（$alpha$は複素数）。$alpha = 0$は、基底状態$|0 chevron.r$です。
]

#step(2, [$n$の分布は、ポアソン分布])[
  数演算子を測って$n$が出る確率は
  $ P(n) = |c_n|^2 = ee^(-|alpha|^2) (|alpha|^2)^n / n! $
  で、$lambda = |alpha|^2$のポアソン分布です（図10.1）。期待値は$chevron.l N chevron.r = |alpha|^2$、標準偏差は$sigma_n = |alpha|$です。期待値は、固有値の式からも直接出ます。

  $hat(a) |alpha chevron.r$のブラは$alpha^* chevron.l alpha|$なので、$chevron.l alpha|hat(a)^dagger hat(a)|alpha chevron.r = alpha^* alpha = |alpha|^2$です。エネルギーの期待値は$ℏ omega (|alpha|^2 + 1 slash 2)$です。
]

#zu("10.1", fig101, [コヒーレント状態で$n$が出る確率（ポアソン分布）。$|alpha|^2 = 2$（青）と$8$（橙）。山の位置は$|alpha|^2$、幅は$|alpha|$くらい。])

#part[古典と同じに往復する]

#step(3, [時間がたっても、コヒーレント状態のまま])[
  $|n chevron.r$の成分に$ee^(-ii (n + 1 slash 2) omega t)$をかけると
  $ |alpha(t) chevron.r = ee^(-|alpha|^2 slash 2) sum_n alpha^n / sqrt(n!) ee^(-ii (n + 1 slash 2) omega t) |n chevron.r = ee^(-ii omega t slash 2) ee^(-|alpha|^2 slash 2) sum_n (alpha ee^(-ii omega t))^n / sqrt(n!) |n chevron.r $
  です。全体の位相$ee^(-ii omega t slash 2)$をのぞくと、これは$alpha$を$alpha ee^(-ii omega t)$に変えたコヒーレント状態です（$|alpha ee^(-ii omega t)| = |alpha|$なので、規格化の数も同じです）。

  コヒーレント状態は、時間がたってもコヒーレント状態のままで、固有値$alpha(t) = alpha ee^(-ii omega t)$が複素数の平面を角速度$omega$で回ります。
]

#step(4, [位置と運動量の期待値])[
  $hat(a) |alpha(t) chevron.r = alpha(t) |alpha(t) chevron.r$と、そのブラ$chevron.l alpha(t)|hat(a)^dagger = alpha(t)^* chevron.l alpha(t)|$から
  $ chevron.l x chevron.r_t = ell / sqrt(2) (alpha(t) + alpha(t)^*) = sqrt(2) ell op("Re") alpha(t), quad chevron.l p chevron.r_t = (ii ℏ) / (sqrt(2) ell) (alpha(t)^* - alpha(t)) = (sqrt(2) ℏ) / ell op("Im") alpha(t) $
  です。$alpha = |alpha| ee^(ii theta)$と書くと、$alpha(t) = |alpha| ee^(-ii (omega t - theta))$なので
  $ chevron.l x chevron.r_t = A cos (omega t - theta), quad chevron.l p chevron.r_t = -m omega A sin (omega t - theta), quad A = sqrt(2) ell |alpha| $
  です（$ℏ slash ell = m omega ell$）。振幅$A$、角振動数$omega$の、古典的なばねの運動そのものです。
]

#readeq[
  - #strong[エネルギー]：振幅$A$の古典的なばねのエネルギーは
    $ (m omega^2 A^2) / 2 = m omega^2 ell^2 |alpha|^2 = ℏ omega |alpha|^2 $
    で、ステップ2の期待値から、零点エネルギー$ℏ omega slash 2$を引いたものと一致します。
  - #strong[複素数の平面]：$alpha(t)$の実部が位置、虚部が運動量にあたります。$alpha$が円を回ることが、相空間（第14巻第3節）の楕円の上を回る古典的な運動にあたります。
  - #strong[確かめ]：$alpha = 0$では$chevron.l x chevron.r = chevron.l p chevron.r = 0$で、基底状態は動きません。
]

#step(5, [広がりは、いつも同じ])[
  $hat(x)^2 = (ell^2 slash 2)(hat(a)^2 + (hat(a)^dagger)^2 + hat(a) hat(a)^dagger + hat(a)^dagger hat(a))$で、$hat(a) hat(a)^dagger = hat(a)^dagger hat(a) + 1$を使ってから期待値をとると
  $ chevron.l x^2 chevron.r = ell^2 / 2 (alpha^2 + alpha^(*2) + 2 |alpha|^2 + 1) = ell^2 / 2 ((alpha + alpha^*)^2 + 1) $
  です。$chevron.l x chevron.r^2 = (ell^2 slash 2)(alpha + alpha^*)^2$を引くと、$sigma_x^2 = ell^2 slash 2$です。同じように$sigma_p^2 = ℏ^2 slash (2 ell^2)$で、どちらも$alpha$にも時刻にもよりません。積は
  $ sigma_x sigma_p = ell / sqrt(2) dot ℏ / (sqrt(2) ell) = ℏ / 2 $
  で、不確定性関係の等号が、いつも成り立っています。
]

#theorem(title: [コヒーレント状態の運動])[
  コヒーレント状態$|alpha chevron.r$は、時間がたつと$|alpha ee^(-ii omega t) chevron.r$になり（全体の位相をのぞく）、位置と運動量の期待値は、振幅$A = sqrt(2) ell |alpha|$の古典的な振動と同じに動きます。

  位置と運動量の広がりは$sigma_x = ell slash sqrt(2)$、$sigma_p = ℏ slash (sqrt(2) ell)$のまま変わらず、$sigma_x sigma_p = ℏ slash 2$です。
]

#zu("10.2", fig102, [コヒーレント状態（$A = 3 ell$）の確率密度を、$omega t = 0$から$pi$まで、上から順に並べたもの。ガウス型の山が、幅を変えずに$x = 3 ell$から$-3 ell$へ動く（破線は中心の動き）。])

#example("read-11",split:false,title: [ばねにつけたおもり])[
  質量1.0 gのおもりが、振動数1.0 Hz（$omega approx 6.28$~rad/s）、振幅1.0~cmで振動しているとします。

  エネルギーは$m omega^2 A^2 slash 2 approx 2.0 times 10^(-6)$~Jで、$ℏ omega approx 6.6 times 10^(-34)$~Jなので
  $ |alpha|^2 = (m omega^2 A^2 slash 2) / (ℏ omega) approx 3.0 times 10^27, quad ell = sqrt(ℏ / (m omega)) approx 1.3 times 10^(-16) "m" $
  です。位置の広がり$ell slash sqrt(2) approx 9 times 10^(-17)$~mは、振幅の約$10^(-14)$~倍で、ふつうの測り方では見分けられないほど小さく、おもりは点のように見えます。

  エネルギーの相対的なばらつき$sigma_E slash chevron.l E chevron.r approx 1 slash abs(alpha)$も約$2 times 10^(-14)$です。
]

#stuck[
  #qa(
    [$hat(a)$はエルミートでないのに、固有状態を考えてよいのですか。],
    [固有値の方程式は、エルミートでない演算子にも立てられます。ただし、固有値は複素数になり、違う$alpha$の固有状態は直交しません（確認問題10.2）。$hat(a)$は観測量ではないので、測定の公理の「固有状態の組」として使うものではありません。コヒーレント状態は、「古典に近い状態」として役に立つ、特別な重ね合わせです。],
  )
]

#misread[
  「コヒーレント状態は、エネルギーの決まった状態」は誤りです。エネルギーを測ると、$n$がポアソン分布にしたがってばらつきます。

  いろいろな$n$の重ね合わせだからこそ、確率密度が時間とともに動きます。1~つの$|n chevron.r$では、第8節で見たとおり、確率密度は動きません。
]

#summary[コヒーレント状態$|alpha chevron.r$は$hat(a)$の固有状態で、$n$はポアソン分布にしたがいます。\ ガウス型の形を保ったまま、古典的なばねと同じに往復します。]

#exercise("E10-0", [隣り合う準位の確率が等しいとき],kind:[例題])[
角振動数$omega$の調和振動子を同じコヒーレント状態$|alpha chevron.r$に繰り返し用意します。数演算子の測定で2と3が出る確率は等しく、どちらも0ではありません。

エネルギーの平均と標準偏差を求めてください。さらに、位置の平均が正で運動量の平均が0なら、$alpha$はいくらですか。
]

#part[確認問題]

#exercise("s10.1", [10.1])[
  調和振動子のコヒーレント状態$hat(a)|alpha chevron.r=alpha|alpha chevron.r$で、数演算子の測定値$n$のばらつきを調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$hat(N)^2 = (hat(a)^dagger)^2 hat(a)^2 + hat(a)^dagger hat(a)$を示し、$chevron.l alpha|hat(N)^2|alpha chevron.r$と$sigma_n$を求めなさい。],
    [(2)　$|alpha|^2 = 4$のとき、$n = 3$、4、5の確率を求めなさい（$ee^(-4) approx 0.0183$）。],
    [(3)　(2)の状態のエネルギーの期待値と標準偏差を、$ℏ omega$を使って答えなさい。],
  )
]

#exercise("s10.2", [10.2])[
  コヒーレント状態の波動関数と重なりを調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　位置表示で$hat(a) psi = alpha psi$を書き、$psi prop exp(-x^2 slash (2 ell^2) + sqrt(2) alpha x slash ell)$を導きなさい。],
    [(2)　$alpha$が実数なら、$|psi|^2$が中心$sqrt(2) ell alpha$、標準偏差$ell slash sqrt(2)$のガウス分布の形になることを示しなさい。],
    [(3)　$|chevron.l beta|alpha chevron.r|^2 = ee^(-|alpha - beta|^2)$を、展開の式から示しなさい。違う$alpha$の状態は直交しますか。],
  )
]

#exercise("s10.3", [10.3])[
  $alpha = 3$（実数）のコヒーレント状態を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$chevron.l x chevron.r_t$と$chevron.l p chevron.r_t$を求め、振幅$A$を$ell$で表しなさい。],
    [(2)　$hat(p)^2$を$hat(a)$、$hat(a)^dagger$で書いて$sigma_p$を求め、$sigma_x sigma_p = ℏ slash 2$を確かめなさい。また、振幅との比$sigma_x slash A$を求め、$|alpha|$が大きくなるとどうなるかを説明しなさい。],
    [(3)　この状態で、エネルギーを測って最も出やすい$n$を、すべて求めなさい。],
  )
]

#deepdive[
  数の分布には$|alpha|$しか現れません。位相が違う2つの状態を区別するには、位置や運動量の平均も比べます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([コヒーレント状態を作り、$n$の分布がポアソン分布になることを示せる], [ステップ1・2、定義（コヒーレント状態）、図10.1、よくある誤解、確認問題10.1]),
  ([時間発展で$alpha -> alpha ee^(-ii omega t)$となり、期待値が古典と同じに振動することを示せる], [ステップ3・4、式を読む、定理、図10.2、確認問題10.3]),
  ([広がりが一定で不確定性関係の等号を満たすことを示し、古典に近づく理由を説明できる], [ステップ5、定理、#study-ref("read-11")[解説例「ばねにつけたおもり」]、手が止まりやすいところ、確認問題10.2・10.3]),
)

#nextsec([第41巻　量子力学Ⅳ])[
  3~次元の問題に進みます。第9節と同じはしごの方法で角運動量の固有値を求め、水素原子のエネルギー準位を導きます。
]
]
