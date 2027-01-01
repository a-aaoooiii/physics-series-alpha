#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：エネルギーの粒を分け合う模型で、1~つの粒子がk粒を持つ確率。
// N個の粒子でq粒を分けるとき、残りN − 1~個でq − k粒を分ける数C(q − k + N − 2, q − k)を、全体C(q + N − 1, q)で割る。
#let share-prob(N, q, k) = {
  // C(q − k + N − 2, N − 2) / C(q + N − 1, N − 1)を、積で計算する
  let num = 1.0
  for i in range(1, N - 1) { num = num * (q - k + i) / i }
  let den = 1.0
  for i in range(1, N) { den = den * (q + i) / i }
  num / den
}
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.9
  let sy = 5.0
  line((-0.5 * sx, 0), (7.2 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((-0.5 * sx, 0), (-0.5 * sx, 0.56 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((7.25 * sx, 0), anchor: "west", lab(size: 8pt)[$k$])
  content((-0.45 * sx, 0.57 * sy), anchor: "south-west", lab(size: 8pt)[$P_1 (k)$])
  for k in range(7) {
    if k <= 3 {
      let pa = share-prob(3, 3, k)
      rect(((k - 0.36) * sx, 0), ((k - 0.02) * sx, pa * sy), fill: c.blue-l, stroke: 0.6pt + c.blue)
    }
    let pb = share-prob(30, 30, k)
    rect(((k + 0.02) * sx, 0), ((k + 0.36) * sx, pb * sy), fill: c.orange-l, stroke: 0.6pt + c.orange)
    content((k * sx, -0.1), anchor: "north", lab(size: 8pt)[#k])
  }
  for (y, t) in ((0.1, "0.1"), (0.2, "0.2"), (0.3, "0.3"), (0.4, "0.4"), (0.5, "0.5")) {
    line((-0.5 * sx, y * sy), (-0.5 * sx - 0.08, y * sy), stroke: 0.5pt + c.sub)
    content((-0.5 * sx - 0.12, y * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  rect((4.0 * sx, 0.46 * sy), (4.35 * sx, 0.49 * sy), fill: c.blue-l, stroke: 0.6pt + c.blue)
  content((4.45 * sx, 0.475 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[3~個で3~粒を分ける])
  rect((4.0 * sx, 0.39 * sy), (4.35 * sx, 0.42 * sy), fill: c.orange-l, stroke: 0.6pt + c.orange)
  content((4.45 * sx, 0.405 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[30~個で30~粒を分ける])
})

// 図2.2：(a)単振動の相空間で、エネルギーがEからE + δEのあいだの輪（δEは大きく描いた）。
// 横はx/A、縦はp/p_max（p_max = √(2mE)）。真ん中と端近くの、同じ幅の細い帯が輪を切りとる面積をくらべる。
// (b)等重率の原理から求めた位置の確率密度1/(π√(A² − x²))。
#let ring-piece(x1, x2, sgn, sx, sy) = {
  let n = 16
  let outer = range(n + 1).map(i => { let xv = x1 + (x2 - x1) * i / n; (xv * sx, sgn * calc.sqrt(1.2 - xv * xv) * sy) })
  let inner = range(n + 1).map(i => { let xv = x2 - (x2 - x1) * i / n; (xv * sx, sgn * calc.sqrt(calc.max(0, 1 - xv * xv)) * sy) })
  outer + inner
}
#let fig22a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.35
  let sy = 0.85
  let ell(e) = range(121).map(i => { let t = 2 * calc.pi * i / 120; (calc.sqrt(e) * calc.cos(t) * sx, calc.sqrt(e) * calc.sin(t) * sy) })
  line(..ell(1.2), close: true, fill: c.blue-l, stroke: 0.6pt + c.blue)
  line(..ell(1.0), close: true, fill: white, stroke: 0.6pt + c.blue)
  for sgn in (1, -1) {
    line(..ring-piece(-0.06, 0.06, sgn, sx, sy), close: true, fill: c.orange, stroke: none)
    line(..ring-piece(0.86, 0.98, sgn, sx, sy), close: true, fill: c.orange, stroke: none)
  }
  line((-1.35 * sx, 0), (1.42 * sx, 0), stroke: 0.5pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.4))
  line((0, -1.3 * sy), (0, 1.36 * sy), stroke: 0.5pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.4))
  content((1.45 * sx, 0), anchor: "west", lab(size: 8pt)[$x$])
  content((0.06, 1.38 * sy), anchor: "south-west", lab(size: 8pt)[$p$])
  content((1.15 * sx, -0.08), anchor: "north-west", lab(size: 8pt)[$A$])
  content((-1.15 * sx, -0.08), anchor: "north-east", lab(size: 8pt)[$-A$])
  content((0.12, -1.18 * sy), anchor: "north-west", lab(size: 8pt, fill: c.orange)[真ん中の帯])
  content((0.95 * sx, 0.66 * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[端近くの帯])
})
#let fig22b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.35
  let sy = 0.8
  line((-1.35 * sx, 0), (1.42 * sx, 0), stroke: 0.5pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 2.2 * sy), stroke: 0.5pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.4))
  content((1.45 * sx, 0), anchor: "west", lab(size: 8pt)[$x$])
  content((0.06, 2.22 * sy), anchor: "south-west", lab(size: 8pt)[$P(x) A$])
  for xv in (-1, 1) {
    line((xv * sx, 0), (xv * sx, 2.0 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  }
  content((1 * sx, -0.1), anchor: "north", lab(size: 8pt)[$A$])
  content((-1 * sx, -0.1), anchor: "north", lab(size: 8pt)[$-A$])
  fplot(xv => 1 / (calc.pi * calc.sqrt(1 - xv * xv)), -0.985, 0.985, sx: sx, sy: sy, n: 120, stroke: 1.1pt + c.blue)
  line((0, 1 / calc.pi * sy), (-0.08, 1 / calc.pi * sy), stroke: 0.5pt + c.sub)
  content((-0.1, 1 / calc.pi * sy + 0.09), anchor: "south-east", lab(size: 8pt)[$1 slash pi$])
})
#let fig22 = grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
  [#fig22a #v(2pt) #text(size: 8pt)[(a)相空間のエネルギーの輪]],
  [#fig22b #v(2pt) #text(size: 8pt)[(b)位置の確率密度]],
)

#opener(no: 2, title: [等重率の原理], subtitle: [取りうる微視状態は、どれも同じ確からしさで現れる])

#goals(time: [70〜90分],
  [平衡にある孤立系では、許された微視状態がどれも同じ確率で現れるという#strong[等重率の原理]を述べ、それが原理（出発点として置く仮定）であることを説明できる],
  [#strong[ミクロカノニカル分布]を定義し、巨視状態の確率を状態数の比で求められる],
  [単振動の例で、等重率の原理から求めた位置の分布が、時間の平均と一致することを確かめられる],
)

#prereq[第1節（微視状態、巨視状態、状態数）、第34巻第1〜3節（確率、確率密度関数、期待値）、第34巻第2節の解説例「でたらめな時刻に見た単振動」、第14巻第3節（相空間）、第2巻第3節（逆三角関数）]

#part[なぜこれが必要？]

第1節では、巨視状態ごとに微視状態を数えました。けれども、数を数えただけでは、どの巨視状態がどれだけの確率で現れるかは決まりません。

微視状態の中に、とくに現れやすいものがあるかもしれないからです。

統計力学では、ここに1~つの原理を置きます。「エネルギーなどの条件を満たす微視状態は、どれも同じ確からしさで現れる」という原理です。

この原理を置くと、巨視状態の確率は、状態数の比になります。この節では、この原理の中身と、それが時間の平均とどう結びつくかを見ていきます。

#recall(src: [第1節、第34巻第1〜3節、第14巻第3節、第2巻第3節])[
  - 状態数（第1節）：1~つの巨視状態に対応する微視状態の数$W$です。$N$~個の分子が箱の左半分と右半分のどちらにいるかを見ると、左に$n$~個いる巨視状態の状態数は$binom(N, n)$、全部で$2^N$です。
  - 確率（第34巻第1節）：結果がどれも同じくらい起こりやすいときは、事象$A$の確率は$(A "の要素の数") slash ("全体の要素の数")$です。
  - 期待値（第34巻第3節）：値$k$の確率が$P(k)$なら、期待値は$sum_k k P(k)$です。
  - でたらめな時刻に見た単振動（第34巻第2節）：$x = A sin(omega t)$の位置を、でたらめな時刻に見ると、$x$の確率密度関数は$1 slash (pi sqrt(A^2 - x^2))$（$-A < x < A$）でした。速さが小さい折り返し点の近くに、長くいるからです。
  - 逆三角関数（第2巻第3節）：$abs(x) < a$で$integral dif x slash sqrt(a^2 - x^2) = arcsin (x slash a) + C$です。
  - 相空間（第14巻第3節）：座標$q$と運動量$p$の組を、平面の1~つの点として描きます。単振動の運動は、この平面の楕円の上を回ります。
]

#part[孤立した系の確率]

#step(1, [取りうる微視状態])[
  外とエネルギーも物質もやりとりしない系を、孤立した系（第32巻第1節の孤立系）と呼びます。

  孤立した系では、エネルギー$E$、体積$V$、粒子の数$N$が変わりません。中の分子は動き回り、微視状態は刻々と変わりますが、その微視状態は、いつも$E$、$V$、$N$の条件を満たすものに限られます。

  条件を満たす微視状態を、取りうる微視状態と呼び、その数を$W(E, V, N)$と書きます。

  古典力学では、エネルギーはつながった値をとるので、エネルギーがちょうど$E$という条件では数えにくくなります。

  そこで、エネルギーが$E$から$E+delta E$までの狭い範囲に入る状態を数えます。幅の選び方による差を無視できる条件は第3・4節で調べます。
]

#step(2, [どれも同じ確からしさ])[
  孤立した系を長い時間放っておくと、巨視的な量は変わらなくなります（平衡）。そのとき、取りうる微視状態のうち、どれがどれだけ現れやすいでしょうか。

  $E$、$V$、$N$しか知らないなら、ある微視状態をほかより重んじる理由はありません。また、分子は動き続け、取りうる微視状態のあいだを次々に移っていきます。そこで、次の原理を置きます。
]

#definition(title: [定義　等重率の原理とミクロカノニカル分布])[
  平衡にある孤立系では、許された微視状態がすべて同じ確率で現れます。これが#strong[等重率の原理]（principle of equal a priori probabilities）です。

  それぞれの取りうる微視状態に確率$1 slash W(E, V, N)$を、それ以外の微視状態に確率0を割り当てた分布を、#strong[ミクロカノニカル分布]（microcanonical distribution）と呼びます。
]

等重率の原理は、力学の法則から証明された定理ではなく、統計力学の出発点として置く原理です。その正しさは、この原理から出てくる結果（理想気体の状態方程式など）が、実験と合うことで確かめられます。

#step(3, [気体が自然に片側に集まる確率])[
  巨視状態$A$に対応する微視状態が$W_A$~個あれば、その確率は、各微視状態の確率$1 slash W$を$W_A$~個足して$P(A) = W_A slash W$です。巨視状態の確率は、状態数に比例します。

  第1節の箱の中の$N$~個の分子では、分子がどちらの半分にいても、エネルギーは同じです（分子どうしの力や重力を考えなければ、エネルギーは分子の速さだけで決まります）。

  そのため、$2^N$~個の微視状態はどれも取りうる微視状態で、等重率の原理から、どれも確率$2^(-N)$です。左に$n$~個いる巨視状態の確率は
  $ P(n) = binom(N, n) / 2^N $
  です。これは、第34巻第4節の二項分布で$p = 1 slash 2$としたものです。全部の分子が左に集まる確率は、$P(N) = 2^(-N)$です。
]

