#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図9.1：鉛直な直径のまわりに一定の角速度 Ω で回る、半径 R の輪に通したビーズ。最下点から測った角が θ
#let fig91 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.55
  let th = 50deg
  line((0, R + 0.6), (0, -R - 0.6), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle((0, 0), radius: R, stroke: (paint: c.sub.darken(30%), thickness: 1.1pt))
  // 回る向き（軸のまわりの矢印）
  arc((0, R + 0.35), start: 200deg, stop: 520deg, radius: (0.35, 0.12), anchor: "origin", stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.35))
  content((0.45, R + 0.4), anchor: "west", lab(size: 8pt, fill: c.sub)[$Omega$])
  let bx = R * calc.sin(th)
  let by = -R * calc.cos(th)
  line((0, 0), (bx, by), stroke: (paint: c.sub, thickness: 0.5pt))
  line((0, 0), (0, -R), stroke: (paint: c.sub, thickness: 0.5pt))
  arc((0, 0), start: -90deg, stop: -90deg + th, radius: 0.55, anchor: "origin", stroke: (paint: c.orange, thickness: 0.8pt))
  content((0.36, -0.74), anchor: "center", lab(size: 8pt, fill: c.orange)[$theta$])
  circle((bx, by), radius: 0.12, fill: c.blue, stroke: none)
  content((bx + 0.18, by - 0.05), anchor: "west", lab(size: 8pt, fill: c.blue)[ビーズ])
  line((0, by), (bx, by), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((0.45, by - 0.01), anchor: "north", lab(size: 8pt, fill: c.sub)[$R sin theta$])
  content((-R * 0.72, R * 0.72), anchor: "south-east", lab(size: 8pt, fill: c.sub)[半径 $R$ の輪])
  content((0.08, -R - 0.55), anchor: "west", lab(size: 8pt, fill: c.sub)[回転の軸])
})

// 図9.2：有効ポテンシャル Ueff(θ) = −mgR cos θ − (1/2) m R² Ω² sin² θ（単位 mgR）。
// Ω² < g/R（青）では底 θ = 0 が最小。Ω² > g/R（橙）では θ = 0 が山になり、θ = ±θ0 が最小
#let fig92 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 1.3
  let sy = 1.4
  let U(th, k) = -calc.cos(th) - 0.5 * k * calc.pow(calc.sin(th), 2)
  line((-2.0 * sx, 0), (2.15 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.8 * sy), (0, 0.9 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.2 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$theta$])
  content((-0.1, 0.95 * sy), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$U_"eff"$])
  curve(th => (th * sx, U(th, 0.5) * sy), -1.9, 1.9, n: 120, stroke: (paint: c.blue, thickness: 1.1pt))
  curve(th => (th * sx, U(th, 2.5) * sy), -1.9, 1.9, n: 120, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  let th0 = calc.acos(1 / 2.5).rad()
  for sg in (-1, 1) {
    circle((sg * th0 * sx, U(th0, 2.5) * sy), radius: 0.06, fill: c.orange, stroke: none)
    line((sg * th0 * sx, U(th0, 2.5) * sy), (sg * th0 * sx, 0), stroke: (paint: c.orange, thickness: 0.4pt, dash: "dotted"))
  }
  content((th0 * sx, 0.08), anchor: "south", lab(size: 8pt, fill: c.orange)[$theta_0$])
  content((-th0 * sx, 0.08), anchor: "south", lab(size: 8pt, fill: c.orange)[$-theta_0$])
  circle((0, -1 * sy), radius: 0.06, fill: c.blue, stroke: none)
  // 凡例
  let lx = 2.15 * sx
  for (i, it) in ((c.blue, none, [$Omega^2 < g \/ R$]), (c.orange, "dashed", [$Omega^2 > g \/ R$])).enumerate() {
    let (col, d, tx) = it
    let ly = -0.45 * sy - 0.38 * i
    line((lx, ly), (lx + 0.45, ly), stroke: (paint: col, thickness: 1.1pt, dash: d))
    content((lx + 0.55, ly), anchor: "west", lab(size: 8pt, fill: col)[#tx])
  }
})

#opener(no: 9, title: [回転座標系のラグランジアン], subtitle: [運動エネルギーを回る座標で書けば、慣性力は自然に現れる])

#goals(time: [80〜100分],
  [一定の角速度で回る座標系の座標で運動エネルギーを書き、#strong[回転系のラグランジアン]を作れる],
  [回転系のラグランジアンから、遠心力とコリオリ力を含む運動方程式を導ける],
  [回る輪に通したビーズのつり合いの位置と小さな振動を、ラグランジアンで調べられる],
)

#prereq[第6節（ラグランジュ方程式）、第1節（位置が時刻による一般化座標）、第7巻第7節（回転座標系、遠心力とコリオリ力）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

回るメリーゴーラウンドの上でボールを転がすと、ボールは曲がって進むように見えます。第7巻では、回る座標系から見た運動方程式を、ベクトルの時間微分が2つの立場でどう違うかを丁寧に計算して導き、遠心力とコリオリ力という2つの慣性力を見つけました。

ラグランジアンを使うと、同じ結果が、ずっと少ない手間で出てきます。回る座標系の座標は、位置が時刻にもよる一般化座標の1つにすぎません（第1節の回る棒のビーズと同じです）。

運動エネルギーを、慣性系での速さの2乗として、回る座標で書きさえすれば、あとはラグランジュ方程式の計算だけで、2つの慣性力が自然に現れます。

この節では、その計算をし、回る輪に通したビーズの、おもしろいふるまいを調べます。

#recall(src: [第6節、第1節、第7巻第7節])[
  - ラグランジュ方程式（第6節）：一般化座標 $q_j$ でラグランジアン $L = T - U$ を書けば、運動は $upright(d) \/ upright(d) t (partial L \/ partial dot(q)_j) - partial L \/ partial q_j = 0$ を満たします。位置が時刻にもよる一般化座標でも使えます。
  - 回転座標系（第7巻第7節）：慣性系と原点を共有し、一定の角速度ベクトル $bold(omega)$ で回る座標系から見ると、物体の加速度 $bold(a)'$ は、本当の力 $bold(F)$ に2つの慣性力を加えた次の式に従います（$bold(v)'$ は回る座標系から見た速度、$bold(r)$ は位置）。
    $ m bold(a)' = bold(F) - 2 m bold(omega) times bold(v)' - m bold(omega) times (bold(omega) times bold(r)) $
    右辺の第2項がコリオリ力、第3項が遠心力です。遠心力は、回る軸から遠ざかる向きに大きさ $m omega^2 s$（$s$ は軸からの距離）です。
]

