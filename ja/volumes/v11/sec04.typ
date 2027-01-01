#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：正弦波 a cos(kx − ωt) の時刻0（青）と、少しあと（橙の破線）。波長 λ と振幅 a、山の進み
#let fig41 = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let lam = 3.2
  let A = 0.95
  line((-0.2, 0), (8.2, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((8.25, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((0, -1.25), (0, 1.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 1.4), anchor: "south", lab(size: 8pt, fill: c.sub)[$u$])
  curve(X => (X, A * calc.cos(2 * calc.pi * X / lam)), 0, 7.9, n: 300, stroke: (paint: c.blue, thickness: 1.0pt))
  curve(X => (X, A * calc.cos(2 * calc.pi * (X - 0.55) / lam)), 0, 7.9, n: 300, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  // 波長
  line((lam, 1.15), (2 * lam, 1.15), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((1.5 * lam, 1.2), anchor: "south", lab(size: 8pt, fill: c.sub)[$lambda = 2 pi \/ k$])
  // 振幅
  line((2 * lam + 0.05, 0), (2 * lam + 0.05, A), stroke: (paint: c.red, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.3))
  content((2 * lam + 0.12, A / 2), anchor: "west", lab(size: 8pt, fill: c.red)[$a$])
  // 山の進み
  line((lam, -1.05), (lam + 0.55, -1.05), stroke: (paint: c.orange, thickness: 0.7pt), mark: (end: "stealth", fill: c.orange, scale: 0.4))
  content((lam + 0.6, -1.05), anchor: "west", lab(size: 8pt, fill: c.orange)[$(omega \/ k) Delta t$])
})

// 図4.2：止めた場所 x での振動 u(t)。周期 2π/ω
#let fig42 = cetz.canvas(length: 1.1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let P = 2.6
  let A = 0.8
  line((-0.2, 0), (7.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((7.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  line((0, -1.0), (0, 1.15), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 1.2), anchor: "south", lab(size: 8pt, fill: c.sub)[$u$])
  curve(T => (T, A * calc.cos(2 * calc.pi * T / P - 0.9)), 0, 6.8, n: 260, stroke: (paint: c.blue, thickness: 1.0pt))
  let t0 = 0.9 * P / (2 * calc.pi)
  line((t0, A + 0.12), (t0 + P, A + 0.12), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((t0 + P / 2, A + 0.17), anchor: "south", lab(size: 8pt, fill: c.sub)[$2 pi \/ omega$])
})

#opener(no: 4, title: [正弦波], subtitle: [波長・振動数・波数・角振動数と、位相の進む速さ])

#goals(time: [80〜100分],
  [#strong[正弦波] $a cos(k x - omega t + phi)$ の振幅・波数・角振動数・位相を読み、波長・振動数との関係を使える],
  [位相が同じ点の進む速さ（#strong[位相速度] $omega \/ k$）を求め、波動方程式に従う波では、いつも $v$ に等しいことを示せる],
  [正弦波を複素表示 $op("Re")[A upright(e)^(ii (k x - omega t))]$ で書き、重ね合わせと微分を、複素数の計算で行える],
)

#prereq[第2節（弦の運動方程式）、第3節（進行波）、第10巻第2節（波数）、第3巻第5・7節（単振動、位相、複素表示）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第3節で、波動方程式のどんな解も、形を変えずに進む波の和になることを見ました。形は何でもよいのですが、その中で、正弦関数の形の波（正弦波）は特別です。

1つ目の理由は、第10巻で見たように、弦の形として出会うふつうの形（区分的になめらかな形）が、正弦関数の重ね合わせに分けられることです。

正弦波の進み方がわかれば、どんな波の進み方も組み立てられます。2つ目の理由は、弦の端を単振動させると、正弦波が生まれることです。

音叉の音やレーザーの光は、ほぼ正弦波です。3つ目の理由は、第9節で見るように、波動方程式からはずれた物体では、ほかの形はくずれていくのに、正弦波だけは形を保って進むことです。

この節では、正弦波を表す量を整理し、第3巻の振動の複素表示を、波に広げます。

#recall(src: [第3節、第10巻第2節、第3巻第5・7節])[
  - 進行波（第3節）：$f(x - v t)$ は、形 $f$ を変えずに右へ速さ $v$ で進みます。
  - 波数（第10巻第2節）：長さ1あたりに、位相（$cos$ の中身）が進む量です。波長 $lambda$ と $k = 2 pi \/ lambda$ の関係で、単位は rad/m です。
  - 単振動と位相（第3巻第5節）：$x(t) = a cos(omega t - phi)$ の $a$ が振幅、$omega$ が角振動数、$omega t - phi$ が位相です。振動数は $f = omega \/ 2 pi$ です。
  - 複素表示（第3巻第7節）：$a cos(omega t - phi) = op("Re")[A upright(e)^(-ii omega t)]$ で、複素振幅は $A = a upright(e)^(ii phi)$ です。$upright(e)^(-ii omega t)$ を $t$ で微分すると、$-ii omega$ がかかります。
]

#part[正弦波を表す量]

#step(1, [正弦関数の形の進行波])[
  第3節の進行波 $f(x - v t)$ で、形を $f(s) = a cos(k s + phi)$ とします（$a > 0$、$k > 0$）。$omega = v k$ とおくと
  $ u(x, t) = a cos(k (x - v t) + phi) = a cos(k x - omega t + phi) $
  です。この波を、2つの見方で見ます。

  - #strong[時刻を止める]（図4.1）：形は $x$ について周期的で、$k x$ が $2 pi$ 進むごとにくり返します。この長さ $lambda = 2 pi \/ k$ が波長です。
  - #strong[場所を止める]（図4.2）：その点は、角振動数 $omega$ の単振動をします。$cos$ は偶関数なので、$a cos(omega t - (k x + phi))$ と書けます。1回振動する時間（周期）は $2 pi \/ omega$、振動数は $f = omega \/ 2 pi$ です。
]

#zu("4.1", fig41, [時刻を止めて見た正弦波（青）。同じ形が波長 $lambda = 2 pi \/ k$ ごとにくり返し、山の高さが振幅 $a$。少しあと（時間 $Delta t$ のあと）には、形全体が右へ $(omega \/ k) Delta t$ だけずれる（橙の破線）。])

#definition(title: [定義　正弦波])[
  $a > 0$、$k > 0$、$omega > 0$、$phi$ を定数として
  $ u(x, t) = a cos(k x - omega t + phi) $
  と表される波を、#strong[正弦波]（sinusoidal wave）と呼びます。$a$ を振幅、$k$ を波数、$omega$ を角振動数、$k x - omega t + phi$ を位相と呼びます。

  場所を止めると、第3巻第5節の単振動の位相 $omega t - (k x + phi)$ と符号が逆ですが、$cos$ は偶関数なので同じずれを表します。

  波長は $lambda = 2 pi \/ k$、振動数は $f = omega \/ 2 pi$ です。この正弦波は右へ進みます。左へ進む正弦波は $a cos(k x + omega t + phi)$ です。
]

#zu("4.2", fig42, [場所を止めて見た正弦波。その点は角振動数 $omega$ の単振動をし、周期 $2 pi \/ omega$ ごとに同じ動きをくり返す。])

#step(2, [位相の進む速さ])[
  位相が同じ点は、同じずれをもちます。たとえば、位相が0の点（山の頂上の1つ。$phi = 0$ とします）は $k x - omega t = 0$、つまり $x = (omega \/ k) t$ にあり、速さ $omega \/ k$ で右へ動きます。

  どの位相の点も同じで、形全体が速さ $omega \/ k$ で進みます。
]

#definition(title: [定義　位相速度])[
  正弦波 $a cos(k x - omega t + phi)$ の位相が同じ点が進む速さ
  $ v_"p" = omega / k $
  を、#strong[位相速度]（phase velocity）と呼びます。
]

#readeq[
  - #strong[意味]：1つの山（や谷）が、どれだけの速さで進んで見えるかです。
  - #strong[単位]：$omega$ は rad/s、$k$ は rad/m なので、$v_"p"$ は m/s です。
  - #strong[確かめ]：$omega = 2 pi f$、$k = 2 pi \/ lambda$ なので、$v_"p" = f lambda$ です。1秒に $f$ 回振動し、1回に波長 $lambda$ だけ進む、という高校の物理の式「（波の速さ）＝（振動数）×（波長）」と同じです。
  - #strong[波動方程式では]：正弦波が波動方程式を満たすのは $omega = v k$ のときだけです（ステップ3で確かめます）。なので、波動方程式に従う波の位相速度は、波長によらず、いつも $v$ です。
]

#misread[
  「振動数が大きいほど、波は速く伝わる」は誤りです。波動方程式に従う弦では、位相速度はいつも $v = sqrt(S \/ rho)$ で、振動数を2倍にすると、波長が半分になるだけです。

  ただし、波動方程式からはずれた物体では、位相速度が波長によって変わります（第9節）。
]

