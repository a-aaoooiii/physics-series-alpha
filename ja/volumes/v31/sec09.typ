#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図9.1：電磁場のエネルギー運動量テンソルの成分の意味。左上T^00がエネルギー密度、1行目と1列目がエネルギーの流れ（ポインティングベクトル/c）と
// 運動量の密度×c、右下の3×3がマクスウェルの応力にマイナスをつけた運動量の流れ。
#let fig91 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.78
  let x0 = 0
  let y0 = 0
  rect((x0, y0), (x0 + 4 * s, y0 + 4 * s), stroke: 0.8pt + c.ink)
  rect((x0, y0 + 3 * s), (x0 + s, y0 + 4 * s), fill: c.orange-l, stroke: 0.6pt + c.ink)
  rect((x0 + s, y0 + 3 * s), (x0 + 4 * s, y0 + 4 * s), fill: c.blue-l, stroke: 0.6pt + c.ink)
  rect((x0, y0), (x0 + s, y0 + 3 * s), fill: c.blue-l, stroke: 0.6pt + c.ink)
  rect((x0 + s, y0), (x0 + 4 * s, y0 + 3 * s), fill: c.green-l, stroke: 0.6pt + c.ink)
  content((x0 + s / 2, y0 + 3.5 * s), lab(size: 8pt)[$u$])
  content((x0 + 2.5 * s, y0 + 3.5 * s), lab(size: 8pt)[$S_j \/ c$])
  content((x0 + s / 2, y0 + 1.5 * s), lab(size: 8pt)[$S_i \/ c$])
  content((x0 + 2.5 * s, y0 + 1.5 * s), lab(size: 8pt)[$-sigma_(i j)$])
  content((x0 + 4 * s + 0.25, y0 + 3.5 * s), anchor: "west", lab(size: 8pt, fill: c.orange)[エネルギー密度])
  content((x0 + 4 * s + 0.25, y0 + 3.0 * s), anchor: "west", lab(size: 8pt, fill: c.blue)[エネルギーの流れ$\/ c =$運動量の密度$times c$])
  content((x0 + 4 * s + 0.25, y0 + 1.5 * s), anchor: "west", lab(size: 8pt, fill: c.green)[運動量の流れ（マクスウェルの応力の符号を変えたもの）])
  content((x0 - 0.15, y0 + 3.5 * s), anchor: "east", lab(size: 8pt, fill: c.sub)[$mu = 0$])
  content((x0 - 0.15, y0 + 1.5 * s), anchor: "east", lab(size: 8pt, fill: c.sub)[$mu = i$])
  content((x0 + s / 2, y0 + 4 * s + 0.2), anchor: "south", lab(size: 8pt, fill: c.sub)[$nu = 0$])
  content((x0 + 2.5 * s, y0 + 4 * s + 0.2), anchor: "south", lab(size: 8pt, fill: c.sub)[$nu = j$])
})

#opener(no: 9, title: [電磁場のラグランジアン], subtitle: [電磁気学全体を、1つの作用で書く])