#part[回転系のラグランジアン]

#step(1, [回る座標で、位置を書く])[
  平面の上の運動を考えます。慣性系の座標を $(x, y)$ とし、原点を通る $z$ 軸のまわりに、一定の角速度 $Omega$ で反時計回りに回る座標系の座標を $(X, Y)$ とします（第7巻の角速度 $omega$ は、振動の角振動数と区別するため $Omega$ と書きます。第7巻で回る座標系の量につけた「′」は、微分と見まちがえないよう、座標では大文字にかえます）。

  時刻 $t$ には、回る座標系の軸は慣性系の軸から角 $Omega t$ だけ回っているので
  $ x = X cos Omega t - Y sin Omega t, quad y = X sin Omega t + Y cos Omega t $
  です。$(X, Y)$ は、位置が時刻にもよる一般化座標です。
]

#step(2, [運動エネルギーを、回る座標で書く])[
  $x$、$y$ を時刻で微分します。$X$、$Y$ も時刻とともに変わるので、積の微分から
  $ dot(x) = (dot(X) - Omega Y) cos Omega t - (dot(Y) + Omega X) sin Omega t $
  $ dot(y) = (dot(X) - Omega Y) sin Omega t + (dot(Y) + Omega X) cos Omega t $
  です（$cos Omega t$ と $sin Omega t$ の係数ごとにまとめました）。2乗して足すと、$cos Omega t sin Omega t$ の項は打ち消し合い、$cos^2 + sin^2 = 1$ から
  $ dot(x)^2 + dot(y)^2 = (dot(X) - Omega Y)^2 + (dot(Y) + Omega X)^2 $
  です。展開すると、運動エネルギーは
  $ T = 1 / 2 m (dot(X)^2 + dot(Y)^2) + m Omega (X dot(Y) - Y dot(X)) + 1 / 2 m Omega^2 (X^2 + Y^2) $
  です。
]

