#import "/template/physics.typ": *
#import "/template/figs.typ": *

#opener(no: 4, title: [共変形のマクスウェル方程式], subtitle: [4本の式が、どの慣性系でも同じ形の2本にまとまる])

#goals(time: [80〜100分],
  [電荷と電流を含む2本のマクスウェル方程式を$partial_nu F^(mu nu) = mu_0 J^mu$にまとめ、成分からもとの式を読み戻せる],
  [#strong[完全反対称記号] $epsilon^(mu nu rho sigma)$の値を求め、ローレンツ変換で値が変わらないことを説明できる],
  [#strong[双対テンソル] $tilde(F)^(mu nu)$を作り、残りの2本を$partial_mu tilde(F)^(mu nu) = 0$と書き、ポテンシャルから自動的に成り立つことを示せる],
)

#prereq[第1〜3節（4元勾配、4元電流、4元ポテンシャル、電磁場テンソル）、第21巻第2・3・6節（変位電流、マクスウェル方程式、ポテンシャルで書く）、第29巻第3節（ローレンツ変換）、第30巻第1節（4元テンソル）、第4巻第6節（偏微分の順序交換）]

#part[なぜこれが必要？]

マクスウェル方程式のうち、電荷と電流を含むのはガウスの法則とアンペール-マクスウェルの法則です。

電磁場テンソルのどの添字について和を取れば、右辺に4元電流が現れるでしょうか。まず時間成分と空間成分を1つずつ計算します。

#recall(src: [第1〜3節、第21巻第2・3・6節、第29巻第3節、第30巻第1節、第4巻第6節])[
  - マクスウェル方程式（第21巻第3節）：次の4本です。
    $ op("div") bold(E) = rho \/ epsilon_0, quad op("div") bold(B) = 0, quad op("rot") bold(E) = -partial bold(B) \/ partial t, quad op("rot") bold(B) = mu_0 bold(J) + mu_0 epsilon_0 partial bold(E) \/ partial t $
    $mu_0 epsilon_0 = 1 \/ c^2$です。
  - 変位電流（第21巻第2節）：充電しているコンデンサーの極板のあいだには電流がありませんが、増えていく電場のまわりに、磁場が渦を巻きます。
  - ポテンシャルで書く（第21巻第6節）：$bold(B) = op("rot") bold(A)$、$bold(E) = -nabla phi - partial bold(A) \/ partial t$と書くと、$op("div") (op("rot") bold(A)) = 0$と$op("rot") (nabla phi) = bold(0)$から、$op("div") bold(B) = 0$とファラデーの法則はいつも成り立ちます。
  - 第1〜3節：$partial_mu = ((1 \/ c) partial \/ partial t, nabla)$、$J^mu = (c rho, bold(J))$です。電磁場テンソルは$F^(0 i) = E_i \/ c$、$F^(1 2) = B_z$、$F^(2 3) = B_x$、$F^(3 1) = B_y$（反対称）で、$F_(mu nu)$は、電場の成分の符号だけを変えたものです。$F_(mu nu) = partial_mu A_nu - partial_nu A_mu$です。
  - ローレンツ変換（第29巻第3節、第30巻第1節）：$x$の向きに速さ$V$で動く慣性系への変換を、$x$の向きのブースト（boost）と呼びます。その成分は$Lambda^0""_0 = Lambda^1""_1 = gamma$、$Lambda^0""_1 = Lambda^1""_0 = -gamma beta$（$beta = V \/ c$）、$Lambda^2""_2 = Lambda^3""_3 = 1$で、ほかは0です。
  - 4元テンソル（第30巻第1節）：$T'^(mu nu) = Lambda^mu""_rho Lambda^nu""_sigma T^(rho sigma)$と、上つきの添字ごとに$Lambda$が1つずつかかって変わる量です。計量$eta^(mu nu)$は、この変わり方で、どの慣性系でも同じ値でした。
  - 偏微分の順序交換（第4巻第6節）：$f$がなめらかなら$partial_mu partial_nu f = partial_nu partial_mu f$です。
]

