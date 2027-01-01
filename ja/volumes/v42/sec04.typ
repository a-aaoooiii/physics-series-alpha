#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：2つのスピンの状態の係数 c_ij を、行に粒子1、列に粒子2をとって並べた表。
// 左は積の形の状態 (|↑⟩+|↓⟩)/√2 ⊗ (|↑⟩+|↓⟩)/√2（すべて 1/2。行どうしが比例）、
// 右は積の形に書けない状態 (|↑↓⟩ − |↓↑⟩)/√2（行どうしが比例しない）。セルの濃さは |c_ij|²。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let cell = 1.1
  let grid2(ox, vals, title) = {
    for i in range(2) {
      for j in range(2) {
        let (v, t) = vals.at(i).at(j)
        let x = ox + j * cell
        let y = -i * cell
        rect((x, y), (x + cell, y + cell), fill: color.mix((c.blue, v * 100%), (white, (1 - v) * 100%)), stroke: 0.5pt + c.sub)
        content((x + cell / 2, y + cell / 2), lab(size: 8pt, fill: if v > 0.6 { white } else { c.ink })[#t])
      }
    }
    content((ox - 0.08, cell / 2), anchor: "east", lab(size: 8pt)[$arrow.t$])
    content((ox - 0.08, -cell / 2), anchor: "east", lab(size: 8pt)[$arrow.b$])
    content((ox + cell / 2, cell + 0.05), anchor: "south", lab(size: 8pt)[$arrow.t$])
    content((ox + 1.5 * cell, cell + 0.05), anchor: "south", lab(size: 8pt)[$arrow.b$])
    content((ox + cell, cell + 0.42), anchor: "south", lab(size: 8pt)[粒子2])
    content((ox + cell, -cell - 0.15), anchor: "north", lab(size: 8pt)[#title])
  }
  grid2(1.0, (((0.5, [$1 slash 2$]), (0.5, [$1 slash 2$])), ((0.5, [$1 slash 2$]), (0.5, [$1 slash 2$]))), [積の形])
  grid2(4.9, (((0.0, [$0$]), (1.0, [$1 slash sqrt(2)$])), ((1.0, [$-1 slash sqrt(2)$]), (0.0, [$0$]))), [積の形に書けない])
  content((0.6, 0), anchor: "east", lab(size: 8pt)[粒子1])
})

// 図4.2：幅 L の井戸の中の、区別できる2つの粒子の確率密度を、(x_1, x_2) の正方形の上の濃さで表す。
// 左は積の形の φ_1 (x_1)φ_2 (x_2)、右は (φ_1 (x_1)φ_2 (x_2) + φ_2 (x_1)φ_1 (x_2))/√2。どちらもエネルギー 5E_1。
// 正方形を 24×24 のます目に分け、ますの中心での |ψ|² を、いちばん大きな値で割った濃さで塗る。点線は x = L/2。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 2.6
  let n = 24
  let p1(x) = calc.sin(calc.pi * x)
  let p2(x) = calc.sin(2 * calc.pi * x)
  let panel(ox, f, fmax, title) = {
    for i in range(n) {
      for j in range(n) {
        let x1 = (i + 0.5) / n
        let x2 = (j + 0.5) / n
        let v = f(x1, x2) / fmax
        rect((ox + i * S / n, j * S / n), (ox + (i + 1) * S / n, (j + 1) * S / n), fill: color.mix((c.blue, v * 100%), (white, (1 - v) * 100%)), stroke: none)
      }
    }
    rect((ox, 0), (ox + S, S), stroke: 0.6pt + c.sub)
    line((ox + S / 2, 0), (ox + S / 2, S), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    line((ox, S / 2), (ox + S, S / 2), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    content((ox + S / 2, -0.08), anchor: "north", lab(size: 8pt)[$x_1$])
    content((ox - 0.08, S / 2), anchor: "east", lab(size: 8pt)[$x_2$])
    content((ox + S / 2, S + 0.08), anchor: "south", lab(size: 8pt)[#title])
  }
  let fA(x1, x2) = calc.pow(p1(x1) * p2(x2), 2)
  let fB(x1, x2) = calc.pow(p1(x1) * p2(x2) + p2(x1) * p1(x2), 2) / 2
  panel(0.4, fA, 1.0, [積の形])
  panel(3.9, fB, 1.19, [積の形に書けない])
})

#opener(no: 4, title: [2粒子の状態], subtitle: [2~つの粒子をいっしょに表す状態の空間を、テンソル積で作る])

#goals(time: [70〜90分],
  [2~つのベクトル空間の#strong[テンソル積]を作り、基底と次元を答えられる],
  [#strong[2粒子系]の状態に、片方の粒子だけにはたらく演算子をほどこせる],
  [積の形に書ける状態と書けない状態を見分け、測定の結果の相関を求められる],
)

#prereq[第2節（スピン状態）、第8巻第3〜#box[5節]（ベクトル空間、基底と次元、行列式）、第40巻第2・#box[3節]（測定の公理、ディラック記法）、第38巻第7節（無限井戸）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

これまでは、粒子が1~つの問題を考えてきました。しかし、水素原子の電子と陽子、ヘリウム原子の2~つの電子、2~つの原子核のスピンのように、粒子が2~つ以上ある系はどこにでもあります。

2~つのスピンを合わせた状態は、どんなベクトル空間で表せばよいでしょう。この節では、1~つずつの粒子の状態の空間から、2~つの粒子の状態の空間を作る方法を学びます。

次の節からの、角運動量の足し算と、量子力学に特有の相関の土台になります。

#recall(src: [第2節、第8巻第3〜#box[5節]、第38巻第7節、第40巻第2・#box[3節]])[
  - ベクトル空間（第8巻第3〜#box[5節]）：足し算と数倍ができる集まりです。1次独立なベクトルの組で、すべてのベクトルを1~通りに書けるものが基底で、基底のベクトルの数が次元です。2行2列の行列の行列式は$a d - b c$で、0になるのは行どうしが比例するときです。
  - スピン状態（第2節）：$a lr(|arrow.t chevron.r) + b lr(|arrow.b chevron.r)$で、2~次元の複素ベクトル空間のベクトルです。
  - 測定の公理（第40巻第2・#box[3節]）：観測量の固有ベクトルの正規直交基底で$|psi chevron.r = sum c_n |n chevron.r$（$c_n = chevron.l n|psi chevron.r$）なら、値$a$の出る確率は、固有値$a$の項の$|c_n|^2$の和です。測った直後は、その項だけが（規格化し直して）残ります。
  - 無限井戸（第38巻第7節）：幅$L$の井戸の固有関数は$phi_n (x) = sqrt(2 slash L) sin (n pi x slash L)$で、エネルギーは$n^2 E_1$です。
]

#part[テンソル積]

#step(1, [2~つのスピンの基底])[
  1~つ目のスピン（粒子1）と2~つ目のスピン（粒子2）の基底は、それぞれ$arrow.t$と$arrow.b$です。組み合わせは$arrow.t arrow.t$、$arrow.t arrow.b$、$arrow.b arrow.t$、$arrow.b arrow.b$の4~通りで、「粒子1が$arrow.t$で粒子2が$arrow.b$」の状態を$lr(|arrow.t chevron.r) times.o lr(|arrow.b chevron.r)$、短く$lr(|arrow.t arrow.b chevron.r)$と書きます。量子力学では、この4~つの重ね合わせ
  $ |Psi chevron.r = c_(arrow.t arrow.t) lr(|arrow.t arrow.t chevron.r) + c_(arrow.t arrow.b) lr(|arrow.t arrow.b chevron.r) + c_(arrow.b arrow.t) lr(|arrow.b arrow.t chevron.r) + c_(arrow.b arrow.b) lr(|arrow.b arrow.b chevron.r) $
  もすべて、2~つのスピンの状態になります。2~つのスピンの状態の空間は、4~次元です。
]

#definition(title: [定義　テンソル積])[
  基底$|i chevron.r$（$i = 1, dots, m$）のベクトル空間$V$と、基底$|j chevron.r$（$j = 1, dots, n$）のベクトル空間$W$から、$m n$~個の$|i chevron.r times.o |j chevron.r$を基底とするベクトル空間を作ります。

  これを$V$と$W$の#strong[テンソル積]（tensor product）と呼び、$V times.o W$と書きます。

  $|a chevron.r = sum a_i |i chevron.r$、$|b chevron.r = sum b_j |j chevron.r$には
  $ |a chevron.r times.o |b chevron.r = sum_(i, j) a_i b_j |i chevron.r times.o |j chevron.r $
  を対応させ、内積は$chevron.l a times.o b|c times.o d chevron.r = chevron.l a|c chevron.r chevron.l b|d chevron.r$と決めます。
]

#readeq[
  - #strong[次元]：次元は足し算ではなく、かけ算$m n$になります。スピン$N$~個では$2^N$~次元で、粒子の数とともにとても速く大きくなります。
  - #strong[数の動かし方]：$(lambda |a chevron.r) times.o |b chevron.r = |a chevron.r times.o (lambda |b chevron.r) = lambda (|a chevron.r times.o |b chevron.r)$で、足し算については分配法則が成り立ちます。
  - #strong[順番]：$|a chevron.r times.o |b chevron.r$は、粒子1が$|a chevron.r$、粒子2が$|b chevron.r$という意味です。$lr(|arrow.t arrow.b chevron.r)$と$lr(|arrow.b arrow.t chevron.r)$は別の状態で、直交します。
]

#definition(title: [定義　2粒子系])[
  2~つの粒子からなる系を#strong[2粒子系]（two-particle system）と呼びます。

  その状態は、粒子1の状態の空間と粒子2の状態の空間のテンソル積のベクトルで表します。波動関数では、1粒子の基底の関数の積$phi_m (x_1) phi_n (x_2)$が基底になり、その重ね合わせ$psi(x_1, x_2)$は2~つの座標の関数です。

  $|psi(x_1, x_2)|^2 dif x_1 dif x_2$が、粒子1を$x_1$のそばの$dif x_1$に、粒子2を$x_2$のそばの$dif x_2$に見つける確率です。
]