#definition(title: [定義　回転系のラグランジアン])[
  一定の角速度 $Omega$ で回る座標系の座標 $(X, Y)$ で書いたラグランジアン
  $ L = 1 / 2 m (dot(X)^2 + dot(Y)^2) + m Omega (X dot(Y) - Y dot(X)) + 1 / 2 m Omega^2 (X^2 + Y^2) - U(X, Y) $
  を、#strong[回転系のラグランジアン]（Lagrangian in a rotating frame）と呼びます。$U$ は、回る座標で書いたポテンシャルエネルギーです。
]

#readeq[
  - #strong[意味]：第1項は、回る座標系から見た速さで計算した運動エネルギーです。第2項は、速度の1次の項で、コリオリ力を生みます。第3項は位置だけで決まる項で、遠心力を生みます。$-(1 \/ 2) m Omega^2 (X^2 + Y^2)$ をポテンシャルエネルギーと見れば、遠心力のポテンシャルエネルギーです。
  - #strong[符号]：第3項は正なので、ポテンシャルエネルギーとしては負で、軸から離れるほど低くなります。物体は外へ押し出されます。
  - #strong[単位]：$m Omega X dot(Y)$ の単位は、kg と 1/s と m と m/s の積で、$"kg" dot "m"^2"/s"^2$、つまり J です。エネルギーの単位で、ほかの項と同じです。
  - #strong[確かめ]：$Omega = 0$ とすると、$L = (1 \/ 2) m (dot(X)^2 + dot(Y)^2) - U$ で、慣性系のラグランジアンに戻ります。
]

#step(3, [ラグランジュ方程式から、2つの慣性力が出る])[
  $X$ について計算します。偏微分は
  $ (partial L) / (partial dot(X)) = m dot(X) - m Omega Y, quad (partial L) / (partial X) = m Omega dot(Y) + m Omega^2 X - (partial U) / (partial X) $
  です。1つ目を時刻で微分すると $m dot.double(X) - m Omega dot(Y)$ なので、ラグランジュ方程式は
  $ m dot.double(X) - m Omega dot(Y) - m Omega dot(Y) - m Omega^2 X + (partial U) / (partial X) = 0 $
  です。同じ計算を $Y$ についても行うと（確認問題9.3）、まとめて
  $ m dot.double(X) = -(partial U) / (partial X) + m Omega^2 X + 2 m Omega dot(Y), quad m dot.double(Y) = -(partial U) / (partial Y) + m Omega^2 Y - 2 m Omega dot(X) $
  です。

  右辺の $m Omega^2 (X, Y)$ は、軸から遠ざかる向きの、大きさ $m Omega^2 sqrt(X^2 + Y^2)$ の力で、遠心力です。$2 m Omega (dot(Y), -dot(X))$ は、速度 $(dot(X), dot(Y))$ と垂直な力です。

  $bold(omega) = Omega bold(e)_z$、$bold(v)' = (dot(X), dot(Y), 0)$ とすると、$-2 m bold(omega) times bold(v)' = 2 m Omega (dot(Y), -dot(X), 0)$ なので、これはコリオリ力そのものです。第7巻第7節の結果が、運動エネルギーを書いて偏微分するだけで出てきました。
]

#misread[
  「コリオリ力は、ポテンシャルエネルギーの勾配で書けないので、ラグランジアンでは扱えない」は誤りです。

  コリオリ力は、ラグランジアンの、速度の1次の項 $m Omega (X dot(Y) - Y dot(X))$ から出てきます。ポテンシャルエネルギーは位置だけの関数ですが、ラグランジアンは位置と速度の関数なので、速度による力も扱えます。
]

#part[回る輪のビーズ]

#step(4, [ラグランジアンと運動方程式])[
  半径 $R$ の輪を鉛直に立て、鉛直な直径のまわりに一定の角速度 $Omega$ で回します。輪に通したビーズ（質量 $m$）は、輪に沿ってなめらかに動きます（図9.1）。

  輪の最下点から測った角を $theta$ とすると、自由度は1で、一般化座標は $theta$ です。

  ビーズの速度は、輪に沿った成分 $R dot(theta)$ と、輪といっしょに回る成分（回転の軸からの距離 $R sin theta$ に $Omega$ をかけた $R Omega sin theta$）に分かれ、2つの向きは垂直です。

  したがって、速さの2乗は $R^2 dot(theta)^2 + R^2 Omega^2 sin^2 theta$ です。高さは $-R cos theta$ なので
  $ L = 1 / 2 m R^2 (dot(theta)^2 + Omega^2 sin^2 theta) + m g R cos theta $
  です。$Omega^2$ の項は、回転系のラグランジアンの第3項で、$X^2 + Y^2$ が軸からの距離の2乗 $R^2 sin^2 theta$ になったものです。

  コリオリ力は輪の面に垂直で、輪が押し返すので、$theta$ の式には入りません。ラグランジュ方程式は
  $ m R^2 dot.double(theta) = m R^2 Omega^2 sin theta cos theta - m g R sin theta = m R sin theta (R Omega^2 cos theta - g) $
  です。
]

