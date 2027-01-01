#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.1：地球の断面（北極 N が上）。北緯 λ の地表の点 P で、鉛直上向き（z）と北向き（y）をとる。
// 角速度ベクトル ω（地軸の向き）を、P で鉛直の成分 ω sin λ と北向きの成分 ω cos λ に分ける。遠心力は地軸から遠ざかる向き
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.9
  let lam = 38deg
  circle((0, 0), radius: R, fill: c.blue-l, stroke: (paint: c.ink, thickness: 0.8pt))
  // 地軸と赤道
  line((0, -R - 0.4), (0, R + 0.4), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  arr((0, R + 0.25), (0, R + 1.1), color: c.green, w: 1.2pt)
  content((-0.1, R + 0.95), anchor: "east", lab(size: 8.5pt, fill: c.green)[$bold(omega)$])
  content((-0.12, R + 0.15), anchor: "south-east", lab(size: 8pt)[N])
  content((-0.12, -R - 0.15), anchor: "north-east", lab(size: 8pt)[S])
  line((-R - 0.2, 0), (R + 0.2, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((-R - 0.25, 0), anchor: "east", lab(size: 8pt)[赤道])
  // P と緯度
  let P = (R * calc.cos(lam), R * calc.sin(lam))
  line((0, 0), P, stroke: (paint: c.ink, thickness: 0.6pt))
  arc((0, 0), start: 0deg, stop: lam, radius: 0.6, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.75, 0.22), anchor: "west", lab(size: 8.5pt)[$lambda$])
  circle(P, radius: 0.07, fill: c.ink, stroke: none)
  content((P.at(0) - 0.18, P.at(1) + 0.03), anchor: "east", lab(size: 8pt)[P])
  // P での上向き（z）と北向き（y）の軸（細い線）
  let up = (calc.cos(lam), calc.sin(lam))
  let no = (-calc.sin(lam), calc.cos(lam))
  line(P, (P.at(0) + 1.5 * up.at(0), P.at(1) + 1.5 * up.at(1)), stroke: (paint: c.sub, thickness: 0.5pt))
  content((P.at(0) + 1.55 * up.at(0), P.at(1) + 1.55 * up.at(1)), anchor: "south-west", lab(size: 8pt)[上（$z$）])
  line(P, (P.at(0) + 1.5 * no.at(0), P.at(1) + 1.5 * no.at(1)), stroke: (paint: c.sub, thickness: 0.5pt))
  content((P.at(0) + 1.55 * no.at(0), P.at(1) + 1.55 * no.at(1)), anchor: "south", lab(size: 8pt)[北（$y$）])
  // P に ω を移して、上向きと北向きの成分に分ける
  let wl = 1.15
  arr(P, (P.at(0), P.at(1) + wl), color: c.green, w: 1.2pt)
  content((P.at(0) + 0.05, P.at(1) + wl + 0.05), anchor: "south", lab(size: 8pt, fill: c.green)[$bold(omega)$])
  let wu = wl * calc.sin(lam)
  let wn = wl * calc.cos(lam)
  arr(P, (P.at(0) + wu * up.at(0), P.at(1) + wu * up.at(1)), color: c.green, w: 0.8pt)
  arr(P, (P.at(0) + wn * no.at(0), P.at(1) + wn * no.at(1)), color: c.green, w: 0.8pt)
  line((P.at(0) + wu * up.at(0), P.at(1) + wu * up.at(1)), (P.at(0), P.at(1) + wl), stroke: (paint: c.green, thickness: 0.4pt, dash: "dotted"))
  line((P.at(0) + wn * no.at(0), P.at(1) + wn * no.at(1)), (P.at(0), P.at(1) + wl), stroke: (paint: c.green, thickness: 0.4pt, dash: "dotted"))
  content((P.at(0) + 0.74, P.at(1) + 0.16), anchor: "south-west", lab(size: 8pt, fill: c.green)[$omega sin lambda$])
  content((P.at(0) + 0.55 * wn * no.at(0) - 0.25 * up.at(0), P.at(1) + 0.55 * wn * no.at(1) - 0.25 * up.at(1)), anchor: "north-east", lab(size: 8pt, fill: c.green)[$omega cos lambda$])
  // 遠心力（地軸から遠ざかる向き、水平右向き）
  line(P, (P.at(0) + 0.6, P.at(1)), stroke: (paint: c.red, thickness: 1.1pt, dash: "dashed"))
  arr((P.at(0) + 0.58, P.at(1)), (P.at(0) + 0.7, P.at(1)), color: c.red, w: 1.1pt)
  content((P.at(0) + 0.75, P.at(1) - 0.05), anchor: "north-west", lab(size: 8pt, fill: c.red)[遠心力])
})

