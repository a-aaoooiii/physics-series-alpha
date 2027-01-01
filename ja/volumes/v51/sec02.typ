#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：床にもばねでつないだおもりの列の分散関係 ω² = ω_0² + (4K/M) sin²(ka/2)（青）と、
// 連続の極限のクライン-ゴルドン場 ω² = ω_0² + v²k²（橙の破線）。ω_0 = 1、K/M = 1、a = 1（v = 1）。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.45
  let sy = 1.35
  xy-axes(x0: 0, x1: 3.3, y0: 0, y1: 3.3, sx: sx, sy: sy, xt: (1, 2, 3), yt: (1, 2, 3), xl: [$k a$], yl: [$omega slash omega_0$])
  fplot(t => calc.sqrt(1 + 4 * calc.pow(calc.sin(t / 2), 2)), 0, calc.pi, sx: sx, sy: sy, stroke: 1.4pt + c.blue)
  fplot(t => calc.sqrt(1 + t * t), 0, 3.1, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  line((calc.pi * sx, 0), (calc.pi * sx, 2.9 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((calc.pi * sx + 0.05, 0.25), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$pi$])
  content((2.15 * sx, 2.62 * sy), anchor: "south-east", lab(size: 7.5pt, fill: c.orange)[連続の極限])
  content((calc.pi * sx - 0.15, 1.85 * sy), anchor: "north-east", lab(size: 7.5pt, fill: c.blue)[おもりの列])
})

// 図2.2：1辺 L の箱で許される波数（2~次元の切り口）。格子点の間隔は 2π/L。半径 R の円の中の点の数は、
// 円の面積を1点あたりの面積 (2π/L)² で割ったものに近い（3~次元では球の体積 (4π/3)R³ を (2π/L)³ で割る）。
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sp_ = 0.42
  let R = 2.2
  line((-2.7, 0), (2.8, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.7), (0, 2.8), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.85, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$k_x$])
  content((0, 2.85), anchor: "south", lab(size: 8pt, fill: c.sub)[$k_y$])
  circle((0, 0), radius: R, stroke: 1.0pt + c.orange, fill: c.orange-l)
  for i in range(-6, 7) {
    for j in range(-6, 7) {
      let px = i * sp_
      let py = j * sp_
      let inside = px * px + py * py < R * R
      circle((px, py), radius: if inside { 0.055 } else { 0.04 }, fill: if inside { c.blue } else { c.sub.lighten(30%) }, stroke: none)
    }
  }
  line((0, -2.9), (sp_, -2.9), stroke: 0.6pt + c.ink)
  line((0, -2.97), (0, -2.83), stroke: 0.6pt + c.ink)
  line((sp_, -2.97), (sp_, -2.83), stroke: 0.6pt + c.ink)
  content((sp_ + 0.08, -2.9), anchor: "west", lab(size: 7.5pt)[$2 pi slash L$])
  line((0, 0), (R * calc.cos(35deg), R * calc.sin(35deg)), stroke: 0.7pt + c.orange)
  content((R * calc.cos(35deg) + 0.08, R * calc.sin(35deg) + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$R$])
})

#opener(no: 2, title: [振動子の集まりとしての場], subtitle: [周期境界条件を使って箱の中の場を平面波に分ける])

#goals(time: [70〜90#sym.wj;分],
  [箱の中のスカラー場を平面波の成分に分け、各成分が角振動数$omega_(bold(k)) = sqrt(k^2 + m^2)$の調和振動子にしたがうこと（#strong[場の基準振動]）を示せる],
  [場のエネルギーが、成分ごとの振動子のエネルギーの和$sum_(bold(k)) omega_(bold(k)) abs(alpha_(bold(k)))^2$になることを示せる],
  [おもりの列の基準振動と比べ、連続の極限で場の基準振動になることを説明し、成分の数を見積もれる],
)

#prereq[#box[第1節]（スカラー場のラグランジアン密度とエネルギー）、#box[第9巻]#sym.wj;#box[第9節]（たくさんの質点の振動、分散関係）、#box[第10巻]#sym.wj;#box[第3節]（複素フーリエ級数）、#box[第40巻]#sym.wj;#box[第9節]（生成消滅演算子）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第1節]で、スカラー場の運動はクライン-ゴルドン方程式で決まり、そのエネルギーは0以上になることを見ました。

場は、空間の各点に1~つずつ値をもつので、無限に多くの自由度をもちます。そのままでは量子力学をどう当てはめればよいかわかりません。

この節では、場を正弦波の成分に分けると、成分の1~つ1~つが、たがいに関係しない調和振動子になることを示します。

