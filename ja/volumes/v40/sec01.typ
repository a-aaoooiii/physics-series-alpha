#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.2：リング（円周の長さL）の上の運動量の固有関数の実部cos(2πnx/L)。左は円周とxの向き、右はx = 0〜Lに開いて描く。
// n = 0（緑）、1（青）、2（橙）はx = 0とx = Lで値も傾きもつながる。n = 1.5（灰色の破線）はx = Lで −1になり、つながらない。
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  circle((0, 0), radius: 0.95, stroke: 1.2pt + c.ink)
  circle((0, -0.95), radius: 0.07, fill: c.ink, stroke: none)
  content((0, -1.12), anchor: "north", lab(size: 8pt)[$x = 0$（$= L$）])
  arc((0, 0), start: -50deg, stop: 30deg, radius: 1.25, anchor: "origin", stroke: 0.8pt + c.blue, mark: (end: ">", fill: c.blue, scale: 0.45))
  content((1.25, 0.55), anchor: "west", lab(size: 8pt, fill: c.blue)[$x$])
  content((0, 1.05), anchor: "south", lab(size: 8pt)[円周の長さ$L$])
  let ox = 2.6
  let sx = 4.0
  let sy = 0.85
  line((ox, 0), (ox + 1.12 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((ox + 1.14 * sx, 0), anchor: "west", lab(size: 8pt)[$x$])
  line((ox, -1.25 * sy), (ox, 1.35 * sy), stroke: 0.6pt + c.sub)
  line((ox + sx, -1.25 * sy), (ox + sx, 1.35 * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content((ox, -1.3 * sy), anchor: "north", lab(size: 8pt)[$0$])
  content((ox + sx, -1.3 * sy), anchor: "north", lab(size: 8pt)[$L$])
  line((ox, sy), (ox + sx, sy), stroke: 1.3pt + c.green)
  line(..range(0, 121).map(i => { let t = i / 120; (ox + t * sx, calc.cos(2 * calc.pi * t) * sy) }), stroke: 1.3pt + c.blue)
  line(..range(0, 121).map(i => { let t = i / 120; (ox + t * sx, calc.cos(4 * calc.pi * t) * sy) }), stroke: 1.3pt + c.orange)
  line(..range(0, 121).map(i => { let t = i / 120; (ox + t * sx, calc.cos(3 * calc.pi * t) * sy) }), stroke: (paint: c.sub, thickness: 1.0pt, dash: "dashed"))
  content((ox + 0.5 * sx, 1.16 * sy), anchor: "south", lab(size: 8pt, fill: c.green)[$n = 0$])
  content((ox + 0.5 * sx, -1.05 * sy), anchor: "north", lab(size: 8pt, fill: c.blue)[$n = 1$])
  content((ox + 0.75 * sx, -1.08 * sy), anchor: "north", lab(size: 8pt, fill: c.orange)[$n = 2$])
  content((ox + 1.04 * sx, -1.0 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$n = 1.5$（つながらない）])
})

// 図1.1：期待値は固有値の重みつきの平均。リングの状態 ψ = (φ0 + √2 φ1 + φ2)/2の |c_n|² = 1/4、1/2、1/4を、
// 固有値p_n = n p1（n = 0、1、2）の位置に棒で描く。⟨p⟩ = p1に三角の印。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.9
  let sy = 3.2
  line((-0.4, 0), (3.0 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((3.05 * sx, 0), anchor: "west", lab(size: 8pt)[固有値$p_n$])
  line((-0.4, 0), (-0.4, 0.68 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((-0.4, 0.7 * sy), anchor: "south", lab(size: 8pt)[$|c_n|^2$])
  for (v, t) in ((0.25, [$1 slash 4$]), (0.5, [$1 slash 2$])) {
    line((-0.45, v * sy), (-0.35, v * sy), stroke: 0.5pt + c.sub)
    content((-0.5, v * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  for (n, w) in ((0, 0.25), (1, 0.5), (2, 0.25)) {
    rect((n * sx + 0.35, 0), (n * sx + 0.85, w * sy), fill: c.blue-l, stroke: 0.9pt + c.blue)
    content((n * sx + 0.6, -0.1), anchor: "north", lab(size: 8pt)[#if n == 0 [$0$] else if n == 1 [$p_1$] else [$2 p_1$]])
  }
  line((1 * sx + 0.6, -0.62), (1 * sx + 0.45, -0.85), (1 * sx + 0.75, -0.85), close: true, fill: c.orange, stroke: none)
  content((1 * sx + 0.85, -0.74), anchor: "west", lab(size: 8pt, fill: c.orange)[$chevron.l p chevron.r = p_1$])
})

#opener(no: 1, title: [観測量とエルミート演算子], subtitle: [期待値がいつも実数になるように、物理量の演算子を選ぶ])

#goals(time: [70〜90分],
  [期待値がどんな状態でも実数になることと、演算子のエルミート性が同値だと示せる],
  [運動量の演算子$hat(p) = -ii ℏ upright(d) slash upright(d) x$のエルミート性を部分積分で示し、$ii$が要る理由を説明できる],
  [物理量を表す#strong[観測量]の固有値と固有関数の性質を使い、期待値を固有値の重みつきの平均として計算できる],
)

#prereq[第8巻第10節（関数の内積）、第27巻第2節（エルミート演算子）、第27巻第8節（固有関数展開）、第38巻第9節（演算子）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第38巻第9節では、運動量の期待値を$chevron.l p chevron.r = integral psi^* (-ii ℏ psi') dif x$と計算しました。波動関数$psi$は複素数の値をとるのに、この積分はいつも実数になりました。

エネルギーの期待値も実数でした。測って得られる値は実数なので、その平均が実数になるのは当たり前に見えます。

けれども、演算子を勝手に選ぶと、期待値は複素数になってしまいます。たとえば、$-ii ℏ$をつけずに$upright(d) slash upright(d) x$だけをほどこすと、期待値の実部はいつも0になり、多くの状態で純虚数です（ステップ3の「式を読む」）。

この節では、期待値がどんな状態でも実数になるための、演算子の条件を調べます。答えは、第27巻第2節のエルミート演算子です。

そこで、物理量はエルミート演算子で表す、という約束をします。この巻では、この約束から出発して、量子力学を線形代数の言葉で組み立て直していきます。

#recall(src: [第8巻第10節、第27巻第2節、第27巻第8節、第38巻第9節])[
  - 関数の内積（第8巻第10節）：複素数の値をとる関数では、左の関数の共役をとって$chevron.l f, g chevron.r = integral f^* g dif x$とします。入れかえると共役になり（$chevron.l g, f chevron.r = chevron.l f, g chevron.r^*$）、右の関数の数倍はそのまま外に出て、左の関数の数倍は共役になって出ます。
  - エルミート演算子（第27巻第2節）：決まった端の条件を満たすどんな関数$f$、$g$でも$chevron.l f, hat(A) g chevron.r = chevron.l hat(A) f, g chevron.r$となる演算子です。固有値は実数で、違う固有値の固有関数は直交します。
  - 固有関数展開（第27巻第8節）：完全な固有関数の組$phi_n$で、関数を$f = sum_n c_n phi_n$と書くことです。$phi_n$が直交して大きさが1なら、係数は$c_n = chevron.l phi_n, f chevron.r$です。
  - 演算子と期待値（第38巻第9節）：位置の演算子は$hat(x) psi = x psi$、運動量の演算子は$hat(p) psi = -ii ℏ psi'$です。規格化された$psi$での期待値は$chevron.l A chevron.r = integral psi^* hat(A) psi dif x$です。
]

この巻では、量子力学の巻の習慣どおり、共役を$f^*$と書きます。期待値は、内積を使うと$chevron.l A chevron.r = chevron.l psi, hat(A) psi chevron.r$です。

関数は$-infinity < x < infinity$で考え、端の条件は「規格化できる」こと、つまり遠くで0に近づくことにします。

#part[期待値が実数になる条件]

#step(1, [期待値の共役をとる])[
  規格化された$psi$で、$chevron.l A chevron.r = chevron.l psi, hat(A) psi chevron.r$の共役をとります。内積は、入れかえると共役になるので
  $ chevron.l A chevron.r^* = chevron.l psi, hat(A) psi chevron.r^* = chevron.l hat(A) psi, psi chevron.r $
  です。したがって、$chevron.l A chevron.r$が実数だということは
  $ chevron.l psi, hat(A) psi chevron.r = chevron.l hat(A) psi, psi chevron.r $
  と同じです。$hat(A)$がエルミート演算子なら、$f = g = psi$とおけばこの式が成り立つので、期待値はどんな状態でも実数です。
]

#step(2, [逆も成り立つ])[
  反対に、どんな$psi$でも$chevron.l psi, hat(A) psi chevron.r = chevron.l hat(A) psi, psi chevron.r$だとします（両辺を同じ正の数で割っても成り立つので、規格化していない$psi$でもかまいません）。

  2~つの関数$f$、$g$と複素数$c$で、$psi = f + c g$とおきます。左辺を展開すると
  $ chevron.l psi, hat(A) psi chevron.r = chevron.l f, hat(A) f chevron.r + c chevron.l f, hat(A) g chevron.r + c^* chevron.l g, hat(A) f chevron.r + |c|^2 chevron.l g, hat(A) g chevron.r $
  です（左の$c g$から出る$c$は共役になります）。右辺も同じように展開して引くと、$f$だけの項と$g$だけの項は仮定から打ち消し合い
  $ c X + c^* Y = 0, quad X = chevron.l f, hat(A) g chevron.r - chevron.l hat(A) f, g chevron.r, quad Y = chevron.l g, hat(A) f chevron.r - chevron.l hat(A) g, f chevron.r $
  が残ります。$c = 1$とおくと$X + Y = 0$、$c = ii$とおくと$ii X - ii Y = 0$です。2~つを合わせると$X = 0$、つまり$chevron.l f, hat(A) g chevron.r = chevron.l hat(A) f, g chevron.r$で、$hat(A)$はエルミート演算子です。
]

#theorem(title: [期待値が実数になる条件])[
  演算子$hat(A)$の期待値$chevron.l psi, hat(A) psi chevron.r$が、どんな状態$psi$でも実数になるのは、$hat(A)$がエルミート演算子のときで、そのときに限ります。
]

#part[運動量とハミルトニアンはエルミート]

#step(3, [部分積分で、微分を左へ移す])[
  $hat(p) = -ii ℏ upright(d) slash upright(d) x$がエルミートかを確かめます。部分積分を1~回使うと
  $ chevron.l f, hat(p) g chevron.r = integral f^* (-ii ℏ g') dif x = -ii ℏ [f^* g]_(-infinity)^infinity + ii ℏ integral (f')^* g dif x $
  です。$f$と$g$は遠くで0に近づくので、端の項は消えます。残りの$ii ℏ$は$(-ii ℏ)^*$に等しいので
  $ chevron.l f, hat(p) g chevron.r = integral (-ii ℏ f')^* g dif x = chevron.l hat(p) f, g chevron.r $
  です。$hat(p)$はエルミート演算子です。
]

#readeq[
  - #strong[意味]：部分積分で微分を左へ移すと、符号が1~回変わります。$-ii$の共役をとるともう1~回変わるので、合わせて元に戻ります。$ii$は、この符号をそろえるために要ります。
  - #strong[符号]：$ii$をつけない$upright(d) slash upright(d) x$では、$chevron.l f, g' chevron.r = -chevron.l f', g chevron.r$と、符号が逆になります。エルミートではありません。
  - #strong[単位]：$ℏ$（J·s）を長さ（m）で割るので、$hat(p)$の単位はJ·s/m = kg·m/sで、運動量の単位です。
  - #strong[確かめ]：実数の関数$f$に平面波の因子をかけた$psi = f ee^(ii k_0 x)$（$integral f^2 dif x = 1$、$k_0$は実数）では、$chevron.l psi, psi' chevron.r = ii k_0$と純虚数になります（$f f'$の積分は、$[f^2 slash 2]$になって0だからです）。これに$-ii ℏ$をかけた運動量の期待値$ℏ k_0$は、実数です。
]

#step(4, [ハミルトニアンもエルミート])[
  位置の演算子は、$x$が実数なので$chevron.l f, x g chevron.r = integral f^* x g dif x = integral (x f)^* g dif x = chevron.l x f, g chevron.r$で、エルミートです。実数の関数$V(x)$をかける演算子も同じです。

  $hat(p)^2$は、$hat(p)$を2~回、左へ移して
  $ chevron.l f, hat(p) (hat(p) g) chevron.r = chevron.l hat(p) f, hat(p) g chevron.r = chevron.l hat(p) (hat(p) f), g chevron.r $
  なので、エルミートです。エルミート演算子に実数をかけて足したものもエルミートなので、ハミルトニアン演算子$hat(H) = hat(p)^2 slash (2 m) + V(x)$はエルミートで、エネルギーの期待値はいつも実数です。
]

#definition(title: [定義　観測量])[
  物理量は、エルミート演算子で表します。物理量を表すエルミート演算子を、#strong[観測量]（observable）と呼びます。

  観測量の固有関数の組は完全で、どんな状態もその重ね合わせで書けるものとします。
]

#readeq[
  - #strong[意味]：位置$hat(x)$、運動量$hat(p)$、エネルギー$hat(H)$は、どれも観測量です。期待値がいつも実数になるのは、観測量がエルミートだからです。
  - #strong[完全性]：第38巻第8節では、無限井戸のエネルギー固有関数で、どんな初めの波動関数も展開しました。観測量では、いつも展開できると約束します。
  - #strong[注意]：運動量の固有関数$ee^(ii p x slash ℏ)$は、全体の直線では規格化できません。このような固有値が連続な場合の扱いは、第6節で決めます。
]

#part[固有値と期待値]

#step(5, [固有値は実数、固有関数は直交する])[
  観測量$hat(A)$の固有値を$a_n$、固有関数を$phi_n$とします（$hat(A) phi_n = a_n phi_n$）。第27巻第2節と同じ証明が使えます。

  $chevron.l phi_n, hat(A) phi_n chevron.r = a_n chevron.l phi_n, phi_n chevron.r$の左辺は、ステップ1から実数で、$chevron.l phi_n, phi_n chevron.r > 0$なので、$a_n$は実数です。また、$a_m != a_n$なら
  $ (a_n - a_m) chevron.l phi_m, phi_n chevron.r = chevron.l phi_m, hat(A) phi_n chevron.r - chevron.l hat(A) phi_m, phi_n chevron.r = 0 $
  なので、$chevron.l phi_m, phi_n chevron.r = 0$です。同じ固有値の固有関数がいくつもあるとき（縮退）は、グラム-シュミットの直交化（第8巻第7節）で、たがいに直交するように選び直せます。

  以下、$phi_n$はすべて規格化して、$chevron.l phi_m, phi_n chevron.r = delta_(m n)$（$m = n$なら1、ほかは0）とします。
]

