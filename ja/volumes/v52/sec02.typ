#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：(a) 2~次元の斜めの格子 a1 = (1, 0)、a2 = (0.4, 0.9)。(b) その逆格子 b1 ⊥ a2、b2 ⊥ a1（縮尺は 1/(2π) 倍）。
// b1 = (1, −0.4/0.9)、b2 = (0, 1/0.9)（2π を除いたもの）。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a1 = (1.0, 0.0)
  let a2 = (0.4, 0.9)
  let P(i, j) = (i * a1.at(0) + j * a2.at(0), i * a1.at(1) + j * a2.at(1))
  for i in range(-3, 6) { for j in range(0, 4) {
    let p = P(i, j)
    if p.at(0) > -0.15 and p.at(0) < 3.3 and p.at(1) < 2.8 { circle(p, radius: 0.055, fill: c.blue, stroke: none) }
  } }
  arr(P(1, 1), P(2, 1), color: c.orange, w: 1.1pt, s: 0.45)
  arr(P(1, 1), P(1, 2), color: c.green, w: 1.1pt, s: 0.45)
  content((P(1.5, 1).at(0), P(1.5, 1).at(1) - 0.08), anchor: "north", lab(size: 8pt, fill: c.orange)[$bold(a)_1$])
  content((P(1, 1.5).at(0) - 0.1, P(1, 1.5).at(1)), anchor: "east", lab(size: 8pt, fill: c.green)[$bold(a)_2$])
  content((1.4, -0.35), anchor: "north", lab(size: 8.5pt)[(a) もとの格子])
  let ox = 4.6
  let oy = 1.0
  let b1 = (0.75, -0.75 * 0.4 / 0.9)
  let b2 = (0.0, 0.75 / 0.9)
  let Q(i, j) = (ox + i * b1.at(0) + j * b2.at(0), oy + i * b1.at(1) + j * b2.at(1))
  for i in range(-4, 5) { for j in range(-4, 5) {
    let p = Q(i, j)
    if p.at(0) > ox - 1.3 and p.at(0) < ox + 2.1 and p.at(1) > -0.15 and p.at(1) < 2.8 { circle(p, radius: 0.055, fill: c.purple, stroke: none) }
  } }
  arr(Q(0, 0), Q(1, 0), color: c.orange, w: 1.1pt, s: 0.45)
  arr(Q(0, 0), Q(0, 1), color: c.green, w: 1.1pt, s: 0.45)
  content((Q(1, 0).at(0) + 0.08, Q(1, 0).at(1) - 0.05), anchor: "north-west", lab(size: 8pt, fill: c.orange)[$bold(b)_1$])
  content((Q(0, 1).at(0) - 0.1, Q(0, 1).at(1)), anchor: "east", lab(size: 8pt, fill: c.green)[$bold(b)_2$])
  content((ox + 0.5, -0.35), anchor: "north", lab(size: 8.5pt)[(b) 逆格子])
})

// 図2.2：正方形の格子（間隔 a）の格子面の3つの組 (10)・(11)・(21)。面（直線）は G に垂直で、間隔 d = 2π/|G|。
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.5
  let panels = ((1, 0, [(10)], 1.25), (1, 1, [(11)], 1.75), (2, 1, [(21)], 1.25))
  for (k, (h, kk, name, gy)) in panels.enumerate() {
    let ox = k * 3.0
    for i in range(0, 5) { for j in range(0, 5) {
      circle((ox + i * s, j * s), radius: 0.045, fill: c.blue, stroke: none)
    } }
    // 直線 h x + kk y = m（格子の単位）を、正方形 [0,4]×[0,4]の中だけ描く
    for m in range(-1, 4 * (h + kk) + 1) {
      let cand = ()
      if kk != 0 {
        for x in (0, 4) {
          let y = (m - h * x) / kk
          if y >= 0 and y <= 4 and not cand.contains((x, y)) { cand.push((x, y)) }
        }
      }
      if h != 0 {
        for y in (0, 4) {
          let x = (m - kk * y) / h
          if x >= 0 and x <= 4 and not cand.contains((x, y)) { cand.push((x, y)) }
        }
      }
      if cand.len() >= 2 {
        line((ox + cand.at(0).at(0) * s, cand.at(0).at(1) * s), (ox + cand.at(1).at(0) * s, cand.at(1).at(1) * s), stroke: 0.5pt + c.sub.lighten(20%))
      }
    }
    let gl = 0.9 / calc.sqrt(h * h + kk * kk)
    arr((ox + 2 * s, 2 * s), (ox + 2 * s + h * gl, 2 * s + kk * gl), color: c.orange, w: 1.1pt, s: 0.45)
    content((ox + 4 * s + 0.18, gy), anchor: "center", lab(size: 8pt, fill: c.orange)[$bold(G)$])
    content((ox + 1.0, -0.25), anchor: "north", lab(size: 8.5pt)[#name])
  }
})