#step(2, [成分の並べ方])[
  基底を$lr(|arrow.t arrow.t chevron.r)$、$lr(|arrow.t arrow.b chevron.r)$、$lr(|arrow.b arrow.t chevron.r)$、$lr(|arrow.b arrow.b chevron.r)$の順に並べると、$(a_1 lr(|arrow.t chevron.r) + a_2 lr(|arrow.b chevron.r)) times.o (b_1 lr(|arrow.t chevron.r) + b_2 lr(|arrow.b chevron.r))$の成分は
  $ mat(a_1; a_2) times.o mat(b_1; b_2) = mat(a_1 b_1; a_1 b_2; a_2 b_1; a_2 b_2) $
  です。粒子1の成分ごとに、粒子2の列をまるごと数倍して並べます。
]

#part[片方にはたらく演算子]

#step(3, [粒子1だけにはたらく演算子])[
  粒子1の演算子$hat(A)$を2粒子系にはたらかせるときは、粒子2には何もしない演算子$hat(1)$と組にして、$(hat(A) times.o hat(1))(|a chevron.r times.o |b chevron.r) = (hat(A) |a chevron.r) times.o |b chevron.r$と決め、重ね合わせには1~つずつ当てます。

  たとえば粒子1のスピンの$z$成分は$hat(S)_(1 z) = hat(S)_z times.o hat(1)$、粒子2では$hat(S)_(2 z) = hat(1) times.o hat(S)_z$です。粒子1の演算子と粒子2の演算子は、違う側にはたらくので交換します。

  全体のスピンの$z$成分$hat(S)_(1 z) + hat(S)_(2 z)$は、4~つの基底に$ℏ$、$0$、$0$、$-ℏ$をかけます。
]