#step(6, [期待値は、固有値の重みつきの平均])[
  規格化された$psi$を、$hat(A)$の固有関数で$psi = sum_n c_n phi_n$（$c_n = chevron.l phi_n, psi chevron.r$）と展開します。$hat(A)$を作用させると、それぞれの項が固有値倍になり、$hat(A) psi = sum_n c_n a_n phi_n$です。期待値は
  $ chevron.l A chevron.r = chevron.l psi, hat(A) psi chevron.r = sum_m sum_n c_m^* c_n a_n chevron.l phi_m, phi_n chevron.r = sum_n a_n |c_n|^2 $
  です（左の$c_m$は共役になって出て、$chevron.l phi_m, phi_n chevron.r = delta_(m n)$で$m = n$の項だけが残ります）。同じ計算で$chevron.l psi, psi chevron.r = sum_n |c_n|^2 = 1$です。

  期待値は、固有値$a_n$を、合わせて1になる重み$|c_n|^2$で平均したものです（図1.1）。
]

#zu("1.1", fig11, [リングの上の状態$psi = (phi_0 + sqrt(2) phi_1 + phi_2) slash 2$（#study-ref("read-1")[解説例「リングの上の粒子の運動量」]）の重み$|c_n|^2$。期待値$chevron.l p chevron.r$は、固有値$p_n$をこの重みで平均したもの。])