#opener(no: 2, title: [逆格子], subtitle: [格子の周期に合った平面波の波数ベクトルも、格子をつくる])

#goals(time: [70〜90分],
  [#strong[逆格子]の基本ベクトル$bold(b)_i$を作り、$bold(a)_i dot bold(b)_j = 2 pi delta_(i j)$と、逆格子ベクトル$bold(G)$について$ee^(ii bold(G) dot bold(R)) = 1$を示せる],
  [結晶の中の周期的な量を、逆格子ベクトルの平面波で展開し、係数を単位胞の積分で求められる],
  [格子面と逆格子ベクトルの関係（$bold(G)$は面に垂直で、面の間隔は$2 pi slash abs(bold(G))$）を説明できる],
)

#prereq[#box[第1節]（ブラベ格子、単位胞）、#box[第4巻]#sym.wj;#box[第3節]（外積、スカラー三重積）、#box[第10巻]#sym.wj;#box[第3・7節]（複素フーリエ級数、ガウス関数のフーリエ変換）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

結晶の中の原子の数密度や電子の密度、原子が感じる力は、格子の周期をもつ関数です。周期のある関数は、フーリエ級数で、周期に合った正弦波の重ね合わせに分けられます。

3~次元の結晶では、周期に合う平面波の波数ベクトルも格子を作ります。この逆格子を使って、次の節ではX線が強め合う向きを、#box[第4節]以降では格子振動の波数を調べます。

#recall(src: [#box[第1節]、#box[第4巻]#sym.wj;#box[第3節]、#box[第10巻]#sym.wj;#box[第3・7節]])[
  - ブラベ格子と単位胞（#box[第1節]）：格子点は$bold(R) = n_1 bold(a)_1 + n_2 bold(a)_2 + n_3 bold(a)_3$（$n_i$は整数）で、単位胞の体積は$V_"c" = abs(bold(a)_1 dot (bold(a)_2 times bold(a)_3))$です。
  - 外積とスカラー三重積（#box[第4巻]#sym.wj;#box[第3節]）：$bold(b) times bold(c)$は$bold(b)$にも$bold(c)$にも垂直です。スカラー三重積は、順番を巡回させても変わりません。
    $ bold(a) dot (bold(b) times bold(c)) = bold(b) dot (bold(c) times bold(a)) = bold(c) dot (bold(a) times bold(b)) $
  - 複素フーリエ級数（#box[第10巻]#sym.wj;#box[第3節]）：周期1の関数は、次のように展開できます（$h$は整数）。
    $ f(x) = sum_h c_h ee^(2 pi ii h x), quad c_h = integral_0^1 f(x) ee^(-2 pi ii h x) dif x $
  - ガウス関数のフーリエ変換（#box[第10巻]#sym.wj;#box[第7節]）：$g(x) = ee^(-x^2 slash (2 sigma^2)) slash (sqrt(2 pi) sigma)$の変換$tilde(g)(k) = integral g(x) ee^(-ii k x) dif x$は、$ee^(-k^2 sigma^2 slash 2)$です。
]

#part[逆格子]

#step(1, [周期に合う平面波])[
  平面波$ee^(ii bold(G) dot bold(r))$が、格子のどの並進$bold(R)$についても同じ値に戻る（$ee^(ii bold(G) dot (bold(r) + bold(R))) = ee^(ii bold(G) dot bold(r))$）ための条件は、すべての格子点$bold(R)$で$ee^(ii bold(G) dot bold(R)) = 1$、つまり
  $ bold(G) dot bold(a)_1, quad bold(G) dot bold(a)_2, quad bold(G) dot bold(a)_3 quad "がどれも" 2 pi "の整数倍" $
  であることです（$bold(R)$は$bold(a)_i$の整数倍の和なので、3~つで十分です）。
]

