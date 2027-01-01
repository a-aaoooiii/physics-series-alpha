#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：慣性系の時空図（c = 1、単位は年）。地球に残る双子（青、x = 0）と、速さ 0.6 で出かけて戻る双子（橙）。
// 同じ2つのできごと A（t = 0）と B（t = 10）を結ぶ世界線のうち、まっすぐな青の固有時（10年）が、折れた橙（8年）より長い。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.36
  line((0, 0), (4.0 * s + 0.6, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((4.0 * s + 0.65, 0), anchor: "west", lab(size: 8pt)[$x$（光年）])
  line((0, -0.1), (0, 10.8 * s), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0, 10.85 * s), anchor: "south", lab(size: 8pt)[$t$（年）])
  line((0, 0), (0, 10 * s), stroke: 1.6pt + c.blue)
  line((0, 0), (3.0 * s, 5 * s), (0, 10 * s), stroke: 1.6pt + c.orange)
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  circle((0, 10 * s), radius: 0.06, fill: c.ink, stroke: none)
  content((-0.1, 0), anchor: "east", lab(size: 8pt)[A])
  content((-0.1, 10 * s), anchor: "east", lab(size: 8pt)[B])
  content((-0.12, 5 * s), anchor: "east", lab(size: 7.5pt, fill: c.blue)[残る：10年])
  content((3.0 * s + 0.12, 5 * s), anchor: "west", lab(size: 7.5pt, fill: c.orange)[速さ 0.6 で往復：8年])
  line((0, 0), (3.2 * s, 3.2 * s), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
  content((3.2 * s + 0.05, 3.2 * s - 0.05), anchor: "north-west", lab(size: 7.5pt, fill: c.sub)[光の世界線])
})

