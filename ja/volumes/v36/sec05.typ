#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：2原子分子のエネルギーの式にある2乗の項。左：重心の並進（3~つの向き）、中：分子の軸に垂直な2~つの軸（縦の破線と、紙面に垂直な軸）のまわりの回転、
// 右：原子どうしの振動（運動と、ばねのポテンシャルエネルギーの2~つ）。分子の軸は横向き。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let mol(cx, cy) = {
    line((cx - 0.45, cy), (cx + 0.45, cy), stroke: 1.2pt + c.sub)
    circle((cx - 0.45, cy), radius: 0.22, fill: c.blue-l, stroke: 0.8pt + c.blue)
    circle((cx + 0.45, cy), radius: 0.22, fill: c.blue-l, stroke: 0.8pt + c.blue)
  }
  // 並進
  mol(1.0, 1.0)
  for (dx, dy) in ((0.95, 0), (0, 0.95), (-0.55, -0.55)) {
    line((1.0, 1.0), (1.0 + dx, 1.0 + dy), stroke: 0.9pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.5))
  }
  content((1.0, -0.15), anchor: "north", lab(size: 8pt)[並進：3~項])
  // 回転
  line((4.2, 0.2), (4.2, 1.9), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  mol(4.2, 1.0)
  arc((4.2, 1.68), start: 200deg, stop: 500deg, radius: (0.32, 0.1), anchor: "origin", stroke: 0.9pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.4))
  arc((4.2, 1.0), start: 20deg, stop: 62deg, radius: 0.78, anchor: "origin", stroke: 0.9pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.4))
  arc((4.2, 1.0), start: 200deg, stop: 242deg, radius: 0.78, anchor: "origin", stroke: 0.9pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.4))
  content((4.2, -0.15), anchor: "north", lab(size: 8pt)[回転：2~項])
  // 振動
  line((6.95, 1.0), (7.85, 1.0), stroke: 1.0pt + c.sub)
  for k in range(0, 6) {
    let x0 = 7.05 + k * 0.13
    line((x0, 1.0), (x0 + 0.065, 1.13), (x0 + 0.13, 1.0), stroke: 0.7pt + c.green)
  }
  circle((6.95, 1.0), radius: 0.22, fill: c.blue-l, stroke: 0.8pt + c.blue)
  circle((7.85, 1.0), radius: 0.22, fill: c.blue-l, stroke: 0.8pt + c.blue)
  line((6.6, 1.45), (6.1, 1.45), stroke: 0.9pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.5))
  line((8.2, 1.45), (8.7, 1.45), stroke: 0.9pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.5))
  content((7.4, -0.15), anchor: "north", lab(size: 8pt)[振動：2~項（運動と位置）])
})

#opener(no: 5, title: [等分配則], subtitle: [エネルギーの式にある2乗の項1~つごとに、平均$k_"B" T slash 2$が分けられる])

#goals(time: [70〜90~分],
  [エネルギーの中の2乗の項1~つが、平均$k_"B" T slash 2$のエネルギーをもつこと（#strong[等分配則]）を、ガウス積分と積分記号下の微分で導ける],
  [古典的な#strong[調和振動子の分配関数]を求め、平均のエネルギーが$k_"B" T$になることを示せる],
  [気体の分子、固体の原子、回転する分子で、2乗の項の数を数えて、平均のエネルギーを予言できる],
)

#prereq[第2・3節（分配関数が積に分かれること、理想気体の分配関数）、第10巻第6・7節（積分記号下の微分、ガウス積分）、第35巻第3節（単振動の相空間での状態数）]

#part[なぜこれが必要？]

第3節では、単原子の理想気体の平均のエネルギーが$(3 slash 2) N k_"B" T$になりました。原子1~つあたり$(3 slash 2) k_"B" T$で、これは運動エネルギーの3~つの成分$p_x^2 slash (2 m)$、$p_y^2 slash (2 m)$、$p_z^2 slash (2 m)$に、$k_"B" T slash 2$ずつ分けられた形をしています。

第35巻第5節では、単振動1~つあたり$k_"B" T$でした。

これは偶然ではありません。この節では、古典的な系では、エネルギーの中の2乗の項1~つごとに、平均$k_"B" T slash 2$が分けられることを示します。

この法則を使うと、分配関数を最後まで計算しなくても、項の数を数えるだけで平均のエネルギーと熱容量が予言できます。

#recall(src: [第2・3節、第10巻第6・7節、第35巻第3節])[
  - 分配関数が積に分かれること（第2・3節）：エネルギーが互いに独立な部分の和なら、分配関数はそれぞれの部分の積です。古典的な系では、相空間の積分を、座標と運動量の組1~つごとに$h$で割ります。
  - ガウス積分（第10巻第7節）：$a > 0$のとき、$integral_(-infinity)^infinity ee^(-a x^2) dif x = sqrt(pi slash a)$です。
  - 積分記号下の微分（第10巻第6節）：被積分関数がなめらかで、積分がよく収束していれば、パラメータでの微分と積分の順序を入れかえられます。
  - 単振動の状態数（第35巻第3節）：エネルギーが$E$以下の状態数は、楕円の面積を$h$で割って$Omega(E) = 2 pi E slash (h omega)$でした。
]