#step(4, [片方の粒子だけを測る])[
  $hat(S)_(1 z)$の固有値$ℏ slash 2$の固有ベクトルは$lr(|arrow.t arrow.t chevron.r)$、$lr(|arrow.t arrow.b chevron.r)$です。測定の公理から、粒子1を測って$ℏ slash 2$が出る確率は
  $ P_1 (arrow.t) = |c_(arrow.t arrow.t)|^2 + |c_(arrow.t arrow.b)|^2 $
  で、測った直後の状態は$(c_(arrow.t arrow.t) lr(|arrow.t arrow.t chevron.r) + c_(arrow.t arrow.b) lr(|arrow.t arrow.b chevron.r)) slash sqrt(P_1 (arrow.t))$です。粒子2の状態の割合は、測る前の$c_(arrow.t arrow.t) : c_(arrow.t arrow.b)$のまま残ります。
]

#part[積の形の状態]

#step(5, [積の形かどうかを見分ける])[
  係数を、行が粒子1、列が粒子2の表に並べます（図4.1）。積の形$|a chevron.r times.o |b chevron.r$では$c_(i j) = a_i b_j$なので、2~つの行は比例し、行列式$c_(arrow.t arrow.t) c_(arrow.b arrow.b) - c_(arrow.t arrow.b) c_(arrow.b arrow.t)$は0です。

  反対に、行列式が0なら行どうしが比例するので、$c_(i j) = a_i b_j$と書けます。積の形では、ステップ4で粒子1を測っても、残る粒子2の状態は$|b chevron.r$のままで、粒子1の結果によりません。
]

