#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
#let xm(p, col, w: 1.3pt) = {
  import cetz.draw: *
  let d = 0.08
  line((p.at(0) - d, p.at(1) - d), (p.at(0) + d, p.at(1) + d), stroke: (paint: col, thickness: w))
  line((p.at(0) - d, p.at(1) + d), (p.at(0) + d, p.at(1) - d), stroke: (paint: col, thickness: w))
}

#let fig111 = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  // 座標軸（figs.typ の axes2 と同じ線と文字、下半分には外側の根しかないので、虚軸の下側を短くする）
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-2.25, 0), (2.25, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.05), (0, 2.25), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.31, 0), anchor: "west", text(size: 8pt, fill: c.sub)[実軸])
  content((0, 2.31), anchor: "south", text(size: 8pt, fill: c.sub)[虚軸])
  let R = 1.7
  line((-R, 0), (R, 0), stroke: (paint: c.blue, thickness: 1.4pt))
  arc((R, 0), start: 0deg, stop: 180deg, radius: R, stroke: (paint: c.orange, thickness: 1.2pt))
  // 実軸の向きの矢印は、原点（虚軸との交点）から離して置く
  arr((-1.25, 0), (-0.7, 0), color: c.blue, w: 1.4pt, s: 0.6)
  arr((0.4, R - 0.05), (0.0, R), color: c.orange, w: 1.2pt, s: 0.6)
  let s = 0.7071
  // 内側の根は赤の太い×、外側の根は灰の細い×（白黒でも太さで区別できる）
  xm((s, s), c.red, w: 1.6pt)
  xm((-s, s), c.red, w: 1.6pt)
  xm((s, -s), c.line, w: 0.8pt)
  xm((-s, -s), c.line, w: 0.8pt)
  content((s + 0.1, s + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.red)[$upright(e)^(upright(i) pi \/ 4)$])
  content((-s - 0.1, s + 0.08), anchor: "south-east", lab(size: 8pt, fill: c.red)[$upright(e)^(3 upright(i) pi \/ 4)$])
  content((-R, -0.08), anchor: "north", lab(size: 8pt)[$-R$])
  content((R, -0.08), anchor: "north", lab(size: 8pt)[$R$])
  content((1.25, 1.3), anchor: "south-west", lab(fill: c.orange)[$C_R$])
})

#let fig112 = cetz.canvas(length: 0.9cm, {
  import cetz.draw: *
  let sx = 3.0 / (calc.pi / 2)
  let sy = 2.2
  line((0, 0), (3.5, 0), mark: (end: "stealth", fill: c.ink, scale: 0.5), stroke: (paint: c.ink, thickness: 0.6pt))
  line((0, 0), (0, 2.7), mark: (end: "stealth", fill: c.ink, scale: 0.5), stroke: (paint: c.ink, thickness: 0.6pt))
  curve(t => (t * sx, calc.sin(t * 1rad) * sy), 0, calc.pi / 2, n: 60, stroke: (paint: c.blue, thickness: 1.2pt))
  line((0, 0), (3.0, sy), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  line((3.0, 0), (3.0, sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
  content((3.0, -0.1), anchor: "north", lab(size: 8pt)[$pi \/ 2$])
  content((3.6, 0), anchor: "west", lab(size: 8pt)[$theta$])
  content((-0.1, sy), anchor: "east", lab(size: 8pt)[$1$])
  content((1.2, 1.75), anchor: "south-east", lab(fill: c.blue)[$sin theta$])
  content((2.0, 1.0), anchor: "north-west", lab(fill: c.orange)[$2 theta \/ pi$])
})

#opener(no: 11, title: [留数で解く実積分], subtitle: [半円を足して閉じる])

#goals(time: [80〜100分],
  [実軸の上の積分に大きな半円を足して閉じ、留数定理で $integral_(-infinity)^infinity$ の積分を計算できる（半円に沿う積分が0に近づくことを見積もりで示すことも含む）],
  [0から $2 pi$ までの三角関数の積分を、単位円を反時計回りに1周する複素積分に置きかえて計算できる],
  [ジョルダンの補題を示し、それを使って $upright(e)^(upright(i) k x)$ を含む積分（フーリエ積分の形）を計算し、閉じる側の選び方を説明できる],
)

#prereq[第10節「留数定理」、第6節「複素積分」、第2巻第7節「オイラーの公式」（3つとも下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