#example("read-1",split:false,title: [リングの上の粒子の運動量])[
  円周の長さ$L$の細いリングの上を動く粒子を考えます（図1.2）。位置は、円周に沿った長さ$x$（$0 <= x < L$）で表し、内積も$0$から$L$まで積分します。

  $x$と$x + L$は同じ点なので、波動関数は$psi(x + L) = psi(x)$を満たします。この周期の条件では、ステップ3の端の項$[f^* g]_0^L$が、両端で同じ値になって消えるので、$hat(p)$はエルミートです。

  固有値の方程式$-ii ℏ phi' = p phi$の解は$phi = ee^(ii p x slash ℏ)$です。周期の条件から$ee^(ii p L slash ℏ) = 1$、つまり$p L slash ℏ = 2 pi n$なので
  $ p_n = (2 pi ℏ n) / L, quad phi_n = 1 / sqrt(L) ee^(2 pi ii n x slash L) quad (n = 0, plus.minus 1, plus.minus 2, dots) $
  です。固有値は実数で、$m != n$なら$integral_0^L ee^(2 pi ii (n - m) x slash L) dif x = 0$なので、固有関数は直交しています。状態$psi = (phi_0 + sqrt(2) phi_1 + phi_2) slash 2$では、$|c_n|^2$が$1 slash 4$、$1 slash 2$、$1 slash 4$で
  $ chevron.l p chevron.r = 0 times 1 / 4 + p_1 times 1 / 2 + 2 p_1 times 1 / 4 = p_1 $
  です。電子を長さ$L = 1.0$~nmのリングに入れると、0でないいちばん小さい$|p_n|$は
  $ p_1 = (2 pi ℏ) / L = h / L approx 6.6 times 10^(-25) "kg·m/s" $
  です。
]