// 図8.2：上から見たフーコーの振り子（北半球）。振動面（往復する線）が、時間とともに時計回りに回っていく
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.7
  circle((0, 0), radius: a + 0.15, fill: c.gray-l, stroke: (paint: c.line, thickness: 0.6pt))
  for (k, ang) in ((0, 0deg), (1, -25deg), (2, -50deg)) {
    let col = if k == 2 { c.blue } else { c.sub }
    let th = if k == 2 { 1.1pt } else { 0.6pt }
    let ds = if k == 2 { none } else { "dashed" }
    line((-a * calc.cos(ang), -a * calc.sin(ang)), (a * calc.cos(ang), a * calc.sin(ang)), stroke: (paint: col, thickness: th, dash: ds))
  }
  arc((0, 0), start: 0deg, stop: -50deg, radius: a + 0.35, anchor: "origin", stroke: (paint: c.green, thickness: 1pt), mark: (end: ">", fill: c.green))
  content((a + 0.55, -0.9), anchor: "west", lab(size: 8pt, fill: c.green)[時計回り])
  content((a + 0.2, 0.15), anchor: "south-west", lab(size: 8pt, fill: c.sub)[はじめ])
  arr((-2.6, -1.6), (-1.9, -1.6), color: c.ink, w: 0.8pt)
  content((-1.85, -1.6), anchor: "west", lab(size: 8pt)[東])
  arr((-2.6, -1.6), (-2.6, -0.9), color: c.ink, w: 0.8pt)
  content((-2.6, -0.85), anchor: "south", lab(size: 8pt)[北])
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
})

#opener(no: 8, title: [地球の上の運動], subtitle: [自転する地球の上で、重力の向きと、動く物体の曲がり方を調べる])

#goals(time: [80〜100分],
  [地球の自転による遠心力で、見かけの重力の大きさと向きが、緯度によって変わることを計算できる],
  [北半球で水平に動く物体が右へ曲がり、落とした物体が東へずれることを、コリオリ力から導ける],
  [#strong[フーコーの振り子]の振動面が回る角速度 $omega sin lambda$ を導ける],
)

#prereq[第7節（回転座標系、遠心力、コリオリ力）、第3節（地球の自転の角速度ベクトル）、第6節（見かけの重力）、第4巻第3節（外積の成分）、第2巻第6・7節（複素数のかけ算と回転、オイラーの公式、複素指数関数の微分）、第3巻第5節（振り子）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ここまで、地面に固定した座標系を慣性系とみなしてきました。けれども、地球は1日に1回自転しているので、地面は回転座標系です。

日常の運動では、その影響はとても小さく、無視しても困りませんでした。

それでも、影響は0ではありません。私たちが「重力」と呼んでいる力には遠心力が混ざっていて、その大きさも向きも、場所によって少しずつ違います。

また、高いところから落とした物体はわずかに東へずれ、長い振り子の揺れる向きは、ゆっくりと回っていきます。

この節では、第7節の回転座標系の運動方程式を地球に当てはめて、これらを調べます。

#recall(src: [第3・6・7節、第4巻第3節、第2巻第6・7節、第3巻第5節])[
  - 回転座標系の運動方程式（第7節）：慣性系に対して一定の角速度ベクトル $bold(omega)$ で回る座標系では、$m bold(a)' = bold(F) - 2 m bold(omega) times bold(v)' - m bold(omega) times (bold(omega) times bold(r))$ です。遠心力は、軸からの距離を $s$ として、軸から遠ざかる向きに大きさ $m omega^2 s$ です。
  - 地球の自転（第3節）：地球の角速度ベクトルは、南極から北極へ向かう向きで、大きさ $omega approx 7.29 times 10^(-5)$~rad/s です。北緯 $lambda$ の地表の点は、軸からの距離 $R cos lambda$ の円を回ります（$R = 6.37 times 10^6$~m）。
  - 見かけの重力（第6節）：重力と慣性力は、どちらも質量に比例するので、まとめて1つの「見かけの重力」として扱えます。
  - 外積（第4巻第3節）：$bold(A) times bold(B) = (A_y B_z - A_z B_y, space A_z B_x - A_x B_z, space A_x B_y - A_y B_x)$ です。
  - 複素数とオイラーの公式（第2巻第6・7節）：$z = x + ii y$ に $upright(e)^(ii theta) = cos theta + ii sin theta$ をかけると、平面の上で、原点のまわりに角 $theta$ だけ回ります。また、指数関数の微分 $(upright(e)^(k t))' = k upright(e)^(k t)$ は、$k$ が複素数でも成り立ちます（複素数の値の関数は、実部と虚部をそれぞれ微分します）。
  - 振り子（第3巻第5節）：長さ $ell$ の振り子の振れが小さいとき、おもりは角振動数 $omega_0 = sqrt(g \/ ell)$ で単振動します。
]

