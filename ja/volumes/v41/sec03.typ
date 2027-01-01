#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：l = 2の状態のはしご。m = −2〜2の5~つの準位（L_z = mℏ）と、昇降演算子L_+ の係数
// ℏ√((l − m)(l + m + 1))：下から2ℏ、√6ℏ、√6ℏ、2ℏ。いちばん上でL_+ は0、いちばん下でL_− は0。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 0.72
  let ms = (-2, -1, 0, 1, 2)
  let mlab = ([$m = -2$], [$m = -1$], [$m = 0$], [$m = 1$], [$m = 2$])
  for i in range(5) {
    let m = ms.at(i)
    line((0, m * sy), (1.6, m * sy), stroke: 1.2pt + c.ink)
    content((-0.12, m * sy), anchor: "east", lab(size: 8pt)[#mlab.at(i)])
  }
  let co = ([$2 ℏ$], [$sqrt(6) ℏ$], [$sqrt(6) ℏ$], [$2 ℏ$])
  for i in range(4) {
    let m = ms.at(i)
    line((1.95, (m + 0.12) * sy), (1.95, (m + 0.88) * sy), stroke: 1.0pt + c.blue, mark: (end: ">", fill: c.blue, scale: 0.4))
    content((2.12, (m + 0.5) * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[#co.at(i)])
  }
  content((0.8, 2.25 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[ここで$hat(L)_+$は0])
  content((0.8, -2.25 * sy), anchor: "north", lab(size: 8pt, fill: c.sub)[ここで$hat(L)_-$は0])
})

// 図3.2：l = 2のベクトルの模型。長さ √6 ℏ ≈ 2.45ℏ の矢印のz成分が、2ℏ、ℏ、0、−ℏ、−2ℏ のどれかになる。
// 灰色の円弧は半径 √6。z成分の最大2ℏ は長さ √6 ℏ より小さく、矢印はz軸の向きにそろわない。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.62
  let r = calc.sqrt(6)
  line((0, -3.0 * s), (0, 3.2 * s), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0, 3.25 * s), anchor: "south", lab(size: 8pt)[$z$])
  arc((0, -r * s), start: -90deg, stop: 90deg, radius: r * s, anchor: "start", stroke: 0.6pt + c.line)
  let ms = (-2, -1, 0, 1, 2)
  let zl = ([$-2 ℏ$], [$-ℏ$], [$0$], [$ℏ$], [$2 ℏ$])
  for i in range(5) {
    let m = ms.at(i)
    let xm = calc.sqrt(6 - m * m)
    line((0, m * s), (xm * s, m * s), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
    line((0, 0), (xm * s, m * s), stroke: 1.0pt + c.blue, mark: (end: ">", fill: c.blue, scale: 0.4))
    content((-0.1, m * s), anchor: "east", lab(size: 8pt)[#zl.at(i)])
  }
  content((r * s + 0.12, 0), anchor: "west", lab(size: 8pt, fill: c.blue)[長さ$sqrt(6) ℏ$])
})

#opener(no: 3, title: [角運動量の固有値], subtitle: [交換関係だけから、大きさと$z$成分のとびとびの値を求める])

#goals(time: [70〜90分],
  [#strong[昇降演算子] $hat(L)_plus.minus$を作り、$[hat(L)_z, hat(L)_plus.minus] = plus.minus ℏ hat(L)_plus.minus$などの交換関係を導ける],
  [#strong[角運動量の固有値] $ℏ^2 l (l + 1)$と$m ℏ$（$m = -l, dots, l$）を、交換関係と、大きさの2~乗が負にならないことから導ける],
  [$hat(L)_plus.minus$をかけたときの係数を求め、$l = 1$の角運動量を行列で表せる],
)

#prereq[第2節（角運動量の交換関係）、第40巻第9節（生成消滅演算子）、第40巻第4節（演算子の行列表示、エルミート共役）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第2節で、$hat(L)^2$と$hat(L)_z$は交換し、同時固有状態で状態を区別できることを見ました。では、その固有値はどんな値でしょうか。

第40巻第9節では、調和振動子のエネルギーを、微分方程式を解かずに交換関係だけで求めました。

この節でも同じ方法を使います。$L_z$を$ℏ$ずつ上げ下げする演算子を作ると、$z$成分は大きさをこえられないので、はしごの上と下に端ができ、そこから固有値がすべて決まります。

#recall(src: [第2節、第40巻第4節・第9節])[
  - 角運動量の交換関係（第2節）：$[hat(L)_x, hat(L)_y] = ii ℏ hat(L)_z$、$[hat(L)_y, hat(L)_z] = ii ℏ hat(L)_x$、$[hat(L)_z, hat(L)_x] = ii ℏ hat(L)_y$で、$hat(L)^2$はどの成分とも交換します。
  - 生成消滅演算子（第40巻第9節）：$[hat(N), hat(a)] = -hat(a)$から、$hat(a)$は$hat(N)$の固有値を1下げます。固有値が$chevron.l nu|hat(a)^dagger hat(a)|nu chevron.r >= 0$で負になれないので、はしごの下に端$hat(a) |0 chevron.r = 0$ができました。
  - エルミート共役（第40巻第4節）：$(hat(A) + ii hat(B))^dagger = hat(A)^dagger - ii hat(B)^dagger$です。$hat(A) |psi chevron.r$のブラは$chevron.l psi|hat(A)^dagger$で、$chevron.l psi|hat(A)^dagger hat(A)|psi chevron.r$は$hat(A) |psi chevron.r$の大きさの2~乗なので、負になりません。
  - 演算子の行列表示（第40巻第4節）：正規直交基底$|1 chevron.r$、$|2 chevron.r$、… で、$hat(A)$の行列の$(i, j)$成分は$chevron.l i|hat(A)|j chevron.r$です。$j$列目には$hat(A) |j chevron.r$の成分が並び、演算子の積の行列は、行列の積です。
]

#part[昇降演算子]

#definition(title: [定義　昇降演算子])[
  角運動量の$x$成分と$y$成分から作った
  $ hat(L)_+ = hat(L)_x + ii hat(L)_y, quad hat(L)_- = hat(L)_x - ii hat(L)_y $
  を、#strong[昇降演算子]（ladder operators）と呼びます。$hat(L)_+$を上昇演算子、$hat(L)_-$を下降演算子とも呼びます。

  $hat(L)_x$、$hat(L)_y$はエルミートなので、$(hat(L)_+)^dagger = hat(L)_-$です。
]

#step(1, [昇降演算子の交換関係])[
  角運動量の交換関係から
  $ [hat(L)_z, hat(L)_plus.minus] = [hat(L)_z, hat(L)_x] plus.minus ii [hat(L)_z, hat(L)_y] = ii ℏ hat(L)_y plus.minus ii (-ii ℏ hat(L)_x) = plus.minus ℏ (hat(L)_x plus.minus ii hat(L)_y) = plus.minus ℏ hat(L)_plus.minus $
  です。$hat(L)^2$は$hat(L)_x$とも$hat(L)_y$とも交換するので、$[hat(L)^2, hat(L)_plus.minus] = 0$です。
]

#step(2, [$hat(L)^2$を昇降演算子で書く])[
  積を展開すると、交換子が余ります。
  $ hat(L)_- hat(L)_+ = (hat(L)_x - ii hat(L)_y)(hat(L)_x + ii hat(L)_y) = hat(L)_x^2 + hat(L)_y^2 + ii [hat(L)_x, hat(L)_y] = hat(L)_x^2 + hat(L)_y^2 - ℏ hat(L)_z $
  です。$hat(L)_x^2 + hat(L)_y^2 = hat(L)^2 - hat(L)_z^2$なので、$hat(L)_+ hat(L)_-$も同じように計算して
  $ hat(L)_- hat(L)_+ = hat(L)^2 - hat(L)_z^2 - ℏ hat(L)_z, quad hat(L)_+ hat(L)_- = hat(L)^2 - hat(L)_z^2 + ℏ hat(L)_z $
  です。
]

#step(3, [$z$成分を$ℏ$だけ上げ下げする])[
  $hat(L)^2$と$hat(L)_z$の同時固有状態を、単位のない数$lambda$、$mu$を使って$hat(L)^2 |lambda, mu chevron.r = lambda ℏ^2 |lambda, mu chevron.r$、$hat(L)_z |lambda, mu chevron.r = mu ℏ |lambda, mu chevron.r$と書きます。ステップ1から$hat(L)_z hat(L)_+ = hat(L)_+ hat(L)_z + ℏ hat(L)_+$なので
  $ hat(L)_z (hat(L)_+ |lambda, mu chevron.r) = (hat(L)_+ hat(L)_z + ℏ hat(L)_+) |lambda, mu chevron.r = (mu + 1) ℏ hat(L)_+ |lambda, mu chevron.r $
  です。$hat(L)_+ |lambda, mu chevron.r$は（0でなければ）$z$成分が$(mu + 1) ℏ$の固有状態です。$hat(L)^2$は$hat(L)_+$と交換するので、$lambda$は変わりません。

  同じように、$hat(L)_-$は$mu$を1下げます（図3.1）。
]