#step(2, [基本ベクトルを作る])[
  外積を使って
  $ bold(b)_1 = 2 pi (bold(a)_2 times bold(a)_3) / (bold(a)_1 dot (bold(a)_2 times bold(a)_3)), quad bold(b)_2 = 2 pi (bold(a)_3 times bold(a)_1) / (bold(a)_1 dot (bold(a)_2 times bold(a)_3)), quad bold(b)_3 = 2 pi (bold(a)_1 times bold(a)_2) / (bold(a)_1 dot (bold(a)_2 times bold(a)_3)) $
  とおきます。$bold(a)_2 times bold(a)_3$は$bold(a)_2$と$bold(a)_3$に垂直なので$bold(a)_2 dot bold(b)_1 = bold(a)_3 dot bold(b)_1 = 0$で、$bold(a)_1 dot bold(b)_1 = 2 pi$です。ほかも同じで（スカラー三重積の巡回の性質を使います）
  $ bold(a)_i dot bold(b)_j = 2 pi delta_(i j) $
  です。$bold(G) = h bold(b)_1 + k bold(b)_2 + l bold(b)_3$（$h$、$k$、$l$は整数）なら、$bold(G) dot bold(a)_1 = 2 pi h$などで、ステップ1の条件を満たします。逆に、条件を満たす$bold(G)$を$bold(b)_i$で展開すると、係数は$bold(G) dot bold(a)_i slash (2 pi)$なので整数です。

  また、$bold(a)_i$と$bold(b)_i$を行に並べた行列を$A$、$B$とすると、$bold(a)_i dot bold(b)_j = 2 pi delta_(i j)$は$A B^upright(T) = 2 pi I$です。行列式は積でかけ算になり、$det A$はスカラー三重積なので（#box[第8巻]#sym.wj;#box[第5節]）、逆格子の単位胞の体積は$abs(det B) = (2 pi)^3 slash V_"c"$です。

  転置した$B A^upright(T) = 2 pi I$は、$bold(a)$と$bold(b)$を入れかえた同じ関係なので、逆格子の逆格子は、もとの格子です。
]

#definition(title: [定義　逆格子])[
  ステップ2の$bold(b)_1$、$bold(b)_2$、$bold(b)_3$を基本ベクトルとし、整数$h$、$k$、$l$で$bold(G) = h bold(b)_1 + k bold(b)_2 + l bold(b)_3$と書ける点の集まりを、#strong[逆格子]（reciprocal lattice）と呼び、$bold(G)$を逆格子ベクトルと呼びます。
]

#theorem(title: [定理　逆格子の性質])[
  $bold(G)$が逆格子ベクトルであることと、すべての格子点$bold(R)$で$ee^(ii bold(G) dot bold(R)) = 1$となることは同じです。逆格子の単位胞の体積は$(2 pi)^3 slash V_"c"$で、逆格子の逆格子は、もとの格子です。
]

#zu("2.1", fig21, [(a) 2~次元の斜めの格子と、(b)その逆格子（長さの単位がちがうので、縮尺は任意）。$bold(b)_1$は$bold(a)_2$に、$bold(b)_2$は$bold(a)_1$に垂直で、$bold(b)_1$は$bold(a)_1$と同じ向きとは限らない。])

#readeq[
  - #strong[単位]：$bold(b)_i$は長さの逆数の単位（$"m"^(-1)$）で、平面波の波数ベクトルと同じです。逆格子は、波数ベクトルの空間の中の格子です。
  - #strong[立方体の格子]：単純立方格子（1辺$a$）の逆格子は、1辺$2 pi slash a$の単純立方格子です。体心立方格子の逆格子は面心立方格子、面心立方格子の逆格子は体心立方格子になります（確認問題2.1）。
]

#part[周期的な量のフーリエ級数]

#step(3, [格子の座標に直す])[
  格子の周期をもつ関数$n(bold(r) + bold(R)) = n(bold(r))$を考えます。位置を$bold(r) = x_1 bold(a)_1 + x_2 bold(a)_2 + x_3 bold(a)_3$と書きます。格子の並進は$x_i$を整数だけずらすので、$n$は3~つの変数のどれについても、周期1の関数です。

  また$bold(G) dot bold(r) = 2 pi (h x_1 + k x_2 + l x_3)$なので、$ee^(ii bold(G) dot bold(r))$は、思い出そうのフーリエ級数の$ee^(2 pi ii h x)$を3~つかけたものです。体積の要素は、辺$dif x_i bold(a)_i$の小さな平行六面体の体積で$dif^3 r = V_"c" dif x_1 dif x_2 dif x_3$で、フーリエ級数を3~つの変数に使うと、次の定理になります。
]

#theorem(title: [定理　周期的な関数のフーリエ級数])[
  格子の周期をもつ関数は
  $ n(bold(r)) = sum_(bold(G)) n_(bold(G)) ee^(ii bold(G) dot bold(r)), quad n_(bold(G)) = 1 / V_"c" integral_"単位胞" n(bold(r)) ee^(-ii bold(G) dot bold(r)) dif^3 r $
  と展開できます。和はすべての逆格子ベクトルについてとります。係数を求めるときには、次の直交性を使います。
  $ 1 / V_"c" integral_"単位胞" ee^(ii (bold(G) - bold(G)') dot bold(r)) dif^3 r = delta_(bold(G) bold(G)') $
]