#zu("1.2", fig12, [リングの上の運動量の固有関数の実部$cos (2 pi n x slash L)$。$x = 0$と$x = L$は同じ点なので、値も傾きもつながる$n$（整数）だけが許される。$n = 1.5$はつながらない。])

#stuck[
  #qa(
    [期待値には$psi$が1~つしか出てこないのに、エルミートの条件では、なぜ2~つの関数$f$、$g$を使うのですか。],
    [ステップ2で見たとおり、「どんな$psi$でも期待値が実数」と「どんな$f$、$g$でもエルミートの式が成り立つ」は同じことです。2~つの関数の形は、違う固有値の固有関数が直交することを示すのに要ります（ステップ5）。],
  )
]

#misread[
  「古典的な量$x p$は、演算子$hat(x) hat(p)$に置きかえればよい」は誤りです。$hat(x)$と$hat(p)$を順に左へ移すと$chevron.l f, hat(x) hat(p) g chevron.r = chevron.l hat(p) hat(x) f, g chevron.r$で、$hat(x) hat(p)$と$hat(p) hat(x)$は違う演算子なので（第38巻第9節の確認問題9.3）、$hat(x) hat(p)$はエルミートではありません。

  エルミートにするには、$(hat(x) hat(p) + hat(p) hat(x)) slash 2$のように、2~つの順番を平均します。
]

