#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図9.1：ランダウゲージA = (0, Bx, 0)の固有状態。横軸はx（試料の幅0〜L_x、目盛りは ℓ_Bを単位に9 ℓ_Bぶん）、
// 縦軸はエネルギー（ℏω_cを単位）。準位(n + 1/2)ℏω_cの線の上に、|φ_n (x − x_0)|²の山を、いくつかの中心x_0 = ℏk_y/(qB)に描く。
// n = 0はexp(−u²)、n = 1はu² exp(−u²)（山の高さをそろえる）、n = 2は(2u² − 1)² exp(−u²)（最大値16 e^{−5/2} ≈ 1.313でそろえる）。
#let fig91 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.6
  let sy = 1.25
  let W = 9.0
  let hh = 0.62
  line((0, 0), (0, 3.4 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (W * sx + 0.5, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0, 3.45 * sy), anchor: "south", lab(size: 8pt)[$E slash (ℏ omega_"c")$])
  content((W * sx + 0.55, 0), anchor: "west", lab(size: 8pt)[$x$])
  line((W * sx, 0), (W * sx, 3.2 * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((0, -0.1), anchor: "north", lab(size: 8pt)[$0$])
  content((W * sx, -0.1), anchor: "north", lab(size: 8pt)[$L_x$])
  for (n, t) in ((0, [$1 slash 2$]), (1, [$3 slash 2$]), (2, [$5 slash 2$])) {
    let y = (n + 0.5) * sy
    line((0, y), (W * sx, y), stroke: 0.6pt + c.line)
    line((0, y), (-0.07, y), stroke: 0.6pt + c.sub)
    content((-0.1, y), anchor: "east", lab(size: 8pt)[#t])
    content((W * sx + 0.1, y + 0.18), anchor: "west", lab(size: 8pt)[$n = #n$])
  }
  for x0 in (2.1, 4.5, 6.9) {
    curve(t => (t * sx, 0.5 * sy + hh * sy * calc.exp(-(t - x0) * (t - x0))), x0 - 2.1, x0 + 2.1, n: 80, stroke: 1.0pt + c.blue)
  }
  for x0 in (2.9, 6.1) {
    curve(t => (t * sx, 1.5 * sy + hh * sy * calc.exp(1) * (t - x0) * (t - x0) * calc.exp(-(t - x0) * (t - x0))), x0 - 2.5, x0 + 2.5, n: 100, stroke: 1.0pt + c.orange)
  }
  let x2 = 4.5
  curve(t => (t * sx, 2.5 * sy + hh * sy / 1.3134 * calc.pow(2 * (t - x2) * (t - x2) - 1, 2) * calc.exp(-(t - x2) * (t - x2))), x2 - 3.1, x2 + 3.1, n: 140, stroke: 1.0pt + c.green)
  line((4.5 * sx, 0), (4.5 * sx, 0.5 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((4.5 * sx, -0.1), anchor: "north", lab(size: 8pt)[$x_0$])
})

// 図9.2：面積Sの試料で、エネルギーがE以下の状態の数N（1~つのランダウ準位の状態の数N_Φ を単位）。
// 磁場なし（橙の破線）はN/N_Φ = E/(ℏω_c)の直線、磁場あり（青）はE = (n + 1/2)ℏω_cごとにN_Φ ずつ増える階段。
// 階段は、段の中ほどで直線と交わる（幅 ℏω_cの状態を1~つの準位に集める）。
#let fig92 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.15
  let sy = 0.72
  line((0, 0), (4.35 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 4.6 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((4.35 * sx + 0.05, 0), anchor: "west", lab(size: 8pt)[$E slash (ℏ omega_"c")$])
  content((0, 4.6 * sy + 0.05), anchor: "south", lab(size: 8pt)[$N slash N_Phi$])
  for t in (1, 2, 3, 4) {
    line((t * sx, 0), (t * sx, -0.07), stroke: 0.6pt + c.sub)
    content((t * sx, -0.1), anchor: "north", lab(size: 8pt)[$#t$])
    line((0, t * sy), (-0.07, t * sy), stroke: 0.6pt + c.sub)
    content((-0.1, t * sy), anchor: "east", lab(size: 8pt)[$#t$])
  }
  line((0, 0), (4.2 * sx, 4.2 * sy), stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  let pts = ((0, 0), (0.5, 0), (0.5, 1), (1.5, 1), (1.5, 2), (2.5, 2), (2.5, 3), (3.5, 3), (3.5, 4), (4.2, 4))
  line(..pts.map(p => (p.at(0) * sx, p.at(1) * sy)), stroke: 1.2pt + c.blue)
  line((0.25 * sx, 4.1 * sy), (0.75 * sx, 4.1 * sy), stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  content((0.8 * sx, 4.1 * sy), anchor: "west", lab(size: 8pt)[磁場なし])
  line((0.25 * sx, 3.55 * sy), (0.75 * sx, 3.55 * sy), stroke: 1.2pt + c.blue)
  content((0.8 * sx, 3.55 * sy), anchor: "west", lab(size: 8pt)[磁場あり])
})

#opener(no: 9, title: [磁場中の荷電粒子], subtitle: [磁場を最小結合で入れ、ランダウ準位を導く])

#goals(time: [70〜90分],
  [#strong[最小結合]で#strong[磁場中のシュレディンガー方程式]を書ける],
  [ゲージ変換で、波動関数の位相だけが変わることを説明できる],
  [一様な磁場の中の#strong[ランダウ準位]と、その状態の数を導ける],
)

#prereq[第1節（状態の数え方）、第14巻第2節（ハミルトニアン）、第19巻第2節（サイクロトロン運動）、第21巻第7節（ゲージ変換）、第31巻第7節（荷電粒子のラグランジアン）、第39巻第5節（量子調和振動子）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

一様な磁場の中の荷電粒子は、古典力学では、磁場に垂直な面の中で円を描きます。磁場からの力は速度で決まるので、ポテンシャルエネルギー$V(bold(r))$の形では書けず、これまでのシュレディンガー方程式には入れられません。

この節では、古典力学のハミルトニアンから出発して、磁場をベクトルポテンシャルの形で量子力学に入れます。

そのうえで、一様な磁場の中の円運動のエネルギーが、とびとびの値になることを導きます。

#recall(src: [第14巻第2節、第19巻第2節、第21巻第7節、第31巻第7節、第39巻第5節])[
  - 荷電粒子のラグランジアン（第31巻第7節）：静電ポテンシャル$phi$とベクトルポテンシャル$bold(A)$で表される電磁場の中の、電荷$q$、質量$m$の遅い（$v << c$）粒子は$L = m v^2 slash 2 - q phi + q bold(v) dot bold(A)$で、一般化運動量は$bold(p) = m bold(v) + q bold(A)$です。
  - ハミルトニアン（第14巻第2節）：$H = bold(p) dot bold(v) - L$を、座標と$bold(p)$で書いたものです。
  - ゲージ変換（第21巻第7節）：電場$bold(E) = -nabla phi - partial bold(A) slash partial t$と磁場$bold(B) = op("rot") bold(A)$は、$bold(A) -> bold(A) + nabla chi$、$phi -> phi - partial chi slash partial t$と変えても変わりません。
  - サイクロトロン運動（第19巻第2節）：一様な磁場$B$の中の円運動の角振動数は$abs(q) B slash m$で、速さによりません。
  - 量子調和振動子（第39巻第5節）：$-ℏ^2 f'' slash (2 m) + m omega^2 x^2 f slash 2 = E f$のエネルギーは$(n + 1 slash 2) ℏ omega$で、固有関数$phi_n (x)$の広がりは$sqrt(ℏ slash (m omega))$程度です。
]

#part[最小結合]

#step(1, [荷電粒子のハミルトニアン])[
  一般化運動量の式から$bold(v) = (bold(p) - q bold(A)) slash m$です。これを使うと
  $ H = bold(p) dot bold(v) - L = (bold(p) - q bold(A)) dot bold(v) - 1 / 2 m v^2 + q phi = 1 / 2 m v^2 + q phi $
  で、$m bold(v) = bold(p) - q bold(A)$を入れると
  $ H = (bold(p) - q bold(A))^2 / (2 m) + q phi $
  です。値は運動エネルギーとポテンシャルエネルギー$q phi$の和ですが、$bold(p)$で書くと$bold(A)$が入ります。
]

#step(2, [運動量を演算子に置きかえる])[
  第38巻第9節では、ハミルトニアンの運動量を演算子に置きかえて、ハミルトニアン演算子を作りました。

  3~次元では$hat(bold(p)) = -ii ℏ nabla$です。同じことをステップ1の$H$にすると、次の方程式になります。
]

#definition(title: [定義　最小結合と磁場中のシュレディンガー方程式])[
  ポテンシャル$phi$、$bold(A)$で表される電磁場の中の、電荷$q$、質量$m$の粒子の波動関数は
  $ ii ℏ (partial psi) / (partial t) = 1 / (2 m) (-ii ℏ nabla - q bold(A))^2 psi + q phi psi $
  に従います。これを#strong[磁場中のシュレディンガー方程式]と呼びます。自由な粒子のハミルトニアン演算子の$hat(bold(p))$を$hat(bold(p)) - q bold(A)$に置きかえ、$q phi$を足して、電磁場を入れるやり方を#strong[最小結合]（minimal coupling）と呼びます。
]

#readeq[
  - #strong[意味]：電場と磁場は直接には入らず、ポテンシャル$phi$、$bold(A)$が入ります。磁場からの力は速度で決まるので、$V(bold(r))$の形ではなく、運動量を$hat(bold(p)) - q bold(A)$に変える形で入ります。
  - #strong[2~乗の意味]：$(-ii ℏ nabla - q bold(A))^2 psi$は、$-ii ℏ nabla - q bold(A)$を2~回ほどこしたものです。2~回目の$nabla$は$bold(A)$にもかかるので、展開すると次の形です（確認問題9.1）。
    $ -ℏ^2 nabla^2 psi + 2 ii ℏ q bold(A) dot nabla psi + ii ℏ q (nabla dot bold(A)) psi + q^2 A^2 psi $
  - #strong[速度]：ステップ1から、$m bold(v)$にあたる演算子は$hat(bold(p)) - q bold(A)$で、$hat(bold(p))$そのものではありません。
]

#part[ゲージ変換と位相]

#step(3, [ゲージ変換した方程式の解])[
  ポテンシャルを$bold(A)' = bold(A) + nabla chi$、$phi' = phi - partial chi slash partial t$と変え、$psi' = ee^(ii q chi slash ℏ) psi$とおきます。積の微分から$-ii ℏ nabla psi' = ee^(ii q chi slash ℏ) (q (nabla chi) psi - ii ℏ nabla psi)$なので
  $ (-ii ℏ nabla - q bold(A)') psi' = ee^(ii q chi slash ℏ) (-ii ℏ nabla - q bold(A)) psi $
  です。$nabla chi$の項が打ち消し合いました。右辺も「$ee^(ii q chi slash ℏ)$かける関数」の形なので、もう1~回ほどこしても同じことが起こり、$(-ii ℏ nabla - q bold(A)')^2 psi' = ee^(ii q chi slash ℏ) (-ii ℏ nabla - q bold(A))^2 psi$です。時間の微分は
  $ ii ℏ (partial psi') / (partial t) = ee^(ii q chi slash ℏ) (ii ℏ (partial psi) / (partial t) - q (partial chi) / (partial t) psi) $
  で、$q phi' psi' = ee^(ii q chi slash ℏ) (q phi - q partial chi slash partial t) psi$にも同じ項$-q (partial chi slash partial t) psi$が出ます。両辺を$ee^(ii q chi slash ℏ)$で割ると、もとの方程式になります。
]

#theorem(title: [ゲージ変換と波動関数の位相])[
  ポテンシャルを$bold(A)' = bold(A) + nabla chi$、$phi' = phi - partial chi slash partial t$とゲージ変換すると、磁場中のシュレディンガー方程式の解は
  $ psi' = ee^(ii q chi slash ℏ) psi $
  に変わります。確率密度$|psi|^2$と、$hat(bold(p)) - q bold(A)$の期待値は変わりません。
]

#readeq[
  - #strong[意味]：同じ電場と磁場を表すポテンシャルの選び方を変えると、波動関数には、場所と時刻で変わる位相がかかります。$|ee^(ii q chi slash ℏ)| = 1$なので、確率密度は変わりません。
  - #strong[期待値]：ステップ3の式に左から$psi'^* = ee^(-ii q chi slash ℏ) psi^*$をかけて積分すると、$hat(bold(p)) - q bold(A)$の期待値が変わらないことがわかります。$hat(bold(p))$の期待値は$q chevron.l nabla chi chevron.r$だけ変わります。古典力学で、一般化運動量は変わり、$m bold(v)$は変わらなかったこと（第31巻第7節）と同じです。
  - #strong[エネルギー]：$chi$が時刻によらなければ$phi' = phi$で、エネルギー固有値は変わりません。固有関数に$ee^(ii q chi slash ℏ)$がかかるだけです。
]

#part[一様な磁場とランダウ準位]

#step(4, [ゲージを選んで変数を分ける])[
  $z$の向きの一様な磁場$B$を、第31巻第7節と同じ$bold(A) = (0, B x, 0)$で表し、$phi = 0$とします。ハミルトニアン演算子は
  $ hat(H) = 1 / (2 m) (hat(p)_x^2 + (hat(p)_y - q B x)^2 + hat(p)_z^2) $
  で、$y$と$z$を含みません。そこで$psi = ee^(ii (k_y y + k_z z)) f(x)$とおくと、$hat(p)_y$は$ℏ k_y$に、$hat(p)_z$は$ℏ k_z$になり、$ℏ k_y - q B x = -q B (x - x_0)$から
  $ -ℏ^2 / (2 m) f'' + (q^2 B^2) / (2 m) (x - x_0)^2 f = (E - (ℏ^2 k_z^2) / (2 m)) f, quad x_0 = (ℏ k_y) / (q B) $
  です。
]

#step(5, [調和振動子として解く])[
  ステップ4は、中心が$x_0$の調和振動子の方程式です。$m omega^2 slash 2 = q^2 B^2 slash (2 m)$から$omega = abs(q) B slash m$で、サイクロトロン運動の角振動数そのものです。

  これを$omega_"c"$と書くと、$f = phi_n (x - x_0)$、
  $ E = (n + 1 / 2) ℏ omega_"c" + (ℏ^2 k_z^2) / (2 m) quad (n = 0, 1, 2, dots) $
  です。振動子の固有関数$phi_n$（静電ポテンシャルの$phi$とは別の記号です）の広がりの目安は$ell_B = sqrt(ℏ slash (m omega_"c")) = sqrt(ℏ slash (abs(q) B))$です。
]

#definition(title: [定義　ランダウ準位])[
  一様な磁場$B$の中の、電荷$q$、質量$m$の粒子で、磁場に垂直な面の中の運動のエネルギーは
  $ E_n = (n + 1 / 2) ℏ omega_"c", quad omega_"c" = (abs(q) B) / m quad (n = 0, 1, 2, dots) $
  に限られます。この準位を#strong[ランダウ準位]（Landau level）と呼びます。

  磁場の向きの運動のエネルギー$ℏ^2 k_z^2 slash (2 m)$は、自由な粒子と同じです。
]

#readeq[
  - #strong[意味]：古典的なサイクロトロン運動の運動エネルギーはどんな値でもとれますが、量子力学では$ℏ omega_"c"$ごとのとびとびの値になります。角振動数$omega_"c"$は古典的なものと同じです。
  - #strong[縮退]：エネルギーは$k_y$によりません。$k_y$がちがうと、中心$x_0 = ℏ k_y slash (q B)$が$x$の向きにずれるだけです（図9.1）。
  - #strong[$x_0$の意味]：第31巻第7節で、古典的な円の中心は$p_y slash (q B)$でした。$ℏ k_y$は$hat(p)_y$の値なので、$x_0$は円の中心の$x$座標にあたります。
]

#zu("9.1", fig91, [$bold(A) = (0, B x, 0)$で表したときの固有状態の$|phi_n (x - x_0)|^2$を、準位$(n + 1 slash 2) ℏ omega_"c"$の線の上に描いたもの（青$n = 0$、橙$n = 1$、緑$n = 2$）。中心$x_0 = ℏ k_y slash (q B)$がちがう状態も同じエネルギーで、試料の幅の中に並ぶ。山の幅は$ell_B$程度。])

#step(6, [1~つの準位の状態の数])[
  磁場に垂直な面の中で、辺$L_x$、$L_y$の長方形の試料を考えます（磁場の向きの運動は考えません）。$y$の向きには、試料の両端をつないで輪にしたと考えて
  $ psi(x, y + L_y) = psi(x, y) $
  とします。大きな試料では、端の近くの状態が占める割合を無視して数えます。$ee^(ii k_y L_y) = 1$から$k_y = 2 pi j slash L_y$（$j$は整数）で、中心は
  $ x_0 = (ℏ k_y) / (q B) = (2 pi ℏ) / (q B L_y) j $
  です。状態が試料の中に収まるのは、中心$x_0$が$0$から$L_x$の間にあるとき、つまり$j$が$0$から$abs(q) B L_x L_y slash (2 pi ℏ)$までのときです（$q B < 0$なら$j$は負）。

  面積を$S = L_x L_y$、試料を貫く磁束を$Phi = B S$とすると、1~つのランダウ準位の状態の数は
  $ N_Phi = (abs(q) B S) / (2 pi ℏ) = Phi / (h slash abs(q)) $
  です。状態1~つあたり、$h slash abs(q)$の磁束が貫いています。
]

#step(7, [磁場がないときと比べる])[
  磁場がないとき、面積$S$の2~次元の箱で、エネルギーが$E$以下の状態の数は、第1節と同じように数えて$S m E slash (2 pi ℏ^2)$です（確認問題9.3）。

  幅$ℏ omega_"c"$のエネルギーの範囲に入る状態の数は
  $ (S m) / (2 pi ℏ^2) ℏ omega_"c" = (S m) / (2 pi ℏ) (abs(q) B) / m = N_Phi $
  で、1~つのランダウ準位の状態の数と等しくなります。磁場は状態の数を変えず、幅$ℏ omega_"c"$の中の状態を、1~つの準位に集めます（図9.2）。
]

#zu("9.2", fig92, [面積$S$の試料で、エネルギーが$E$以下の状態の数$N$。磁場がないとき（橙の破線）は$E$に比例し、磁場があるとき（青）はランダウ準位ごとに$N_Phi$ずつ増える階段になる。階段は段の中ほどで直線と交わる。])

#example("read-9",split:false,title: [電子のランダウ準位])[
  $B = 1.0$~Tの磁場の中の電子（$abs(q) = 1.60 times 10^(-19)$~C、$m = 9.11 times 10^(-31)$~kg）を、電荷と質量だけをもつ粒子として扱います。
  $ omega_"c" = (1.60 times 10^(-19) times 1.0) / (9.11 times 10^(-31)) "rad/s" approx 1.76 times 10^11 "rad/s" $
  で、準位の間隔は
  $ ℏ omega_"c" = 1.055 times 10^(-34) times 1.76 times 10^11 "J" approx 1.86 times 10^(-23) "J" approx 1.16 times 10^(-4) "eV" $
  です。広がりの目安は$ell_B = sqrt(1.055 times 10^(-34) slash (1.60 times 10^(-19) times 1.0))$~m $approx 2.6 times 10^(-8)$~mで、1~cm²あたりの状態の数は
  $ N_Phi = (1.60 times 10^(-19) times 1.0 times 10^(-4)) / (6.63 times 10^(-34)) approx 2.4 times 10^10 $
  です。室温の熱のエネルギー$k_"B" T approx 0.026$~eVは$ℏ omega_"c"$の200~倍以上なので、準位を見分けるには、低い温度と強い磁場が必要です。
]

#stuck[
  #qa(
    [図9.1の状態は、$y$の向きに広がった帯の形です。粒子は円を描くはずなのに、なぜ円の形ではないのですか。],
    [$hat(p)_y$の値を決めると、円の中心の$x$座標$x_0$は決まりますが、$|psi|^2$が$y$によらないので、中心の$y$座標はまったく決まりません。中心が$y$の向きのあちこちにある円の重ね合わせなので、帯になります。$k_y$のちがう状態を重ね合わせれば、中心がまとまった状態も作れます。],
  )
]