#theorem(title: [積の形に書ける条件])[
  2~つのスピンの状態$sum c_(i j) |i j chevron.r$が、$|a chevron.r times.o |b chevron.r$の形に書けるのは
  $ c_(arrow.t arrow.t) c_(arrow.b arrow.b) - c_(arrow.t arrow.b) c_(arrow.b arrow.t) = 0 $
  のとき、そしてそのときに限ります。
]

#readeq[
  - #strong[意味]：積の形の状態では、粒子1と粒子2はそれぞれ決まった状態にあり、片方を測っても、もう片方の確率は変わりません。
  - #strong[積の形に書けない例]：$(lr(|arrow.t arrow.b chevron.r) - lr(|arrow.b arrow.t chevron.r)) slash sqrt(2)$では、行列式が$1 slash 2$で、0ではありません。粒子1を測ると$arrow.t$と$arrow.b$が$1 slash 2$ずつ出ますが、$arrow.t$が出れば、残る状態は$lr(|arrow.t arrow.b chevron.r)$で、粒子2はかならず$arrow.b$です。2~つの結果には、決まった相関があります。
]

#zu("4.1", fig41, [2~つのスピンの状態の係数を、行に粒子1、列に粒子2をとって並べた表（濃さは$|c_(i j)|^2$）。左の積の形の状態では2~つの行が比例し、右の$(lr(|arrow.t arrow.b chevron.r) - lr(|arrow.b arrow.t chevron.r)) slash sqrt(2)$では比例しない。])