#example("read-2",split:false,title: [分子が片側に集まる確率])[
  $N = 100$では、$P(100) = 2^(-100) approx 7.9 times 10^(-31)$です。毎秒$10^(12)$~回ずつ箱の中をのぞいて、宇宙の年齢（約$4 times 10^(17)$~s）のあいだ見続けると、のぞく回数は$4 times 10^(29)$~回で、全部が左にいるのを見る回数の期待値は
  $ 4 times 10^(29) times 7.9 times 10^(-31) approx 0.3 $
  です。100~個でも平均は1~回に届きません。1~cm³の空気なら$N approx 2.5 times 10^(19)$で、確率は$2^(-N) approx 10^(-7.5 times 10^(18))$です。

  部屋の空気が片側に集まることは、力学の法則に反しません。ただし、その配置を観測する確率はきわめて小さくなります。
]

#part[エネルギーを分け合う]

#step(4, [エネルギーの粒を分ける模型])[
  エネルギーが関わる例を、数えやすい模型で見ます。$N$~個の粒子が、エネルギーを小さな単位$epsilon$の整数倍でだけ持てるとします。

  単位1~つ分を「粒」と呼ぶと、全体で$q$~粒（全エネルギー$E = q epsilon$）を、$N$~個の粒子に分けます。粒子$i$が持つ粒の数$n_i$の組$(n_1, dots, n_N)$が微視状態で、条件は$n_1 + dots + n_N = q$です。

  分け方を数えるには、$q$~個の玉と$N - 1$本の仕切りを1列に並べます。仕切りで区切られた$N$~個の区間の玉の数が、$n_1, dots, n_N$です。

  $q + N - 1$~個の場所から仕切りの場所$N - 1$~個を選ぶので、取りうる微視状態の数は
  $ W = binom(q + N - 1, N - 1) $
  です。

  粒子1が$k$~粒を持つ微視状態の数は、残りの$N - 1$~個で$q - k$~粒を分ける数$binom(q - k + N - 2, N - 2)$です。等重率の原理から、粒子1が$k$~粒を持つ確率は
  $ P_1 (k) = binom(q - k + N - 2, N - 2) slash binom(q + N - 1, N - 1) $
  です。
]