#misread[
  「磁場は仕事をしないので、磁場をかけても、とりうるエネルギーは変わらない」は誤りです。仕事をしないのは、決まった磁場の中で動く粒子のエネルギーが一定だということです。

  磁場をかけると、とりうるエネルギーそのものが、ほとんど連続的な値からとびとびのランダウ準位に変わります（図9.2）。
]

#summary[電磁場は最小結合で入り、ゲージ変換は波動関数の位相を変えるだけです。\ 一様な磁場の中のエネルギーは、ランダウ準位$(n + 1 slash 2) ℏ omega_"c"$です。]

#exercise("E9-0", [電荷を反転すると中心はどちらへ動くか],kind:[例題])[
$z$方向の一様な磁場$B=2.0$~Tの下で、質量が等しく電荷が$+e$と$-e$の粒子を別々に広い平面上で調べます。

$bold(A)=(0,B x,0)$を選び、どちらも$k_y=3.2 times 10^7 space "m"^(-1)$とします。振動の中心の$x$座標を求め、準位の間隔を比べてください。$ℏ=1.055 times 10^(-34)$~J·s、$e=1.60 times 10^(-19)$~Cとし、軌道運動だけを考えます。
]

#part[確認問題]

#exercise("s9.1", [9.1])[
  最小結合の式を確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$(-ii ℏ nabla - q bold(A))^2 psi$を展開し、微分が$bold(A)$にも作用する項を明示しなさい。],
    [(2)　$hat(Pi)_x = hat(p)_x - q A_x$、$hat(Pi)_y = hat(p)_y - q A_y$とするとき、$[hat(Pi)_x, hat(Pi)_y] = ii ℏ q B_z$を示しなさい。],
    [(3)　$bold(A)' = (-B y slash 2, B x slash 2, 0)$も$z$の向きの一様な磁場$B$を表すことを確かめ、$bold(A)' = bold(A) + nabla chi$となる$chi$を1~つ求めなさい（$bold(A) = (0, B x, 0)$）。],
  )
]