// 図4.2：時間 T のあいだに同じ高さに戻るボールの道 z = k t (T − t)（横 t、縦 z）。k = g/2（緑）が自由落下の放物線。
// 地表の近くの固有時は τ = T + ∫(g z − ż²/2) dt で、ふえる分は (T³/6)(g k − k²)。k = g/2 でいちばん大きい。g = 1、T = 2 の目盛り。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.6
  let sy = 1.6
  let T = 2.0
  line((-0.1, 0), (T * sx + 0.5, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((T * sx + 0.55, 0), anchor: "west", lab(size: 8pt)[$t$])
  line((0, -0.1), (0, 1.25 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0, 1.3 * sy), anchor: "south", lab(size: 8pt)[$z$])
  let i = 0
  for (k, col, lbl) in ((1.0, c.orange, [$k = g$：高く上がりすぎ]), (0.5, c.green, [$k = g slash 2$：自由落下（最長）]), (0.25, c.sub, [$k = g slash 4$]), (0.0, c.blue, [$k = 0$：止まったまま])) {
    let pts = range(0, 41).map(j => { let t = j * T / 40; (t * sx, k * t * (T - t) * sy) })
    line(..pts, stroke: 1.3pt + col)
    let ly = 1.45 - i * 0.38
    line((T * sx + 0.75, ly), (T * sx + 1.05, ly), stroke: 1.3pt + col)
    content((T * sx + 1.12, ly), anchor: "west", lab(size: 7.5pt, fill: col)[#lbl])
    i = i + 1
  }
  content((T * sx, -0.1), anchor: "north", lab(size: 7.5pt)[$T$])
})

#opener(no: 4, title: [自由落下は測地線], subtitle: [固有時を停留させる世界線])

#goals(time: [80〜100分],
  [慣性系で、自由な物体の世界線が、2~つのできごとを結ぶ世界線のうち固有時をいちばん長くすることを示せる],
  [固有時を停留させる条件から、#strong[時空の測地線方程式]を導ける],
  [一様に加速する系で、測地線方程式から「落ちる」運動が出ることを確かめられる],
)

#prereq[#box[第1節]（等価原理）、#box[第3節]（時空の計量、$c = 1$の単位、加速する系の計量）、#box[第29巻]#sym.wj;#box[第4・6節]（固有時）、#box[第12巻]#sym.wj;#box[第3節]（オイラー-ラグランジュ方程式）、#box[第47巻]#sym.wj;#box[第4・6節]（クリストッフェル記号、測地線）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第1節]の等価原理によると、自由落下する物体は、狭い範囲では特殊相対論の自由な物体と同じように動きます。

特殊相対論の自由な物体は、慣性系でまっすぐ一定の速さで進みます。これを、どの座標でも使える言葉に言いかえるとどうなるでしょうか。

この節では、自由な物体の世界線が「固有時をいちばん長くする世界線」であることを見て、その原理を曲がった時空に広げます。その答えが、#box[第47巻]で曲面の上に作った測地線です。

#recall(src: [#box[第3節]、#box[第12巻]#sym.wj;#box[第3節]、#box[第29巻]#sym.wj;#box[第4・6節]、#box[第47巻]#sym.wj;#box[第4・6節]])[
  - 固有時（#box[第29巻]#sym.wj;#box[第4・6節]）：慣性系で速さ$V$で動く時計の固有時は、$c = 1$で$upright(d) tau = sqrt(1 - V^2) dif t$、速さが変わるなら$tau = integral sqrt(1 - V^2) dif t$です。
  - 時空の計量（#box[第3節]）：$upright(d) s^2 = g_(mu nu) dif x^mu dif x^nu$、$upright(d) tau^2 = -upright(d) s^2$です。加速する系では$upright(d) s^2 = -(1 + g x)^2 dif t^2 + dif x^2$で、0でないクリストッフェル記号は$Gamma^x_(t t) = g (1 + g x)$、$Gamma^t_(t x) = Gamma^t_(x t) = g slash (1 + g x)$です（確認問題3.3）。
  - 測地線（#box[第47巻]#sym.wj;#box[第6節]）：$L = (1 slash 2) g_(i j) dot(x)^i dot(x)^j$のオイラー-ラグランジュ方程式（#box[第12巻]#sym.wj;#box[第3節]）$upright(d)(partial L slash partial dot(x)^k) slash upright(d) s = partial L slash partial x^k$に$g^(l k)$をかけると$dot.double(x)^l + Gamma^l_(i j) dot(x)^i dot(x)^j = 0$になります。$Gamma^l_(i j) = (1 slash 2) g^(l k) (partial_i g_(j k) + partial_j g_(i k) - partial_k g_(i j))$です（#box[第47巻]#sym.wj;#box[第4節]）。この曲線の上で$g_(i j) dot(x)^i dot(x)^j$は一定で、パラメーターは長さに比例します。
]

#part[固有時をいちばん長くする]

#step(1, [慣性系では、まっすぐな世界線が最長])[
  慣性系で、2~つのできごとA（$t = 0$、$x = 0$）とB（$t = T$、$x = 0$）を結ぶ世界線を考えます。AからBまで、その場にとどまる世界線の固有時は$T$です。

  ほかの世界線は、とちゅうで速さ$V(t)$をもつので
  $ tau = integral_0^T sqrt(1 - V^2) dif t <= integral_0^T dif t = T $
  です。等号が成り立つのは、ずっと$V=0$のときだけです。AとBの場所が違っても、光より遅い物体がAからBへ行けるなら、両者が同じ場所で起こる慣性系を選べます。したがって、2つのできごとを結ぶまっすぐな世界線で固有時が最長になります。
]

#zu("4.1", fig41, [慣性系の時空図。できごとAとBを結ぶ世界線のうち、地球に残る双子のまっすぐな世界線（青）の固有時は10~年で、速さ0.6で往復する世界線（橙）の$10 times sqrt(1 - 0.6^2) = 8$~年より長い。])

