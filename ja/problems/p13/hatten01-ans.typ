#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：r0 = (2, 1)c、v0 = ω(1, 2)c の軌道。x' = 3c cos τ（45° の向き）、y' = c sin τ
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.82
  let q = calc.sqrt(2) / 2
  let P(a, b) = ((a * q - b * q) * s, (a * q + b * q) * s)
  axes2(r: 2.35, pad: 0.2)
  // 主軸
  line(P(-3.6, 0), P(3.6, 0), stroke: (paint: c.green, thickness: 0.7pt, dash: "dashed"))
  line(P(0, -1.75), P(0, 1.75), stroke: (paint: c.green, thickness: 0.7pt, dash: "dashed"))
  content(P(3.65, 0), anchor: "south-west", lab(size: 8.5pt, fill: c.green)[$x'$])
  content(P(0, 1.8), anchor: "south-east", lab(size: 8.5pt, fill: c.green)[$y'$])
  // 軌道
  curve(a => P(3 * calc.cos(a), calc.sin(a)), 0deg, 360deg, n: 120, stroke: (paint: c.blue, thickness: 1.4pt))
  // 半軸
  line(P(0, 0), P(3, 0), stroke: (paint: c.red, thickness: 1.2pt))
  line(P(0, 0), P(0, 1), stroke: (paint: c.orange, thickness: 1.2pt))
  content((P(1.75, 0).at(0) - 0.08, P(1.75, 0).at(1) + 0.06), anchor: "south-east", lab(size: 8.5pt, fill: c.red)[$3 c$])
  content((P(0, 0.62).at(0) - 0.1, P(0, 0.62).at(1) - 0.05), anchor: "north-east", lab(size: 8.5pt, fill: c.orange)[$c$])
  // 出発点と速度
  let r0 = (2 * s, 1 * s)
  arr(r0, (r0.at(0) + 0.42, r0.at(1) + 0.84), color: c.ink, w: 1.1pt)
  circle(r0, radius: 0.075, fill: c.ink, stroke: 0.6pt + white)
  content((r0.at(0) + 0.12, r0.at(1) - 0.04), anchor: "north-west", lab(size: 8.5pt)[出発点 $(2 c, c)$])
  content((r0.at(0) + 0.5, r0.at(1) + 0.62), anchor: "west", lab(size: 8.5pt)[はじめの速度])
})

#solution([1], level: "hatten", title: [楕円の向きは、なぜ回らないのか], aim: [速度を混ぜる微小変換からも保存量を作り、それを1つの行列にまとめて、固有値と固有ベクトルから軌道の形・大きさ・向きを読むこと。], fuda: "13-2, 13-7, 9-5", back: [第2節の「時間微分の項があるとき」のネーターの定理、第7節の2階のテンソル、第9巻第5節の主軸変換])[
  #plan[
    ネーターの定理では、$delta L$ が0でなくても、ある量の時間微分に $epsilon$ をかけた形なら、保存量が作れます。まず $delta L$ を、運動方程式を使わずに計算し、その形に書けるかを調べます。

    (2) では、$A$ が実対称行列であることを使って、$A$ が対角になる座標軸へ移ります。そこでは保存量の式が3本だけになり、速度を消すと、$x$ と $y$ だけの式、つまり軌道の式が残ります。運動方程式を解いて、2つの向きの単振動の位相の差を調べる道もあります。
  ]
  #solve[
    #strong[(1)]　座標を $delta x$、$delta y$ だけ変えると、速度は $delta dot(x)$、$delta dot(y)$（$delta x$、$delta y$ の時間微分）だけ変わります。1次の近似で、ラグランジアンの変わり方は次の式です。
    $ delta L = m (dot(x) delta dot(x) + dot(y) delta dot(y)) - k (x delta x + y delta y) $

    #strong[1つめの変換]では、$delta x = epsilon dot(y)$、$delta y = epsilon dot(x)$ なので、$delta dot(x) = epsilon dot.double(y)$、$delta dot(y) = epsilon dot.double(x)$ です。これを入れると、どちらのかっこも積の微分の形になります。
    $ delta L = epsilon [m (dot(x) dot.double(y) + dot(y) dot.double(x)) - k (x dot(y) + y dot(x))] = epsilon upright(d) / (upright(d) t) (m dot(x) dot(y) - k x y) $
    ここまで運動方程式を使っていないので、この式は、どんな動きに対しても成り立ちます。ネーターの定理の関数 $Lambda$ は、$Lambda = m dot(x) dot(y) - k x y$ です。

    一般化運動量は $p_x = m dot(x)$、$p_y = m dot(y)$ で、変換の向きは $xi_x = dot(y)$、$xi_y = dot(x)$ です。保存量は、$p_x xi_x + p_y xi_y$ から $Lambda$ を引いたものです。
    $ Q = m dot(x) dot(y) + m dot(y) dot(x) - (m dot(x) dot(y) - k x y) = m dot(x) dot(y) + k x y = A_(12) $

    #strong[2つめの変換]では、$delta x = epsilon dot(x)$、$delta y = 0$ なので、$delta dot(x) = epsilon dot.double(x)$、$delta dot(y) = 0$ です。
    $ delta L = epsilon (m dot(x) dot.double(x) - k x dot(x)) = epsilon upright(d) / (upright(d) t) (1 / 2 m dot(x)^2 - 1 / 2 k x^2) $
    $p_x xi_x = m dot(x)^2$ から、かっこの中を引いて、保存量は次のとおりです。
    $ Q = m dot(x)^2 - (1 / 2 m dot(x)^2 - 1 / 2 k x^2) = 1 / 2 (m dot(x)^2 + k x^2) = 1 / 2 A_(11) $

    #strong[3つめの変換]は、2つめの $x$ を $y$ に取りかえたものなので、保存量は $A_(22) \/ 2$ です。また、$A_(21) = m dot(y) dot(x) + k y x$ は $A_(12)$ と同じです。したがって、$A$ の4つの成分はすべて一定です。

    #kotae[1つめの変換の保存量は $m dot(x) dot(y) + k x y = A_(12)$、2つめと3つめは $A_(11) \/ 2$ と $A_(22) \/ 2$。\ $A_(21) = A_(12)$ なので、$A$ の成分はすべて一定。]

    #strong[(2)]　#strong[成分の変わり方]。位置と速度を列に並べたベクトルを $bold(r)$、$dot(bold(r))$ と書くと、$i$ 行 $j$ 列が $x_i x_j$ の行列は $bold(r) bold(r)^upright(T)$ です。したがって、$A$ は次のように書けます。
    $ A = m dot(bold(r)) dot(bold(r))^upright(T) + k bold(r) bold(r)^upright(T) $

    座標軸を回すと、位置の成分は、一定の回転行列 $R$ で $bold(r)' = R bold(r)$ と変わります（「′」は新しい座標軸での成分の印です）。$R$ は時刻によらないので、速度の成分も $dot(bold(r))' = R dot(bold(r))$ です。転置の順序に気をつけて、新しい座標軸で作った $A'$ を計算します。
    $ A' = m (R dot(bold(r))) (R dot(bold(r)))^upright(T) + k (R bold(r)) (R bold(r))^upright(T) = R (m dot(bold(r)) dot(bold(r))^upright(T) + k bold(r) bold(r)^upright(T)) R^upright(T) = R A R^upright(T) $
    これは、2階のテンソルの成分の変わり方と同じ規則です。

    #strong[固有値は、どちらも正]。軌道を調べる前に、$A$ の固有値 $lambda_1$、$lambda_2$（$lambda_1 >= lambda_2$ とします）の符号を見ておきます。固有値の和はトレース、積は行列式です。
    $ op("tr") A = m (dot(x)^2 + dot(y)^2) + k (x^2 + y^2) = 2 E $
    ここで $E$ は力学的エネルギーです。行列式は、展開すると $m^2 dot(x)^2 dot(y)^2$ と $k^2 x^2 y^2$ が打ち消し合います。
    $ det A &= (m dot(x)^2 + k x^2)(m dot(y)^2 + k y^2) - (m dot(x) dot(y) + k x y)^2 \
      &= m k (x^2 dot(y)^2 + y^2 dot(x)^2 - 2 x y dot(x) dot(y)) = m k (x dot(y) - y dot(x))^2 = k / m ell_z^2 $
    $ell_z != 0$ なので、積は正です。和 $2 E$ も正なので、$lambda_1$ と $lambda_2$ はどちらも正です。

    #strong[軌道の式]。$A$ は実対称行列なので、固有ベクトルはたがいに直交します。その向きに座標軸 $x'$、$y'$ をとると、$A'$ は対角に $lambda_1$、$lambda_2$ が並ぶ行列になります。成分ごとに書くと、次の3本の式です。
    $ m dot(x)'^2 + k x'^2 = lambda_1, quad m dot(y)'^2 + k y'^2 = lambda_2, quad m dot(x)' dot(y)' + k x' y' = 0 $

    軌道の式を出すために、速度を消します。3本めを $m dot(x)' dot(y)' = -k x' y'$ と直して両辺を2乗すると、左辺は $(m dot(x)'^2)(m dot(y)'^2)$ です。ここに1本めと2本めを入れます。
    $ (lambda_1 - k x'^2)(lambda_2 - k y'^2) = k^2 x'^2 y'^2 $
    左辺を展開すると $k^2 x'^2 y'^2$ が両辺から消えて、$lambda_1 lambda_2 - lambda_2 k x'^2 - lambda_1 k y'^2 = 0$ が残ります。$lambda_1 lambda_2$ で割ると、次の式になります。
    $ x'^2 / (lambda_1 \/ k) + y'^2 / (lambda_2 \/ k) = 1 $

    これは、原点を中心とする楕円です。半軸（軸の半分の長さ）は、固有値 $lambda_1$ の固有ベクトルの向きに $sqrt(lambda_1 \/ k)$、$lambda_2$ の固有ベクトルの向きに $sqrt(lambda_2 \/ k)$ です。角運動量が0でない一定の値なので、物体はいつも同じ向きに原点のまわりを回り、この楕円をくり返したどります（$lambda_1 = lambda_2$ なら円です）。

    #strong[エネルギーと角運動量だけでは足りない理由]。上で見たように、$E$ からわかるのは固有値の和、$ell_z$ からわかるのは固有値の積です。和と積から $lambda_1$、$lambda_2$ は決まるので、楕円の形と大きさは決まります。けれども、トレースと行列式は座標軸を回しても変わらないので、楕円をどの向きに回しても、$E$ と $ell_z$ は同じ値です。

    #strong[向きが回らない理由]。楕円の向きは、$A$ の固有ベクトルの向きです。(1) で見たように、$A$ は和と積だけでなく、成分の1つ1つが一定です。行列が変わらなければ、固有ベクトルの向きも変わりません。向きを止めているのは、エネルギーと角運動量のほかに、$A_(12)$ と、$A_(11)$ と $A_(22)$ の差も一定であることです。

    #kotae[$A' = R A R^upright(T)$。軌道は楕円で、固有ベクトルの向きに半軸 $sqrt(lambda_1 \/ k)$、$sqrt(lambda_2 \/ k)$ をもつ。\ $E$ と $ell_z$ は固有値の和と積（形と大きさ）だけを決める。向きが回らないのは、$A$ の成分がすべて一定で、固有ベクトルの向きが変わらないから。]

    #strong[(3)]　$A$ は一定なので、時刻0の値で計算できます。$m omega^2 = k$ を使うと、速度の積は $m dot(x)^2 = m omega^2 c^2 = k c^2$、$m dot(y)^2 = 4 k c^2$、$m dot(x) dot(y) = 2 k c^2$ です。位置の積は $k x^2 = 4 k c^2$、$k y^2 = k c^2$、$k x y = 2 k c^2$ です。足し合わせると、$A$ が決まります。
    $ A = k c^2 mat(5, 4; 4, 5) $

    固有値を $lambda = k c^2 s$ とおくと、$s$ は $(5 - s)^2 - 16 = 0$ の解で、$s = 9$ と $s = 1$ です。固有ベクトルは、$s = 9$ では $-4 a_1 + 4 a_2 = 0$ から $(1, 1)$ の向き、$s = 1$ では $4 a_1 + 4 a_2 = 0$ から $(-1, 1)$ の向きです。

    したがって、長軸は $x$ 軸から $45 degree$ の向きで、半分の長さは $sqrt(9 c^2) = 3 c$ です。短軸はそれに垂直で、半分の長さは $c$ です。軌道は図1のようになります。

    #zu([1], fig1, [位置 $(2 c, c)$ から速度 $omega (c, 2 c)$ で動き始めた物体の軌道（青）。長軸は $x$ 軸から $45 degree$ の向き（$x'$）で半分の長さが $3 c$、短軸は半分の長さが $c$。反時計回りに回る。])

    #strong[エネルギーと角運動量で確かめます]。はじめの状態から計算すると、次の値です。
    $ E = 1 / 2 m omega^2 (c^2 + 4 c^2) + 1 / 2 k (4 c^2 + c^2) = 5 k c^2, quad ell_z = m omega (2 c dot 2 c - c dot c) = 3 m omega c^2 $
    固有値の和が $2 E$、積が $(k \/ m) ell_z^2$ になっているかを見ると、次のとおり、どちらも一致します。
    $ 9 k c^2 + k c^2 = 10 k c^2 = 2 E, quad 9 k c^2 times k c^2 = 9 k^2 c^4 = k / m (3 m omega c^2)^2 $

    #kotae[長軸は $x$ 軸から $45 degree$ の向きで半分の長さ $3 c$、短軸は $135 degree$ の向きで半分の長さ $c$（図1）。\ $E = 5 k c^2$、$ell_z = 3 m omega c^2$ が、固有値の和 $10 k c^2$、積 $9 k^2 c^4$ と合う。]
  ]
  #verify(
    unit: [$m dot(x)_i dot(x)_j$ は kg·m²/s² で J、$k x_i x_j$ は N/m × m² で J なので、$A$ の成分はどれもエネルギーの単位です。$lambda \/ k$ は J ÷ (N/m) $=$ m² で、その平方根は長さです。],
    limit: [$ell_z -> 0$ とすると、$det A -> 0$ なので、小さいほうの固有値が0に近づきます。楕円は長軸の上につぶれ、原点を通る直線の上の往復になります。$A_(11) = A_(22)$、$A_(12) = 0$ のときは $lambda_1 = lambda_2$ で、半径 $sqrt(lambda_1 \/ k)$ の円運動です。],
    number: [(3) の楕円の面積は $pi times 3 c times c = 3 pi c^2$ です。面積速度 $ell_z \/ (2 m) = (3 \/ 2) omega c^2$ に周期 $2 pi \/ omega$ をかけても、$3 pi c^2$ です。また、出発点を新しい座標で書くと $x' = 3 c \/ sqrt(2)$、$y' = -c \/ sqrt(2)$ で、$x'^2 \/ (9 c^2) + y'^2 \/ c^2 = 1 \/ 2 + 1 \/ 2 = 1$ となり、楕円の上にあります。],
  )
  #pitfall[
    #slip([(1) で、$delta L$ の計算の途中に運動方程式 $m dot.double(x) = -k x$ を入れる], [運動方程式を使うと、どんな変換でも $delta L = epsilon upright(d) (p_x xi_x + p_y xi_y) \/ upright(d) t$ と書けてしまい、対称性がある変換とない変換を見分けられません。], [この形をそのまま $Lambda$ にとると、$Q = p_x xi_x + p_y xi_y - Lambda = 0$ で、何も教えない「保存量」になります。$delta L$ を時間微分にまとめるまでは、$dot.double(x)$、$dot.double(y)$ を残しておきます。])
    #slip([(3) で、出発点を長軸の端だと決めて、半軸を $sqrt(5) c approx 2.24 c$ とする], [軸の端では、位置と速度が垂直です。出発点での位置と速度の内積を計算すると $4 omega c^2$ で、0ではありません。], [もう1つの半軸を $ell_z = 3 m omega c^2$ に合わせると $3 c \/ sqrt(5) approx 1.34 c$ で、エネルギーは $(1 \/ 2) k (5 + 1.8) c^2 = 3.4 k c^2$ となり、本当の値 $5 k c^2$ と合いません。])
    #slip([半軸を $lambda \/ k$ として、$9 c^2$ と $c^2$ と答える], [$lambda \/ k$ は、半軸の2乗です。], [単位が m² になることで気づけます。$c$ を1とおいて計算していると半軸が9になりますが、そこでのポテンシャルエネルギーは $(1 \/ 2) k times 81 c^2 = 40.5 k c^2$ で、全体のエネルギー $5 k c^2$ をこえてしまいます。])
  ]
  #further[
    空間（3次元）でも、$A_(i j) = m dot(x)_i dot(x)_j + k x_i x_j$ を並べた3行3列の行列が一定で、軌道は1つの平面の中の楕円です。ある量が一定かどうかを、変換を探さずに計算だけで調べる道具は、第14巻第4節「ポアソン括弧」で学びます。
  ]
]
