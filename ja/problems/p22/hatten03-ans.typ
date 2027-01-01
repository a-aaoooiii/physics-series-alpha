#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：電極のあいだ（軸を含む断面）。軸から右へ弱まる電場の矢印（長さ ∝ 1/s）と、泡（外向き）・水滴（軸向き）の力
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let x1 = 0.7
  let x2 = 8.2
  let top = 2.9
  rect((x1, 0), (x2, top), fill: c.orange-l, stroke: none)
  rect((0, 0), (x1, top), fill: c.sub.lighten(65%), stroke: none)
  rect((x2, 0), (x2 + 0.35, top), fill: c.sub.lighten(65%), stroke: none)
  line((0, -0.25), (0, top + 0.3), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dash-dotted"))
  content((0, top + 0.34), anchor: "south", lab(size: 8pt, fill: c.sub)[軸])
  content((x1 / 2 + 0.03, -0.12), anchor: "north-west", lab(size: 8pt, fill: c.sub)[内側の電極])
  content((x2 + 0.35, -0.12), anchor: "north-east", lab(size: 8pt, fill: c.sub)[外側の電極])
  // 電場 E0 ∝ 1/s（矢印の長さ）
  for x in (0.85, 3.1, 4.3, 5.6, 7.1) {
    let L = 1.8 / x
    arr((x, top - 0.35), (x + L, top - 0.35), color: c.blue, w: 1pt, s: 0.4)
  }
  content((4.45, top - 0.55), anchor: "north", lab(size: 8pt, fill: c.blue)[電場 $E_0$ は $1 \/ s$ に比例して弱まる])
  // 泡
  circle((2.4, 1.25), radius: 0.2, fill: white, stroke: (paint: c.ink, thickness: 0.8pt))
  arr((2.62, 1.25), (3.62, 1.25), color: c.red, w: 1.4pt, s: 0.5)
  arr((2.4, 1.47), (2.4, 1.92), color: c.green, w: 1.2pt, s: 0.45)
  content((3.7, 1.25), anchor: "west", lab(size: 8pt, fill: c.red)[泡：電場の弱い外側へ])
  content((2.28, 1.72), anchor: "east", lab(size: 8pt, fill: c.green)[浮力])
  // 水滴
  circle((2.4, 0.45), radius: 0.2, fill: c.blue.lighten(55%), stroke: (paint: c.blue, thickness: 0.8pt))
  arr((2.18, 0.45), (0.9, 0.45), color: c.red, w: 1.4pt, s: 0.5)
  content((2.72, 0.45), anchor: "west", lab(size: 8pt, fill: c.red)[水滴：電場の強い内側へ])
})