調和振動子なら、量子力学での扱い方を#box[第40巻]で学んでいます。

#recall(src: [#box[第1節]、#box[第9巻]#sym.wj;#box[第9節]、#box[第10巻]#sym.wj;#box[第3節]、#box[第40巻]#sym.wj;#box[第9節]])[
  - スカラー場（#box[第1節]）：場の方程式は$dot.double(phi) - nabla^2 phi + m^2 phi = 0$で、エネルギーは
    $ H = integral (1 / 2 dot(phi)^2 + 1 / 2 (nabla phi)^2 + 1 / 2 m^2 phi^2) dif^3 x $
    です。
  - たくさんの質点の振動（#box[第9巻]#sym.wj;#box[第9節]）：おもりをばねで輪につないだ列では、すべてのおもりが同じ角振動数で動く基準振動があり、となりどうしの位相のずれ$theta$と角振動数の関係（分散関係）は$omega = 2 sqrt(k slash m) sin(theta slash 2)$でした（$k$はばね定数、$m$はおもりの質量）。この節では、波数と区別するため、ばね定数を$K$、おもりの質量を$M$と書きます。
  - 複素フーリエ級数（#box[第10巻]#sym.wj;#box[第3節]）：周期$L$の関数は$f(x) = sum_n c_n ee^(2 pi ii n x slash L)$と書け、#h(1.2pt)$integral_0^L ee^(2 pi ii (n - n') x slash L) dif x = L delta_(n n')$です。$f$が実数なら$c_(-n) = c_n^*$です。
  - 生成消滅演算子（#box[第40巻]#sym.wj;#box[第9節]）：調和振動子で、$ell = sqrt(ℏ slash (m omega))$として
    $ hat(a) = 1 / sqrt(2) (hat(x) / ell + (ii ell) / ℏ hat(p)) $
    とおくと、$hat(H) = ℏ omega (hat(a)^dagger hat(a) + 1 slash 2)$でした。
]

#part[成分に分ける]

#step(1, [箱の大きさで決まる波数])[
  1辺$L$の立方体の箱（体積$V = L^3$）を考え、場は$x$、$y$、$z$のどの向きにも周期$L$をもつとします（周期的な境界条件）。許される波数は
  $ bold(k) = (2 pi) / L (n_x, n_y, n_z) quad (n_x, n_y, n_z "は整数") $
  で、場を複素フーリエ級数で
  $ phi(bold(x), t) = 1 / sqrt(V) sum_(bold(k)) q_(bold(k)) (t) ee^(ii bold(k) dot bold(x)) $
  と書きます。$phi$は実数なので、$q_(-bold(k)) = q_(bold(k))^*$です。また、#h(1.2pt)$integral_V ee^(ii (bold(k) - bold(k)') dot bold(x)) dif^3 x = V delta_(bold(k) bold(k)')$です（#box[第10巻]の式を3~つの向きにかけたもの）。
]

#step(2, [波数ごとの運動方程式])[
  クライン-ゴルドン方程式に入れると、#h(1.2pt)$nabla^2 ee^(ii bold(k) dot bold(x)) = -k^2 ee^(ii bold(k) dot bold(x))$なので
  $ 1 / sqrt(V) sum_(bold(k)) (dot.double(q)_(bold(k)) + (k^2 + m^2) q_(bold(k))) ee^(ii bold(k) dot bold(x)) = 0 $
  です。両辺に$ee^(-ii bold(k)' dot bold(x))$をかけて箱の中で積分すると、$bold(k) = bold(k)'$の項だけが残り
  $ dot.double(q)_(bold(k)) + omega_(bold(k))^2 q_(bold(k)) = 0, quad omega_(bold(k)) = sqrt(k^2 + m^2) $
  です。各成分は、角振動数$omega_(bold(k))$の調和振動子の方程式にしたがい、ほかの成分とは関係しません。
]

#definition(title: [定義　場の基準振動])[
  場を、箱の中の平面波$ee^(ii bold(k) dot bold(x))$の重ね合わせに分けたとき、各成分$q_(bold(k)) (t)$が角振動数$omega_(bold(k)) = sqrt(k^2 + m^2)$の独立な調和振動子になります。

  この成分を、#strong[場の基準振動]（normal modes of a field）と呼びます。
]