#step(2, [曲がった時空に広げる])[
  等価原理から、どの点のまわりでも、自由落下する系では特殊相対論が成り立ちます。そこで、曲がった時空でも、自由落下する物体の世界線は、2~つのできごとを結ぶ世界線のうち、固有時
  $ tau = integral sqrt(-g_(mu nu) (dif x^mu) / (dif sigma) (dif x^nu) / (dif sigma)) dif sigma $
  を停留させる（短い部分では最大にする）ものだと考えます（$sigma$は世界線のパラメーター）。#box[第47巻]#sym.wj;#box[第6節]で、曲面の上の長さを停留させる曲線を求めたのと同じ形の問題です。

  パラメーターを固有時$tau$そのものにとると、4元速度$u^mu = upright(d) x^mu slash upright(d) tau$は$g_(mu nu) u^mu u^nu = -1$（規格化の式）を満たし、根号の中は一定です。

  #box[第47巻]と同じ理由で、$tau$を停留させる世界線は、$L = (1 slash 2) g_(mu nu) u^mu u^nu$の積分を停留させる世界線と同じです。
]

#step(3, [オイラー-ラグランジュ方程式から])[
  $L = (1 slash 2) g_(mu nu) u^mu u^nu$について、$x^mu$のオイラー-ラグランジュ方程式は
  $ dif / (dif tau) (g_(mu nu) u^nu) - 1 / 2 partial_mu g_(alpha beta) u^alpha u^beta = g_(mu nu) (dif u^nu) / (dif tau) + partial_alpha g_(mu nu) u^alpha u^nu - 1 / 2 partial_mu g_(alpha beta) u^alpha u^beta = 0 $
  です。第2~項では、和をとる添字$nu$を$beta$と書きます。$u^alpha u^beta$は添字を入れかえても同じなので、係数を入れかえる前後の平均に置きかえられます。第3~項と合わせて$g^(lambda mu)$をかけると、#box[第47巻]#sym.wj;#box[第4節]で求めた$Gamma^lambda_(alpha beta)$が現れます。
]

#theorem(title: [定理　時空の測地線方程式])[
  自由落下する物体の世界線は、時空の測地線
  $ (dif^2 x^lambda) / (dif tau^2) + Gamma^lambda_(alpha beta) (dif x^alpha) / (dif tau) (dif x^beta) / (dif tau) = 0 $
  です。$tau$は物体の固有時で、世界線の上で$g_(mu nu) u^mu u^nu = -1$が保たれます。
]

#readeq[
  - #strong[慣性系に戻る]：慣性系では$Gamma = 0$なので、$upright(d)^2 x^lambda slash upright(d) tau^2 = 0$で、まっすぐ一定の速さで進む世界線です。
  - #strong[重力は$Gamma$の項]：力がないのに、座標で見ると加速するのは、$Gamma$の項のためです。重力の効果は、計量の微分（クリストッフェル記号）として方程式に入ります。
  - #strong[質量によらない]：方程式に物体の質量が出てこないので、同じ点を同じ速度で出発した物体は、どれも同じ世界線をたどります。#box[第1節]の、慣性質量と重力質量が等しいことが、ここに組みこまれています。
]

#part[加速する系で落ちる]

#step(4, [測地線方程式の成分])[
  #box[第3節]の加速する系$upright(d) s^2 = -(1 + g x)^2 dif t^2 + dif x^2$で、測地線方程式を書きます。$x$#sym.wj;成分と$t$#sym.wj;成分は
  $ (dif^2 x) / (dif tau^2) = -g (1 + g x) ((dif t) / (dif tau))^2, quad (dif^2 t) / (dif tau^2) + (2 g) / (1 + g x) (dif t) / (dif tau) (dif x) / (dif tau) = 0 $
  です。$x = 0$の近くで、ゆっくりと動く物体では$upright(d) t slash upright(d) tau approx 1$なので、1~つめの式は$upright(d)^2 x slash upright(d) tau^2 approx -g$です。手をはなした物体は、加速度$g$で下へ「落ちて」見えます。

  時間の成分の式に$(1+g x)^2$をかけ、積の微分にまとめると
  $ frac(dif,dif tau) ((1+g x)^2 frac(dif t,dif tau))=0 $
  です。したがって$(1+g x)^2 upright(d) t slash upright(d) tau$は運動中ずっと一定です。
]

