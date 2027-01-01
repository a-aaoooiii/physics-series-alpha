#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 重心の印（円に十字）
#let gmark(p, r: 0.11) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: c.red, thickness: 0.9pt))
  line((p.at(0) - r, p.at(1)), (p.at(0) + r, p.at(1)), stroke: (paint: c.red, thickness: 0.7pt))
  line((p.at(0), p.at(1) - r), (p.at(0), p.at(1) + r), stroke: (paint: c.red, thickness: 0.7pt))
}

// 図8.1：物体を小さな部分に分け、位置 r の小さな部分（体積 ΔV、質量 Δm = ρΔV）を1つの質点とみなす
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  catmull((1.4, 0.7), (3.0, 0.4), (4.4, 1.0), (4.7, 2.2), (3.6, 3.0), (2.0, 2.9), (1.0, 1.9), close: true, tension: 0.5, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  for i in range(9) {
    line((1.0 + 0.45 * i, 0.3), (1.0 + 0.45 * i, 3.1), stroke: (paint: c.sub, thickness: 0.3pt, dash: "dotted"))
  }
  for j in range(7) {
    line((0.9, 0.35 + 0.45 * j), (4.8, 0.35 + 0.45 * j), stroke: (paint: c.sub, thickness: 0.3pt, dash: "dotted"))
  }
  rect((3.25, 1.7), (3.7, 2.15), fill: c.orange-l, stroke: (paint: c.orange, thickness: 1pt))
  let O = (-0.3, -0.2)
  circle(O, radius: 0.05, fill: c.ink, stroke: none)
  content((O.at(0) - 0.08, O.at(1)), anchor: "east", lab(size: 8.5pt)[O])
  line(O, (3.25, 1.7), stroke: (paint: c.blue, thickness: 1.1pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  content((0.85, 0.3), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[$bold(r)$])
  content((3.75, 2.2), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$Delta V$])
  content((4.95, 1.4), anchor: "west", lab(size: 8pt, fill: c.orange)[$Delta m = rho Delta V$])
  line((4.9, 1.45), (3.72, 1.9), stroke: (paint: c.orange, thickness: 0.5pt))
})

// 図8.2：一様な半円板。左右の対になる小さな部分の x 座標は打ち消し合い、重心 G は y 軸の上の y = 4R/(3π)
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.3
  line(..range(37).map(i => (R * calc.cos(5deg * i), R * calc.sin(5deg * i))), close: true, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  line((-R - 0.4, 0), (R + 0.5, 0), stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.4))
  line((0, -0.3), (0, R + 0.5), stroke: (paint: c.ink, thickness: 0.6pt, dash: "dashed"), mark: (end: "stealth", fill: c.ink, scale: 0.4))
  content((R + 0.55, 0), anchor: "west", lab(size: 8.5pt)[$x$])
  content((0, R + 0.55), anchor: "south", lab(size: 8.5pt)[$y$])
  content((-0.08, -0.05), anchor: "north-east", lab(size: 8pt)[O])
  for sx in (-1, 1) {
    rect((sx * 1.2 - 0.15, 1.25), (sx * 1.2 + 0.15, 1.55), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  }
  content((1.2, 1.18), anchor: "north", lab(size: 8pt, fill: c.orange)[$(x, y)$])
  content((-1.2, 1.18), anchor: "north", lab(size: 8pt, fill: c.orange)[$(-x, y)$])
  let gy = 4 * R / (3 * calc.pi)
  gmark((0, gy))
  content((0.18, gy - 0.02), anchor: "west", lab(size: 8pt, fill: c.red)[G])
  line((R, -0.12), (R, 0.12), stroke: (paint: c.ink, thickness: 0.6pt))
  content((R, -0.15), anchor: "north", lab(size: 8pt)[$R$])
})

#opener(no: 8, title: [連続体の質量と重心], subtitle: [広がった物体を、小さな部分の集まりとして扱う])