#readeq[
  - #strong[意味]：場は、無限に多くの独立な振動子の集まりです。分散関係$omega_(bold(k)) = sqrt(k^2 + m^2)$は、#box[第50巻]の$E^2 = p^2 + m^2$と同じ形です。
  - #strong[実数の自由度]：$q_(bold(k))$は複素数ですが、$q_(-bold(k)) = q_(bold(k))^*$なので、$bold(k)$と$-bold(k)$の組で、実数の振動子2~つ分（#h(1.2pt)$+bold(k)$と$-bold(k)$の向きに進む波）の自由度になります。
]

#part[エネルギーと複素振幅]

#step(3, [波数ごとのエネルギーを足す])[
  $dot(phi) = (1 slash sqrt(V)) sum dot(q)_(bold(k)) ee^(ii bold(k) dot bold(x))$と、$phi$が実数なので$dot(phi)^2 = dot(phi)^* dot(phi)$を使うと
  $ integral dot(phi)^2 dif^3 x = 1 / V sum_(bold(k), bold(k)') dot(q)_(bold(k))^* dot(q)_(bold(k)') integral ee^(ii (bold(k)' - bold(k)) dot bold(x)) dif^3 x = sum_(bold(k)) abs(dot(q)_(bold(k)))^2 $
  です。$(nabla phi)^2$と$phi^2$も同じように計算でき、#h(1.2pt)$nabla$が$ii bold(k)$をかけることから
  $ H = sum_(bold(k)) 1 / 2 (abs(dot(q)_(bold(k)))^2 + omega_(bold(k))^2 abs(q_(bold(k)))^2) $
  です。成分ごとの振動子のエネルギーの和で、成分どうしの交差する項はありません。
]

#step(4, [複素振幅])[
  #box[第40巻]の$hat(a)$にならって、各成分を複素振幅$alpha_(bold(k))$で
  $ q_(bold(k)) = (alpha_(bold(k)) + alpha_(-bold(k))^*) / sqrt(2 omega_(bold(k))), quad dot(q)_(bold(k)) = -ii omega_(bold(k)) (alpha_(bold(k)) - alpha_(-bold(k))^*) / sqrt(2 omega_(bold(k))) $
  と書きます。これは$q_(-bold(k)) = q_(bold(k))^*$を満たし、$alpha_(bold(k)) (t) = alpha_(bold(k)) (0) ee^(-ii omega_(bold(k)) t)$で方程式を満たします。$q_(bold(k))$と$dot(q)_(bold(k))$をステップ3の式に入れると、交差する項が打ち消し合い、残る$abs(alpha_(-bold(k)))^2$の項は、$bold(k)$を$-bold(k)$と付けかえると$abs(alpha_(bold(k)))^2$の項と同じになるので
  $ H = sum_(bold(k)) omega_(bold(k)) abs(alpha_(bold(k)))^2 $
  です（確認問題2.2）。場そのものは、ステップ1の和で$alpha_(-bold(k))^*$の項の$bold(k)$を$-bold(k)$と付けかえ、時刻0の値$alpha_(bold(k)) (0)$をあらためて$alpha_(bold(k))$と書くと
  $ phi(bold(x), t) = sum_(bold(k)) 1 / sqrt(2 omega_(bold(k)) V) (alpha_(bold(k)) ee^(ii (bold(k) dot bold(x) - omega_(bold(k)) t)) + alpha_(bold(k))^* ee^(-ii (bold(k) dot bold(x) - omega_(bold(k)) t))) $
  です。
]

#theorem(title: [定理　場のエネルギーは基準振動のエネルギーの和])[
  箱の中のスカラー場のエネルギーは、基準振動の複素振幅$alpha_(bold(k))$を使って
  $ H = sum_(bold(k)) omega_(bold(k)) abs(alpha_(bold(k)))^2 $
  と書けます（質量$m = 0$のときは、$omega = 0$で振動子にならない$bold(k) = bold(0)$の成分を除いて考えます）。各項は時間によらず一定で、成分どうしでエネルギーをやりとりしません。
]

#readeq[
  - #strong[#box[第40巻]との対応]：1~つの調和振動子で、$hat(a) = (omega hat(x) + ii hat(p)) slash sqrt(2 omega)$（$m = ℏ = 1$）とおいたものの、量子化する前の形が$alpha_(bold(k))$です。$H = omega alpha^* alpha$は、$hat(H) = omega (hat(a)^dagger hat(a) + 1 slash 2)$の古典版です。
  - #strong[進む波]：$alpha_(bold(k))$の項は$bold(k)$の向きに進む平面波で、正の振動数$ee^(-ii omega_(bold(k)) t)$だけをもちます。場が実数であることは、その複素共役の項が足されていることで保たれます。
]

#part[おもりの列と比べる]