#exercise("s9.2", [9.2])[
  ゲージ変換を、具体的な例で確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　磁場のない場所で、定数$a$を使って$bold(A) = (a, 0, 0)$、$phi = 0$とします。$psi = ee^(ii k x)$がエネルギー固有関数になることを示し、エネルギーを求めなさい。],
    [(2)　$chi = -a x$でゲージ変換すると、$bold(A)' = bold(0)$になります。(1)の$psi$が自由な粒子の平面波に移ることと、エネルギーが一致することを確かめなさい。],
    [(3)　磁場の中の確率流を$bold(j) = op("Re")(psi^* (-ii ℏ nabla - q bold(A)) psi) slash m$とします。ゲージ変換で変わらないことを示し、$bold(A) = bold(0)$の1~次元では、第38巻第5節の確率流$(ℏ slash m) op("Im")(psi^* partial psi slash partial x)$に戻ることを確かめなさい。],
  )
]

#exercise("s9.3", [9.3])[
  質量$m$、電荷$q != 0$の粒子の平面運動を考えます。磁場があるときは$B>0$、$omega_"c"=abs(q) B slash m$、$ell_B=sqrt(ℏ slash (abs(q) B))$です。静電ポテンシャルは0です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$z$の向きの一様な磁場$B$を$bold(A) = (-B y, 0, 0)$で表し、$psi = ee^(ii k_x x) g(y)$とおいて、エネルギーがランダウ準位になることを示し、中心の$y$座標を求めなさい。],
    [(2)　磁場のない2~次元の正方形の箱（辺$L$、面積$S = L^2$）で、エネルギーが$E$以下の状態の数がおよそ$S m E slash (2 pi ℏ^2)$になることを、第1節のように数えて示しなさい。],
    [(3)　エネルギー$(n + 1 slash 2) ℏ omega_"c"$の古典的なサイクロトロン運動の半径が$sqrt(2 n + 1) ell_B$になることを示し、その円を貫く磁束を、$h slash abs(q)$を単位にして求めなさい。],
  )
]