#part[地表の座標系]

#step(1, [地表に固定した座標系と、地球の角速度])[
  地球の中心を原点とし、地球に固定した座標系は、地球の自転とともに回る回転座標系です（地球の公転の影響はここでは考えません）。

  地表の点 P を原点にとりかえても、P は地球に固定されていて、この座標系から見て動かないので、速度や加速度は変わりません。

  そこで、北緯 $lambda$ の点 P で、東を $x$、北を $y$、地球の中心から P へ向かう向き（ほぼ鉛直上向き）を $z$ とする座標系を使い、第7節の運動方程式を当てはめます。

  地球の角速度ベクトル $bold(omega)$ は地軸の向き（北極の向き）です。P で、$z$ の向きは地軸と角 $90 degree - lambda$ をなし、地軸は、北向きと上向きでつくる面の中にあります（図8.1）。したがって、P での成分は
  $ bold(omega) = (0, space omega cos lambda, space omega sin lambda) $
  です。北極（$lambda = 90 degree$）では真上を、赤道（$lambda = 0$）では真北を向きます。
]

#zu("8.1", fig81, [北緯 $lambda$ の地表の点 P。地球の角速度ベクトル $bold(omega)$（緑）を P に移すと、鉛直上向きの成分 $omega sin lambda$ と、北向きの成分 $omega cos lambda$ に分かれる。P の物体にはたらく遠心力（赤の破線）は、地軸から遠ざかる向き。])

#part[見かけの重力]

#step(2, [遠心力で、重力の大きさと向きが変わる])[
  地表に止まっている物体には、コリオリ力ははたらきませんが、遠心力がはたらきます。P は地軸から $R cos lambda$ の距離にあるので、遠心力は、地軸から遠ざかる向きに大きさ $m omega^2 R cos lambda$ です（図8.1）。

  この向きは赤道の面に平行で、$z$ の向きと角 $lambda$ をなすので、遠心力を $z$ の向き（上向き）の成分と、それに垂直な水平（南向き）の成分に分けると
  $ m omega^2 R cos^2 lambda space ("上向き"), quad m omega^2 R cos lambda sin lambda space ("南向き") $
  です。自転がないときの重力の加速度を $g_0$（地球の中心の向き）とすると、物体が感じる見かけの重力は、地球の中心の向きの $m g_0$ と遠心力の和です。

  上向きの成分は、下向きの重力を少しだけ弱め、南向きの成分は、見かけの重力の向きを、地球の中心の向きから少しだけ南へ傾けます。

  糸でつるしたおもりが示す「鉛直」は、この見かけの重力の向きです。ずれはせいぜい $0.1 degree$ ほどなので、このあとは $z$ を鉛直上向きとして扱います。
]

#readeq[
  - #strong[意味]：糸でつるしたおもりや、ばねばかりが示すのは、この見かけの重力です。私たちが重力の加速度 $g$ として測っている値には、すでに遠心力が含まれています。
  - #strong[符号]：遠心力の上向きの成分は、いつも重力を弱める向きです。水平の成分は、北半球では南向き、南半球では北向き、つまりいつも赤道の向きです。
  - #strong[単位]：$omega^2 R$ は $(1\/"s"^2) dot "m" = "m/s"^2$ で、加速度の単位です。
  - #strong[確かめ]：極（$cos lambda = 0$）では遠心力は0で、赤道（$sin lambda = 0$）では、遠心力は真上を向き、水平の成分は0です。
]

#example("read-21",title: [赤道での見かけの重力])[
  赤道では、遠心力は真上向きで、その加速度は
  $ omega^2 R = (7.29 times 10^(-5))^2 times 6.37 times 10^6 approx 0.034 space "m/s"^2 $
  です。$g_0$ の約 0.35% だけ、見かけの重力が弱くなります。実際に測ると、重力の加速度は、赤道で約 $9.78 space "m/s"^2$、極で約 $9.83 space "m/s"^2$ で、その差 $0.05 space "m/s"^2$ のうち、およそ3分の2が遠心力によるものです（残りは、地球が少しつぶれた形をしていて、赤道のほうが中心から遠いことによります）。
]