#step(5, [床にもつないだおもりの列])[
  間隔$a$で並んだ質量$M$のおもりを、となりどうしばね定数$K$のばねでつなぎ、さらに各おもりを床へのばね（角振動数$omega_0$にあたる強さ）でつなぎます。$j$番めの変位を$u_j$とすると
  $ M dot.double(u)_j = K (u_(j + 1) - 2 u_j + u_(j - 1)) - M omega_0^2 u_j $
  です。$u_j = A ee^(ii (k a j - omega t))$を入れると、$ee^(ii k a) - 2 + ee^(-ii k a) = -4 sin^2(k a slash 2)$から
  $ omega^2 = omega_0^2 + (4 K) / M sin^2 (k a) / 2 $
  です。$omega_0 = 0$なら#box[第9巻]の分散関係です（$theta = k a$）。
]

#step(6, [連続の極限])[
  $k a << 1$では$sin(k a slash 2) approx k a slash 2$なので、$omega^2 approx omega_0^2 + (K a^2 slash M) k^2$です。波の速さを$v = a sqrt(K slash M)$と書くと$omega^2 approx omega_0^2 + v^2 k^2$で、$v = 1$の単位ではクライン-ゴルドン場の$omega_(bold(k))^2 = k^2 + m^2$と同じ形です（$m = omega_0$）。

  間隔$a$を0に近づけ、$v$を一定に保つと、おもりの列は場になります。おもりの列では$k a$が$pi$までに限られますが、場ではどこまでも大きな$k$があります（図2.1）。
]

#zu("2.1", fig21, [床にもつないだおもりの列の分散関係（青。$omega_0 = 1$、$K slash M = 1$、$a = 1$）と、連続の極限のクライン-ゴルドン場（橙の破線）。$k a$が小さいところでは一致し、おもりの列では$k a = pi$で終わる。])

#example("read-2",split:false,title: [箱の中の基準振動の数])[
  質量のない場（$m = 0$、$omega_(bold(k)) = k$）で、1辺$L = 1.0$~cmの箱の中に、角振動数が$Omega = 1.0$~eVより小さい基準振動がいくつあるかを数えます。

  許される波数は、間隔$2 pi slash L$の格子の点なので（図2.2）、半径$R = Omega$の球の中の点の数は
  $ N approx (4 pi R^3 slash 3) / (2 pi slash L)^3 = (V R^3) / (6 pi^2) $
  です。波数の単位に直すと
  $ R = Omega / (ℏ c) = (1.0 "eV") / (1.973 times 10^(-7) "eV" dot "m") approx 5.07 times 10^6 space "m"^(-1) $
  で、$V = 1.0 times 10^(-6) space "m"^3$なので
  $ N approx (1.0 times 10^(-6) times (5.07 times 10^6)^3) / (6 pi^2) approx 2.2 times 10^12 $
  です。箱が小さくても、波長が1辺より十分短い波まで数えると、基準振動の数はこれほど多くなります。
]

#zu("2.2", fig22, [1辺$L$の箱で許される波数（2~次元の切り口）。格子の点の間隔は$2 pi slash L$。半径$R$の円（3~次元では球）の中の点の数は、その面積（体積）を1#sym.wj;点あたりの面積（体積）で割って見積もれる。])

#stuck[
  #qa(
    [$q_(bold(k))$は複素数なのに、調和振動子と呼んでよいのですか。],
    [$q_(bold(k))$と$q_(-bold(k)) = q_(bold(k))^*$の組をまとめると、実部と虚部の2~つの実数の変数になり、どちらも角振動数$omega_(bold(k))$の調和振動子の方程式にしたがいます。$bold(k)$と$-bold(k)$の組が、実数の振動子2~つ分です。ステップ4の$alpha_(bold(k))$と$alpha_(-bold(k))$は、その2~つを、#h(1.2pt)$+bold(k)$と$-bold(k)$の向きに進む波に組みかえたものです。],
  )
]

#misread[
  「場の基準振動は、空間に並んだ粒子がばねでつながったものだ」というのは誤りです。おもりの列は、方程式の形を見るためのたとえです。

  場の「振動子」は基準振動の振幅$q_(bold(k))$のことで、空間の中にそれを支える物質があるわけではありません。
]

#summary[箱の中の場を平面波に分けると、各成分は角振動数$sqrt(k^2 + m^2)$の独立な振動子です。\ 場のエネルギーは、成分ごとの$omega_(bold(k)) abs(alpha_(bold(k)))^2$の和になります。]