#part[はしごの両端]

#step(4, [$z$成分は大きさをこえない])[
  ここからは$|lambda, mu chevron.r$を規格化しておきます。$hat(L)_x$と$hat(L)_y$はエルミートなので、$chevron.l lambda, mu|hat(L)_x^2|lambda, mu chevron.r$は$hat(L)_x |lambda, mu chevron.r$の大きさの2~乗で、負になりません。$y$も同じなので
  $ chevron.l lambda, mu|(hat(L)^2 - hat(L)_z^2)|lambda, mu chevron.r = (lambda - mu^2) ℏ^2 >= 0 $
  です。$lambda$を決めると、$mu$は$-sqrt(lambda) <= mu <= sqrt(lambda)$の範囲にあります。$hat(L)_+$をくり返しかけると$mu$は1ずつ増え続けるので、どこかで止まる必要があります。

  止まるのは、いちばん上の状態$|lambda, mu_"上" chevron.r$で$hat(L)_+ |lambda, mu_"上" chevron.r = 0$となるときです。下も同じで、いちばん下の状態で$hat(L)_- |lambda, mu_"下" chevron.r = 0$です。
]

#step(5, [両端から固有値を決める])[
  いちばん上の状態にステップ2の1~つめの式をかけると、左辺は$hat(L)_- dot 0 = 0$なので
  $ 0 = (lambda - mu_"上"^2 - mu_"上") ℏ^2, quad lambda = mu_"上" (mu_"上" + 1) $
  です。いちばん下では、2~つめの式から$lambda = mu_"下" (mu_"下" - 1)$です。2~つを等しいとおいて整理すると
  $ (mu_"上" + mu_"下") (mu_"上" - mu_"下" + 1) = 0 $
  です。$mu_"上" >= mu_"下"$なので2~つめのかっこは正で、$mu_"下" = -mu_"上"$です。$mu_"上"$を$l$と書くと、$lambda = l (l + 1)$です。下から上へは1ずつ上がるので、$mu_"上" - mu_"下" = 2 l$は0以上の整数で、$l$は$0, 1 slash 2, 1, 3 slash 2, dots$のどれかです。
]