#goals(time: [80〜100分],
  [#strong[電磁場のラグランジアン密度] $-F_(mu nu) F^(mu nu) \/ (4 mu_0) + J^mu A_mu$から、場のオイラー-ラグランジュ方程式で、電荷と電流を含む2本のマクスウェル方程式を導ける],
  [残りの2本が自動的に成り立つことと、作用がゲージ変換で変わらないために電荷の保存が必要なことを説明できる],
  [#strong[電磁場のエネルギー運動量テンソル]の成分が、エネルギー密度・ポインティングベクトル・マクスウェルの応力であることを確かめ、発散が力の密度にマイナスをつけたものであることを示せる],
)

#prereq[第1〜5・7・8節（4元電流、4元ポテンシャル、電磁場テンソル、共変形のマクスウェル方程式、電磁場の不変量、荷電粒子のラグランジアン、場のラグランジアン密度）、第21巻第4・5節（ポインティングの定理、電磁場の運動量）、第18巻第4節（導体にはたらく力）、第17巻第9節（ポアソン方程式）]

#part[なぜこれが必要？]

弦の変位に代わって、今度はスカラーポテンシャルとベクトルポテンシャルの計4成分を独立に変えます。

どの成分を変えるとガウスの法則が得られ、どの成分を変えるとアンペール-マクスウェルの法則が得られるでしょうか。

後半では、電磁場が運ぶエネルギーと運動量をテンソルの各成分から読み取ります。

#recall(src: [第1〜5・7・8節、第21巻第4・5節、第18巻第4節、第17巻第9節])[
  - 4元電流と4元ポテンシャル（第1・2・7節）：$J^mu = (c rho, bold(J))$、$A_mu = (-phi \/ c, bold(A))$です。電荷の保存は$partial_mu J^mu = 0$、ゲージ変換は$A^mu -> A^mu + partial^mu chi$です。荷電粒子の作用には$q A_mu dif x^mu$が入りました。
  - 電磁場テンソルと不変量（第3・5節）：$F^(mu nu) = partial^mu A^nu - partial^nu A^mu$で、$F^(0 i) = E_i \/ c$、$F^(1 2) = B_z$などです。$F_(mu nu) F^(mu nu) = 2 (B^2 - E^2 \/ c^2)$は、どの慣性系でも同じ値です。
  - 共変形のマクスウェル方程式（第4節）：$partial_nu F^(mu nu) = mu_0 J^mu$と$partial_mu tilde(F)^(mu nu) = 0$です。場をポテンシャルで書けば、2つ目の式はいつも成り立ちます。
  - 場のラグランジアン密度（第8節）：場$u$のラグランジアン密度$cal(L)$から、場のオイラー-ラグランジュ方程式$partial_mu (partial cal(L) \/ partial (partial_mu u)) - partial cal(L) \/ partial u = 0$が出ます。場がいくつかあるときは、1つずつずらせば、同じ手順で場ごとに1本ずつ出ます。
  - ポインティングの定理（第21巻第4節）：エネルギー密度とポインティングベクトルを
    $ u = epsilon_0 / 2 E^2 + 1 / (2 mu_0) B^2, quad bold(S) = 1 / mu_0 bold(E) times bold(B) $
    とすると、$partial u \/ partial t + op("div") bold(S) = -bold(J) dot bold(E)$です。
  - 電磁場の運動量（第21巻第5節）：運動量の密度は$epsilon_0 bold(E) times bold(B) = bold(S) \/ c^2$です。力の密度$bold(f) = rho bold(E) + bold(J) times bold(B)$について、$f_x + epsilon_0 partial (bold(E) times bold(B))_x \/ partial t = op("div") bold(T)_x$が成り立ちます。$bold(T)_x = epsilon_0 (E_x bold(E) - (E^2 \/ 2) bold(e)_x) + (1 \/ mu_0)(B_x bold(B) - (B^2 \/ 2) bold(e)_x)$で、$y$、$z$も同じです。9つの成分$sigma_(i j) = (bold(T)_i)_j$をまとめたものが、マクスウェルの応力テンソルです。
  - 導体にはたらく力（第18巻第4節）：表面の電場が$E$の導体は、面積あたり$epsilon_0 E^2 \/ 2$の力で、外へ引かれます。
  - ポアソン方程式（第17巻第9節）：静電ポテンシャルは$nabla^2 phi = -rho \/ epsilon_0$を満たします。
]

#part[電磁場のラグランジアン密度]