#part[電荷と電流を含む2本の式]

#step(1, [電磁場テンソルの発散をとる])[
  電磁場テンソルの2つ目の添字について発散をとった$partial_nu F^(mu nu)$を計算します。$mu = 0$では、$F^(0 0) = 0$なので
  $ partial_nu F^(0 nu) = (partial) / (partial x) E_x / c + (partial) / (partial y) E_y / c + (partial) / (partial z) E_z / c = 1 / c op("div") bold(E) $
  です。$mu = 1$では、$F^(1 0) = -E_x \/ c$、$F^(1 2) = B_z$、$F^(1 3) = -B_y$から
  $ partial_nu F^(1 nu) = 1 / c (partial) / (partial t) (-E_x / c) + (partial B_z) / (partial y) - (partial B_y) / (partial z) = -1 / c^2 (partial E_x) / (partial t) + (op("rot") bold(B))_x $
  です。これらを$mu_0 J^mu = mu_0 (c rho, bold(J))$と等しいとおくと、$mu_0 c^2 = 1 \/ epsilon_0$から
  $ op("div") bold(E) = rho / epsilon_0, quad op("rot") bold(B) - 1 / c^2 (partial bold(E)) / (partial t) = mu_0 bold(J) $
  となり（$mu = 2, 3$も同じです）、ガウスの法則とアンペール-マクスウェルの法則になります。つまり、2本の式は$partial_nu F^(mu nu) = mu_0 J^mu$の1本にまとまります。
]

#part[完全反対称記号]

残りの2本（$op("div") bold(B) = 0$とファラデーの法則）を書くには、新しい記号を1つ使います。

#definition(title: [定義　完全反対称記号])[
  4つの添字$mu, nu, rho, sigma$（それぞれ0〜3）をもつ記号$epsilon^(mu nu rho sigma)$を、次のように決めます。
  - $mu nu rho sigma$が、$0 1 2 3$から2つの数の入れかえを偶数回して作れる並びのとき$+1$（たとえば$epsilon^(0 1 2 3) = +1$）
  - 奇数回して作れる並びのとき$-1$（たとえば$epsilon^(1 0 2 3) = -1$）
  - 同じ数が2つ以上あるとき$0$（たとえば$epsilon^(0 0 2 3) = 0$）
  これを、4次元の#strong[完全反対称記号]（totally antisymmetric symbol）と呼びます（#box[レヴィ-チヴィタ記号]とも呼ばれます）。

  どの2つの添字を入れかえても符号が変わることが、名前の由来です。
]

#readeq[
  - #strong[符号の数え方]：並びの中で「大きい数が前にある組」を数え、偶数なら$+1$、奇数なら$-1$です。$1 2 3 0$では$(1, 0)$、$(2, 0)$、$(3, 0)$の3組で、$epsilon^(1 2 3 0) = -1$です。
  - #strong[和の中での使い方]：和をとると、$epsilon^(mu nu rho sigma)$の添字が全部ちがう項だけが残ります。
]