#part[2乗の項1~つの平均]

#step(1, [1~つの変数だけ取り出す])[
  系のエネルギーが、ある変数$x$（座標でも運動量でもよい）の2乗の項と、それ以外の変数だけによる部分$H'$の和
  $ H = a x^2 + H' quad (a > 0) $
  だとします。$x$は$-infinity$から$infinity$までの値をとるとします。第1節ステップ5から、確率は$ee^(-beta H) = ee^(-beta a x^2) ee^(-beta H')$に比例するので、$a x^2$の平均は
  $ chevron.l a x^2 chevron.r = (integral a x^2 ee^(-beta a x^2) dif x integral ee^(-beta H') dif Gamma') / (integral ee^(-beta a x^2) dif x integral ee^(-beta H') dif Gamma') = (integral a x^2 ee^(-beta a x^2) dif x) / (integral ee^(-beta a x^2) dif x) $
  です（$dif Gamma'$は$x$以外の変数の積分です）。$x$以外の部分は、分子と分母で打ち消し合います。
]

#step(2, [ガウス積分を微分する])[
  分母を$I(beta) = integral_(-infinity)^infinity ee^(-beta a x^2) dif x = sqrt(pi slash (beta a))$とおきます。積分記号下の微分で、$I$を$beta$で微分すると、被積分関数に$-a x^2$がかかるので、分子は$-upright(d) I slash upright(d) beta$です。
  $ chevron.l a x^2 chevron.r = -1 / I (dif I) / (dif beta) = -(dif ln I) / (dif beta) = -(dif) / (dif beta) (-1 / 2 ln beta + med "定数") = 1 / (2 beta) $
  です。$a$がいくつでも、結果は同じ$k_"B" T slash 2$です。
]

#theorem(title: [等分配則])[
  古典的な系で、エネルギーが、$-infinity$から$infinity$までの値をとる変数$x$の2乗の項$a x^2$（$a > 0$）と、$x$によらない部分との和になっているとき、その項の平均は
  $ chevron.l a x^2 chevron.r = 1 / 2 k_"B" T $
  です。別々の変数の2乗の項が$f$~個あれば、その平均の和は$(f slash 2) k_"B" T$です。これを#strong[等分配則]（equipartition theorem）と呼びます。
]

#readeq[
  - #strong[意味]：係数$a$（質量やばねの強さ）によらず、どの2乗の項も同じ$k_"B" T slash 2$を受け取ります。重い原子も軽い原子も、平均の運動エネルギーは同じです。
  - #strong[確かめ]：単原子の気体では、運動量の3~つの成分で3~項なので$(3 slash 2) k_"B" T$で、第3節と一致します。
  - #strong[条件]：エネルギーの式が2乗の項の和になっていること、変数が限りなく広い範囲をとること、古典的に扱えること（第6節）の3~つが必要です。箱の中の位置のように、エネルギーに出てこない変数は、エネルギーを受け取りません。
]

#part[調和振動子]