#step(1, [慣性系によらない量で作る])[
  ラグランジアン密度は、作用$integral cal(L) dif V dif t$がどの慣性系でも同じ値になるように、慣性系によらない量で作ります（$upright(d) V dif t$は、ローレンツ変換の行列式が1なので、慣性系によりません）。

  場だけの部分には不変量$F_(mu nu) F^(mu nu)$を（もう1つの不変量$F_(mu nu) tilde(F)^(mu nu)$は、ある4元ベクトルの発散の形に書けて、方程式を変えないので使いません）、電荷との結びつきには、第7節の$q A_mu dif x^mu$を広がった電荷に直した$J^mu A_mu$を使い
  $ cal(L) = -1 / (4 mu_0) F_(mu nu) F^(mu nu) + J^mu A_mu $
  とします。$F_(mu nu) F^(mu nu) = 2 (B^2 - E^2 \/ c^2)$、$1 \/ (mu_0 c^2) = epsilon_0$、$J^mu A_mu = -rho phi + bold(J) dot bold(A)$から
  $ cal(L) = epsilon_0 / 2 E^2 - 1 / (2 mu_0) B^2 - rho phi + bold(J) dot bold(A) $
  です。ここで$bold(E) = -nabla phi - partial bold(A) \/ partial t$、$bold(B) = op("rot") bold(A)$で、場の変数は$phi$と$bold(A)$の4つです。
]

#step(2, [$phi$についての方程式])[
  $cal(L)$は、$phi$そのものを$-rho phi$に、$phi$の微分を$bold(E)$を通して含みます。$E_i = -partial phi \/ partial x_i - partial A_i \/ partial t$なので、$partial (E^2) \/ partial (partial_i phi) = 2 E_i times (-1)$で
  $ (partial cal(L)) / (partial phi) = -rho, quad (partial cal(L)) / (partial (partial_i phi)) = -epsilon_0 E_i $
  です（$partial_i = partial \/ partial x_i$。$cal(L)$は$phi$の時間微分を含みません）。場のオイラー-ラグランジュ方程式は
  $ sum_i partial_i (-epsilon_0 E_i) - (-rho) = 0, quad "つまり" quad op("div") bold(E) = rho / epsilon_0 $
  となります。これはガウスの法則です。
]

#step(3, [$A_x$についての方程式])[
  $A_x$そのものは$bold(J) dot bold(A)$に入っています。$A_x$の時間微分は$E_x$に、空間微分は
  $ B_z = partial_x A_y - partial_y A_x, quad B_y = partial_z A_x - partial_x A_z $
  に入っています。
  $ (partial cal(L)) / (partial A_x) = J_x, quad (partial cal(L)) / (partial (partial_t A_x)) = -epsilon_0 E_x, quad (partial cal(L)) / (partial (partial_y A_x)) = B_z / mu_0, quad (partial cal(L)) / (partial (partial_z A_x)) = -B_y / mu_0 $
  です（たとえば$partial (B^2) \/ partial (partial_y A_x) = 2 B_z times (-1)$）。方程式は
  $ (partial) / (partial t) (-epsilon_0 E_x) + (partial) / (partial y) B_z / mu_0 - (partial) / (partial z) B_y / mu_0 - J_x = 0 $
  で、$(1 \/ mu_0)(op("rot") bold(B))_x - epsilon_0 partial E_x \/ partial t = J_x$です。$A_y$、$A_z$も同じで、アンペール-マクスウェルの法則が出ます。
]

#definition(title: [定義　電磁場のラグランジアン密度])[
  $ cal(L) = -1 / (4 mu_0) F_(mu nu) F^(mu nu) + J^mu A_mu = epsilon_0 / 2 E^2 - 1 / (2 mu_0) B^2 - rho phi + bold(J) dot bold(A) $
  を、#strong[電磁場のラグランジアン密度]（Lagrangian density of the electromagnetic field）と呼びます。

  $A_mu$を場の変数とする場のオイラー-ラグランジュ方程式は、ガウスの法則とアンペール-マクスウェルの法則です。
]