#goals(time: [70〜90分],
  [これまで使ってきた#strong[密度]を、小さな部分の質量と体積の比として定義し直し、体積積分で物体の質量を求められる],
  [#strong[連続体の重心]を体積積分で表し、対称性を使って計算を減らしながら、半円板や半球の重心を求められる],
  [いくつかの部分からなる物体の重心を、部分ごとの重心から求められる],
)

#prereq[第3節（重心、重心の運動方程式）、第6・7節（重積分、体積積分、極座標・円筒座標・球座標と体積要素）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第3節では、いくつかの質点の重心を、質量で重みをつけた位置の平均として定義し、重心が外力だけで決まる運動をすることを示しました。

けれども、実際の板や球では質量が連続的に広がっているので、質点がいくつあるかは数えられません。

そこで、物体を小さな部分に分け、それぞれを1つの質点とみなして足し合わせ、分け方を細かくした極限をとります。

第6・7節で作った体積積分が、そのための道具です。この節では、まず密度を、この考え方に合う形で定義し直し、それを使って物体の質量と重心を計算します。

#recall(src: [第3・6・7節、第2巻第8節])[
  - 重心（第3節）：質点系の重心は $bold(R) = sum_i m_i bold(r)_i \/ M$（$M = sum_i m_i$）で、$M dif^2 bold(R) \/ upright(d) t^2 = bold(F)^"外"$ にしたがって動きます。
  - 体積積分（第6・7節）：$integral.triple_V f dif V$ は、小さな部分の体積 $Delta V$ と $f$ の値の積の和の極限です。体積要素は、直交座標で $dif x dif y dif z$、円筒座標で $s dif s dif phi dif z$、球座標で $r^2 sin theta dif r dif theta dif phi$ です。平面では、極座標の面積要素が $r dif r dif phi$ です。
  - 密度（第2巻第8節、第6・7節）：1 m³ あたりの質量です。第6・7節では、場所によって変わる密度から体積積分で質量を求めました。
]

#part[密度と質量]

#step(1, [小さな部分の質量と体積の比])[
  一様でない物体、たとえば、場所によって詰まり方の違う材料を考えます。物体の中の点 $bold(r)$ のまわりに、小さな体積 $Delta V$ の部分をとり、その質量を $Delta m$ とします（図8.1）。

  比 $Delta m \/ Delta V$ は、その部分の平均の「1 m³ あたりの質量」です。$Delta V$ を小さくしていくと、この比は、点 $bold(r)$ での値に近づきます。
]

#zu("8.1", fig81, [物体を小さな部分に分ける。位置 $bold(r)$ の小さな部分（体積 $Delta V$、橙）の質量は $Delta m = rho Delta V$ で、これを1つの質点とみなす。])

#definition(title: [定義　密度])[
  点 $bold(r)$ のまわりの小さな部分の質量 $Delta m$ と体積 $Delta V$ の比の、$Delta V$ を小さくした極限
  $ rho(bold(r)) = lim_(Delta V -> 0) (Delta m) / (Delta V) $
  を、点 $bold(r)$ での#strong[密度]（density）と呼びます。単位は kg/m³ です。

  これまで「1 m³ あたりの質量」として使ってきた密度を、場所によって変わってよい量として定義し直したものです。

  質量がこのように連続的に広がっているとみなす物体を、連続体（continuum）と呼びます。

  細い棒やひもでは 1 m あたりの質量を線密度（linear density）$lambda$（単位 kg/m）、薄い板では 1 m² あたりの質量を面密度（surface density）$sigma$（単位 kg/m²）として、同じように定義します。
]

ここで「$Delta V$ を小さくする」といっても、原子の大きさまで小さくするわけではありません。原子どうしのすき間まで見ると、質量はとびとびにしかありません。

ここでの $Delta V$ は、物体全体に比べて十分に小さく、それでも原子をたくさん含む大きさです。そのような大きさの範囲で、比 $Delta m \/ Delta V$ がほとんど変わらないとき、連続体として扱えます。

#theorem(title: [連続体の質量])[
  密度 $rho(bold(r))$ の物体の質量は
  $ M = integral.triple_V rho dif V $
  です。細い棒では $M = integral lambda dif ell$（$dif ell$ は棒に沿った長さ）、薄い板では $M = integral.double sigma dif A$ です。
]

小さな部分の質量は $Delta m approx rho Delta V$ なので、全部を足して分け方を細かくした極限が、体積積分になります。密度がどこでも同じ（一様な）物体なら、$M = rho V$ で、これまでの「密度 $times$ 体積」に戻ります。

#part[連続体の重心]