#zu("9.1", fig91, [鉛直な直径（破線）のまわりに一定の角速度 $Omega$ で回る、半径 $R$ の輪に通したビーズ。最下点から測った角が $theta$ で、回転の軸からの距離は $R sin theta$。])

#step(5, [つり合いの位置が、回る速さで変わる])[
  $dot.double(theta) = 0$ となるつり合いの位置は、$sin theta = 0$（最下点 $theta = 0$ と最上点 $theta = pi$）と、$cos theta_0 = g \/ (R Omega^2)$ の角 $theta_0$ です。2つ目は、$g \/ (R Omega^2) < 1$、つまり $Omega^2 > g \/ R$ のときだけあります。

  最下点のまわりの小さな振動を調べます。$theta$ が小さいと、$sin theta approx theta$、$cos theta approx 1$ なので、方程式は
  $ dot.double(theta) approx (Omega^2 - g / R) theta $
  です。$Omega^2 < g \/ R$ なら、右辺の係数は負で、角振動数 $sqrt(g \/ R - Omega^2)$ の単振動をし、最下点は安定です。$Omega^2 > g \/ R$ なら係数は正で、ずれは大きくなり、最下点は不安定になります。

  そのかわり、$theta_0$ が安定なつり合いの位置になり、ビーズは輪を少し登ったその位置で、輪といっしょに回りながら止まっていられます。

  $theta_0$ が安定なことは、$theta = theta_0 + xi$ とおき、右辺を $xi$ について1次まで近似すると確かめられます（第2巻第1節の1次の近似。つり合いの位置なので、$xi$ に比例する項だけが残ります。確認問題9.2）。

  回る速さを上げていくと、角速度 $sqrt(g \/ R)$ を境に、安定なつり合いの位置が1つ（最下点）から2つ（$plus.minus theta_0$）に分かれるのです。
]

#example("read-14",title: [有効ポテンシャルで見る])[
  ラグランジアンを、$L = (1 \/ 2) m R^2 dot(theta)^2 - U_"eff" (theta)$ の形に書きます。
  $ U_"eff" (theta) = -m g R cos theta - 1 / 2 m R^2 Omega^2 sin^2 theta $
  $Omega$ は外の装置が決める一定の値で、運動から決まる保存量ではないので、第7節のよくある誤解とは違い、はじめから $L$ に入れておいてかまいません。

  ラグランジュ方程式は $m R^2 dot.double(theta) = -upright(d) U_"eff" \/ upright(d) theta$ で、$U_"eff"$ の谷が安定なつり合いの位置です（図9.2）。$Omega^2 < g \/ R$ では、谷は最下点だけです。

  $Omega^2 > g \/ R$ では、最下点が山に変わり、両側の $plus.minus theta_0$ に谷ができます。
]

#zu("9.2", fig92, [回る輪のビーズの有効ポテンシャル（縦の単位は $m g R$）。$Omega^2 < g \/ R$（青）では最下点 $theta = 0$ だけが谷。$Omega^2 > g \/ R$（橙の破線）では最下点が山になり、$plus.minus theta_0$ に谷ができる。])

#misread[
  「回る輪のビーズでは、力学的エネルギー $T + U$ が保存される」は誤りです。輪は外からの力で一定の速さで回され、ビーズを押す輪の垂直抗力は、ビーズが回転の軸から離れると、回る向きの速さを増やす仕事をします。

  $T + U$ は変わります。一定になるのは、#study-ref("read-14")[解説例「有効ポテンシャルで見る」]の $(1 \/ 2) m R^2 dot(theta)^2 + U_"eff"$ のほうです。この方程式の両辺に $dot(theta)$ をかけると、この量の時間微分が0になるからです（深追い注意）。
]