#part[動く物体とコリオリ力]

#step(3, [北半球では、水平に動く物体は右へ曲がる])[
  速度 $bold(v)' = (v_x, v_y, v_z)$ で動く物体の、コリオリ力を成分で計算します。ステップ1の $bold(omega)$ を使うと
  $ bold(omega) times bold(v)' = (omega cos lambda space v_z - omega sin lambda space v_y, quad omega sin lambda space v_x, quad -omega cos lambda space v_x) $
  なので、コリオリ力は
  $ -2 m bold(omega) times bold(v)' = 2 m omega (sin lambda space v_y - cos lambda space v_z, quad -sin lambda space v_x, quad cos lambda space v_x) $
  です。水平に動く物体（$v_z = 0$）では、水平な成分は $2 m omega sin lambda space (v_y, -v_x)$ です。$(v_y, -v_x)$ は、水平な速度 $(v_x, v_y)$ を、上から見て時計回りに $90 degree$ 回したベクトルなので、北半球（$sin lambda > 0$）では、コリオリ力は、どの向きに動いても、動く向きの右にはたらきます。南半球では左、赤道では水平な成分が0です。
]

#example("read-22",title: [落とした物体は東へずれる])[
  北緯 $lambda$ で、高さ $h$ から物体を静かに落とします。コリオリ力はとても小さいので、まず、落ちる速度はコリオリ力がないときと同じ $v_z = -g t$ とし、そのときのコリオリ力の $x$（東）成分を求めます。

  ステップ3の式で $v_x = v_y = 0$ とすると、東向きの加速度は
  $ a_x = -2 omega cos lambda space v_z = 2 omega g cos lambda space t $
  です。初めの東向きの速度と位置は0なので、時刻で2回積分すると
  $ x = 1 / 3 omega g cos lambda space t^3 $
  です。落ちるのにかかる時間は
  $ t = sqrt((2 h) / g) $
  で、北緯 $35 degree$、$h = 100$~m では $t approx 4.52$~s なので
  $ x = 1 / 3 times 7.29 times 10^(-5) times 9.8 times cos 35 degree times 4.52^3 approx 0.018 "m" $
  で、約 1.8 cm 東にずれて落ちます。慣性系から見ると、高いところは地軸から遠く、地面より少し速く東へ動いているので、東へ先に進んで落ちる、と向きを説明できます（ずれの大きさまでは合いません。速さの差 $omega h cos lambda$ に落ちる時間をかけると、上の値の $3 \/ 2$ 倍になります）。
]

#readeq[
  - #strong[意味]：ずれは、落ちる時間の3乗に比例します。高さを4倍にすると、時間は2倍、ずれは8倍になります。
  - #strong[符号]：$cos lambda >= 0$ なので、北半球でも南半球でも、東へずれます。
  - #strong[単位]：$("rad/s") dot ("m/s"^2) dot "s"^3 = "m"$ で、長さの単位です。
  - #strong[確かめ]：自転がなければ（$omega = 0$）、ずれは0です。100 m で 1.8 cm と、落ちる高さよりずっと小さく、落ちる速度を $-g t$ のままとした近似と合います。
]

#part[フーコーの振り子]

#step(4, [振り子のおもりの水平な運動方程式])[
  長い振り子を小さく揺らします。おもりは、ほとんど水平に動き、鉛直な速度 $v_z$ はとても小さいので、ステップ3のコリオリ力のうち、$v_z$ を含む項は無視できます。

  鉛直な成分 $2 m omega cos lambda space v_x$ も、重力や糸の張力に比べてとても小さく、揺れにはほとんど影響しません。遠心力は、見かけの重力 $g$ に含めます。

  振れが小さいとき、糸の張力の大きさはほぼ $m g$ で、その水平な成分は、つり下げ点の真下の点から測ったおもりの水平な位置 $(x, y)$ と反対の向きに、大きさ $m g dot (sqrt(x^2 + y^2) \/ ell)$ です。

  ここからは、時刻での微分を $x' = upright(d) x \/ upright(d) t$ のように書きます（$v_x = x'$、$v_y = y'$ です）。$Omega = omega sin lambda$、$omega_0^2 = g \/ ell$ とおくと、水平な運動方程式は
  $ x'' = -omega_0^2 x + 2 Omega y', quad y'' = -omega_0^2 y - 2 Omega x' $
  です。
]