#step(5, [慣性系で止まっている物体を見る])[
  慣性系で$X = 0$に止まっている物体は、まっすぐな世界線なので、測地線です。#box[第3節]の座標の取りかえ$X + 1 slash g = (1 slash g + x) cosh(g t)$に$X = 0$を入れると
  $ x(t) = 1 / g (1 / cosh(g t) - 1) approx -1 / 2 g t^2 quad (g t << 1) $
  です。動き始めの軌道は、加速度$g$で落下する物体と同じ放物線です。$t$を大きくすると$1 slash cosh(g t)$は0に近づきます。加速する系から見ると、物体は地平線$x=-1 slash g$に近づきます。確認問題4.2で極限を確かめましょう。
]

#example("read-4",split:false,title: [投げ上げたボールは、いちばん長生きする])[
  地表の近くで、時間$T$のあいだに同じ高さに戻る道$z = k t (T - t)$を考えます（$k$は定数）。弱い重力では$upright(d) s^2 approx -(1 + 2 g z) dif t^2 + dif z^2$なので、$g z$と$dot(z)^2$が小さいとき、固有時は
  $ tau = integral_0^T sqrt(1 + 2 g z - dot(z)^2) dif t approx T + integral_0^T (g z - 1 / 2 dot(z)^2) dif t $
  です。#h(1.2pt)$integral_0^T t (T - t) dif t = T^3 slash 6$、#h(1.2pt)$integral_0^T (T - 2 t)^2 dif t = T^3 slash 3$から、ふえる分は
  $ integral_0^T (g k t (T - t) - 1 / 2 k^2 (T - 2 t)^2) dif t = T^3 / 6 (g k - k^2) $
  です。これは$k = g slash 2$でいちばん大きく、そのときの道$z = (g slash 2) t (T - t)$は、ちょうど自由落下の放物線です（図4.2）。

  その場に止まっている道（$k = 0$）より、投げ上げたボールのほうが長い固有時を過ごします。
]

#zu("4.2", fig42, [時間$T$で同じ高さに戻る道$z = k t (T - t)$。固有時のふえる分$(T^3 slash 6)(g k - k^2)$は、自由落下の放物線（緑、$k = g slash 2$）でいちばん大きい。高く上がりすぎる道（橙）は、速く動く時間の遅れで損をする。])

#stuck[
  #qa(
    [重力の中では、高い場所ほど時計が速く進むのに、なぜずっと高いところにいる道がいちばん長生きではないのですか。],
    [高く上がるには速く動く必要があり、速く動くと時間の遅れ（#h(1.2pt)$-dot(z)^2 slash 2$の項）で固有時が減ります。高さでかせぐ分と、速さで失う分のつり合いがいちばんよいのが、自由落下の道です（#study-ref("read-4")[解説例「投げ上げたボールは、いちばん長生きする」]）。],
  )
]

#misread[
  「測地線は、いちばん短い世界線だ」は、時空では誤りです。時間的な世界線（光より遅い物体の世界線）では、測地線は固有時を停留させ、短い部分では固有時をいちばん長くします。

  慣性系でも、まっすぐな世界線の固有時が最長で、折れ曲がった世界線ほど短くなります（双子の例）。
]

#summary[自由落下する物体の世界線は、固有時を停留させる時空の測地線です。\ 重力の効果は、測地線方程式のクリストッフェル記号の項として現れます。]

#exercise("E4-0", [速さを変えて戻る時計],kind:[例題])[
$c=1$とし、慣性系で原点を出て正の向きに速さ0.8で座標時間が3たつまで進み、すぐに速さ0.6で引き返します。