#step(2, [ローレンツ変換で値が変わらないことを確かめる])[
  完全反対称記号を、上つきの添字を4つもつ量と考え、上つきの添字ごとに$Lambda$を1つずつかけると、ほかの慣性系での値は
  $ T^(mu nu rho sigma) = Lambda^mu""_alpha Lambda^nu""_delta Lambda^rho""_kappa Lambda^sigma""_lambda epsilon^(alpha delta kappa lambda) $
  です。これが$epsilon^(mu nu rho sigma)$と同じかどうかを調べます。

  まず、$T$も完全反対称です。たとえば、$mu$と$nu$を入れかえた$T^(nu mu rho sigma)$で、和の文字$alpha$と$delta$の名前を取りかえると、$Lambda^mu""_alpha Lambda^nu""_delta Lambda^rho""_kappa Lambda^sigma""_lambda epsilon^(delta alpha kappa lambda)$になります。

  $epsilon^(delta alpha kappa lambda) = -epsilon^(alpha delta kappa lambda)$なので、これは$-T^(mu nu rho sigma)$です。そのため、同じ添字が2つあれば$T = -T$で0です。すべてちがえば、$0 1 2 3$から入れかえるごとに符号が変わるので
  $ T^(mu nu rho sigma) = T^(0 1 2 3) epsilon^(mu nu rho sigma) $
  です。残るのは$T^(0 1 2 3)$です。$x$の向きのブーストでは、$Lambda^2""_kappa$は$kappa = 2$のとき、$Lambda^3""_lambda$は$lambda = 3$のときだけ0でないので、$alpha, delta$は0と1の組だけが残り
  $ T^(0 1 2 3) = epsilon^(0 1 2 3) Lambda^0""_0 Lambda^1""_1 + epsilon^(1 0 2 3) Lambda^0""_1 Lambda^1""_0 = gamma^2 - (gamma beta)^2 = 1 $
  です。$z$軸や$x$軸のまわりの回転でも、同じ計算で$cos^2 theta + sin^2 theta = 1$になります。第13巻第6節のオイラー角のとおり、どの回転もこの2つの回転を続けたもので、第30巻第1節では、ブーストと回転を続けて行う変換をローレンツ変換と呼びました。

  したがって、ブーストと空間回転を組み合わせても完全反対称記号の成分は変わりません。ここでは空間反転を含めません。
]

#part[双対テンソルと残りの2本の式]

#step(3, [電磁場テンソルの電場と磁場を入れかえる])[
  完全反対称記号と、下つきの電磁場テンソル$F_(rho sigma)$を組んだ$(1 \/ 2) epsilon^(mu nu rho sigma) F_(rho sigma)$を計算します。$mu nu = 0 1$では、$rho sigma$が$2 3$と$3 2$の項だけが残り、$F_(2 3) = B_x$、$F_(3 2) = -B_x$から
  $ 1 / 2 (epsilon^(0 1 2 3) F_(2 3) + epsilon^(0 1 3 2) F_(3 2)) = 1 / 2 (B_x + B_x) = B_x $
  です。$mu nu = 1 2$では、$F_(0 3) = -E_z \/ c$、$F_(3 0) = E_z \/ c$、$epsilon^(1 2 0 3) = +1$、$epsilon^(1 2 3 0) = -1$から
  $ 1 / 2 (epsilon^(1 2 0 3) F_(0 3) + epsilon^(1 2 3 0) F_(3 0)) = 1 / 2 (-E_z / c - E_z / c) = -E_z / c $
  です。ほかの成分も同じように計算すると、$F^(mu nu)$の$bold(E) \/ c$を$bold(B)$に、$bold(B)$を$-bold(E) \/ c$に置きかえた形になります。
]

#definition(title: [定義　双対テンソル])[
  電磁場テンソルから作った反対称な4元テンソル
  $ tilde(F)^(mu nu) = 1 / 2 epsilon^(mu nu rho sigma) F_(rho sigma) = mat(0, B_x, B_y, B_z; -B_x, 0, -E_z \/ c, E_y \/ c; -B_y, E_z \/ c, 0, -E_x \/ c; -B_z, -E_y \/ c, E_x \/ c, 0) $
  を電磁場テンソルの#strong[双対テンソル]（dual tensor）と呼びます。ここでは$epsilon^(0 1 2 3)=+1$です。計量で添字をすべて下げると、時間成分の負号が1つ入るため$epsilon_(0 1 2 3)=-1$です。ステップ2の変換では、$rho,sigma$の和で変換行列が打ち消し合い、$mu,nu$だけが残ります。
]