#step(5, [振動面が時計回りに回る])[
  2つの式を、複素数 $zeta = x + ii y$ で1つにまとめます。2つ目の式に $ii$ をかけて1つ目に足すと、$2 Omega (y' - ii x') = -2 ii Omega (x' + ii y')$ なので
  $ zeta'' = -omega_0^2 zeta - 2 ii Omega zeta' $
  です。ここで $zeta = upright(e)^(-ii Omega t) eta$ とおきます。積の微分から
  $ zeta' = upright(e)^(-ii Omega t) (eta' - ii Omega eta), quad zeta'' = upright(e)^(-ii Omega t) (eta'' - 2 ii Omega eta' - Omega^2 eta) $
  です。方程式に入れて $upright(e)^(-ii Omega t)$ で割ると、$-2 ii Omega eta'$ の項が両辺で打ち消し合い
  $ eta'' = -(omega_0^2 + Omega^2) eta $
  が残ります。係数は実数なので、$eta$ の実部と虚部は、どちらも角振動数 $sqrt(omega_0^2 + Omega^2)$ で単振動し、$eta$ は、向きの変わらない直線（または細い楕円）の上を往復します。

  地面から見た $zeta$ は、それに $upright(e)^(-ii Omega t)$ をかけたものなので、その往復する線が、上から見て時計回りに、角速度 $Omega = omega sin lambda$ で回っていきます（図8.2）。
]

#definition(title: [定義　フーコーの振り子])[
  地球の自転によって、振動面が地面に対してゆっくり回っていく長い振り子を、#strong[フーコーの振り子]（Foucault pendulum）と呼びます。

  北緯 $lambda$ では、振動面は、上から見て時計回りに、角速度 $omega sin lambda$ で回ります。
]

#zu("8.2", fig82, [北半球で上から見たフーコーの振り子。おもりが往復する線（振動面）は、はじめ（灰色の破線）から、時間とともに時計回りに回っていく（青）。])

#readeq[
  - #strong[意味]：地面は、鉛直な軸のまわりに、$bold(omega)$ の鉛直な成分 $omega sin lambda$ で回っています（図8.1）。振動面は、慣性系に対してこの軸のまわりには回らないので、地面から見ると、逆向きに回っていきます。
  - #strong[符号]：北半球（$sin lambda > 0$）では時計回り、南半球（$sin lambda < 0$）では反時計回りです。
  - #strong[単位]：$omega sin lambda$ は rad/s で、角速度の単位です。
  - #strong[確かめ]：北極（$lambda = 90 degree$）では $Omega = omega$ で、振動面は慣性系に対して止まっていて、その下で地球が23時間56分で1回転します。赤道では $Omega = 0$ で、振動面は回りません。
]

#example("read-23",title: [北緯35度のフーコーの振り子])[
  北緯 $35 degree$ では、$Omega = omega sin 35 degree$ なので、振動面が1回転する時間は
  $ (2 pi) / Omega = (2 pi) / omega dot 1 / (sin 35 degree) = (23.93 med "時間") / 0.574 approx 41.7 med "時間" $
  です。1時間に回る角は $360 degree \/ 41.7 approx 8.6 degree$ です。振り子を長くし、何時間も揺らし続けると、目で見てわかるほど振動面が回ります。

  1851年にフーコーがパリで公開したこの実験は、地球が自転していることを、地上の実験だけで示しました。
]

#misread[
  「北半球では、洗面台の水が、コリオリ力のためにいつも反時計回りの渦をつくって流れていく」は誤りです。

  洗面台の大きさ（1 m ほど）で、水が数秒で動く程度では、コリオリ力の加速度は $10^(-4) space "m/s"^2$ ほどで、水の最初の流れや洗面台の形の影響のほうがずっと大きく、渦の向きはそれで決まります。

  台風のように数百~kmにわたって何日も続く運動では、コリオリ力の影響がはっきり表れます。
]

#stuck[
  #qa(
    [コリオリ力はどの向きに動いても右向きなのに、なぜ東へ落ちるのですか。],
    [「右へ曲がる」は、水平に動く物体についての話です（ステップ3で $v_z = 0$ とした場合）。真下に落ちる物体は、水平な速度をもたず、ステップ3の式の $-2 m omega cos lambda space v_z$ の項、つまり地軸の北向きの成分 $omega cos lambda$ と鉛直な速度の外積から、東向きの力を受けます。],
  )
]