#zu("2.1", fig21, [エネルギーの粒を分ける模型で、粒子1が$k$~粒を持つ確率。3~個の粒子で3~粒を分ける場合（青）と、30~個の粒子で30~粒を分ける場合（橙）。どちらも粒子1つあたり平均1~粒だが、$k$が大きいほど確率は小さい。])

#example("read-3",split:false,title: [3~個の粒子で3~粒を分ける])[
  $N = 3$、$q = 3$では、$W = binom(5, 2) = 10$です。粒子1が$k$~粒を持つ数は、残り2~個で$3 - k$~粒を分ける数$binom(4 - k, 1) = 4 - k$なので
  $ P_1 (0) = 4 / 10, quad P_1 (1) = 3 / 10, quad P_1 (2) = 2 / 10, quad P_1 (3) = 1 / 10 $
  です。どの微視状態も同じ確率なのに、1~つの粒子に注目すると、エネルギーが小さいほうが起こりやすくなります。

  粒子1のエネルギーを少なくするほど、ほかの粒子に残るエネルギーが多くなり、その分け方の数が多いからです（図2.1）。
]


#part[時間の平均とくらべる]

#step(5, [単振動を、相空間の輪で数える])[
  等重率の原理と時間の平均を、1~つの単振動でくらべます。質量$m$、角振動数$omega$の単振動のエネルギーは$p^2 slash (2 m) + m omega^2 x^2 slash 2$です。

  エネルギーが$E$の点は、相空間の楕円の上にあり、その半径は、$x$の向きに$A = sqrt(2 E slash (m omega^2))$、$p$の向きに$sqrt(2 m E)$です。

  楕円の面積は$pi times A times sqrt(2 m E) = 2 pi E slash omega$なので、$E$から$E + delta E$のあいだの輪の面積は$(2 pi slash omega) delta E$です。

  古典力学の微視状態は相空間の点なので、「同じ確率」は「輪の中の同じ面積に、同じ確率」と読みます（楕円そのものは線で面積が0なので、幅$delta E$の輪で数えます。最後に比をとると$delta E$は消えます）。

  位置が$x$から$x + dif x$の細い帯が、輪から切りとる面積を求めます（図2.2 (a)）。$x$を決めると、$p^2 slash (2 m) = E - m omega^2 x^2 slash 2$なので、エネルギーを$delta E$変えると、$p$は$(p slash m) delta p = delta E$から$delta p = m delta E slash abs(p) = delta E slash abs(v)$だけ変わります（$v = p slash m$は速度で、$abs(v)$が速さ）。

  帯は$p > 0$と$p < 0$の2~か所で輪を切るので、切りとる面積は$2 dif x thin delta E slash abs(v)$です。これを輪全体の面積で割ると、$x$から$x + dif x$にいる確率になります。

  $dif x$で割ると、位置の確率密度（運動量の$p$と区別して、大文字の$P$で書きます）は
  $ P(x) = ((2 delta E) / abs(v)) / ((2 pi delta E) / omega) = omega / (pi abs(v)) = 1 / (pi sqrt(A^2 - x^2)) $
  です。最後は、$abs(v) = omega sqrt(A^2 - x^2)$（$m v^2 slash 2 = m omega^2 (A^2 - x^2) slash 2$）を使いました。
]