#step(3, [調和振動子の分配関数])[
  質量$m$、角振動数$omega$の調和振動子のエネルギーは$H = p^2 slash (2 m) + m omega^2 q^2 slash 2$です。1~次元なので、分配関数は、2~つのガウス積分の積を$h$で割って
  $ z = 1 / h integral ee^(-beta p^2 slash (2 m)) dif p integral ee^(-beta m omega^2 q^2 slash 2) dif q = 1 / h sqrt((2 pi m) / beta) sqrt((2 pi) / (beta m omega^2)) = (2 pi) / (beta h omega) $
  です。
]

#definition(title: [定義　調和振動子の分配関数])[
  古典的な1~次元の調和振動子の分配関数
  $ z = (2 pi k_"B" T) / (h omega) $
  を、#strong[調和振動子の分配関数]（partition function of a harmonic oscillator）と呼びます。

  平均のエネルギーは$chevron.l E chevron.r = -partial ln z slash partial beta = 1 slash beta = k_"B" T$です。
]

#readeq[
  - #strong[意味]：運動エネルギーとポテンシャルエネルギー（ばねのエネルギー）の2~つの2乗の項に、$k_"B" T slash 2$ずつで、合わせて$k_"B" T$です。第35巻第5節の「単振動1~つあたり$k_"B" T$」と同じです。
  - #strong[確かめ]：第35巻第3節の状態数$Omega(E) = 2 pi E slash (h omega)$を使い、ボルツマン因子をかけた$integral_0^infinity ee^(-beta E) dif Omega$を計算しても、同じ$z$になります。
  - #strong[単位]：$h omega$はエネルギーなので、$z$は単位のない数です。
]

#example("read-5",split:false,title: [原子間力顕微鏡のカンチレバーのゆれ])[
  原子間力顕微鏡では、ばね定数$k$の細い板（カンチレバー）の先のたわみ$x$で、試料の表面をなぞります。

  たわみのエネルギーは$k x^2 slash 2$で、2乗の項です。温度300~Kで、何もしなくても、等分配則から$chevron.l k x^2 slash 2 chevron.r = k_"B" T slash 2$なので
  $ sqrt(chevron.l x^2 chevron.r) = sqrt((k_"B" T) / k) = sqrt((1.381 times 10^(-23) times 300) / 0.10) "m" approx 2.0 times 10^(-10) "m" $
  です（$k = 0.10$~N/m）。原子1~つほどの大きさのゆれです。実際の実験では、逆にこのゆれの大きさを測って、ばね定数$k$を決めます。
]

#part[2乗の項を数える]

#step(4, [いろいろな系の平均のエネルギー])[
  等分配則を使うと、2乗の項の数$f$を数えるだけで、分子や原子1~つあたりの平均のエネルギー$(f slash 2) k_"B" T$が予言できます。
  - #strong[単原子の気体]：重心の運動の3~項で、$(3 slash 2) k_"B" T$です。
  - #strong[固体の原子]：つり合いの位置のまわりで、3~つの向きに振動します。向きごとに運動と位置の2~項なので6~項で、$3 k_"B" T$です。
  - #strong[2~原子分子の気体]：重心の運動の3~項に、分子の軸に垂直な2~つの軸のまわりの回転の運動エネルギー2~項を足して5~項で、$(5 slash 2) k_"B" T$です。原子どうしの振動（運動と位置の2~項）も入れると7~項で、$(7 slash 2) k_"B" T$です（図5.1）。
  軸のまわりの回転を考えないのは、原子を点とみなすと、その回転の慣性モーメントが0で、エネルギーの項にならないからです。

  3~原子の分子の座標9~つは、重心に3~つ、向きに2~つ（一直線の二酸化炭素）か3~つ（曲がった水）、振動に残りの4~つか3~つが分かれるので、二酸化炭素は$3 + 2 + 4 times 2 = 13$項、水は$3 + 3 + 3 times 2 = 12$項です。予言が実際の比熱と合うかは、第6節で調べます。
]

#zu("5.1", fig51, [2~原子分子のエネルギーの式にある2乗の項。重心の並進（3~項）、分子の軸に垂直な2~つの軸（縦の破線と、紙面に垂直な軸）のまわりの回転（2~項）、原子どうしの振動（運動と位置の2~項）。])