#example("read-4",split:false,title: [井戸の中の区別できる2~つの粒子])[
  幅$L$の無限井戸に、たがいに力をおよぼさない、区別できる2~つの粒子（質量は同じ）を入れます。

  ハミルトニアン演算子は1~つずつの粒子の和なので、$phi_1 (x_1) phi_2 (x_2)$は固有関数で、エネルギーは$E_1 + 4 E_1 = 5 E_1$です。$phi_2 (x_1) phi_1 (x_2)$も同じエネルギーなので、重ね合わせ
  $ psi = 1 / sqrt(2) (phi_1 (x_1) phi_2 (x_2) + phi_2 (x_1) phi_1 (x_2)) $
  も$5 E_1$の固有関数ですが、積の形には書けません（$phi_1$、$phi_2$を$arrow.t$、$arrow.b$と読むと、係数の表の行列式が$-1 slash 2$）。

  2~つの粒子がどちらも左半分（$x < L slash 2$）にいる確率は、積の形なら、それぞれの確率$1 slash 2$の積で$1 slash 4$です。

  $psi$では、$|psi|^2$を左半分どうしで積分すると、2~つの積の項から$1 slash 4$、まじった項から$I^2$が出ます。
  $ I = integral_0^(L slash 2) phi_1 phi_2 dif x = 2 / pi integral_0^(pi slash 2) 2 sin^2 u cos u dif u = 4 / (3 pi) approx 0.424 $
  です（$u = pi x slash L$とおき、$sin 2 u = 2 sin u cos u$を使いました）。2~つの粒子がどちらも左半分にいる確率は、$1 slash 4 + 16 slash (9 pi^2) approx 0.43$です。まじった項は、一方の粒子について$0$から$L$まで積分すると、$phi_1$と$phi_2$が直交するので消えます。

  そのため、それぞれの粒子が左半分にいる確率はどちらも$1 slash 2$のままで、2~つの粒子は同じ側にいやすくなっています（図4.2）。
]

#zu("4.2", fig42, [井戸の中の区別できる2~つの粒子の確率密度を、$(x_1, x_2)$の正方形の上の濃さで表した図（点線は$L slash 2$）。左の積の形$phi_1 (x_1) phi_2 (x_2)$と、右の重ね合わせ$psi$。右では、左下と右上（同じ側にいる場所）が濃くなる。])

#stuck[
  #qa(
    [$psi(x_1, x_2)$は、1~本の$x$軸の上の2~つの波ではないのですか。],
    [ちがいます。2~つの座標の組$(x_1, x_2)$の関数で、図4.2のように、正方形（3~次元の粒子2~つなら6~次元の空間）の上の関数です。積の形のときだけ、2~つの1~次元の波$phi_1 (x_1)$、$phi_2 (x_2)$に分けて考えられます。積の形に書けない状態は、2~つの別々の波では描けません。それぞれの粒子の確率だけを描くと、2~つの粒子の相関が消えてしまいます。],
  )
]

#misread[
  「2~つのスピンの状態は、粒子1の状態$(a_1, a_2)$と粒子2の状態$(b_1, b_2)$の組で決まる」は誤りです。状態は4~つの係数$c_(i j)$で決まり、組から作れる積の形$c_(i j) = a_i b_j$はその一部です（式を読むの、積の形に書けない例は作れません）。

  スピンが10~個なら、組をつくる数は$2 times 10 = 20$~個ですが、状態の空間は$2^10 = 1024$~次元です。
]

#summary[2粒子の状態の空間は、1~つずつの空間のテンソル積で、次元はかけ算です。\ 積の形に書けない状態では、2~つの粒子の測定の結果に相関があります。]

#exercise("E4-0", [片方の測定結果を選ぶ],kind:[例題])[
2つのスピン$1 slash 2$を$z$基底の順$arrow.t arrow.t,arrow.t arrow.b,arrow.b arrow.t,arrow.b arrow.b$で並べ、成分を$(2,ii,0,1) slash sqrt(6)$とします。左が粒子1です。粒子1が上だった場合の粒子2の状態と、そこで粒子2が下になる確率を求めます。2つの結果が上、下の順に出る確率も求めてください。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  テンソル積の計算を確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$(a lr(|arrow.t chevron.r) + b lr(|arrow.b chevron.r)) times.o (c lr(|arrow.t chevron.r) + d lr(|arrow.b chevron.r))$を4~つの基底で展開し、成分を並べなさい。],
    [(2)　$+x$の向きの状態を$lr(|+ chevron.r) = (lr(|arrow.t chevron.r) + lr(|arrow.b chevron.r)) slash sqrt(2)$とします。$lr(|arrow.t chevron.r) times.o lr(|+ chevron.r)$と$lr(|+ chevron.r) times.o lr(|arrow.t chevron.r)$の内積を求めなさい。],
    [(3)　スピン$1 slash 2$が3~個の系と、5~個の系の状態の空間の次元を答えなさい。],
  )
]