振動の応答を時間の関数に戻すとき（第12節）など、物理では、$upright(e)^(-upright(i) omega t)$ や $upright(e)^(upright(i) k x)$ をかけて実軸全体で積分する形がよく出てきます。

第10巻のフーリエ変換の形で、この節では、この形の積分をフーリエ積分と呼びます。ところが、たとえば $integral_(-infinity)^infinity cos(k x) \/ (x^2 + a^2) dif x$ の原始関数は、これまでに知っている関数（多項式、指数・対数関数、三角関数とその逆関数）の組み合わせでは書けません。

$integral_(-infinity)^infinity dif x \/ (x^4 + 1)$ も、$x^4 + 1 = (x^2 + sqrt(2) x + 1)(x^2 - sqrt(2) x + 1)$ と因数分解して部分分数に分ければ計算できるものの、かなりの手間がかかります。

第10節で、閉じた曲線に沿った積分は、内側の留数の和で決まることを見ました。この節では、実軸を「閉じた曲線の一部」と見て、留数定理でこうした積分を計算します。

#recall(src: [第10節・第6節・第2巻第7節])[
  - 留数定理：$f$ が、閉じた曲線 $C$ の上と内側で、内側の有限個の点 $z_1, z_2, dots$ を除いて正則なら、$C$ を反時計回りにたどる積分は $integral.cont_C f dif z = 2 pi upright(i) sum_j op("Res")(f, z_j)$、時計回りなら $-2 pi upright(i) sum_j op("Res")(f, z_j)$ です。1位の極 $z_j$ では、$f = g \/ h$（$h(z_j) = 0$、$h'(z_j) != 0$）として $op("Res")(f, z_j) = g(z_j) \/ h'(z_j)$ です。
  - 複素積分：曲線 $C$ を $z(t)$（$alpha <= t <= beta$）と表すと $integral_C f dif z = integral_alpha^beta f(z(t)) thin z'(t) dif t$ です。和の絶対値は絶対値の和以下なので $abs(integral_C f dif z) <= integral_C abs(f) abs(dif z)$ で、$abs(dif z)$ は1歩の長さです（円 $z = R upright(e)^(upright(i) theta)$ の上では $R dif theta$）。とくに、$C$ の長さ $L$ と、$C$ の上での $abs(f)$ の最大値 $M$ で $abs(integral_C f dif z) <= M L$ です。
  - $z = x + upright(i) y$ なら $abs(upright(e)^(upright(i) z)) = upright(e)^(-y)$ です（第6節の確認問題6.3）。$k$ が実数なら、同じ計算で $abs(upright(e)^(upright(i) k z)) = upright(e)^(-k y)$ です。
  - オイラーの公式から、$cos theta = (upright(e)^(upright(i) theta) + upright(e)^(-upright(i) theta)) \/ 2$、$sin theta = (upright(e)^(upright(i) theta) - upright(e)^(-upright(i) theta)) \/ (2 upright(i))$ です。
]

#part[大きな半円を足して閉じる]

$integral_(-infinity)^infinity dif x \/ (1 + x^2)$ を、留数定理で計算してみます。この積分は、$x = tan theta$ と置換すると $dif x = upright(d) theta \/ cos^2 theta$、$1 + x^2 = 1 \/ cos^2 theta$ から $dif x \/ (1 + x^2) = upright(d) theta$ となり、$theta$ を $-pi \/ 2$ から $pi \/ 2$ まで積分して $pi$ です。答えがわかっているので、方法の確かめになります。

#step(1, [閉じた曲線を作る])[
  実軸の上の区間 $[-R, R]$ と、上半分の平面にある半径 $R$ の半円 $C_R$ をつなぎ、反時計回りの閉じた曲線にします。図11.1の×は、#study-ref("read-19")[解説例「$integral_(-infinity)^infinity dif x \/ (x^4 + 1)$」]で使う $z^4+1=0$ の根です。

  $f(z) = 1 \/ (1 + z^2)$ の特異点は $plus.minus upright(i)$ で、$R > 1$ なら、内側にあるのは $upright(i)$ だけです。
]

#zu("11.1", fig111, [実軸の区間 $[-R,R]$ と上半円の弧 $C_R$ をつないで反時計回りに進みます。×は $z^4+1=0$ の根です。内側には赤い2つの根だけが入ります。])