#summary[遠心力で見かけの重力が変わり、北半球では水平に動く物体が右へ曲がります。\ フーコーの振り子の振動面は、角速度 $omega sin lambda$ で時計回りに回ります。]

#exercise("E8-0", [北半球と南半球で比べる],kind:[例題])[
北緯 $30 degree$ と南緯 $30 degree$ でフーコーの振り子を動かします。上から見て振動面の向きはそれぞれどちらに回り、向きをたどって $360 degree$ 回るのに何時間かかりますか。地球の自転周期は 24 時間とします。
]

#part[確認問題]

#exercise("s8.1", [8.1])[
  地球を、半径 $R = 6.37 times 10^6$~m の球とします。自転がなければ、重力の加速度はどこでも $g_0 = 9.83 space "m/s"^2$ で、地球の中心を向くとします。

  地球の角速度は $omega = 7.29 times 10^(-5)$~rad/s です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　赤道での見かけの重力の加速度の大きさを求めなさい。],
    [(2)　北緯 $45 degree$ で、見かけの重力の向きが、地球の中心の向きからずれる角を求めなさい。],
  )
]

#exercise("s8.2", [8.2])[
  北緯 $35 degree$ の水平でまっすぐな線路を、質量 $4.0 times 10^5$~kg の列車が、北向きに 50 m/s で走っています（$omega = 7.29 times 10^(-5)$~rad/s）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　列車にはたらくコリオリ力の水平な成分の大きさと向きを求めなさい。],
    [(2)　列車が線路からずれないとき、東側と西側のどちらのレールが、列車を横から押していますか。],
  )
]

#exercise("s8.3", [8.3])[
  地球の角速度を $omega = 7.29 times 10^(-5)$~rad/s、重力の加速度を $g = 9.8 space "m/s"^2$ として、空気の抵抗を無視します。緯度 $lambda$ で高さ $h$ から初速0で落とし、$omega$ の1次までを考えます。落下時間を $t=sqrt((2h)/g)$ として、東へのずれ $x=(1 \/ 3) omega g t^3 cos lambda$ を使いなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　赤道で、高さ 45 m から落とした物体は、東へ何 mm ずれますか。],
    [(2)　同じ高さから、北極で落とすと、どうなりますか。理由とともに答えなさい。],
  )
]

#exercise("s8.4", [8.4])[
  フーコーの振り子について答えなさい（自転の周期は 23.93 時間）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　北極と、北緯 $30 degree$ のそれぞれで、振動面が1回転する時間を求めなさい。],
    [(2)　南緯 $30 degree$ では、1回転の時間と回る向きはどうなりますか。],
    [(3)　北緯 $30 degree$ で、振動面が回る角速度が、地球の角速度 $omega$ ではなくその半分になるのはなぜですか。図8.1 の $bold(omega)$ の分け方と、ステップ3のコリオリ力の水平な成分を使って説明しなさい。],
  )
]

#deepdive[
  この節では、地球の中心を慣性系の点とみなしました。実際には、地球の中心も、太陽や月の引力で加速しています。

  地球の中心とともに動く座標系では、その慣性力（第6節）が、地球の中心での太陽や月の引力を打ち消し、場所による引力の違いだけが残ります。これが海水を引きのばし、潮の満ち干をつくります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([地球の自転による遠心力で、見かけの重力の大きさと向きが、緯度によって変わることを計算できる], [ステップ1・2、図8.1、式を読む（ステップ2のあと）、#study-ref("read-21")[解説例「赤道での見かけの重力」]、確認問題8.1]),
  ([北半球で水平に動く物体が右へ曲がり、落とした物体が東へずれることを、コリオリ力から導ける], [ステップ3、#study-ref("read-22")[解説例「落とした物体は東へずれる」]、よくある誤解、手が止まりやすいところ、確認問題8.2・8.3]),
  ([フーコーの振り子の振動面が回る角速度 $omega sin lambda$ を導ける], [ステップ4・5、フーコーの振り子の定義、図8.2、式を読む（図8.2のあと）、#study-ref("read-23")[解説例「北緯35度のフーコーの振り子」]、確認問題8.4]),
)

#nextsec([第9節　散乱と断面積])[
  最後の2つの節では、粒子をぶつける実験を、断面積という量で数える方法を作ります。
]
]