#step(4, [双対テンソルの発散をとる])[
  ステップ1と同じように、$partial_mu tilde(F)^(mu nu)$を計算します。$nu = 0$では
  $ partial_mu tilde(F)^(mu 0) = (partial (-B_x)) / (partial x) + (partial (-B_y)) / (partial y) + (partial (-B_z)) / (partial z) = -op("div") bold(B) $
  です。$nu = 1$では、$tilde(F)^(0 1) = B_x$、$tilde(F)^(2 1) = E_z \/ c$、$tilde(F)^(3 1) = -E_y \/ c$から
  $ partial_mu tilde(F)^(mu 1) = 1 / c (partial B_x) / (partial t) + 1 / c ((partial E_z) / (partial y) - (partial E_y) / (partial z)) = 1 / c ((partial B_x) / (partial t) + (op("rot") bold(E))_x) $
  です。したがって、$partial_mu tilde(F)^(mu nu) = 0$は、$op("div") bold(B) = 0$と、ファラデーの法則$op("rot") bold(E) = -partial bold(B) \/ partial t$です（$nu = 2, 3$も同じです）。
]

#step(5, [ポテンシャルから自動的に成り立つことを示す])[
  $F_(rho sigma) = partial_rho A_sigma - partial_sigma A_rho$を代入します。2つ目の項で、和の文字$rho$と$sigma$の名前を取りかえると、$epsilon$の符号が変わって1つ目の項と同じになるので
  $ tilde(F)^(mu nu) = epsilon^(mu nu rho sigma) partial_rho A_sigma, quad partial_mu tilde(F)^(mu nu) = epsilon^(mu nu rho sigma) partial_mu partial_rho A_sigma $
  です。右の式で、和の文字$mu$と$rho$の名前を取りかえると、$epsilon$は符号を変え、$partial_mu partial_rho$は順序交換で変わりません。

  和が自分自身の$-1$倍に等しいので、0です。ポテンシャルで場を書けば、$op("div") bold(B) = 0$とファラデーの法則は、いつも成り立ちます。

  「思い出そう」の$op("div") (op("rot") bold(A)) = 0$と$op("rot") (nabla phi) = bold(0)$を、4次元でまとめて書いたものです。
]

#definition(title: [法則　共変形のマクスウェル方程式])[
  $ partial_nu F^(mu nu) = mu_0 J^mu, quad partial_mu tilde(F)^(mu nu) = 0 $
  1つ目はガウスの法則（$mu = 0$）とアンペール-マクスウェルの法則（$mu = 1, 2, 3$）、2つ目は磁場の発散が0（$nu = 0$）とファラデーの法則（$nu = 1, 2, 3$）です（図4.1）。
]

#let fig41 = table(columns: (auto, auto, auto), align: (left, left, left), inset: (x: 8pt, y: 4pt), stroke: 0.5pt + c.sub,
  [共変形の式], [成分], [第21巻の式],
  table.cell(rowspan: 2)[$partial_nu F^(mu nu) = mu_0 J^mu$], [$mu = 0$], [$op("div") bold(E) = rho \/ epsilon_0$],
  [$mu = 1, 2, 3$], [$op("rot") bold(B) = mu_0 bold(J) + mu_0 epsilon_0 partial bold(E) \/ partial t$],
  table.cell(rowspan: 2)[$partial_mu tilde(F)^(mu nu) = 0$], [$nu = 0$], [$op("div") bold(B) = 0$],
  [$nu = 1, 2, 3$], [$op("rot") bold(E) = -partial bold(B) \/ partial t$],
)

#zu("4.1", align(center, fig41), [共変形の2本の式と、第21巻のマクスウェル方程式の対応。上の2行は電荷と電流を含み、下の2行は含まない。どちらの式も、4つの成分をもつ。])