#step(2, [留数定理を使う])[
  第10節の#study-ref("read-16")[解説例「留数の計算」]で求めたとおり、$op("Res")(f, upright(i)) = 1 \/ (2 upright(i))$ なので
  $ integral_(-R)^R (dif x)/(1 + x^2) + integral_(C_R) (dif z)/(1 + z^2) = 2 pi upright(i) dot 1/(2 upright(i)) = pi $
  です。
]

#step(3, [半円に沿う積分は0に近づく])[
  第6節の#study-ref("read-13")[解説例「大きな半円の上の積分」]で見たとおり、半円の上の積分の大きさは $pi R \/ (R^2 - 1)$ 以下で、$R -> infinity$ で0に近づきます。いっぽう、実軸の上の積分 $integral_(-R)^R$ は、$R -> infinity$ で求めたい積分に近づきます（両端をそろえて動かしてよい理由は、定理のあとで見ます）。だから
  $ integral_(-infinity)^infinity (dif x)/(1 + x^2) = pi $
  です。置換積分の答えと一致します。
]

この方法は、もっと一般的に使えます。

#theorem(title: [定理　有理関数の積分])[
  $P$、$Q$ を多項式とし、$Q$ の次数が $P$ の次数より2以上大きく、$Q$ が実軸の上で0にならないとします。このとき
  $ integral_(-infinity)^infinity (P(x))/(Q(x)) dif x = 2 pi upright(i) sum_(op("Im") z_j > 0) op("Res")(P/Q, z_j) $
  です。和は、上半分の平面にある極 $z_j$ についてとります。
]

条件の役目を見ておきます。まず、次数の条件で、半円に沿う積分が0に近づきます。$P$ の最高次の項を $p z^n$、$Q$ の最高次の項を $q z^(n + d)$（$d >= 2$）とし、分子を $z^n$、分母を $z^(n + d)$ でくくると、$P \/ Q = (1 \/ z^d) dot (p + dots.c) \/ (q + dots.c)$ と書けます。

「$dots.c$」は $1 \/ z$、$1 \/ z^2$、… に定数をかけた項なので、$abs(z)$ が大きいと右の分数は $p \/ q$ に近づき、その大きさは $2 abs(p \/ q)$ より小さくなります。

$abs(z) >= 1$ なら $abs(z)^d >= abs(z)^2$ なので、$K = 2 abs(p \/ q)$ として $abs(P \/ Q) <= K \/ abs(z)^2$ です。だから、$R$ が大きいと、半円の積分の大きさは $(K \/ R^2) times pi R = pi K \/ R$ 以下で、0に近づきます。

次数の条件には、もう1つ役目があります。$integral_(-infinity)^infinity$ は、本当は $integral_(-A)^B$ で、左の端 $-A$ と右の端 $B$ を別々に遠くへ動かしたときの極限です。

ステップ3のように $A = B = R$ とそろえてよいのは、$abs(x)$ が大きいところで $abs(P \/ Q) <= K \/ x^2$ だからです。右の端を $B$ から先へどれだけ動かしても、積分の変わる分は $integral_B^infinity K \/ x^2 dif x = K \/ B$ 以下で、$B -> infinity$ で0に近づきます。

左の端も同じなので、端をどう動かしても、積分は同じ値に落ち着きます。この条件がないと、そろえるかどうかで答えが変わることがあります。

たとえば奇関数 $x \/ (x^2 + 1)$ では、$integral_(-R)^R$ はどの $R$ でも0ですが、$integral_(-A)^(2 A)$ は $A -> infinity$ で $ln 2$ に近づきます。

$Q$ が実軸の上で0にならないという条件は、積分路の上に極が来ないためのものです。極が積分路の上にあると、留数定理は使えません（第10節の手が止まりやすいところ）。