#part[複素表示]

#step(3, [複素数で書くと、微分がかけ算になる])[
  第3巻の振動の複素表示と同じように、正弦波を
  $ u(x, t) = op("Re") [A upright(e)^(ii (k x - omega t))], quad A = a upright(e)^(ii phi) $
  と書きます。$A upright(e)^(ii (k x - omega t))$ の実部が $a cos(k x - omega t + phi)$ で、$A$ は複素振幅です。

  $upright(e)^(ii (k x - omega t))$ を $x$ で偏微分すると $ii k$ が、$t$ で偏微分すると $-ii omega$ がかかります。実部をとることと微分することは、順序を入れかえてよいので、波動方程式に入れると
  $ (-ii omega)^2 = v^2 (ii k)^2, quad "つまり" quad omega^2 = v^2 k^2 $
  です。微分が、かけ算になりました。左へ進む正弦波は、$cos$ が偶関数なので
  $ a cos(k x + omega t + phi) = op("Re") [a upright(e)^(-ii phi) upright(e)^(ii (-k x - omega t))] $
  で、波数の符号を変えた形です（第10巻第3節の負の波数）。
]

#stuck[
  #qa(
    [$cos(k x - omega t)$ と $cos(omega t - k x)$ は、同じ波ですか。],
    [$cos$ は偶関数なので、まったく同じ波です。ただし、複素表示では $upright(e)^(ii (k x - omega t))$ と $upright(e)^(ii (omega t - k x))$ は違う複素数（たがいに共役）です。このシリーズでは、時間の変化をいつも $upright(e)^(-ii omega t)$ で表すと決めたので、右へ進む正弦波は $upright(e)^(ii (k x - omega t))$ と書きます。],
  )
]