#summary[物理量は、期待値がいつも実数になるエルミート演算子（観測量）で表します。\ 期待値は、固有値を$|c_n|^2$で重みをつけた平均です。]

#part[確認問題]

#exercise("s1.1", [1.1])[
  演算子がエルミートかどうかを調べます。$hat(A)$、$hat(B)$はエルミート演算子とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$hat(A) != 0$なら、$ii hat(A)$の期待値が実数にならない状態があることを示しなさい。これを使い、$ii hat(A)$と$upright(d) slash upright(d) x = (ii slash ℏ) hat(p)$がエルミートでない理由を説明しなさい。],
    [(2)　$hat(A) hat(B) = hat(B) hat(A)$なら、$hat(A) hat(B)$もエルミートになることを示しなさい。],
    [(3)　$hat(x) hat(p) + hat(p) hat(x)$がエルミートになることを示しなさい。],
  )
]

#exercise("s1.2", [1.2])[
  周長$L$のリング上で周期境界条件を満たす粒子の状態$psi = sqrt(2 slash L) cos (2 pi x slash L)$を考えます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$psi$を運動量の固有関数$phi_n=ee^(2 pi ii n x slash L) slash sqrt(L)$で展開し、係数$c_n$を求めなさい。],
    [(2)　$chevron.l p chevron.r$と$chevron.l p^2 chevron.r$を、重み$|c_n|^2$を使って求めなさい。],
    [(3)　(2)の$chevron.l p chevron.r$を、$integral_0^L psi^* (-ii ℏ psi') dif x$でも求め、一致することを確かめなさい。],
  )
]