#step(2, [質点系の重心の式を、積分に書きかえる])[
  物体を小さな部分に分け、$i$ 番目の部分（位置 $bold(r)_i$、質量 $Delta m_i approx rho(bold(r)_i) Delta V$）を質点とみなすと、第3節の重心の式は
  $ bold(R) approx 1 / M sum_i rho(bold(r)_i) bold(r)_i Delta V $
  です。分け方を細かくした極限は、ベクトル $rho bold(r)$ の体積積分（成分ごとの体積積分）になります。
]

#definition(title: [定義　連続体の重心])[
  密度 $rho(bold(r))$、質量 $M$ の物体の重心を
  $ bold(R) = 1 / M integral.triple_V rho bold(r) dif V $
  と定義し、#strong[連続体の重心]（center of mass of a continuum）と呼びます。

  成分では $X = (1 \/ M) integral.triple_V rho x dif V$ などです。棒や板では、$rho dif V$ を $lambda dif ell$ や $sigma dif A$ に置きかえます。
]

各部分を質点とみなす考え方なので、第3節の重心の運動方程式 $M dif^2 bold(R) \/ upright(d) t^2 = bold(F)^"外"$ は、連続体の重心についてもそのまま成り立ちます。

部分どうしがおよぼし合う力は内力で、作用反作用の法則から2つずつ打ち消し合うからです。

#readeq[
  - #strong[意味]：重心は、質量で重みをつけた位置の平均です。同じ体積なら、密度が大きい部分ほど平均をとるときの重みが大きくなります。
  - #strong[符号]：$rho > 0$ なので、物体がすべて $x > 0$ の側にあれば $X > 0$ です。重心の $x$ 座標は、物体の点の $x$ 座標のいちばん小さい値と大きい値のあいだにあります。
  - #strong[単位]：$rho bold(r) dif V$ の単位は、kg/m³ と m と m³ の積で kg·m です。それを質量 $M$（kg）で割るので、位置の単位 m になります。
  - #strong[確かめ]：密度が一様なら、$rho$ を積分の外に出すと $M = rho V$ と約し合い、重心は $bold(R) = (1 \/ V) integral.triple_V bold(r) dif V$ です。重心は、物体の形だけで決まります。質量が小さな塊 $m_i$ に分かれて集まっているだけなら、塊ごとの積分が $m_i bold(r)_i$ になり、第3節の質点系の式に戻ります。
]

#example("read-22",title: [密度の変わる棒])[
  長さ $L$ の細い棒を $0 <= x <= L$ に置き、線密度が $lambda = lambda_0 (1 + x \/ L)$ と、右ほど重くなるとします。質量は
  $ M = integral_0^L lambda_0 (1 + x / L) dif x = lambda_0 (L + L / 2) = 3 / 2 lambda_0 L $
  です。重心は
  $ X = 1 / M integral_0^L lambda_0 (1 + x / L) x dif x = 1 / M lambda_0 (L^2 / 2 + L^2 / 3) = (5 \/ 6) / (3 \/ 2) L = 5 / 9 L $
  で、まん中 $L \/ 2$ より少し右（重いほう）にずれます。
]

#step(3, [対称性で計算を減らす])[
  物体の形も密度も、$y z$ 平面について左右対称（$(x, y, z)$ と $(-x, y, z)$ で同じ）だとします。重心の $x$ 成分の積分 $integral.triple_V rho x dif V$ では、点 $(x, y, z)$ の小さな部分と、鏡に映した点 $(-x, y, z)$ の小さな部分が、同じ質量で $x$ が逆符号なので、2つずつ打ち消し合います。

  したがって $X = 0$ で、重心は対称面の上にあります。対称な面がいくつもあれば、重心はそれらの交わりの上にあります。

  とくに、$z$ 軸のまわりに回しても形も密度も変わらない物体（円柱・円錐・半球など）は、$z$ 軸を含むどの平面についても左右対称なので、重心は $z$ 軸の上にあります。
]