#zu("2.2", fig22, [(a)単振動の相空間で、エネルギーが$E$から$E + delta E$のあいだの輪（$delta E$は大きく描いた）。同じ幅の帯でも、速さの小さい端の近く（右の橙）は、真ん中（中央の橙）より広い面積を切りとる。(b)輪の面積から求めた位置の確率密度。でたらめな時刻に見た分布（第34巻第2節）と同じ形。])

#readeq[
  - #strong[意味]：等重率の原理から求めた分布が、でたらめな時刻に見た分布（時間の平均）と一致しました。時間の平均では、速さが小さい場所に長くいるので確率が大きくなり、輪の数え方では、速さが小さい場所ほど輪が太いので面積が大きくなります。2~つは同じことを別の言い方でいっています。
  - #strong[確かめ]：全体の確率は$integral_(-A)^A dif x slash (pi sqrt(A^2 - x^2)) = (1 slash pi) [arcsin (x slash A)]_(-A)^A = 1$です。
  - #strong[単位]：$delta p = delta E slash abs(v)$は、J ÷ (m/s) = kg·m/sで、運動量の単位です。
]

#stuck[
  #qa(
    [等重率の原理は、本当に正しいのですか。],
    [証明はされていません。この原理から出てくる結果が、実験とよく合うことで支えられています。力学の側からの支えもあり、第3節で、相空間の面積（体積）は運動によって変わらないこと（リウヴィルの定理）を使って、一様な分布が時間がたっても一様のままであることを見ます。],
  )
]