#example("read-19",split:false,title: [$integral_(-infinity)^infinity dif x \/ (x^4 + 1)$])[
  $z^4 = -1 = upright(e)^(upright(i) pi)$ の解は、$upright(e)^(upright(i) pi \/ 4)$、$upright(e)^(3 upright(i) pi \/ 4)$、$upright(e)^(5 upright(i) pi \/ 4)$、$upright(e)^(7 upright(i) pi \/ 4)$ で、上半分の平面にあるのは最初の2つです（図11.1）。4つの根はどれも違い、$h = z^4 + 1$ の導関数 $h' = 4 z^3$ は根で0にならないので、どれも1位の極です。

  上半分の極を $z_j$ とし、思い出そうの $g \/ h'$ で $g = 1$ とすると
  $ op("Res")(1/(z^4 + 1), z_j) = 1/(4 z_j^3) = z_j/(4 z_j^4) = -z_j/4 $
  です。分母と分子に $z_j$ をかけ、$z_j^4 = -1$ を使いました。2つの極の和は
  $ (1 + upright(i))/sqrt(2) + (-1 + upright(i))/sqrt(2) = sqrt(2) upright(i) $
  なので、留数の和は $-sqrt(2) upright(i) \/ 4$ で
  $ integral_(-infinity)^infinity (dif x)/(x^4 + 1) = 2 pi upright(i) dot (-(sqrt(2) upright(i))/4) = (sqrt(2) pi)/2 = pi/sqrt(2) $
  です。被積分関数は正なので、答えが正の実数になることも確かめられます。
]

#part[三角関数の積分を、単位円に沿った積分にする]

$0$ から $2 pi$ までの $cos theta$、$sin theta$ の式の積分は、$z = upright(e)^(upright(i) theta)$ とおくと、単位円を1周する複素積分になります。

$dif z = upright(i) upright(e)^(upright(i) theta) dif theta = upright(i) z dif theta$ と、オイラーの公式から
$ dif theta = (dif z)/(upright(i) z), quad cos theta = 1/2 (z + 1/z), quad sin theta = 1/(2 upright(i)) (z - 1/z) $
です。こう置きかえてよいのは、思い出そうの複素積分の定義で、単位円を $z(theta) = upright(e)^(upright(i) theta)$（$0 <= theta <= 2 pi$）と表すと、$integral.cont G(z) dif z = integral_0^(2 pi) G(z(theta)) thin upright(i) z(theta) dif theta$ になるからです。

$G(z)$ を「$theta$ の式を $z$ で書き直して $upright(i) z$ で割ったもの」にすれば、右辺はもとの $theta$ の積分そのものです。

#example("read-20",split:false,title: [$integral_0^(2 pi) dif theta \/ (2 + cos theta)$])[
  置きかえると、単位円 $abs(z) = 1$ に沿って
  $ integral.cont 1/(2 + (z + 1 \/ z) \/ 2) (dif z)/(upright(i) z) = integral.cont (2 dif z)/(upright(i) (z^2 + 4 z + 1)) $
  です（分母と分子に $2 z$ をかけました）。$z^2 + 4 z + 1 = 0$ の解は $z = -2 plus.minus sqrt(3)$ で、単位円の内側にあるのは $z_1 = -2 + sqrt(3) approx -0.27$ だけです。

  $g = 2$、$h = upright(i) (z^2 + 4 z + 1)$ とすると $h' = upright(i) (2 z + 4)$ なので、$z_1$ での留数は
  $ 2/(upright(i) (2 z_1 + 4)) = 2/(upright(i) dot 2 sqrt(3)) = 1/(upright(i) sqrt(3)) $
  で、積分は $2 pi upright(i) times 1 \/ (upright(i) sqrt(3)) = 2 pi \/ sqrt(3)$ です。被積分関数は正で、$1 \/ 3$ と $1$ のあいだにあるので、答えは $2 pi \/ 3$ と $2 pi$ のあいだのはずです。

  $2 pi \/ sqrt(3) approx 3.63$ は、この範囲に入っています。
]

#part[ジョルダンの補題と、フーリエ積分の形]

$integral_(-infinity)^infinity cos(k x) \/ (x^2 + a^2) dif x$（$k > 0$、$a > 0$）を考えます。$cos(k x) = op("Re")[upright(e)^(upright(i) k x)]$ なので、$upright(e)^(upright(i) k z) \/ (z^2 + a^2)$ を上と同じ曲線で積分します。$cos(k z) = (upright(e)^(upright(i) k z) + upright(e)^(-upright(i) k z)) \/ 2$ のままにしないのは、思い出そうの式から $upright(e)^(upright(i) k z)$ の大きさは $upright(e)^(-k y)$、$upright(e)^(-upright(i) k z)$ の大きさは $upright(e)^(k y)$ で、上半分でも下半分でも片方の項が大きくなるからです（第5節で見た、$cos z$ が1を超える理由と同じです）。

$upright(e)^(upright(i) k z)$ だけなら、上半分の平面では大きさが1以下です。