#example("read-23",title: [一様な半円板の重心])[
  半径 $R$ の一様な半円板を、$y >= 0$ の側に置きます（図8.2）。$y$ 軸について左右対称なので $X = 0$ です。

  面密度を $sigma$ とすると、質量は $M = sigma pi R^2 \/ 2$ です。$Y$ は、極座標（$y = r sin phi$、$0 <= r <= R$、$0 <= phi <= pi$）で
  $ Y = 1 / M integral_0^pi (integral_0^R sigma r sin phi times r dif r) dif phi = 1 / M sigma R^3 / 3 [-cos phi]_0^pi = (2 sigma R^3 \/ 3) / (sigma pi R^2 \/ 2) = (4 R) / (3 pi) $
  です。$4 \/ (3 pi) approx 0.42$ なので、重心は中心から半径の4割ほどのところにあります。
]

#zu("8.2", fig82, [一様な半円板。点 $(x, y)$ と $(-x, y)$ の小さな部分（橙）の $x$ は打ち消し合うので、重心 G は $y$ 軸（破線）の上の、$y = 4 R \/ (3 pi)$ にある。])

#example("read-24",title: [一様な半球の重心])[
  半径 $R$ の一様な半球（$z >= 0$ の側）では、$z$ 軸のまわりの対称性から、重心は $z$ 軸の上にあります。

  体積は $V = (2 \/ 3) pi R^3$ です。球座標（$z = r cos theta$、$0 <= theta <= pi \/ 2$）では $z dif V = r^3 cos theta sin theta dif r dif theta dif phi$ で、範囲がどれもただの数なので、第7節の#study-ref("read-19")[解説例「球の体積」]と同じように、3つの積分の積に分かれます。

  このときは積分記号を変数ごとに分けて、それぞれの積分記号のすぐあとに、その変数の関数と $dif$ を書きます（3つの積分をかけ合わせる、という意味です）。
  $ integral.triple_V z dif V = integral_0^(2 pi) dif phi integral_0^(pi \/ 2) cos theta sin theta dif theta integral_0^R r^3 dif r = 2 pi times 1 / 2 times R^4 / 4 = (pi R^4) / 4 $
  なので、$Z = (pi R^4 \/ 4) \/ ((2 \/ 3) pi R^3) = 3 R \/ 8$ です。ここで $theta$ の積分は、置換積分（第1巻第6節）で $u = sin theta$ とおくと $integral_0^1 u dif u = 1 \/ 2$ です。
]

#part[部分に分けて求める]

#step(4, [いくつかの部分からなる物体])[
  物体が、質量 $M_1$、$M_2$ の2つの部分からできていて、それぞれの重心が $bold(R)_1$、$bold(R)_2$ だとします。全体の積分 $integral.triple rho bold(r) dif V$ は、部分ごとの積分の和で、部分ごとの積分はそれぞれ $M_1 bold(R)_1$、$M_2 bold(R)_2$ です。したがって
  $ bold(R) = (M_1 bold(R)_1 + M_2 bold(R)_2) / (M_1 + M_2) $
  で、各部分を「その重心に全質量を集めた質点」とみなしてよいことがわかります。
]

この式は、穴のあいた物体にも使えます。穴のあいた物体は、「穴をふさいだ物体」から「穴の部分」を取り去ったものなので、穴の部分を負の質量 $-M_2$ として同じ式を使えます（確認問題8.3）。

#misread[
  「重心は、いつも物体の形のまん中にある」は誤りです。密度が一様でないと、ずれることがあります。

  #study-ref("read-22")[解説例「密度の変わる棒」]の重心は、まん中の $L \/ 2$ ではなく、重いほうに寄った $5 L \/ 9$ です。重心は、形だけでなく、質量がどこに多いかで決まります。

  なお、重心が物体のないところにくることもあります（第3節の手が止まりやすいところ、確認問題8.1(2)）。
]

#stuck[
  #qa(
    [重心の積分で、$bold(r)$ はベクトルなのに、どうやって積分するのですか。],
    [成分ごとに積分します。$integral.triple_V rho bold(r) dif V$ は、$x$、$y$、$z$ 成分をそれぞれ $integral.triple_V rho x dif V$、$integral.triple_V rho y dif V$、$integral.triple_V rho z dif V$ とするベクトルです。対称性で0になる成分は、計算する前に0とわかるので、残りの成分だけを計算すれば十分です。],
  )
]

#summary[密度は小さな部分の質量と体積の比の極限で、質量は $M = integral.triple rho dif V$ です。\ 重心は $bold(R) = (1 \/ M) integral.triple rho bold(r) dif V$ で、対称性と部分への分け方で計算を減らせます。]