#exercise("s4.2", [4.2])[
  片方にはたらく演算子を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　左を粒子1として、基底を$arrow.t arrow.t,arrow.t arrow.b,arrow.b arrow.t,arrow.b arrow.b$の順に並べ、$sigma_x times.o hat(1)$の4行4列の行列を求めなさい。],
    [(2)　$(hat(A) times.o hat(1))(hat(1) times.o hat(B)) = (hat(1) times.o hat(B))(hat(A) times.o hat(1))$を、積の形の状態にほどこして示しなさい。],
    [(3)　$lr(|arrow.t arrow.b chevron.r)$で、全体のスピンの$z$成分と、粒子1、粒子2それぞれの$z$成分の値を答えなさい。],
  )
]

#exercise("s4.3", [4.3])[
  積の形かどうかと、測定の相関を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$(lr(|arrow.t arrow.t chevron.r) + lr(|arrow.t arrow.b chevron.r) - lr(|arrow.b arrow.t chevron.r) - lr(|arrow.b arrow.b chevron.r)) slash 2$と$(lr(|arrow.t arrow.t chevron.r) + lr(|arrow.b arrow.b chevron.r)) slash sqrt(2)$が積の形に書けるかを調べ、書けるものは積の形にしなさい。],
    [(2)　$(lr(|arrow.t arrow.t chevron.r) + lr(|arrow.b arrow.b chevron.r)) slash sqrt(2)$で粒子1のスピンの$z$成分を測ると、何がどんな確率で出ますか。それぞれのあとで、粒子2の$z$成分を測ると何が出ますか。],
    [(3)　幅$L$の無限井戸で、$phi_n (x)=sqrt(2 slash L) sin (n pi x slash L)$とします。区別できる2粒子の状態$(phi_1 (x_1) phi_2 (x_2) - phi_2 (x_1) phi_1 (x_2)) slash sqrt(2)$では、2~つの粒子がどちらも左半分にいる確率はいくつですか。],
  )
]

#deepdive[
  この節では、粒子1と粒子2を区別できるものとして扱っています。井戸の中では、それぞれの座標に1つずつ基底関数を割り当てます。

  #study-ref("read-4")[解説例「井戸の中の区別できる2~つの粒子」]と確認問題4.3の最後の状態を比べてください。2つの項の間の符号を変えても、それぞれの係数の絶対値は変わりません。

  それでも、同じ側に粒子が見つかる確率は変わります。波動関数の絶対値を2乗するときに、2つの項の積が現れるからです。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([2~つのベクトル空間のテンソル積を作り、基底と次元を答えられる], [ステップ1・2、定義（テンソル積、2粒子系）、式を読む、よくある誤解、確認問題4.1]),
  ([2粒子系の状態に、片方の粒子だけにはたらく演算子をほどこせる], [ステップ3・4、確認問題4.2]),
  ([積の形に書ける状態と書けない状態を見分け、測定の結果の相関を求められる], [ステップ5、定理、式を読む、図4.1・4.2、#study-ref("read-4")[解説例「井戸の中の区別できる2~つの粒子」]、手が止まりやすいところ、確認問題4.3]),
)

#nextsec([第5節　角運動量の合成])[
  2~つのスピンの和$hat(bold(S))_1 + hat(bold(S))_2$を、1~つの角運動量として調べます。全体のスピンの量子数が1の3~つの状態と、0の1~つの状態に分かれることを見ます。
]
]