#theorem(title: [角運動量の固有値])[
  角運動量の交換関係を満たすエルミート演算子では、固有値は次のとおりです。
  $ hat(L)^2 : ℏ^2 l (l + 1) quad (l = 0, 1 / 2, 1, 3 / 2, dots), quad hat(L)_z : m ℏ quad (m = -l, -l + 1, dots, l) $
  $l$を決めると、$m$は$2 l + 1$~個あります。同時固有状態を$|l, m chevron.r$と書きます。$bold(r) times bold(p)$から作った角運動量（第4節で軌道角運動量と呼びます）では、第2節で$m$が整数だったので、$l$も整数$0, 1, 2, dots$です。
]

#readeq[
  - #strong[意味]：$z$成分の最大$l ℏ$は、$l > 0$なら大きさ$sqrt(l (l + 1)) ℏ$より小さいので、角運動量は$z$軸の向きにそろいきることがありません（図3.2）。$z$成分が決まっても、$x$成分と$y$成分は決まりませんが、2~乗の和$hat(L)_x^2 + hat(L)_y^2 = hat(L)^2 - hat(L)_z^2$は$(l (l + 1) - m^2) ℏ^2$に決まります。図3.2の横の向きは、$z$に垂直なこの部分の大きさで、$x$軸や$y$軸の向きではありません。
  - #strong[確かめ]：$l = 0$では$m = 0$だけで、$hat(L)^2 = 0$です。どの成分も0の状態です（第2節の例外）。
  - #strong[極端な場合]：$l$が大きいと$sqrt(l (l + 1)) approx l + 1 slash 2$で、$m = l$の矢印は$z$軸とほぼ同じ向きになります。古典の角運動量に近づきます。
]