#readeq[
  - #strong[どの慣性系でも同じ形]：4元勾配は下つき、$F^(mu nu)$と$tilde(F)^(mu nu)$は上つきの添字で変わります。4元ベクトルの内積$a_mu b^mu$が変わらないのと同じしくみで、和をとった添字の変換は打ち消しあうので、左辺は、残った添字（1つ目の式は$mu$、2つ目は$nu$）を1つもつ4元ベクトルとして変わります。右辺も4元ベクトル（2つ目は0）なので、ある慣性系で式が成り立てば、ほかのどの慣性系でも成り立ちます。
  - #strong[単位]：$F^(mu nu)$はTなので左辺はT/m、右辺も#box[(T·m/A)(A/m²)] = T/mです。
  - #strong[電荷の保存]：1つ目の式に$partial_mu$をかけて和をとると、左辺$partial_mu partial_nu F^(mu nu)$は、$F$が反対称で$partial_mu partial_nu$が対称なので0です。そこで$partial_mu J^mu = 0$（電荷の保存）です。
  - #strong[ポテンシャルとの関係]：$partial_nu F^(mu nu) = partial^mu (partial_nu A^nu) - square A^mu$（$square = partial_nu partial^nu$）です。$F^(mu nu)$を入れて、微分の順序を入れかえると出てきます。ローレンツゲージ$partial_nu A^nu = 0$では1つ目の項が0で、第2節の$square A^mu = -mu_0 J^mu$と同じ式になります。
]

#example("read-6",split:false,title: [充電しているコンデンサーの極板のあいだ])[
  極板に垂直に$z$軸をとります。極板のあいだの電場は一様で$bold(E) = (0, 0, E)$、$E$は一定の割合$dot(E) = upright(d) E \/ upright(d) t$で増えています。

  磁場は$z$軸のまわりを回る向きで、$bold(B) = b (-y, x, 0)$（$b$は定数）とします。極板のあいだには電流がないので、$partial_nu F^(mu nu) = 0$です。

  $mu = 3$の成分は、$F^(3 0) = -E \/ c$、$F^(3 1) = B_y = b x$、$F^(3 2) = -B_x = b y$から
  $ partial_nu F^(3 nu) = 1 / c (partial) / (partial t) (-E / c) + (partial (b x)) / (partial x) + (partial (b y)) / (partial y) = -dot(E) / c^2 + 2 b = 0 $
  で、$b = dot(E) \/ (2 c^2)$です。$dot(E) = 1.0 times 10^12$~#box[V/(m·s)]のとき、軸から$s = 5.0$~cmの点の磁場の大きさは
  $ B = b s = (5.0 times 10^(-2) times 1.0 times 10^12) / (2 times (3.0 times 10^8)^2) "T" approx 2.8 times 10^(-7) "T" $
  です。$1 \/ c^2 = mu_0 epsilon_0$なので$B = mu_0 epsilon_0 s dot(E) \/ 2$で、第21巻第2節で、半径$s$の円にそった磁場の循環$2 pi s B$を、円を通る変位電流$epsilon_0 pi s^2 dot(E)$の$mu_0$倍とおいて求めた磁場と同じです。$b$が一定なので、2つ目の式も成り立ちます。
]

#stuck[
  #qa(
    [入れかえ方によって、入れかえの回数が変わりませんか。],
    [回数そのものは変わりますが、偶数か奇数かは変わりません。となりどうしを入れかえると「大きい数が前にある組」は1つ増えるか減り、どの2つの入れかえも、となりどうしの入れかえを奇数回続けたものだからです。],
  )
  #qa(
    [$partial_mu F^(mu nu)$と書いてもよいですか。],
    [$F$は反対称なので、$partial_mu F^(mu nu) = -partial_mu F^(nu mu)$で、符号が逆になります。和をとる添字が$F$の1つ目か2つ目かで、$mu_0 J^nu$と$-mu_0 J^nu$が入れかわるので、どちらの添字で和をとるかをそろえて書きます。],
  )
  #qa(
    [双対テンソルの$1 \/ 2$は何のためですか。],
    [$rho sigma$の和には、$2 3$と$3 2$のように、同じ組が2回ずつ現れ、同じ値を与えます。$1 \/ 2$は、この2回分を1回分にするためです。],
  )
]