#deepdive[
  長いソレノイドの外のように、磁場は0でも、穴（ソレノイドの中）を磁束$Phi$が通る場所では、$bold(A)$を0にできません。

  外では$bold(A) = nabla chi$と書けても、$chi$は穴のまわりを1~周すると$Phi$だけ増え、空間全体で1~つの値に決まる関数ではないからです（第21巻第7節「ゲージ変換」）。

  穴の左右を通る波は、出会う場所で$chi$の値が$Phi$だけちがうので、位相が$q Phi slash ℏ$だけずれ、干渉縞が動きます（アハラノフ-ボーム効果。実験で確かめられています）。

  場所ごとに位相を変えても方程式の形が保たれることを出発点にすると、電磁場の入り方そのものを決める考え方になります（第57巻第5節「ゲージ原理」）。

  ここでは粒子の軌道運動だけを考えています。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([最小結合で磁場中のシュレディンガー方程式を書ける], [ステップ1・2、定義（最小結合と磁場中のシュレディンガー方程式）、式を読む、確認問題9.1]),
  ([ゲージ変換で、波動関数の位相だけが変わることを説明できる], [ステップ3、定理、式を読む、確認問題9.2]),
  ([一様な磁場の中のランダウ準位と、その状態の数を導ける], [ステップ4〜7、定義（ランダウ準位）、図9.1・9.2、#study-ref("read-9")[解説例「電子のランダウ準位」]、手が止まりやすいところ、よくある誤解、確認問題9.3]),
)

#nextsec([第10節　回転と角運動量])[
  回転を表す演算子を作り、角運動量が回転の生成子になることを確かめます。
]
]