この例は分母が $R^2$ で大きくなるので、半円に沿う積分は、これまでの見積もりで0に近づきます。ところが、$x sin(k x) \/ (x^2 + a^2)$ のように、$upright(e)^(upright(i) k z)$ にかかる部分 $z \/ (z^2 + a^2)$ が $1 \/ R$ の速さでしか小さくならない積分では、うまくいきません。

半円の上では $abs(z \/ (z^2 + a^2)) <= R \/ (R^2 - a^2)$（第6節の#study-ref("read-13")[解説例「大きな半円の上の積分」]と同じ見積もり）なので、$M = R \/ (R^2 - a^2)$、$L = pi R$ として $M L = pi R^2 \/ (R^2 - a^2)$ となり、$R -> infinity$ で $pi$ に近づくだけです。

そこで、$upright(e)^(upright(i) k z)$ が上半分の平面で#strong[指数関数的に]小さくなることを使います。この考えをまとめたのが、次のジョルダンの補題（Jordan's lemma）です。

#theorem(title: [定理　ジョルダンの補題])[
  $k > 0$ とします。上半分の平面の半円 $C_R$ の上で $abs(g(z)) <= M_R$ で、$R -> infinity$ で $M_R -> 0$ なら
  $ lim_(R -> infinity) integral_(C_R) upright(e)^(upright(i) k z) g(z) dif z = 0 $
  です。$k < 0$ なら、$z$ を $-z$ に置きかえると下半分の半円が上半分の半円に移るので、下半分の平面の半円で、同じことが成り立ちます。
]

#step(4, [補題を示す：半分の区間にまとめる])[
  $k > 0$ とし、$z = R upright(e)^(upright(i) theta)$（$0 <= theta <= pi$）とすると、$abs(upright(e)^(upright(i) k z)) = upright(e)^(-k R sin theta)$、$abs(dif z) = R dif theta$ です。$upright(e)^(upright(i) k z)$ の大きさは半円の上で大きく変わるので、$M L$ でまとめずに、思い出そうの $integral_C abs(f) abs(dif z)$ で押さえます。
  $ abs(integral_(C_R) upright(e)^(upright(i) k z) g dif z) <= M_R R integral_0^pi upright(e)^(-k R sin theta) dif theta = 2 M_R R integral_0^(pi \/ 2) upright(e)^(-k R sin theta) dif theta $
  最後の等号では、$sin theta$ のグラフが $theta = pi \/ 2$ について左右対称なので、半分の区間の積分を2倍にしました。
]

#step(5, [補題を示す：$sin theta >= 2 theta \/ pi$ で押さえる])[
  図11.2のように、$0 <= theta <= pi \/ 2$ では、$sin theta$ は $2 theta \/ pi$ 以上です。式で確かめるには、差 $D(theta) = sin theta - 2 theta \/ pi$ を見ます。$D(0) = D(pi \/ 2) = 0$ で、$D'(theta) = cos theta - 2 \/ pi$ は、$cos theta$ が1から0へ減るので、はじめは正、途中から負です。

  $D$ は初めは増加し、その後は減少するので、両端の値0より小さくなりません。この不等式と $k > 0$ から $upright(e)^(-k R sin theta) <= upright(e)^(-2 k R theta \/ pi)$ で、右辺の積分は、$c = 2 k R \/ pi$ として原始関数 $-upright(e)^(-c theta) \/ c$ を使うと
  $ integral_0^(pi \/ 2) upright(e)^(-2 k R theta \/ pi) dif theta = pi/(2 k R) (1 - upright(e)^(-k R)) < pi/(2 k R) $
  です。だから、ステップ4の右辺は $2 M_R R dot pi \/ (2 k R) = pi M_R \/ k$ より小さく、$R -> infinity$ で $M_R -> 0$ なので0に近づきます。
]

#zu("11.2", fig112, [$0<theta<pi \/ 2$ では、実線 $sin theta$ は両端を結ぶ破線 $2 theta \/ pi$ より上にあります。両端では値が一致します。])