#summary[回る座標で運動エネルギーを書けば、コリオリ力と遠心力は計算で自然に出ます。\ 回る輪のビーズは、$Omega > sqrt(g \/ R)$ で安定なつり合いの位置が $plus.minus theta_0$ に移ります。]

#part[確認問題]

#exercise("s9.1", [9.1])[
  慣性系で、点 $(r_0, 0)$ に止まっている物体を、一定の角速度 $Omega$ で反時計回りに回る座標系から見ます（$U = 0$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　回る座標系の座標 $X(t)$、$Y(t)$ を書きなさい（時刻0に2つの座標系の軸は重なっているとします）。],
    [(2)　(1) の $X(t)$、$Y(t)$ が、ステップ3の2本の方程式を満たすことを確かめ、遠心力とコリオリ力の和が、円運動に必要な中心向きの力になっていることを説明しなさい。],
    [(3)　(1) の $X(t)$、$Y(t)$ をステップ2の運動エネルギー $T$ に入れると0になることを確かめ、その理由を答えなさい。],
  )
]

#exercise("s9.2", [9.2])[
  半径 $R$ の鉛直な輪を、鉛直な直径のまわりに一定の角速度 $Omega>0$ で回します。輪をなめらかに動くビーズの角 $theta$ を最下点から測ると、$dot.double(theta)=(Omega^2 cos theta-g \/ R) sin theta$ です。$R = 0.20$~m、$g = 9.8 space "m/s"^2$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　最下点が不安定になる角速度の境 $sqrt(g \/ R)$ を求めなさい。],
    [(2)　$Omega = 5.0$~rad/s のとき、最下点のまわりの小さな振動の角振動数を求めなさい。],
    [(3)　$Omega = 10$~rad/s のとき、最下点以外の安定なつり合い $plus.minus theta_0$ のうち $0<theta_0<pi \/ 2$ の角を求めなさい。また、$theta_0$ のまわりの小さな振動の角振動数が $Omega sin theta_0$ であることを示し、その値を求めなさい。],
  )
]

#exercise("s9.3", [9.3])[
  反時計回りに一定の角速度 $Omega>0$ で回る直交座標系で、質量 $m$ の物体のラグランジアンは
  $ L=m/2 ((dot(X)-Omega Y)^2+(dot(Y)+Omega X)^2)-U(X,Y) $
  です。$Y$ のラグランジュ方程式を導きなさい。

  また、$dot(X) > 0$、$dot(Y) = 0$ で動く物体にはたらくコリオリ力の向きを答え、反時計回りに回る座標系では、物体が進む向きの右へ曲げられることを説明しなさい。
]

#deepdive[
  回る輪のビーズのラグランジアンは時刻 $t$ を含まないので、第7節の深追い注意の量 $dot(theta) (partial L \/ partial dot(theta)) - L = (1 \/ 2) m R^2 dot(theta)^2 + U_"eff"$ が一定です。

  この量は力学的エネルギーとは違います。どんなときに力学的エネルギーと一致するかは、第13巻第3節「エネルギーの保存」で扱います。

  地球の自転によるコリオリ力が振り子の振れる面を回す現象は、第7巻第8節「地球の上の運動」で扱いました。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([回る座標で運動エネルギーを書き、回転系のラグランジアンを作れる], [ステップ1・2、回転系のラグランジアンの定義、式を読む、確認問題9.1(3)]),
  ([回転系のラグランジアンから、遠心力とコリオリ力を含む運動方程式を導ける], [ステップ3、よくある誤解（コリオリ力）、確認問題9.1・9.3]),
  ([回る輪のビーズのつり合いと小さな振動を調べられる], [ステップ4・5、図9.1・9.2、#study-ref("read-14")[解説例「有効ポテンシャルで見る」]、よくある誤解（エネルギー）、確認問題9.2]),
)

#nextsec([第10節　2重振り子])[
  回る輪のビーズは、自由度が1の問題でした。次の節では、自由度が2の2重振り子を、ラグランジアンで扱います。

  力から運動方程式を立てると込み入った問題ですが、運動エネルギーとポテンシャルエネルギーを書けば、運動方程式は決まった計算で出てきます。

  小さな振れでは、第9巻の連成振動と同じ形になり、基準振動が求まります。
]
]