#exercise("E8-0", [棒を置き直す],kind:[例題])[
線密度が $lambda(x)=c x$（$c>0$）の棒が $0<=x<=L$ にあります。両端を入れ替えて同じ区間に置くと、重心の座標はどう変わりますか。
]

#part[確認問題]

#exercise("s8.1", [8.1])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　長さ $L$ の細い棒（$0 <= x <= L$）の線密度が $lambda = lambda_0 x \/ L$ のとき、質量と重心を求めなさい。],
    [(2)　半径 $R$ の一様な細い半円形の針金（$x^2 + y^2 = R^2$、$y >= 0$）の重心を求めなさい。針金に沿った長さは、角 $phi$ が $dif phi$ だけ変わるあいだに $R dif phi$ です。],
    [(3)　1辺 $1.0 times 10^(-6)$~m の立方体の中の空気（密度 1.2 kg/m³）の質量と、分子の数を求めなさい（分子1個の質量は $4.8 times 10^(-26)$~kg）。この大きさの $Delta V$ で、比 $Delta m \/ Delta V$ を密度として扱ってよい理由を説明しなさい。],
  )
]

#exercise("s8.2", [8.2])[
  底面の半径 $R$、高さ $h$ の一様な円錐を、底面の中心を原点、頂点を $(0, 0, h)$ に置きます。高さ $z$ での断面は、半径 $R (1 - z \/ h)$ の円です。

  重心が底面から $h \/ 4$ の高さにあることを示しなさい。
]

#exercise("s8.3", [8.3])[
  半径 $2 a$ の一様な円板から、半径 $a$ の円板を切り抜きます。切り抜く円の中心は、大きな円板の中心から $a$ だけ離れた点で、切り抜く円は大きな円の縁に内側から接します。残った板の重心の位置を求めなさい。
]

#exercise("s8.4", [8.4])[
  半径 $R$ の一様な薄い半球の殻（球面の $z >= 0$ の部分。面密度 $sigma$）を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　球座標の小さな部分（第7節ステップ4）で $Delta r$ の辺を除くと、半径 $R$ の球面の小さな部分の面積は $R^2 sin theta Delta theta Delta phi$ です。これを使って、殻の面積が $2 pi R^2$ であることを確かめなさい。],
    [(2)　殻の重心が $z = R \/ 2$ にあることを示し、中身の詰まった半球の重心（$3 R \/ 8$）と比べて、どちらが高いかを答えなさい。],
  )
]

#deepdive[
  一様な重力のもとでは、重心を、重力がはたらく点（重力の作用点）と考えてかまいません。各部分にはたらく重力 $Delta m bold(g)$ のトルクの和が、重心に全質量を集めたときの重力のトルクに等しくなるからです。

  けれども、重力の強さや向きが場所によって変わるとき（大きな天体のそばの細長い物体など）は、重力の作用点は重心からずれます。

  この違いは、月が地球の海に起こす潮の満ち引きにも関係しています。また、質量の代わりに電荷が連続的に広がっているときも、同じように小さな部分に分けて積分します（第17巻第3節「電場の計算」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([密度を定義し直し、体積積分で物体の質量を求められる], [ステップ1、図8.1、密度の定義、定理「連続体の質量」、確認問題8.1(1)・8.1(3)・8.4(1)]),
  ([連続体の重心を体積積分で表し、対称性を使って重心を求められる], [ステップ2・3、連続体の重心の定義、式を読む、#study-ref("read-22")[解説例「密度の変わる棒」]、#study-ref("read-23")[解説例「一様な半円板の重心」]、#study-ref("read-24")[解説例「一様な半球の重心」]、図8.2、よくある誤解、手が止まりやすいところ、確認問題8.1・8.2・8.4]),
  ([いくつかの部分からなる物体の重心を、部分ごとの重心から求められる], [ステップ4、確認問題8.3]),
)

#nextsec([第9節　慣性モーメント])[
  重心は、質量の「位置の平均」でした。次の節では、物体が軸のまわりに回るとき、質量が軸からどれだけ離れて分布しているかを表す量（慣性モーメント）を、同じように体積積分で求めます。この量が、回る物体の運動エネルギーを決めます。
]
]