#misread[
  「等重率の原理から、巨視状態はどれも同じ確率で現れる」は誤りです。同じ確率なのは微視状態です。

  巨視状態の確率は、それに対応する微視状態の数（状態数）に比例するので、状態数の多い巨視状態ほど現れやすくなります。
]

#summary[平衡にある孤立系で許された微視状態は、どれも確率$1 slash W$で現れます（等重率の原理）。\ 巨視状態の確率は状態数に比例し、単振動では時間の平均とも一致します。]

#exercise("E2-0", [2つの場所がともに空になる確率],kind:[例題])[
孤立した系で、区別できないエネルギーの粒を5~粒、番号の付いた4つの場所に分けます。各場所には何粒でも入ります。

各場所の粒数の組を微視状態とし、平衡で等重率を仮定します。場所1と2がともに空の確率を求めてください。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  10~個の分子が、箱の左半分か右半分にいます。等重率の原理を使って答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　全部の分子が左半分にいる確率を求めなさい。],
    [(2)　左に5~個いる確率と、左にいる数が4~個以上6~個以下である確率を求めなさい。],
    [(3)　等重率の原理が、定理ではなく「原理」と呼ばれるのはなぜですか。その正しさは、どうやって確かめられていますか。],
  )
]

#exercise("s2.2", [2.2])[
  エネルギーの粒を分ける模型で、4~個の粒子が2~粒を分けます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　取りうる微視状態の数を求めなさい。],
    [(2)　粒子1が持つ粒の数が0、1、2である確率をそれぞれ求め、粒子1が持つ粒の数の期待値が、粒子1つあたりの平均$q slash N$と等しいことを確かめなさい。],
  )
]

#exercise("s2.3", [2.3])[
  振れ幅$A$の単振動を、等重率の原理（相空間の輪の面積）で考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$abs(x) < A slash 2$にいる確率を求めなさい。],
    [(2)　(1)の確率を、1~周期のうち$abs(x) < A slash 2$にいる時間の割合として、$x = A sin (omega t)$から求め、(1)と一致することを確かめなさい。],
  )
]

#deepdive[
  長い時間の平均がミクロカノニカル分布での平均と一致するという考えを、エルゴード仮説（ergodic hypothesis）と呼びます。

  多くの粒子がぶつかり合う系でこれを示すのは難しく、いまも研究が続いています。図2.1の傾向は、粒子の数を増やすと、エネルギーの指数関数の形になります（第36巻第1節「カノニカル分布」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([等重率の原理を述べ、それが出発点として置く原理であることを説明できる], [ステップ1・2、定義、手が止まりやすいところ、確認問題2.1]),
  ([ミクロカノニカル分布で、巨視状態の確率を状態数の比で求められる], [ステップ3・4、#study-ref("read-2")[解説例「分子が片側に集まる確率」]、#study-ref("read-3")[解説例「3~個の粒子で3~粒を分ける」]、図2.1、第34巻第3節の期待値、確認問題2.1・2.2]),
  ([単振動で、輪の面積から求めた位置の分布が時間の平均と一致することを確かめられる], [ステップ5、図2.2、第2巻第3節の逆三角関数、確認問題2.3]),
)

#nextsec([第3節　相空間で数える])[
  古典力学の微視状態を、相空間の小さな区画の数として数えます。
]
]