#example("read-6",title: [同じ波長の2つの波の重ね合わせ])[
  波数と角振動数が同じで、振幅と位相だけが違う2つの正弦波
  $ a_1 cos(k x - omega t + phi_1), quad a_2 cos(k x - omega t + phi_2) $
  を重ねます。複素表示では、複素振幅を足すだけです。
  $ op("Re")[(a_1 upright(e)^(ii phi_1) + a_2 upright(e)^(ii phi_2)) upright(e)^(ii (k x - omega t))] $
  和も同じ $k$、$omega$ の正弦波で、振幅は $|a_1 upright(e)^(ii phi_1) + a_2 upright(e)^(ii phi_2)|$ です。$a_1 = a_2 = a$ なら2乗は
  $ |a upright(e)^(ii phi_1) + a upright(e)^(ii phi_2)|^2 = 2 a^2 + a^2 upright(e)^(ii (phi_1 - phi_2)) + a^2 upright(e)^(-ii (phi_1 - phi_2)) = 2 a^2 (1 + cos(phi_1 - phi_2)) $
  で、位相のずれが0なら振幅は $2 a$、$pi \/ 2$ なら $sqrt(2) a$、$pi$ なら0（打ち消し合う）です。このような重ね合わせは、第11節の干渉で、主役になります。
]

#part[弦の点の速さと、波の速さ]

#step(4, [点の速さは、波の速さよりずっと遅い])[
  正弦波 $u = a cos(k x - omega t)$ の、場所 $x$ の点の速度は
  $ (partial u) / (partial t) = a omega sin(k x - omega t) $
  で、その大きさの最大は $a omega$ です。位相速度 $v$ との比は
  $ (a omega) / v = a k = (2 pi a) / lambda $
  で、これは弦の傾き $partial u \/ partial x = -a k sin(k x - omega t)$ の大きさの最大でもあります。第2節で、弦の運動方程式を導くときに「傾きが小さい」としました。

  その近似が成り立つことは、#strong[弦の点の速さが、波の速さよりずっと小さいこと]と同じです。
]