#zu("3.1", fig31, [$l = 2$の状態のはしご。青い矢印は$hat(L)_+$で、$m$を1上げ、そのとき青で書いた係数がつく。いちばん上では$hat(L)_+$をかけると0、いちばん下では$hat(L)_-$をかけると0になる。])

#step(6, [係数を求める])[
  $hat(L)_+ |l, m chevron.r$は$|l, m + 1 chevron.r$の数倍です。その大きさの2~乗は、ステップ2の式から
  $ chevron.l l, m|hat(L)_- hat(L)_+|l, m chevron.r = (l (l + 1) - m^2 - m) ℏ^2 = (l - m)(l + m + 1) ℏ^2 $
  です。係数を正の実数にそろえると
  $ hat(L)_plus.minus |l, m chevron.r = ℏ sqrt((l minus.plus m)(l plus.minus m + 1)) |l, m plus.minus 1 chevron.r $
  です（下の符号の式は、$hat(L)_+ hat(L)_-$の式から同じように出ます）。$m = l$で$hat(L)_+$の係数が、$m = -l$で$hat(L)_-$の係数が0になり、はしごの両端と合っています。
]

#zu("3.2", fig32, [$l = 2$のベクトルの模型。長さ$sqrt(6) ℏ approx 2.45 ℏ$の矢印の$z$成分が、$2 ℏ$、$ℏ$、$0$、$-ℏ$、$-2 ℏ$のどれかになる。$z$成分の最大$2 ℏ$は長さより小さい。])

#example("read-3",split:false,title: [$l = 1$の角運動量の行列])[
  $l = 1$の3~つの状態を$|1, 1 chevron.r$、$|1, 0 chevron.r$、$|1, -1 chevron.r$の順に並べます。$hat(L)_z$の行列は対角に$ℏ$、$0$、$-ℏ$が並びます。

  ステップ6から$hat(L)_+ |1, 0 chevron.r = sqrt(2) ℏ |1, 1 chevron.r$、$hat(L)_+ |1, -1 chevron.r = sqrt(2) ℏ |1, 0 chevron.r$なので、$hat(L)_x = (hat(L)_+ + hat(L)_-) slash 2$の行列は
  $ L_x = ℏ / sqrt(2) mat(0, 1, 0; 1, 0, 1; 0, 1, 0) $
  です。$L_x$の固有値を$mu ℏ$とおくと、固有方程式$det(L_x - mu ℏ I) = 0$は$-mu^3 + mu = 0$で、固有値は$ℏ$、$0$、$-ℏ$です。

  $x$成分を測っても、$z$成分と同じ3~つの値が出ます。空間には特別な向きがないからです。また、$L_x^2 + L_y^2 + L_z^2$を計算すると、対角に$2 ℏ^2$が並び、$l (l + 1) ℏ^2 = 2 ℏ^2$と合います（確認問題3.1）。
]

#stuck[
  #qa(
    [$m = l$の状態でも、角運動量の向きが$z$軸からずれているのはなぜですか。],
    [$z$成分が$l ℏ$に決まっても、$x$成分と$y$成分は決まりません。2~乗の期待値の和は$(l (l + 1) - l^2) ℏ^2 = l ℏ^2$で、0になりません。3~つの成分が同時に決まらないことが、ずれとして現れています（確認問題3.2）。],
  )
]

#misread[
  「角運動量の大きさは$l ℏ$だ」は誤りです。$hat(L)^2$の固有値は$l (l + 1) ℏ^2$で、大きさは$sqrt(l (l + 1)) ℏ$です。$l ℏ$は、$z$成分のいちばん大きい値です。
]

#summary[昇降演算子$hat(L)_plus.minus$は$z$成分を$ℏ$ずつ上げ下げし、はしごには上と下の端があります。\ 固有値は$ℏ^2 l (l + 1)$と$m ℏ$（$m = -l, dots, l$）で、軌道角運動量では$l$は整数です。]