#readeq[
  - #strong[4元の形]：$partial cal(L) \/ partial (partial_mu A_nu) = -F^(mu nu) \/ mu_0$、$partial cal(L) \/ partial A_nu = J^nu$なので、方程式は$partial_mu F^(mu nu) = -mu_0 J^nu$です。$F$は反対称なので、第4節の式と同じです（確認問題9.1）。
  - #strong[残りの2本]：$bold(E)$と$bold(B)$をポテンシャルで書いたので、$op("div") bold(B) = 0$とファラデーの法則は、はじめから成り立っています（第4節ステップ5）。
  - #strong[ゲージ変換]：$A_mu -> A_mu + partial_mu chi$で、$F_(mu nu)$は変わりません。$J^mu A_mu$は
    $ J^mu partial_mu chi = partial_mu (J^mu chi) - chi partial_mu J^mu $
    だけ変わります。電荷が保存すれば（$partial_mu J^mu = 0$）、変化は全体の発散で、作用は境界の項しか変わりません。どんな$chi$でもそうなるには、電荷の保存が必要です。
  - #strong[静電場では]：$bold(A) = bold(0)$で時間によらなければ$cal(L) = (epsilon_0 \/ 2) abs(nabla phi)^2 - rho phi$で、方程式はポアソン方程式$nabla^2 phi = -rho \/ epsilon_0$です。
]

#part[電磁場のエネルギー運動量テンソル]

#step(4, [テンソルを作り、成分を読む])[
  電磁場テンソルの2次の量で、対称な4元テンソル
  $ T^(mu nu) = 1 / mu_0 (F^(mu alpha) F^nu""_alpha - 1 / 4 eta^(mu nu) F_(kappa lambda) F^(kappa lambda)) $
  を作ります。$F^0""_i = F^(0 i) = E_i \/ c$なので、$T^(0 0)$の1つ目の項は$sum_i (E_i \/ c)^2 = E^2 \/ c^2$で
  $ T^(0 0) = 1 / mu_0 (E^2 / c^2 + 1 / 2 (B^2 - E^2 / c^2)) = epsilon_0 / 2 E^2 + 1 / (2 mu_0) B^2 = u $
  です。$T^(0 1) = (1 \/ mu_0) sum_j F^(0 j) F^(1 j) = (E_y B_z - E_z B_y) \/ (mu_0 c) = S_x \/ c$で、空間どうしの成分は、計算すると$T^(i j) = -sigma_(i j)$です（確認問題9.2）。
]

#step(5, [発散をマクスウェル方程式から計算する])[
  第4節の式の添字を下げた$mu_0 J_lambda = partial^mu F_(lambda mu)$で、力の密度$F^(nu lambda) J_lambda$の電流を場に置きかえ、積の微分を使うと
  $ mu_0 F^(nu lambda) J_lambda = partial^mu (F^(nu lambda) F_(lambda mu)) - F_(lambda mu) partial^mu F^(nu lambda) $
  です。最後の項は、和の文字$lambda$と$mu$の名前を取りかえた形との平均をとり、もう1組のマクスウェル方程式$partial^nu F^(lambda mu) + partial^lambda F^(mu nu) + partial^mu F^(nu lambda) = 0$（確認問題4.2）を使うと
  $ F_(lambda mu) partial^mu F^(nu lambda) = 1 / 2 F_(lambda mu) (partial^mu F^(nu lambda) + partial^lambda F^(mu nu)) = -1 / 2 F_(lambda mu) partial^nu F^(lambda mu) $
  で、$-(1 \/ 4) partial^nu (F_(lambda mu) F^(lambda mu))$です。1つ目の項は$-partial_mu (F^(mu alpha) F^nu""_alpha)$と書けるので、まとめると$F^(nu lambda) J_lambda = -partial_mu T^(mu nu)$です。$T^(mu nu)$をこの形にしたのは、発散が力の密度で書けるからです。

  $nu = 0$はポインティングの定理を$c$で割ったもの、$nu = x$は第21巻第5節の運動量の式で、ステップ4の成分と合います。
]

#theorem(title: [電磁場のエネルギー運動量テンソル])[
  $ T^(mu nu) = 1 / mu_0 (F^(mu alpha) F^nu""_alpha - 1 / 4 eta^(mu nu) F_(kappa lambda) F^(kappa lambda)) $
  を、#strong[電磁場のエネルギー運動量テンソル]と呼びます。$T^(0 0) = u$、$T^(0 i) = T^(i 0) = S_i \/ c$、$T^(i j) = -sigma_(i j)$で（図9.1）、マクスウェル方程式から
  $ partial_mu T^(mu nu) = -F^(nu lambda) J_lambda $
  が成り立ちます。$F^(nu lambda) J_lambda = (bold(J) dot bold(E) \/ c, rho bold(E) + bold(J) times bold(B))$は、電荷と電流が受ける力の密度の4元ベクトルです。
]