#misread[
  「4本の式が2本になったので、電場と磁場が満たす条件が減った」というのは誤りです。2本の式は、どちらも4つの成分をもつので、条件は$4 + 4 = 8$個で、もとの$1 + 3 + 1 + 3 = 8$個と同じです。

  変わったのは書き方だけで、その書き方から、どの慣性系でも同じ形で成り立つことが読めるようになりました。
]

#summary[マクスウェル方程式は、$partial_nu F^(mu nu) = mu_0 J^mu$と$partial_mu tilde(F)^(mu nu) = 0$の2本にまとまります。\ 両辺が4元ベクトルなので、どの慣性系でも同じ形で成り立ちます。]

#part[確認問題]

#exercise("s4.1", [4.1])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$epsilon^(1 0 3 2)$、$epsilon^(3 0 1 2)$、$epsilon^(2 1 3 0)$の値を求めなさい。],
    [(2)　$y$の向きのブースト（$Lambda^0""_0 = Lambda^2""_2 = gamma$、$Lambda^0""_2 = Lambda^2""_0 = -gamma beta$、$Lambda^1""_1 = Lambda^3""_3 = 1$、ほかは0）で、ステップ2の$T^(0 1 2 3)$が1になることを確かめなさい。],
    [(3)　$tilde(F)^(2 3) = -E_x \/ c$を、定義から確かめなさい。],
  )
]

#exercise("s4.2", [4.2])[
  $G_(lambda mu nu) = partial_lambda F_(mu nu) + partial_mu F_(nu lambda) + partial_nu F_(lambda mu)$とおきます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$F_(mu nu) = partial_mu A_nu - partial_nu A_mu$を代入して、$G_(lambda mu nu) = 0$を示しなさい。],
    [(2)　$(lambda, mu, nu) = (1, 2, 3)$では$op("div") bold(B) = 0$、$(0, 1, 2)$ではファラデーの法則の$z$成分になることを確かめなさい。],
  )
]

#exercise("s4.3", [4.3])[
  真空中の電場$bold(E) = (0, E_0 cos(k z - omega t), 0)$と、磁場$bold(B) = (B_0 cos(k z - omega t), 0, 0)$を考えます（$k > 0$、$omega > 0$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$partial_nu F^(2 nu) = 0$と$partial_mu tilde(F)^(mu 1) = 0$から、$omega = c k$と$B_0 = -E_0 \/ c$を導きなさい。],
    [(2)　$E_0 = 30$~V/mのとき$B_0$を求め、この電磁波が進む向きを答えなさい。],
  )
]

#deepdive[
  空間を鏡に映すような反転（$x -> -x$など）では、ステップ2の$T^(0 1 2 3)$が$-1$になり、完全反対称記号の値は保たれません。

  そのため、双対テンソルは、反転で電磁場テンソルとはちがう符号の変わり方をします（空間の反転は、第57巻第3節「離散的な対称性」で扱います）。

  また、もし磁気単極子（磁荷）があれば、2つ目の式の右辺に磁荷の流れが入り、2本の式の形がそろいます。

  これまでの実験では、磁気単極子は見つかっていません。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([$partial_nu F^(mu nu) = mu_0 J^mu$を書き、成分からガウスの法則とアンペール-マクスウェルの法則を読み戻せる], [ステップ1、法則、図4.1、#study-ref("read-6")[解説例「充電しているコンデンサーの極板のあいだ」]、確認問題4.3]),
  ([完全反対称記号の値を求め、ローレンツ変換で値が変わらないことを説明できる], [定義、式を読む、ステップ2、手が止まりやすいところ、確認問題4.1]),
  ([双対テンソルを作り、残りの2本を$partial_mu tilde(F)^(mu nu) = 0$と書き、ポテンシャルから成り立つことを示せる], [ステップ3〜5、定義、よくある誤解、確認問題4.1・4.2]),
)

#nextsec([第5節　電場と磁場の変換])[
  電磁場テンソルの変わり方から、慣性系を変えたときに電場と磁場がどうまざるかを求めます。
]
]