#exercise("E3-0", [昇降演算子から元の状態を知る],kind:[例題])[
規格化した軌道角運動量の同時固有状態$psi$に、$hat(L)_plus.minus=hat(L)_x plus.minus ii hat(L)_y$を作用させます。$hat(L)_+ psi$と$hat(L)_- psi$のノルム、つまり状態ベクトルの長さをそれぞれ2乗すると、順に$4 ℏ^2$、$6 ℏ^2$です。

元の状態の$l,m$を求め、上端まであと何回上げられるか答えてください。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  昇降演算子と$l = 1$の行列を確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$[hat(L)_+, hat(L)_-] = 2 ℏ hat(L)_z$を示しなさい。],
    [(2)　$l = 1$で$hat(L)_y = (hat(L)_+ - hat(L)_-) slash (2 ii)$の行列を作り、固有値が$ℏ$、$0$、$-ℏ$になることを示しなさい。],
    [(3)　基底を$m=1,0,-1$の順に並べ、昇降演算子から$L_x$を作り、$L_z$と(2)の行列を使って$L_x L_y - L_y L_x = ii ℏ L_z$と$L_x^2 + L_y^2 + L_z^2 = 2 ℏ^2 I$を確かめなさい。],
  )
]

#exercise("s3.2", [3.2])[
  状態$|l, m chevron.r$での、$x$成分と$y$成分の広がりを調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$chevron.l L_x chevron.r = 0$と、$chevron.l L_x^2 chevron.r = chevron.l L_y^2 chevron.r = (ℏ^2 slash 2)(l (l + 1) - m^2)$を示しなさい。],
    [(2)　$sigma_(L_x) sigma_(L_y)$を求め、不確定性関係$sigma_(L_x) sigma_(L_y) >= (ℏ slash 2) |chevron.l L_z chevron.r|$の等号が$m = plus.minus l$で成り立つことを示しなさい。],
    [(3)　$m = l$の状態の、ベクトルの模型での$z$軸からの角$theta$（$cos theta = l slash sqrt(l (l + 1))$）を、$l = 1$と$l = 100$で求めなさい。],
  )
]

#exercise("s3.3", [3.3])[
  はしごの係数と、$l$が半整数の場合を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$l = 3 slash 2$で、$hat(L)_+$の係数を$m = -3 slash 2$から$m = 1 slash 2$まで求めなさい。],
    [(2)　$(hat(L)_+)^3 |3 slash 2, -3 slash 2 chevron.r$を$|3 slash 2, 3 slash 2 chevron.r$で表し、$(hat(L)_+)^4 |3 slash 2, -3 slash 2 chevron.r = 0$を説明しなさい。],
    [(3)　交換関係から許される$l=1 slash 2$を考えます。$m=1 slash 2,-1 slash 2$の正規直交した状態を順に$u,v$とします。昇降演算子の係数を正にとり、$hat(L)_x$を$u,v$に作用させて、和と差が固有値$plus.minus ℏ slash 2$に対応することを示しなさい。],
  )
]

#deepdive[
  $l$が半整数なら、はしごのどの段にも$m=0$はありません。

  一方、位置と運動量で表す角運動量では、波動関数が方位角について周期$2 pi$をもつ必要があります。第4節では、この条件が$l$をどう制限するか確かめます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([昇降演算子を作り、その交換関係と$hat(L)^2$との関係を導ける], [定義（昇降演算子）、ステップ1〜3、確認問題3.1]),
  ([角運動量の固有値を、はしごの両端から導ける], [ステップ4・5、定理、式を読む、図3.1・3.2、手が止まりやすいところ、よくある誤解、確認問題3.2]),
  ([昇降演算子の係数を求め、$l = 1$の行列を作れる], [ステップ6、#study-ref("read-3")[解説例「$l = 1$の角運動量の行列」]、確認問題3.1・3.3]),
)

#nextsec([第4節　軌道角運動量の固有関数])[
  $hat(L)^2$と$hat(L)_z$の同時固有状態を、球座標の関数として求めます。第27巻の球面調和関数が、その答えです。
]
]