#zu("9.1", fig91, [電磁場のエネルギー運動量テンソルの16個の成分の意味（$i, j$は1〜3）。左上がエネルギー密度、1行目と1列目がエネルギーの流れを$c$で割ったもの（運動量の密度に$c$をかけたものと等しい）、右下の9つが運動量の流れ。])

#readeq[
  - #strong[保存]：電荷のない場所では$partial_mu T^(mu nu) = 0$で、場のエネルギーと運動量が「その場で」保存します。電荷があると、減った分が電荷の受ける力として、電荷のエネルギーと運動量に移ります。
  - #strong[対称]：$T^(0 i) = T^(i 0)$は、「エネルギーの流れを$c^2$で割ると運動量の密度になる」という第21巻第5節の関係を、テンソルが対称であることとして表しています。
  - #strong[トレースが0]：成分で書くと$-T^(0 0) + T^(1 1) + T^(2 2) + T^(3 3)$で、
    $ T^mu""_mu = 1 / mu_0 (F^(mu alpha) F_(mu alpha) - F_(kappa lambda) F^(kappa lambda)) = 0 $
    です。光でも静電場（確認問題9.3）でも、電磁場ならいつも成り立ちます。
  - #strong[1つの点電荷では]：第1節の$J^lambda = rho_0 U^lambda$と$rho = gamma_u rho_0$から、$J^lambda$を体積で積分すると$q U^lambda \/ gamma_u$です。そのため、力の密度$F^(nu lambda) J_lambda$の積分は、第3節の$K^nu = q F^(nu lambda) U_lambda$を$gamma_u$で割ったもの（4元運動量の、ふつうの時間あたりの変化）です。
]

#example("read-14",split:false,title: [太陽の光のエネルギーと運動量])[
  地球の近くで、太陽の光の強度（ポインティングベクトルの大きさの時間平均）は、およそ$I = 1.4 times 10^3$~W/m²です。

  $z$の向きに進む平面電磁波では、$bold(E)$、$bold(B)$、$bold(e)_z$が右手系をなし、$E = c B$なので、$(epsilon_0 \/ 2) E^2 = B^2 \/ (2 mu_0)$で、時間平均で
  $ T^(0 0) = T^(0 3) = T^(3 3) = I / c = (1.4 times 10^3) / (3.0 times 10^8) space "J/m"^3 approx 4.7 times 10^(-6) space "J/m"^3 $
  です（$T^(3 0) = T^(0 3)$）。ほかの成分は0です。$T^(3 3)$は$z$の向きの運動量の流れで、光をすべて吸収する面は、面積あたり$4.7 times 10^(-6)$~N/m²の力（放射圧）を受けます。

  運動量の密度は$T^(0 3) \/ c approx 1.6 times 10^(-14)$~#box[kg/(m²·s)]です。
]

#stuck[
  #qa(
    [係数$-1 \/ (4 mu_0)$は、どう決まったのですか。],
    [$F_(mu nu) F^(mu nu)$では、同じ成分が$mu nu$と$nu mu$で2回ずつ現れ、微分するとさらに2倍になるので、$partial cal(L) \/ partial (partial_mu A_nu)$は$-F^(mu nu) \/ mu_0$になります。この大きさと符号で、$J^mu A_mu$と組んだときに正しいマクスウェル方程式（$mu_0 J^mu$の係数）が出て、エネルギー密度$T^(0 0)$も正になります。],
  )
  #qa(
    [第8節の作り方で電磁場の$T^(mu nu)$を作ってはいけないのですか。],
    [第8節の式$T^(mu nu) = -(partial cal(L) \/ partial (partial_mu u)) partial^nu u + eta^(mu nu) cal(L)$に$A_mu$を入れると、$F$ではなく$partial A$がそのまま残るので、ゲージ変換で変わり、対称にもなりません。この節の$T^(mu nu)$は、電荷のない場所では、それに発散が0になる項を足して直したもので、エネルギー密度やポインティングベクトルと合うのはこちらです。],
  )
]