#solution([3], level: "hatten", title: [油の中の泡は、電場のどちらへ動くか], aim: [全空間に広がるエネルギーの変化を、物体の中だけの積分に直すこと。それを使って、場所で変わる電場の中の力の向きと大きさを読むこと。], fuda: "22-3, 22-4, 22-5, 15-4", back: [第5節の誘電体中の静電エネルギー、第3節の電束密度、第4節の境界条件（電場）と誘電体の球の解き方、第15巻第4節のガウスの定理])[
  #plan[
    エネルギーの変化は、物体の外の場の変化も含めた全空間の積分です。物体の外では0になる部分と、全空間で積分すると0になる部分に分けることを目標にします。

    手がかりは、入れる前と後で変わらないものです。自由な電荷が変わらないので、$bold(D) - bold(D)_0$ には湧き出しがありません。静電場なので、$bold(E)$ も $bold(E)_0$ も勾配で書けます。この2つの組み合わせの積分は、ガウスの定理で遠くの面の積分に直せます。

    (2) は、球の中の電場を境界条件から求めて (1) に入れます。(3) は、力がエネルギーの減る向きにはたらくことから求めます。
  ]
  #solve[
    #strong[(1)]　線形な誘電体の静電エネルギーは、入れる前が $(1 \/ 2) integral bold(D)_0 dot bold(E)_0 dif V$、入れた後が $(1 \/ 2) integral bold(D) dot bold(E) dif V$ です。積分は、どちらも全空間です。
    $ 2 Delta U = integral (bold(D) dot bold(E) - bold(D)_0 dot bold(E)_0) dif V $

    被積分関数を、次のように分けます。
    $ bold(D) dot bold(E) - bold(D)_0 dot bold(E)_0 = (bold(E) dot bold(D)_0 - bold(D) dot bold(E)_0) + (bold(E) + bold(E)_0) dot (bold(D) - bold(D)_0) $
    右辺の第2項を展開すると $bold(E) dot bold(D) - bold(E) dot bold(D)_0 + bold(E)_0 dot bold(D) - bold(E)_0 dot bold(D)_0$ で、まん中の2つが第1項と打ち消し合い、左辺に戻ります。

    #strong[第2項の積分は0]　入れる前と後のポテンシャルを $phi_0$、$phi$ とし、$psi = phi + phi_0$、$bold(G) = bold(D) - bold(D)_0$ とおきます。$bold(E) + bold(E)_0 = -nabla psi$ です。公式 $op("div")(psi bold(G)) = nabla psi dot bold(G) + psi op("div") bold(G)$ から、第2項は
    $ -nabla psi dot bold(G) = - op("div")(psi bold(G)) + psi op("div") bold(G) $
    と書けます。ここで、次の3つを使います。

    - 自由な電荷は変わらないので、$op("div") bold(G) = rho_upright(f) - rho_upright(f) = 0$ です。右辺の最後の項は消えます。
    - 残りの項の体積積分は、物体の中と外に分けてガウスの定理を使うと、面の積分になります。物体の表面には自由な電荷がないので、$bold(D)$ の法線成分も $bold(D)_0$ の法線成分もつながり、$psi$ もつながります。中と外の外向きの法線は逆なので、表面の2つの積分は打ち消し合います。
    - 残るのは、遠くの半径 $R_1$ の球面の積分です。電荷は有限の範囲にあるので、$psi$ は $1 \/ R_1$、$bold(G)$ は大きくても $1 \/ R_1^2$ 程度、面積は $R_1^2$ 程度です。積は $1 \/ R_1$ 程度で、$R_1 -> infinity$ で0になります。

    #strong[第1項は、物体の外で0]　物体の外では、入れる前も後も、電束密度は電場の $epsilon_1$ 倍です。$bold(E) dot bold(D)_0$ も $bold(D) dot bold(E)_0$ も $epsilon_1 bold(E) dot bold(E)_0$ になり、差は0です。物体の占める部分では、入れる前は液体だったので $bold(D)_0 = epsilon_1 bold(E)_0$、入れた後は $bold(D) = epsilon_2 bold(E)$ です。
    $ bold(E) dot bold(D)_0 - bold(D) dot bold(E)_0 = (epsilon_1 - epsilon_2) bold(E) dot bold(E)_0 $
    これを体積 $v$ の部分で積分して2で割ると、示す式になります。

    #kotae[$bold(D) dot bold(E) - bold(D)_0 dot bold(E)_0$ のうち、$(bold(E) + bold(E)_0) dot (bold(D) - bold(D)_0)$ の全空間の積分は0。\ 残りの $bold(E) dot bold(D)_0 - bold(D) dot bold(E)_0$ は、物体の外で0、中で $-(epsilon_2 - epsilon_1) bold(E) dot bold(E)_0$。]

    #strong[(2)]　球は小さいので、球のまわりでは $bold(E)_0$ を一様とみなせます。その向きを $z$ 軸、球の中心を原点とし、中と外のポテンシャルを
    $ phi_"中" = -C r cos theta, quad phi_"外" = -E_0 r cos theta + K (cos theta) / r^2 $
    とおきます（$C$、$K$ は定数）。どちらもラプラス方程式を満たし、外では遠くで $bold(E)_0$ に近づきます。境目の条件を満たせば、これがただ1つの解です。

    $r = R$ でポテンシャルがつながることから $C = E_0 - K \/ R^3$、$bold(D)$ の法線成分がつながることから $epsilon_2 C = epsilon_1 (E_0 + 2 K \/ R^3)$ です。1つめの式の $K \/ R^3 = E_0 - C$ を2つめに入れると $epsilon_2 C = epsilon_1 (3 E_0 - 2 C)$ なので、球の中の電場は一様で、$bold(E)_0$ の向きに、次の大きさです。
    $ C = (3 epsilon_1) / (epsilon_2 + 2 epsilon_1) E_0 $

    (1) の式で、$bold(E) dot bold(E)_0 = C E_0$ は球の中で一定です。体積 $4 pi R^3 \/ 3$ をかけると
    $ Delta U = - 1 / 2 (epsilon_2 - epsilon_1) (3 epsilon_1) / (epsilon_2 + 2 epsilon_1) E_0^2 times (4 pi R^3) / 3 = - 2 pi epsilon_1 R^3 beta E_0^2, quad beta = (epsilon_2 - epsilon_1) / (epsilon_2 + 2 epsilon_1) $
    となります。

    球を入れる前のエネルギーは、球の位置によりません。自由な電荷は変わらないので、球が受ける力は $Delta U$ の減る向きにはたらきます。
    $ bold(F) = - nabla (Delta U) = 2 pi epsilon_1 R^3 beta nabla (E_0^2) $
    $nabla (E_0^2)$ は、電場が強くなる向きです。分母の $epsilon_2 + 2 epsilon_1$ は正なので、$beta$ の符号は $epsilon_2$ と $epsilon_1$ の大小で決まります。球の誘電率がまわりの液体より大きければ、電場の強いほうへ、小さければ、弱いほうへ力を受けます。

    球の誘電率のほうが小さいとき、弱いほうへ動くのは、まわりの液体のほうがよく分極するからです。液体が強いほうへ引かれ、球はその分だけ押しのけられます。水の中で、軽いものが浮くのと似ています。

    #kotae[$Delta U = -2 pi epsilon_1 R^3 beta E_0^2$、$beta = (epsilon_2 - epsilon_1) \/ (epsilon_2 + 2 epsilon_1)$。\ $epsilon_2 > epsilon_1$ なら電場の強いほうへ、$epsilon_2 < epsilon_1$ なら弱いほうへ力を受ける。]

    #strong[(3)]　$E_0$ は $1 \/ s$ に比例するので、$E_0^2$ は $1 \/ s^2$ に比例し、$s$ で微分すると
    $ (dif (E_0^2)) / (dif s) = - (2 E_0^2) / s $
    です。力は軸から外へ向かう向きを正として、球の体積 $4 pi R^3 \/ 3$ で割ると、体積あたりの力 $f$ は
    $ f = (2 pi epsilon_1 R^3 beta) / (4 pi R^3 \/ 3) times (- (2 E_0^2) / s) = - (3 epsilon_1 beta E_0^2) / s $
    です。$R$ は消えました。小さな球なら、大きさによらずに比べられます。

    泡と水滴に共通の部分を、先に計算します。$epsilon_1 = 2.0 epsilon_0$ です。
    $ (3 epsilon_1 E_0^2) / s = (3 times 2.0 times 8.85 times 10^(-12) times (2.0 times 10^6)^2) / (2.0 times 10^(-3)) approx 1.06 times 10^5 space "N/m"^3 $

    #strong[泡]では $beta = (1.0 - 2.0) \/ (1.0 + 4.0) = -0.20$ なので $f approx +2.1 times 10^4 space "N/m"^3$ で、軸から外へ向かう向き、つまり電場の弱いほうへ力を受けます。浮力は、押しのけた油の重さで、体積あたり $9.0 times 10^2 times 9.8 approx 8.8 times 10^3 space "N/m"^3$ です。電場の力は、その約2.4倍です。泡は、上へまっすぐ昇らずに、外側の電極のほうへ大きくそれます。

    #strong[水滴]では $beta = (80 - 2.0) \/ (80 + 4.0) approx 0.93$ なので $f approx -9.9 times 10^4 space "N/m"^3$ で、軸へ向かう向き、つまり電場の強いほうへ力を受けます。重さと浮力の差は、2つの密度の差 $1.0 times 10^2 space "kg/m"^3$ に $g$ をかけて、体積あたり $9.8 times 10^2 space "N/m"^3$ です。電場の力はその約100倍なので、水滴は、ほとんど沈まずに、内側の電極へ引き寄せられます（図1）。

    #zu([1], fig1, [電極のあいだの断面（右半分）。泡（白）は電場の弱い外側へ、水滴（青）は電場の強い内側へ力を受ける。青い矢印の長さは、その根元の点の電場の大きさに比例。])

    #kotae[泡：外向きに $2.1 times 10^4 space "N/m"^3$（浮力 $8.8 times 10^3 space "N/m"^3$ の約2.4倍）。\ 水滴：軸へ向かって $9.9 times 10^4 space "N/m"^3$（重さと浮力の差 $9.8 times 10^2 space "N/m"^3$ の約100倍）。]
  ]
  #verify(
    unit: [$epsilon_1 E_0^2$ の単位は $"C/(V·m)" times "V"^2"/m"^2 = "C·V/m"^3 = "J/m"^3 = "N/m"^2$ です。これを長さ $s$ で割った $f$ は N/m³ で、体積あたりの力です。],
    limit: [$epsilon_2 = epsilon_1$ なら $Delta U = 0$、$bold(F) = bold(0)$ で、まわりと同じものを入れても何も変わりません。まわりが真空（$epsilon_1 = epsilon_0$）なら、$Delta U = -p E_0 \/ 2$ です。ここで $p = 4 pi epsilon_0 R^3 beta E_0$ は、一様な電場の中の誘電体の球の双極子モーメントです。双極子が、はじめからではなく電場で生まれるので、$-p E_0$ の半分になります。],
    number: [泡の中の電場は、(2) から $3 times 2.0 \/ (1.0 + 4.0) = 1.2$ 倍の $2.4 times 10^6$~V/m です。空気の中で放電が始まる目安の $3 times 10^6$~V/m より小さいので、泡の中の空気を誘電体とみてよい範囲です。],
    other: [中心に点電荷 $q$ があり、同心の球殻 $a < r < b$ だけを $epsilon_1$ から $epsilon_2$ にかえた場合は、直接計算できます。$D$ は $q \/ (4 pi r^2)$ のまま変わらないので、エネルギー密度 $D^2 \/ (2 epsilon)$ の差を球殻で積分して $Delta U = (q^2 \/ (8 pi)) (1 \/ epsilon_2 - 1 \/ epsilon_1) (1 \/ a - 1 \/ b)$ です。(1) の式も同じ値になります。],
  )
  #pitfall[
    - (1) で、物体の中のエネルギーの差 $(1 \/ 2) integral_v (epsilon_2 E^2 - epsilon_1 E_0^2) dif V$ だけを $Delta U$ とする誤り：外の電場も変わります。(3) の泡では、正しい $+0.60 epsilon_0 E_0^2$（体積あたり）が $-0.28 epsilon_0 E_0^2$ と逆の符号になります。真空の中の比誘電率4の球では変化が0になり、分極した球が力を受けないことになるので、気づけます。
    - (2) で、球の中の電場を $bold(E)_0$ のままとする誤り：$Delta U = -(1 \/ 2)(epsilon_2 - epsilon_1) E_0^2 v$ となり、水滴の力は14倍の $1.4 times 10^6 space "N/m"^3$ になります。この式は $epsilon_2 -> infinity$ で限りなく大きくなりますが、導体の球の場合は有限のはずなので、気づけます。
    - (2) で、力を $bold(F) = +nabla (Delta U)$ とする誤り：これは、ポテンシャルの差が一定の場合の符号です。ここでは自由な電荷が一定です。動く向きが逆になり、空気の中のほこりが、帯電した物体から逃げることになるので、気づけます。
  ]
  #further[
    泡の中の電場はまわりの油の1.2倍で、しかも、空気は油よりも弱い電場で放電が始まります。高いポテンシャルの差で使う装置に油を満たすとき、泡を残さないようにするのは、このためです。
  ]
]