#example("read-2",split:false,title: [ぼやけた原子の1~次元の列])[
  間隔$a$で並んだ原子の数密度が、各原子のまわりの幅$sigma$のガウス関数
  $ n(x) = sum_m 1 / (sqrt(2 pi) sigma) ee^(-(x - m a)^2 slash (2 sigma^2)) $
  だとします。1~次元の逆格子ベクトルは$G = 2 pi h slash a$です。係数の積分で、$0$から$a$までの区間を$m$ごとにずらしてつなぐと（$ee^(-ii G m a) = 1$なので、ずらしても$ee^(-ii G x)$は変わりません）、全区間のガウス関数1~つの積分になり、思い出そうの変換から
  $ n_G = 1 / a integral_(-oo)^oo 1 / (sqrt(2 pi) sigma) ee^(-x^2 slash (2 sigma^2)) ee^(-ii G x) dif x = 1 / a ee^(-G^2 sigma^2 slash 2) $
  です。$G = 0$の係数$1 slash a$は平均の数密度です。原子がぼやけている（$sigma$が大きい）ほど、大きい$G$の成分は小さくなります。

  $sigma = 0.1 a$では、$h = 1, 2, 3$で$n_G slash n_0 approx 0.82, 0.45, 0.17$です。
]

#part[格子面]

#step(4, [逆格子ベクトルと平行な面の組])[
  逆格子ベクトル$bold(G) = h bold(b)_1 + k bold(b)_2 + l bold(b)_3$（$h$、$k$、$l$は1以外の公約数をもたない整数。公約数があると、格子点のない面がまじります）について、平面の組
  $ bold(G) dot bold(r) = 2 pi m quad (m = 0, plus.minus 1, plus.minus 2, dots) $
  を考えます。どの格子点も$bold(G) dot bold(R) = 2 pi times ("整数")$なので、この組のどれかの面の上にあります。面は$bold(G)$に垂直で、となりの面の間隔は
  $ d = (2 pi) / abs(bold(G)) $
  です。この面の組を、ミラー指数（Miller indices）$(h k l)$の格子面と呼びます（図2.2）。

  $m = 1$の面は、$bold(a)_1 slash h$、$bold(a)_2 slash k$、$bold(a)_3 slash l$の先の点を通ります（確認問題2.3）。
]

#zu("2.2", fig22, [正方形の格子（間隔$a$）の、3~つの格子面の組$(10)$、$(11)$、$(21)$（線が面）。どの格子点もどれかの面の上にあり、面は逆格子ベクトル$bold(G)$（橙、向きだけ）に垂直で、間隔は$2 pi slash abs(bold(G))$。指数が大きいほど、面は密に並ぶ。])

#readeq[
  - #strong[立方体の格子の間隔]：単純立方格子では、逆格子ベクトルと面の間隔は次の形です。
    $ bold(G) = (2 pi) / a (h, k, l), quad d = a / sqrt(h^2 + k^2 + l^2) $
  - #strong[面の上の格子点の密度]：$(h k l)$が大きいほど$d$は小さく、面は密に並びますが、1~つの面の上の格子点はまばらになります。格子点の数密度は$1 slash V_"c"$で決まっているので、面1~つの上の格子点の面密度は$d slash V_"c"$です。
]

#stuck[
  #qa(
    [$bold(b)_1$は、$bold(a)_1$と同じ向きですか。],
    [一般にはちがいます。$bold(b)_1$は$bold(a)_2$と$bold(a)_3$に垂直な向きです（図2.1）。$bold(a)_1$が$bold(a)_2$と$bold(a)_3$の両方に垂直なとき（たとえば直方体の格子）だけ、$bold(b)_1$は$bold(a)_1$と同じ向きで、大きさは$2 pi slash abs(bold(a)_1)$になります。],
  )
]

#misread[
  「逆格子は、もとの格子を裏返した、実空間の中のもう1~つの格子である」というのは誤りです。逆格子ベクトルの単位は$"m"^(-1)$で、逆格子は波数ベクトルの空間の中の格子です。

  実空間の点ではなく、結晶の周期に合った平面波の「波数」の集まりです。
]

#summary[周期的な量は、$ee^(ii bold(G) dot bold(R)) = 1$を満たす$bold(G)$の平面波で展開できます。\ $bold(G)$は格子面に垂直で、面の間隔は$2 pi slash abs(bold(G))$です。]