$k < 0$ のときは、下半分の半円を
$ z = R upright(e)^(-upright(i) theta) quad (0 <= theta <= pi) $
と表します。$z = R cos theta - upright(i) R sin theta$ で $y = -R sin theta$ なので、$k = -abs(k)$ に注意すると
$ abs(upright(e)^(upright(i) k z)) = upright(e)^(-k y) = upright(e)^(k R sin theta) = upright(e)^(-abs(k) R sin theta) $
です。$abs(dif z) = R dif theta$ も同じなので、ステップ4・5の $k$ を $abs(k)$ に置きかえた計算で、下半分の半円の積分の大きさは $pi M_R \/ abs(k)$ より小さく、0に近づきます。

これで、補題の $k < 0$ の場合も示せました。

#example("read-21",split:false,title: [$integral_(-infinity)^infinity cos(k x) \/ (x^2 + a^2) dif x$（$k > 0$、$a > 0$）])[
  上半分の平面にある極は $z = upright(i) a$ だけで、$g = upright(e)^(upright(i) k z)$、$h = z^2 + a^2$（$h' = 2 z$）として、留数は
  $ op("Res")((upright(e)^(upright(i) k z))/(z^2 + a^2), upright(i) a) = (upright(e)^(upright(i) k dot upright(i) a))/(2 upright(i) a) = (upright(e)^(-k a))/(2 upright(i) a) $
  です。半円の上では $abs(1 \/ (z^2 + a^2)) <= 1 \/ (R^2 - a^2)$ が0に近づくので、ジョルダンの補題で、半円に沿う積分は0に近づきます。実軸の上では $abs(upright(e)^(upright(i) k x) \/ (x^2 + a^2)) <= 1 \/ (x^2 + a^2)$ なので、定理のあとで見たのと同じ理由で、両端をそろえて動かしてかまいません。だから
  $ integral_(-infinity)^infinity (upright(e)^(upright(i) k x))/(x^2 + a^2) dif x = 2 pi upright(i) (upright(e)^(-k a))/(2 upright(i) a) = pi/a upright(e)^(-k a) $
  です。左辺の実部が求めたい積分です（虚部の $sin(k x)$ の積分は、被積分関数が奇関数なので0です）。
  $ integral_(-infinity)^infinity (cos(k x))/(x^2 + a^2) dif x = pi/a upright(e)^(-k a) $
]

#readeq[
  - #strong[意味]：ローレンツ型の関数 $1 \/ (x^2 + a^2)$（$x = 0$ で山になり、幅はおよそ $a$、遠くでは $1 \/ x^2$ のように小さくなる形）を $cos(k x)$ で振動させて足し合わせると、$k$ が大きいほど打ち消し合って、指数関数的に小さくなります。
  - #strong[符号]：$k < 0$ なら、$upright(e)^(upright(i) k z)$ は#strong[下]半分の平面で小さくなるので、下に半円を足して閉じます（補題の $k < 0$ の場合）。曲線は時計回りなので、$-2 pi upright(i)$ に、内側の極 $-upright(i) a$ での留数 $upright(e)^(upright(i) k (-upright(i) a)) \/ (2 (-upright(i) a)) = upright(e)^(k a) \/ (-2 upright(i) a)$ をかけて
    $ -2 pi upright(i) dot (upright(e)^(k a))/(-2 upright(i) a) = pi/a upright(e)^(k a) = pi/a upright(e)^(-abs(k) a) $
    です。$cos(k x)$ は $k$ を $-k$ にしても変わらないので、$k$ と $-k$ で答えが同じになるはずで、そのとおりになっています。
  - #strong[単位]：$x$ と $a$ が長さ（m）なら、左辺は $1 \/ upright(m)^2 times upright(m) = 1 \/ upright(m)$、右辺の $pi \/ a$ も $1 \/ upright(m)$ です。$k a$ は単位のない数です。
  - #strong[確かめ]：$k = 0$ なら、$integral_(-infinity)^infinity dif x \/ (x^2 + a^2) = pi \/ a$ で、$a = 1$ なら最初の例の $pi$ に戻ります。
]

#stuck[
  #qa(
    [上で閉じるか下で閉じるかは、どうやって決めるのですか。],
    [「足した半円の上で、被積分関数が小さくなる側」を選びます。$upright(e)^(upright(i) k z)$ の大きさは $upright(e)^(-k y)$ なので、$k > 0$ なら $y > 0$（上）で、$k < 0$ なら $y < 0$（下）で小さくなります。留数定理が教えてくれるのは、どちら側で閉じても、実軸の積分と半円の積分の和が $plus.minus 2 pi upright(i) times (#text[内側の留数の和])$ になること（上で閉じると $+$、下で閉じると時計回りで $-$）だけです。半円の積分が0に近づく側で閉じたときだけ、実軸の積分を取り出せます。反対側では半円の積分が残り、たとえば $upright(e)^(upright(i) z) \/ (z^2 + 1)$ を下で閉じると、$R$ を大きくしても半円の積分は約 7.4 に近づくだけです。この選び方が、第12節で因果律の鍵になります。],
  )
]