#stuck[
  #qa(
    [2乗でない項、たとえば$a abs(x)$や$a x^4$では、どうなりますか。],
    [平均は$k_"B" T slash 2$ではありません。確認問題5.2のとおり、$abs(x)$の$n$乗に比例する項の平均は$k_"B" T slash n$で、$x >= 0$だけでも同じです。高さ$z >= 0$の重力のポテンシャルエネルギー（$n = 1$）の平均$k_"B" T$は、その例です（確認問題3.1）。],
  )
]

#misread[
  「重い分子ほど、たくさんの運動エネルギーをもつ」は誤りです。同じ温度では、重心の運動のエネルギーの平均は、質量によらず$(3 slash 2) k_"B" T$です。

  重い分子は、その分だけゆっくり動きます（$chevron.l v^2 chevron.r = 3 k_"B" T slash m$）。
]

#summary[古典的な系では、エネルギーの式にある2乗の項1~つが平均$k_"B" T slash 2$をもちます（等分配則）。\ 調和振動子は2~項で$k_"B" T$、2~原子分子の気体は5~項か7~項です。]

#part[確認問題]

#exercise("s5.1", [5.1])[
  固体の中の原子1~つを、質量$m$、角振動数$omega$の3~次元の調和振動子とみなします。エネルギーは$abs(bold(p))^2 slash (2 m) + m omega^2 abs(bold(r))^2 slash 2$です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　分配関数を求め、平均のエネルギーと熱容量を求めなさい。],
    [(2)　銅の原子（質量$1.055 times 10^(-25)$~kg）で$omega = 3.0 times 10^13$~rad/s、温度300~Kのとき、つり合いの位置からの1~つの向きのずれの2乗の平均の平方根を求め、原子の間隔0.26~nmとくらべなさい。],
  )
]

#exercise("s5.2", [5.2])[
  エネルギーの中に$a abs(x)^n$（$a > 0$、$n > 0$）の項があり、$x$は$-infinity$から$infinity$までの値をとるとします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$x = beta^(-1 slash n) u$とおいて、$integral ee^(-beta a abs(x)^n) dif x$が$beta^(-1 slash n)$に比例することを示し、$chevron.l a abs(x)^n chevron.r = k_"B" T slash n$を導きなさい。],
    [(2)　ポテンシャルエネルギーが$a x^4$の振動子（1~次元）の平均のエネルギーを求めなさい。],
  )
]

#exercise("s5.3", [5.3])[
  ねじれの定数$kappa = 1.0 times 10^(-15)$~N·mの細い糸で、小さな鏡をつるします。ねじれの角$theta$のエネルギーは$kappa theta^2 slash 2$です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　300~Kで、$theta$の2乗の平均の平方根を求めなさい。],
    [(2)　鏡で反射させた光を1.0~m先の目盛りに当てると、光の点のずれの2乗の平均の平方根はどれくらいですか。鏡が角$theta$だけ回ると、反射光の向きは$2 theta$だけ変わります。],
  )
]

#deepdive[
  等分配則は$chevron.l x (partial H slash partial x) chevron.r = k_"B" T$という形にも書け、星の中のガスの圧力と重力のつり合いを調べるビリアル定理の出発点になります（第58巻第3節「ビリアル定理」）。

  振動や回転のエネルギーがとびとびになると熱容量がどうなるかは、第6節で簡単な模型で見たあと、第45巻第10節「分子の比熱」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([2乗の項1~つの平均が$k_"B" T slash 2$であることを導ける], [ステップ1・2、定理、式を読む、確認問題5.2]),
  ([調和振動子の分配関数を求め、平均のエネルギーが$k_"B" T$になることを示せる], [ステップ3、定義、式を読む、#study-ref("read-5")[解説例「原子間力顕微鏡のカンチレバーのゆれ」]、確認問題5.1・5.3]),
  ([2乗の項の数を数えて、いろいろな系の平均のエネルギーを予言できる], [ステップ4、図5.1、よくある誤解、確認問題5.1]),
)

#nextsec([第6節　比熱])[
  等分配則の予言する比熱を実験とくらべ、合うところと合わないところを調べます。
]
]