出発から原点に戻るまでの座標時間と固有時を求め、原点に置いた時計と比べてください。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  慣性系の固有時を調べます（$c = 1$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　速さ0.8で往復して、地球の時計で10~年後に戻る双子の固有時を求めなさい。],
    [(2)　行きは速さ0.6、帰りは速さ0.8で、地球の時計で10~年後に戻る道の固有時を求め、（1）と図4.1の道とくらべなさい。],
    [(3)　光の世界線（$V = 1$）の固有時を求めなさい。2~つのできごとを結ぶ時間的な世界線の固有時は、どこまで短くできますか。],
  )
]

#exercise("s4.2", [4.2])[
  加速する系$upright(d) s^2 = -(1 + g x)^2 dif t^2 + dif x^2$の測地線を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$L = (1 slash 2)(-(1 + g x)^2 dot(t)^2 + dot(x)^2)$のオイラー-ラグランジュ方程式から、ステップ4の2~つの式を導きなさい（ドットは$tau$での微分）。],
    [(2)　$t$の方程式から、$E = (1 + g x)^2 dot(t)$が一定であることを示しなさい。$g_(mu nu) u^mu u^nu = -1$と合わせて、$dot(x)^2 = E^2 slash (1 + g x)^2 - 1$を示し、$x = 0$で静止していた物体（$E = 1$）は$x <= 0$の側にしか動けない（落ちる）ことを確かめなさい。],
    [(3)　ステップ5の$x(t)$について、$t -> infinity$で$x -> -1 slash g$となることを確かめなさい。$x = -1 slash g$では$g_(t t)$はいくらですか。],
  )
]

#exercise("s4.3", [4.3])[
  時間$T$で同じ高さに戻る道$z = k t (T - t)$を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$integral_0^T (g z - dot(z)^2 slash 2) dif t = (T^3 slash 6)(g k - k^2)$を、積分を計算して確かめなさい。],
    [(2)　この量を最大にする$k$を求め、そのときの道が、初速$g T slash 2$で投げ上げたボールの道と同じであることを確かめなさい。],
    [(3)　SIに戻すと、ふえる固有時は$g^2 T^3 slash (24 c^2)$です。$g = 9.8 space "m/s"^2$、$T = 2$~sのとき、何sですか。],
  )
]

#deepdive[
  光の世界線は固有時が0なので、固有時をパラメーターにできません。光の測地線は、#box[第8節]で別のパラメーターを使って扱います。

  #study-ref("read-4")[解説例「投げ上げたボールは、いちばん長生きする」]で、固有時を最大にすることが、#h(1.2pt)$integral (dot(z)^2 slash 2 - g z) dif t$を最小にすることになったのは、ニュートン力学の最小作用の原理（作用を停留させる。#box[第12巻]#sym.wj;#box[第5節]「作用とラグランジアン」）が、この原理の、重力が弱く動きがゆっくりした極限であることを示しています（測地線方程式が運動方程式に戻ることは、#box[第5節]で確かめます）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([慣性系で、自由な物体の世界線が固有時をいちばん長くすることを示せる], [ステップ1、図4.1、よくある誤解、確認問題4.1]),
  ([固有時を停留させる条件から、時空の測地線方程式を導ける], [ステップ2・3、定理（時空の測地線方程式）、式を読む、確認問題4.2(1)]),
  ([加速する系で、測地線方程式から落ちる運動が出ることを確かめられる], [ステップ4・5、#study-ref("read-4")[解説例「投げ上げたボールは、いちばん長生きする」]、図4.2、手が止まりやすいところ、確認問題4.2(2)(3)・4.3]),
)

#nextsec([第5節　ニュートン極限])[
  重力が弱く、動きがゆっくりした場合に、測地線方程式がニュートンの運動方程式$upright(d)^2 bold(x) slash upright(d) t^2 = -nabla Phi$に戻ることを確かめます。

  潮汐力が時空の曲率テンソルと同じものであることも見ます。
]
]
