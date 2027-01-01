#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：距離 b の直線の上を速さ V = Ωb で進む物体。τ = Ωt、いちばん近い時刻を τ = 0 とする。
// (a) 慣性系：(b, bτ)。(b) 回る座標系：R = b√(1+τ²)、角 = arctan τ − τ（τ = 0 で一瞬止まる）
#let fig-rot = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let b = 1.55
  let T = 1.3
  let tick = (-1.05, -0.7, -0.35, 0.0, 0.35, 0.7, 1.05)
  // (a)
  line((-0.5, 0), (3.1, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.05), (0, 2.1), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.16, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.13), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  arr((b, -b * T), (b, b * T), color: c.blue, w: 1.2pt)
  for u in tick { circle((b, b * u), radius: if u == 0.0 { 0.075 } else { 0.05 }, fill: if u == 0.0 { c.red } else { c.blue }, stroke: none) }
  line((0, -0.22), (b, -0.22), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.3))
  content((b / 2, -0.28), anchor: "north", lab[$b$])
  content((b + 0.14, 1.3), anchor: "west", lab(size: 8.5pt, fill: c.blue)[速さ $V = Omega b$])
  content((1.2, -2.2), anchor: "north", lab(size: 8.5pt)[(a) 慣性系から見る])
  // (b)
  let ox = 6.2
  line((ox - 0.5, 0), (ox + 3.1, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, -2.05), (ox, 2.1), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 3.16, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$X$])
  content((ox, 2.13), anchor: "south", lab(size: 8pt, fill: c.sub)[$Y$])
  let P(u) = {
    let R = b * calc.sqrt(1 + u * u)
    let a = calc.atan(u) - u * 1rad
    (ox + R * calc.cos(a), R * calc.sin(a))
  }
  curve(P, -T, 0, n: 60, stroke: (paint: c.blue, thickness: 1.2pt))
  curve(P, 0, T, n: 60, stroke: (paint: c.blue, thickness: 1.2pt))
  arr(P(1.24), P(1.34), color: c.blue, w: 1.2pt)
  arr(P(-0.9), P(-0.84), color: c.blue, w: 1.2pt)
  for u in tick { circle(P(u), radius: if u == 0.0 { 0.075 } else { 0.05 }, fill: if u == 0.0 { c.red } else { c.blue }, stroke: none) }
  content((ox + b - 0.08, 0.08), anchor: "south-east", lab(size: 8pt, fill: c.red)[一瞬止まる])
  content((ox + 1.2, -2.2), anchor: "north", lab(size: 8.5pt)[(b) 回る座標系から見る])
})