#exercise("s1.3", [1.3])[
  質量$m$の粒子が幅$L$の無限井戸にあります。$psi = sqrt(30 slash L^5) thin x (L - x)$（$0 <= x <= L$）を考えます。エネルギー固有関数$phi_n$での係数は、$n$が奇数のとき$c_n = 8 sqrt(15) slash (n pi)^3$、偶数のとき0です。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$chevron.l E chevron.r = (ℏ^2 slash (2 m)) integral_0^L |psi'|^2 dif x$を示し、$chevron.l E chevron.r = 5 ℏ^2 slash (m L^2)$を求めなさい。],
    [(2)　$sum_n E_n |c_n|^2$を計算し、(1)と一致することを確かめなさい（奇数の$n$についての和$sum 1 slash n^4 = pi^4 slash 96$を使ってよい）。],
    [(3)　$chevron.l E chevron.r$が$E_1$の何倍かを求め、$E_1$に近い理由を$|c_n|^2$から説明しなさい。],
  )
]

#deepdive[
  積分区間を変えたら、部分積分の端の項をもう1回調べましょう。微分の式が同じでも、境界条件が変われば結論も変わります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([期待値がいつも実数になることと、エルミート性が同値だと示せる], [ステップ1・2、定理（期待値が実数になる条件）、手が止まりやすいところ、確認問題1.1]),
  ([$hat(p)$がエルミートだと示し、$ii$が要る理由を説明できる], [ステップ3・4、式を読む、よくある誤解、確認問題1.1]),
  ([観測量の固有値と固有関数の性質を使い、期待値を重みつきの平均として計算できる], [ステップ5・6、定義（観測量）、#study-ref("read-1")[解説例「リングの上の粒子の運動量」]、図1.1・1.2、確認問題1.2・1.3]),
)

#nextsec([第2節　測定])[
  重み$|c_n|^2$を、測ったときに固有値$a_n$が出る確率と読み、測ったあとで状態がどう変わるかの約束を決めます。
]
]