#example("read-7",title: [ギターの弦の正弦波])[
  第2節の#study-ref("read-3")[解説例「ギターの弦」]の弦（$v = 300$~m/s）を、振動数 $f = 440$~Hz で振動させると
  $ lambda = v / f = 300 / 440 "m" approx 0.68 "m", quad k = (2 pi) / lambda approx 9.2 "rad/m", quad omega = 2 pi f approx 2.8 times 10^3 "rad/s" $
  です。振幅が $a = 1.0$~mm なら、点の速さの最大は $a omega approx 2.8$~m/s、傾きの最大は $a k approx 0.009$ です。点は波の速さの100分の1ほどの速さでしか動かず、傾きも十分小さいことが確かめられます。
]

#summary[正弦波 $a cos(k x - omega t + phi)$ は、波長 $2 pi \/ k$、振動数 $omega \/ 2 pi$ の波で、位相速度 $omega \/ k$ で進みます。波動方程式では $omega = v k$ なので、位相速度はいつも $v$ です。]

#part[確認問題]

#exercise("s4.1", [4.1])[
  弦を伝わる波が、$u = 0.020 cos(3.0 x - 60 t + pi \/ 4)$（$u$、$x$ は m、$t$ は s）と表されます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　振幅、波長、振動数、位相速度と、進む向きを答えなさい。],
    [(2)　この $u$ が満たす波動方程式の $v$ を、偏微分を計算して求めなさい。],
  )
]

#exercise("s4.2", [4.2])[
  複素表示を使って、次の3つの正弦波の和が、いつでもどこでも0になることを示しなさい。
  $ a cos(k x - omega t), quad a cos(k x - omega t + (2 pi) / 3), quad a cos(k x - omega t + (4 pi) / 3) $
]

#exercise("s4.3", [4.3])[
  同じ振幅の、右へ進む正弦波と左へ進む正弦波 $a cos(k x - omega t)$、$a cos(k x + omega t)$ を重ねます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　複素表示を使って、和が $2 a cos k x cos omega t$ になることを示しなさい。],
    [(2)　この和では、いつでも動かない点があります。その場所をすべて求めなさい。],
  )
]

#exercise("s4.4", [4.4])[
  張力 40~N、線密度 $1.0 times 10^(-3)$~kg/m の長い弦の端を、振動数 100~Hz、振幅 2.0~mm で単振動させ、右へ進む正弦波を作ります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　波の速さ、波長、波数を求めなさい。],
    [(2)　弦の傾きの大きさの最大と、点の速さの最大を求め、第2節の「傾きが小さい」という近似が成り立つことを確かめなさい。],
  )
]

#deepdive[
  位相速度は、山の目印が進む速さで、エネルギーや信号が伝わる速さとは限りません。波動方程式からはずれた物体では、エネルギーが熱などに変わらない限り、信号やエネルギーは別の速さ（群速度）で伝わります（第9節）。

  物質の中の光では、位相速度が真空中の光速をこえることもありますが、それで信号が光速より速く伝わるわけではありません（第23巻第7節「光のパルス」）。

  3次元の空間を進む正弦波（平面波）は、第10節で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([正弦波の振幅・波数・角振動数・位相を読み、波長・振動数との関係を使える], [ステップ1、図4.1・4.2、正弦波の定義、確認問題4.1・4.4]),
  ([位相速度を求め、波動方程式ではいつも $v$ に等しいことを示せる], [ステップ2〜4、位相速度の定義、式を読む、よくある誤解、#study-ref("read-7")[解説例「ギターの弦の正弦波」]、確認問題4.1・4.4]),
  ([正弦波を複素表示で書き、重ね合わせと微分を複素数で計算できる], [ステップ3、手が止まりやすいところ、#study-ref("read-6")[解説例「同じ波長の2つの波の重ね合わせ」]、確認問題4.2・4.3]),
)

#nextsec([第5節　定在波と境界条件])[
  確認問題4.3で、右へ進む波と左へ進む波を重ねると、その場で振動するだけの波ができました。次の節では、この波（定在波）が、両端を固定した弦で自然に現れることを見ます。

  端の条件が、許される波長を決め、弦の基準振動が、第9巻のおもりの列の基準振動の極限であることを確かめます。
]
]