#solution([2], level: "hyojun", title: [回る座標のハミルトニアン], aim: [速度の1次の項をもつラグランジアンからハミルトニアンを作り、$-Omega ell_z$ という1つの項に、回転の効果がすべて入っていることを読むこと。], fuda: "14-2, 14-4, 12-9", back: [第2節の正準方程式、第4節のポアソン括弧、第12巻第9節の回転系のラグランジアン])[
  #plan[
    ハミルトニアンの作り方はいつもと同じで、$p = partial L \/ partial dot(q)$ を速度について解き、$H = sum p dot(q) - L$ に入れます。ただし、ここでは $p_X$ が $m dot(X)$ ではないことに気をつけます。(3) は $-Omega ell_z$ を「小さなハミルトニアン」とみて動きを読みます。(4) では、$H$ の値を運動量で計算し、理由は速度で書いた式から読みます。
  ]
  #solve[
    #strong[(1)]　$L$ を $dot(X)$、$dot(Y)$ で偏微分すると
    $ p_X = m (dot(X) - Omega Y), quad p_Y = m (dot(Y) + Omega X) $
    です。これは、慣性系から見た運動量を、その瞬間の $X$ 軸と $Y$ 軸の向きに分けた成分になっています。速度について解くと
    $ dot(X) = p_X / m + Omega Y, quad dot(Y) = p_Y / m - Omega X $
    です。$H$ の定義の1つめの部分に、これを入れます。
    $ p_X dot(X) + p_Y dot(Y) = (p_X^2 + p_Y^2) / m + Omega (Y p_X - X p_Y) = (p_X^2 + p_Y^2) / m - Omega ell_z $
    $L$ の2つのかっこは $p_X \/ m$ と $p_Y \/ m$ なので、$L = (p_X^2 + p_Y^2) \/ (2 m) - U$ と書けます。引き算をすると
    $ H = p_X dot(X) + p_Y dot(Y) - L = (p_X^2 + p_Y^2) / (2 m) - Omega ell_z + U(X, Y) $
    となります。$p_X$、$p_Y$ は慣性系から見た運動量の成分なので、$ell_z = X p_Y - Y p_X$ は、慣性系から見た角運動量です。
    #kotae[$p_X = m (dot(X) - Omega Y)$、$p_Y = m (dot(Y) + Omega X)$。\ $H = (p_X^2 + p_Y^2) \/ (2 m) - Omega ell_z + U$ で、$-Omega ell_z$ は $p_X dot(X) + p_Y dot(Y)$ から出る。]

    #strong[(2)]　$ell_z = X p_Y - Y p_X$ を含むことに気をつけて、$H$ を偏微分します。
    $ dot(X) & = (partial H) / (partial p_X) = p_X / m + Omega Y, quad & dot(Y) & = (partial H) / (partial p_Y) = p_Y / m - Omega X, \
    dot(p)_X & = -(partial H) / (partial X) = Omega p_Y - (partial U) / (partial X), quad & dot(p)_Y & = -(partial H) / (partial Y) = -Omega p_X - (partial U) / (partial Y) $
    1つめの式に $m$ をかけて時刻で微分すると、$m dot.double(X) = dot(p)_X + m Omega dot(Y)$ です。ここに3つめの式を入れます。
    $ m dot.double(X) = Omega p_Y - (partial U) / (partial X) + m Omega dot(Y) $
    最後に $p_Y = m (dot(Y) + Omega X)$ を入れて、運動量を消します。
    $ m dot.double(X) = -(partial U) / (partial X) + m Omega^2 X + 2 m Omega dot(Y) $
    右辺の1つめは $U$ による本当の力、2つめは軸から遠ざかる向きの遠心力、3つめは速度に垂直なコリオリ力の、それぞれ $X$ 成分です。コリオリ力の $2 m Omega dot(Y)$ は、半分が $dot(p)_X$ の $Omega p_Y$ から、もう半分が $p_X$ と $m dot(X)$ の違い $m Omega Y$ から出ています。
    #kotae[正準方程式は上の4本。$m dot.double(X) = -partial U \/ partial X + m Omega^2 X + 2 m Omega dot(Y)$ で、\ 順に、$U$ による力、遠心力、コリオリ力。]

    #strong[(3)]　$ell_z$ の偏微分は $partial ell_z \/ partial p_X = -Y$、$partial ell_z \/ partial p_Y = X$ です。$X$ と $ell_z$ の括弧に残るのは $(partial X \/ partial X)(partial ell_z \/ partial p_X)$ の項だけなので
    $ {X, -Omega ell_z} = -Omega times (-Y) = Omega Y, quad {Y, -Omega ell_z} = -Omega X $
    となります。$H$ がこの項だけなら、$dot(X) = Omega Y$、$dot(Y) = -Omega X$ です。$(X, Y) = (R, 0)$ にある点の速度は $(0, -Omega R)$ で、下を向きます。つまり、点は原点のまわりを#strong[時計回り]に、角速度 $Omega$ で回ります。

    反時計回りに回る座標系に乗っている人から見ると、慣性系に止まっている景色は、すべて時計回りに角速度 $Omega$ で回って見えます。$-Omega ell_z$ は、この見かけの回転を運動に加える項です。慣性系での $H$ に、この1項を足すだけで、遠心力もコリオリ力も出てくるのです。
    #kotae[${X, -Omega ell_z} = Omega Y$、${Y, -Omega ell_z} = -Omega X$ で、角速度 $Omega$ の時計回りの回転。\ 回る座標系から見た景色の動きを加える役目。]

    #strong[(4)]　運動量の大きさは $m V = m Omega b$ です。角運動量は、直線までの距離 $b$ と運動量の大きさの積で、反時計回りなので正の $ell_z = b times m Omega b = m Omega b^2$ です。(1) の式に入れると
    $ H = (m Omega b)^2 / (2 m) - Omega times m Omega b^2 = 1 / 2 m Omega^2 b^2 - m Omega^2 b^2 = -1 / 2 m Omega^2 b^2 $
    で、負になります。

    次に、$H$ を速度で書き直します。$p_X$、$p_Y$ を速度に戻すと、2つの部分は
    $ (p_X^2 + p_Y^2) / (2 m) & = 1 / 2 m (dot(X)^2 + dot(Y)^2) + m Omega (X dot(Y) - Y dot(X)) + 1 / 2 m Omega^2 (X^2 + Y^2), \
    Omega ell_z & = m Omega (X dot(Y) - Y dot(X)) + m Omega^2 (X^2 + Y^2) $
    です。引き算をすると、速度の1次の項が消えて
    $ H = 1 / 2 m (dot(X)^2 + dot(Y)^2) - 1 / 2 m Omega^2 (X^2 + Y^2) $
    となります。1つめは回る座標系から見た運動エネルギー、2つめは遠心力のポテンシャルエネルギーで、2つめはいつも0以下です。

    物体が原点にいちばん近づいた瞬間、物体は原点から $b$ のところを、直線の向き、つまり半径に垂直な向きに速さ $Omega b$ で動いています。回る座標系の、その場所の点も、同じ向きに同じ速さ $Omega b$ で動いています。そのため、回る座標系から見ると、物体はこの瞬間だけ#strong[止まって]見えます（図1）。

    このとき、回る座標系から見た運動エネルギーは0で、残るのは遠心力のポテンシャルエネルギー $-(1 \/ 2) m Omega^2 b^2$ だけです。$H$ は時刻をじかに含まないので一定で、ほかの時刻でもこの負の値のままです。
    #kotae[$H = -(1 \/ 2) m Omega^2 b^2$。いちばん近づいた瞬間、回る座標系からは止まって見え、\ 負の値の、遠心力のポテンシャルエネルギーだけが残るから。]

    #zu([1], fig-rot, [(4) の物体の動き。点は等しい時間ごとの位置で、赤い点が原点にいちばん近い瞬間。(b) では、上から近づいてきて、赤い点で一瞬止まり、下へ去っていく。])
  ]
  #verify(
    unit: [$Omega ell_z$ は（1/s）×（kg·m²/s）で kg·m²/s²、つまり J です。$H$ のほかの項と同じエネルギーの単位です。],
    limit: [$Omega = 0$ とすると、$p_X = m dot(X)$、$H = (p_X^2 + p_Y^2) \/ (2 m) + U$ で、慣性系のハミルトニアンに戻ります。],
    number: [慣性系で止まっている物体（$U = 0$）は $p_X = p_Y = 0$ なので $H = 0$ です。回る座標では、半径 $R$ の円を速さ $Omega R$ で回って見え、速度で書いた式でも $(1 \/ 2) m Omega^2 R^2 - (1 \/ 2) m Omega^2 R^2 = 0$ となって一致します。],
  )
  #pitfall[
    - $p_X = m dot(X)$ と決めてしまう誤りです。(4) で使った速度の式の $dot(X)$ を $p_X \/ m$ に置きかえると、$H = (p_X^2 + p_Y^2) \/ (2 m) - (1 \/ 2) m Omega^2 (X^2 + Y^2) + U$ となり、(2) でコリオリ力が消えます。慣性系に止まっている物体は、回る座標では円運動するので、中心向きの力が要ります。遠心力だけでは外向きになり、合わないことで気づけます。
    - (3) で、$-Omega ell_z$ の負の符号を落とす誤りです。景色が反時計回りに回ることになり、(2) のコリオリ力も $-2 m Omega dot(Y)$ と逆向きになります。遠心力の $m Omega^2 X$ は $Omega$ の2乗なので変わらず、そこでは気づけません。
    - (4) で「力を受けていないので $H$ は運動エネルギー $(1 \/ 2) m V^2 = (1 \/ 2) m Omega^2 b^2$ に等しい」とする誤りです。大きさは同じで符号だけが逆なので、見のがしやすい誤りです。いちばん近づいた瞬間に、速度で書いた $H$ の1つめの項が0になることと合わないので、気づけます。
  ]
  #further[
    回る棒が物体を引くとき、慣性系から見たエネルギー $E'$ も $ell_z$ も、それぞれは保存されません。けれども $H = E' - Omega ell_z$ は一定なので、角運動量が $Delta ell_z$ だけ増えれば、エネルギーは必ず $Omega Delta ell_z$ だけ増えます。回る腕に押された物体が、回転とエネルギーをいっしょに受けとるのは、このためです。
  ]
]