#exercise("E2-0", [同じ波数で向きが異なる波],kind:[例題])[
$ℏ=c=1$とし、体積$V=L^3$の立方体に周期境界条件を課します。質量$m>0$の自由な実スカラー場で、最も低い角振動数の次に低い角振動数を求めてください。

その値をもつ波数ベクトルはいくつありますか。独立な実数の基準座標の数も答えてください。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  場を成分に分けます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　1辺$L$の箱で周期的な境界条件を満たす$bold(k)$について、#h(1.2pt)$integral_V ee^(ii (bold(k) - bold(k)') dot bold(x)) dif^3 x = V delta_(bold(k) bold(k)')$を示し、これを使って、クライン-ゴルドン方程式から$dot.double(q)_(bold(k)) + omega_(bold(k))^2 q_(bold(k)) = 0$を導きなさい。],
    [(2)　$phi$が実数であることから、$q_(-bold(k)) = q_(bold(k))^*$を示しなさい。],
    [(3)　質量$m = 0.511$~MeVの場で、1辺$L = 1.0$~nmの箱の$bold(k) = (2 pi slash L)(1, 0, 0)$の成分の角振動数$omega_(bold(k))$をMeVで求め、$m$とくらべなさい（$ℏ c = 197.3$~#box[MeV·fm]）。],
  )
]

#exercise("s2.2", [2.2])[
  エネルギーを成分で書きます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ3と同じように、#h(1.2pt)$integral (nabla phi)^2 dif^3 x = sum_(bold(k)) k^2 abs(q_(bold(k)))^2$を示しなさい。],
    [(2)　ステップ4の$q_(bold(k))$、$dot(q)_(bold(k))$を入れて、$H = sum_(bold(k)) omega_(bold(k)) abs(alpha_(bold(k)))^2$を示しなさい。],
    [(3)　1~つの$bold(k)$の成分だけがある場$phi = (alpha ee^(ii (bold(k) dot bold(x) - omega t)) + "c.c.") slash sqrt(2 omega V)$について、エネルギーの密度を箱で平均した値を$alpha$で表しなさい（c.c. は複素共役）。],
  )
]

#exercise("s2.3", [2.3])[
  おもりの列と比べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ5の運動方程式から、分散関係$omega^2 = omega_0^2 + (4 K slash M) sin^2(k a slash 2)$を導きなさい。],
    [(2)　$k a = 0.1$と$k a = pi$で、おもりの列の$omega$と、連続の極限の$sqrt(omega_0^2 + v^2 k^2)$を、$omega_0 = 1$、$K slash M = 1$、$a = 1$として比べなさい。],
    [(3)　(2)の列（$a = 1$）を長さ$N a$の輪にすると、基準振動はいくつありますか。場ではいくつですか。また、場の基準振動のうち$abs(k) < pi slash a$を満たすものがいくつあるかを見積もり、おもりの列の基準振動の数と比べなさい。],
  )
]

#deepdive[
  基準振動の数え方は、黒体放射の計算（#box[第45巻]#sym.wj;#box[第8節]「黒体放射」）でも使いました。温度$T$の熱平衡にある古典的な場では、等分配則から、すべての基準振動が同じ平均のエネルギー$k_"B" T$をもつので、波数の大きい振動まで足すとエネルギーが無限大になってしまいます（レイリー-ジーンズの破たん）。

  量子化すると、波数の大きい振動はほとんど励起されなくなります。場を、間隔$a$の格子の上の量として計算機で扱う方法（格子場の理論）は、強い力（#box[第57巻]#sym.wj;#box[第9節]「強い相互作用」）の計算に欠かせない道具で、$a$を0に近づける極限で連続の場に戻します。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([場を平面波の成分に分け、各成分が角振動数$omega_(bold(k))$の調和振動子にしたがうことを示せる], [ステップ1・2、定義、式を読む（最初）、手が止まりやすいところ、確認問題2.1]),
  ([場のエネルギーが、成分ごとの$omega_(bold(k)) abs(alpha_(bold(k)))^2$の和になることを示せる], [ステップ3・4、定理、式を読む（2~つめ）、確認問題2.2]),
  ([おもりの列と比べ、連続の極限で場の基準振動になることを説明し、成分の数を見積もれる], [ステップ5・6、図2.1、#study-ref("read-2")[解説例「箱の中の基準振動の数」]、図2.2、よくある誤解、確認問題2.3]),
)

#nextsec([第3節　スカラー場の量子化])[
  基準振動の1~つ1~つを、#box[第40巻]と同じく量子力学の調和振動子にします。複素振幅$alpha_(bold(k))$が生成消滅演算子になり、場そのものが演算子になります。
]
]