#misread[
  「電磁場のラグランジアン密度は、電磁場のエネルギー密度と同じ」は誤りです。場の部分$(epsilon_0 \/ 2) E^2 - B^2 \/ (2 mu_0)$は電場と磁場の項の#emph[差]で、エネルギー密度$T^(0 0)$は#emph[和]です。

  粒子のラグランジアン$T - U$とエネルギー$T + U$（$T$は運動エネルギー、$U$はポテンシャルエネルギー）がちがうのと同じです。
]

#summary[電磁場のラグランジアン密度から、マクスウェル方程式が出ます。\ エネルギー運動量テンソルの発散は、力の密度にマイナスをつけたものです。]

#exercise("E9-0", [場のエネルギーはどちらへ流れるか],kind:[例題])[
電荷も電流もない領域で$bold(E)=(0,3c b,0)$、$bold(B)=(0,0,-4b)$です。$b>0$とします。電磁場のラグランジアン密度、$T^(0 0)$、$T^(0 1)$を求め、エネルギーが流れる向きを答えてください。
]

#part[確認問題]

#exercise("s9.1", [9.1])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$F_(kappa lambda) F^(kappa lambda)$を$partial_mu A_nu$で微分すると$4 F^(mu nu)$になることを示しなさい。],
    [(2)　(1)を使い、場のオイラー-ラグランジュ方程式から$partial_nu F^(mu nu) = mu_0 J^mu$を導きなさい。],
    [(3)　ゲージ変換$A_mu -> A_mu + partial_mu chi$で、$cal(L)$の変化が全体の発散になる条件を求めなさい。],
  )
]

#exercise("s9.2", [9.2])[
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$sum_k F^(i k) F^(j k) = delta_(i j) B^2 - B_i B_j$を、$i j = 1 1$と$1 2$で確かめなさい。],
    [(2)　$F^i""_0 = -F^(i 0)$に注意して、$T^(i j) = -sigma_(i j)$を示しなさい。],
  )
]

#exercise("s9.3", [9.3])[
  平行板コンデンサーの極板のあいだに、$z$の向きの一様な電場$E$だけがあります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$T^(mu nu)$の0でない成分を求めなさい。],
    [(2)　$T^(3 3) = -epsilon_0 E^2 \/ 2$を運動量の流れとして読み、極板が面積あたり$epsilon_0 E^2 \/ 2$の力で引き合うことを説明しなさい。],
  )
]

#deepdive[
  一般相対論では、物質や場のエネルギー運動量テンソルが、時空を曲げる源になります（第49巻第1・2節「物質のエネルギー運動量テンソル」「アインシュタイン方程式」）。

  また、場の量子論も、ラグランジアン密度で場を書くところから始まります（第51巻第1節「場のラグランジアン」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([電磁場のラグランジアン密度から、ガウスの法則とアンペール-マクスウェルの法則を導ける], [ステップ1〜3、定義、確認問題9.1]),
  ([残りの2本が自動的に成り立つことと、ゲージ変換と電荷の保存の関係を説明できる], [式を読む（定義のあと）、確認問題9.1、第1・8節]),
  ([電磁場のエネルギー運動量テンソルの成分を読み、発散が力の密度にマイナスをつけたものであることを示せる], [ステップ4・5、定理、図9.1、式を読む、#study-ref("read-14")[解説例「太陽の光のエネルギーと運動量」]、確認問題9.2・9.3、第21巻第5節、第18巻第4節]),
)

#nextsec([第32巻　熱力学Ⅰ])[
  第4部はここまでです。第32巻からは第5部「熱と統計」に入り、追いきれないほど多くの粒子からなる系を、温度や圧力のような少数の量で扱います。
]
]