#exercise("E2-0", [斜めの格子で位相をそろえる],kind:[例題])[
平面の格子の基本並進ベクトルを$bold(a)_1=a(2,0)$、$bold(a)_2=a(1,1)$とします。$a>0$です。$bold(a)_i dot bold(b)_j=2pi delta_(i j)$を満たす$bold(b)_1$を求めてください。長さが同じで$x$#sym.wj;軸の正の向きを向くベクトルも逆格子ベクトルですか。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  逆格子の基本ベクトルを作ります。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ2の$bold(b)_1$について、$bold(a)_1 dot bold(b)_1 = 2 pi$、$bold(a)_2 dot bold(b)_1 = bold(a)_3 dot bold(b)_1 = 0$を確かめなさい。],
    [(2)　単純立方格子$bold(a)_1 = a (1, 0, 0)$、$bold(a)_2 = a (0, 1, 0)$、$bold(a)_3 = a (0, 0, 1)$の逆格子の基本ベクトルを求めなさい。],
    [(3)　体心立方格子の基本並進ベクトル（#box[第1節]ステップ5）の逆格子の基本ベクトルが$(2 pi slash a)(0, 1, 1)$、$(2 pi slash a)(1, 0, 1)$、$(2 pi slash a)(1, 1, 0)$であることを示し、1辺$4 pi slash a$の面心立方格子であることを説明しなさい。],
  )
]

#exercise("s2.2", [2.2])[
  周期的な関数のフーリエ級数を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　格子の座標$x_i$を使って、$(1 slash V_"c") integral_"単位胞" ee^(ii (bold(G) - bold(G)') dot bold(r)) dif^3 r = delta_(bold(G) bold(G)')$を示しなさい。],
    [(2)　単位胞の積分で、周期$a$の数密度$n(x) = (2 slash a) cos^2 (pi x slash a)$の$n_G$を求めなさい。],
    [(3)　$n(bold(r))$が実数のとき、$n_(-bold(G)) = n_(bold(G))^*$となることを示しなさい。],
  )
]

#exercise("s2.3", [2.3])[
  格子面を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　単純立方格子（1辺$a$）の$(1 0 0)$、$(1 1 0)$、$(1 1 1)$の面の間隔を求めなさい。],
    [(2)　$bold(G) = h bold(b)_1 + k bold(b)_2 + l bold(b)_3$（$h, k, l != 0$）のとき、面$bold(G) dot bold(r) = 2 pi$が$bold(a)_1 slash h$、$bold(a)_2 slash k$、$bold(a)_3 slash l$の先の点を通り、面$bold(G) dot bold(r) = 0$から$2 pi slash abs(bold(G))$離れていることを示しなさい。],
    [(3)　銅（面心立方、1辺$a = 0.361$~nm）の逆格子ベクトル$(2 pi slash a)(1, 1, 1)$と$(2 pi slash a)(2, 0, 0)$にあたる格子面の間隔を求めなさい。],
  )
]

#deepdive[
  X線回折では、次の節で見るように、強め合いの強さから係数$n_(bold(G))$の大きさ$abs(n_(bold(G)))$がわかります。すべての$n_(bold(G))$がわかれば、この節の定理で$n(bold(r))$を組み立てて、単位胞の中の電子の密度の地図が描けます。

  ところが、測れるのは大きさだけで、位相（$n_(bold(G))$の複素数としての向き）は測れません。これを位相問題と呼び、それを解く数学の方法を作ったハウプトマンとカールは、1985~年にノーベル化学賞を受けました。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([逆格子の基本ベクトルを作り、$bold(a)_i dot bold(b)_j = 2 pi delta_(i j)$と$ee^(ii bold(G) dot bold(R)) = 1$を示せる], [ステップ1・2、定義（逆格子）、定理（逆格子の性質）、図2.1、式を読む（1~つめ）、手が止まりやすいところ、確認問題2.1]),
  ([周期的な量を逆格子ベクトルの平面波で展開し、係数を求められる], [ステップ3、定理（周期的な関数のフーリエ級数）、#study-ref("read-2")[解説例「ぼやけた原子の1~次元の列」]、よくある誤解、確認問題2.2]),
  ([格子面と逆格子ベクトルの関係を説明できる], [ステップ4、図2.2、式を読む（2~つめ）、確認問題2.3]),
)

#nextsec([第3節　X線回折])[
  結晶にX線を当てると、散乱された波は、波数の変化がちょうど逆格子ベクトルになる向きだけで強め合います。これが、結晶の構造を調べる方法の基礎です。
]
]