#summary[実軸の積分は半円を足し、三角関数の積分は単位円に置きかえ、留数で求めます。\ $upright(e)^(upright(i) k x)$ を含む積分は、$k > 0$ なら上、$k < 0$ なら下で閉じます（ジョルダンの補題）。]

#part[確認問題]

#exercise("s11.1", [11.1])[
  実軸を $-R$ から $R$ まで進み、原点を中心とする上半円の弧 $C_R$ で戻ります。次の積分を留数定理で求めてください。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$integral_(-infinity)^infinity dif x \/ (x^2 + 4)$],
    [(2)　$integral_(-infinity)^infinity dif x \/ (x^2 + 2 x + 2)$],
    [(3)　(2) の被積分関数について、半円 $C_R$（$R > 2$）の上で $abs(z^2 + 2 z + 2) >= R^2 - 2 R$ を、$z^2 + 2 z + 2 = (z + 1)^2 + 1$ と $abs(z + 1) >= R - 1$ から示し、半円に沿う積分が0に近づくことを確かめてください。],
  )
]

#exercise("s11.2", [11.2])[
  $integral_0^(2 pi) dif theta \/ (5 + 4 sin theta)$ を、単位円を反時計回りに1周する複素積分に置きかえて求めてください。
]

#exercise("s11.3", [11.3])[
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$integral_(-infinity)^infinity cos x \/ (x^2 + 1) dif x$ を、$upright(e)^(-upright(i) z) \/ (z^2 + 1)$ の積分から求めてください。半円を上と下のどちらに足して閉じるかと、理由も答えてください。さらに分子を $upright(e)^(upright(i) z)$ に替えた場合と実部を比べてください。],
    [(2)　$integral_(-infinity)^infinity x sin x \/ (x^2 + 1) dif x$ を求めてください。半円に沿う積分が0に近づくことを、ジョルダンの補題で説明してください。],
  )
]

#deepdive[
  確認問題11.3(2) の $x sin x \/ (x^2 + 1)$ は $1 \/ x$ の速さでしか小さくならず、絶対値の積分は発散します。

  それでも、$sin x$ の正と負が打ち消し合うので、$integral_(-A)^B$ は端をどう動かしても同じ値に落ち着き（$x >= 1$ で $x \/ (x^2 + 1)$ が減ることと、部分積分から示せます）、その値を $integral_(-R)^R$ の $R -> infinity$ の極限として求めてかまいません。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([実軸に半円を足して閉じ、留数で有理関数の積分を計算できる], [ステップ1〜3、#study-ref("read-19")[解説例「$integral_(-infinity)^infinity dif x \/ (x^4 + 1)$」]、確認問題11.1]),
  ([半円に沿う積分が0に近づくことを、大きさの見積もりで示せる], [ステップ3、定理のあとの段落、確認問題11.1(3)]),
  ([三角関数の積分を単位円に沿った積分にして計算できる], [三角関数の積分、確認問題11.2]),
  ([ジョルダンの補題を、対称性と $sin theta >= 2 theta \/ pi$ で示せる], [ステップ4・5、図11.2]),
  ([$upright(e)^(upright(i) k x)$ を含む積分を、閉じる側を選んで計算できる], [#study-ref("read-21")[解説例「$integral_(-infinity)^infinity cos(k x) \/ (x^2 + a^2) dif x$（$k > 0$、$a > 0$）」]、式を読む、手が止まりやすいところ、確認問題11.3]),
)

#nextsec([第12節　振動とフーリエ積分])[
  この節の最後の例は、ローレンツ型の関数に $upright(e)^(upright(i) k x)$ をかけた積分でした。次の節では、減衰振動子の応答関数 $chi(omega)$ に $upright(e)^(-upright(i) omega t)$ をかけて積分し、時間の関数に戻します。

  $t < 0$ と $t > 0$ で閉じる側が入れかわることから、「原因より先に結果は出ない」という因果律が、極の位置として見えてきます。
]
]
