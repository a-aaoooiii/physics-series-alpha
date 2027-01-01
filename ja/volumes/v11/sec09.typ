#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図9.1：波数の近い2つの正弦波の和（青）と、包絡線 ±2|cos(Δk x/2)|（橙の破線）。時刻0
#let fig91 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let k1 = 10.0
  let k2 = 11.0
  let sx = 0.52
  let sy = 0.5
  line((0, 0), (12.8 * sx + 0.2, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((12.8 * sx + 0.25, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  curve(X => (sx * X, sy * (calc.cos(k1 * X / 2) + calc.cos(k2 * X / 2))), 0, 12.6, n: 900, stroke: (paint: c.blue, thickness: 0.7pt))
  curve(X => (sx * X, sy * 2 * calc.abs(calc.cos((k2 - k1) * X / 4))), 0, 12.6, n: 300, stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  curve(X => (sx * X, -sy * 2 * calc.abs(calc.cos((k2 - k1) * X / 4))), 0, 12.6, n: 300, stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  line((0, -1.3), (2 * calc.pi * 2 * sx, -1.3), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((calc.pi * 2 * sx, -1.36), anchor: "north", lab(size: 8pt, fill: c.sub)[$2 pi \/ Delta k$])
  content((10.6 * sx, 1.15), anchor: "south", lab(size: 8pt, fill: c.orange)[包絡線（速さ $Delta omega \/ Delta k$）])
})

// 図9.2：ばねの床に乗った弦の分散関係 ω = √(v²k² + ω_c²)（青）。点 (k0, ω0) で、原点からの直線の傾きが位相速度、接線の傾きが群速度
#let fig92 = cetz.canvas(length: 1.2cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let wc = 1.2
  let W(k) = calc.sqrt(k * k + wc * wc)
  line((0, 0), (4.6, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 4.4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.65, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$k$])
  content((0, 4.45), anchor: "south", lab(size: 8pt, fill: c.sub)[$omega$])
  curve(k => (k, k), 0, 3.8, n: 10, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  curve(k => (k, W(k)), 0, 4.0, n: 200, stroke: (paint: c.blue, thickness: 1.1pt))
  let k0 = 1.6
  let w0 = W(k0)
  line((0, 0), (k0 * 2.2, w0 * 2.2), stroke: (paint: c.red, thickness: 0.6pt, dash: "dashed"))
  let s = k0 / w0
  line((k0 - 1.4, w0 - 1.4 * s), (k0 + 2.3, w0 + 2.3 * s), stroke: (paint: c.orange, thickness: 0.7pt))
  circle((k0, w0), radius: 0.07, fill: c.blue, stroke: none)
  line((-0.05, wc), (0.05, wc), stroke: st)
  content((-0.1, wc), anchor: "east", lab(size: 8pt, fill: c.sub)[$omega_"c"$])
  content((k0 * 1.75 - 0.2, w0 * 1.75), anchor: "east", lab(size: 8pt, fill: c.red)[傾き $v_"p" = omega_0 \/ k_0$])
  content((k0 + 2.3 + 0.05, w0 + 2.3 * s), anchor: "west", lab(size: 8pt, fill: c.orange)[傾き $v_"g" = upright(d) omega \/ upright(d) k$])
  content((3.4, 3.15), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$omega = v k$])
})

#opener(no: 9, title: [分散と群速度], subtitle: [振動数で速さが違うと、波のかたまりは位相とは別の速さで進む])

#goals(time: [80〜100分],
  [分散関係 $omega(k)$ が $k$ に比例しない物体（おもりの列、ばねの床に乗った弦）で、位相速度が波長によって変わることを示せる],
  [波数の近い2つの正弦波の重ね合わせから、強弱のかたまりが速さ $Delta omega \/ Delta k$ で進むことを示し、#strong[群速度] $dif omega \/ upright(d) k$ を説明できる],
  [正弦波を重ねて作った#strong[波束]が群速度で進むことを、$omega(k)$ の1次の近似とフーリエ変換で導ける],
)

#prereq[第1節（おもりの列の分散関係）、第2節（弦の運動方程式）、第4節（位相速度）、第7節（エネルギーの流れ）、第9巻第9節（分散関係）、第10巻第5・7節（フーリエ変換、幅の反比例関係）、第2巻第1・4節（1次の近似、テイラー展開）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ここまでの弦では、どんな波長の正弦波も同じ速さ $v$ で進みました。そのおかげで、どんな形の山も形を保ったまま進みました（第3節）。

けれども、プリズムで光が色に分かれるのは、ガラスの中では色（振動数）によって光の速さが違うからです。

深い水の表面の波も（波長が数 cm より長ければ）、波長の長い波ほど速く進みます。第1節のおもりの列でも、波長が間隔の数倍しかないと、波の速さが変わりました。

振動数（波長）によって波の速さが違うことを、分散と呼びます。分散があると、山は進むにつれて形を変えます。

そして、山の頂上の1つ1つが進む速さ（位相速度）と、波の「かたまり」が進む速さ（群速度）が違ってきます。

エネルギーが熱などに変わらない物体では、信号やエネルギーを運ぶのは、かたまりのほうです。

#recall(src: [第1・4節、第9巻第9節、第10巻第5・7節、第2巻第1・4節])[
  - 位相速度（第4節）：正弦波 $cos(k x - omega t)$ の位相が同じ点は、速さ $v_"p" = omega \/ k$ で進みます。
  - 分散関係（第9巻第9節、第1節）：基準振動（や波）の角振動数と波長の関係です。おもりの列では、隣どうしの位相のずれを $theta = 2 pi a \/ lambda$ として $omega = 2 Omega sin(theta \/ 2)$ でした（$Omega$ は、ばね定数をおもりの質量で割った値の平方根）。
  - フーリエ変換（第10巻第5節）：$f(x) = integral tilde(f)(k) upright(e)^(ii k x) dif k \/ 2 pi$ と、関数を正弦波の重ね合わせで書けます。$tilde(f)$ が $k_0$ のまわりの幅 $Delta k$ に集まっていると、$f$ の広がりは $1 \/ Delta k$ くらいです（第10巻第7節の幅の反比例関係）。
  - 1次の近似（第2巻第1節）：$omega(k) approx omega(k_0) + omega'(k_0)(k - k_0)$ です（$omega'$ は $k$ での微分）。テイラー展開（第2巻第4節）で2次まで書くと、$(1 \/ 2) omega''(k_0)(k - k_0)^2$ が加わります。
]

#part[分散のある物体]

#step(1, [位相速度が、波長によって変わる例])[
  この節では、$k$ をいつも波数に使います。

  - #strong[おもりの列]：第1節のおもりの列の分散関係を、波数 $k = 2 pi \/ lambda$ で書くと、$theta = k a$ なので
    $ omega = 2 Omega sin (k a) / 2, quad v_"p" = omega / k = (2 Omega) / k sin (k a) / 2 $
    です。波長が長い（$k a$ が小さい）と $v_"p" approx a Omega$ ですが、波長が短いほど遅くなります。
  - #strong[ばねの床に乗った弦]：張力 $S$、線密度 $rho$ の弦を、たくさんの小さなばねで床につなぎ、どの部分にも、ずれに比例して戻そうとする力がはたらくようにします。その力を、長さ1あたり $-rho omega_"c"^2 u$ と書きます（$omega_"c"$ は、弦の小さな部分が、ばねだけで振動するときの角振動数です）。運動方程式は
    $ rho (partial^2 u) / (partial t^2) = S (partial^2 u) / (partial x^2) - rho omega_"c"^2 u, quad "つまり" quad (partial^2 u) / (partial t^2) = v^2 (partial^2 u) / (partial x^2) - omega_"c"^2 u $
    です（$v = sqrt(S \/ rho)$）。$upright(e)^(ii (k x - omega t))$ を入れると、$-omega^2 = -v^2 k^2 - omega_"c"^2$ なので
    $ omega = sqrt(v^2 k^2 + omega_"c"^2), quad v_"p" = sqrt(v^2 + omega_"c"^2 / k^2) $
    です。位相速度は $v$ より速く、波長が長いほど速くなります。
  このように、位相速度が波長によって変わることを、#strong[分散]があると言います。第9巻で、角振動数と波長の関係を「分散関係」と呼んだのは、この分散を決める関係だからです。
]

#part[うなりと、かたまりの速さ]

#step(2, [波数の近い2つの正弦波を重ねる])[
  同じ振幅で、波数と角振動数が少しだけ違う2つの正弦波を重ねます。
  $ u = cos(k_1 x - omega_1 t) + cos(k_2 x - omega_2 t) $
  です。和を積に直す式 $cos alpha + cos beta = 2 cos((alpha - beta) \/ 2) cos((alpha + beta) \/ 2)$ から
  $ u = 2 cos ((Delta k) / 2 x - (Delta omega) / 2 t) cos (macron(k) x - macron(omega) t) $
  です。ここで、$Delta k = k_1 - k_2$、$Delta omega = omega_1 - omega_2$、$macron(k) = (k_1 + k_2) \/ 2$、$macron(omega) = (omega_1 + omega_2) \/ 2$ です。

  2つ目の $cos$ は、波数 $macron(k)$ の細かい波で、位相速度 $macron(omega) \/ macron(k)$ で進みます。1つ目の $cos$ は、波数 $Delta k \/ 2$ のゆっくり変わる波で、細かい波の振幅の強弱を表す包絡線（envelope）です（図9.1）。この強弱の模様は
  $ (Delta omega \/ 2) / (Delta k \/ 2) = (Delta omega) / (Delta k) $
  の速さで進みます。分散がなければ（$omega = v k$）、これは $v$ で、細かい波と同じ速さです。分散があると、2つの速さは違い、細かい波の山は、包絡線の中を前へ（または後ろへ）すり抜けていきます。

  場所を止めて見ると、強弱は1秒に $|f_1 - f_2|$ 回くり返します（$f = omega \/ 2 pi$）。高校の物理で学んだうなりです。
]

#zu("9.1", fig91, [波数の近い2つの正弦波の和（青）。振幅の強弱の模様（包絡線、橙の破線）は、長さ $2 pi \/ Delta k$ ごとにくり返し、速さ $Delta omega \/ Delta k$ で進む。中の細かい波は、位相速度 $macron(omega) \/ macron(k)$ で進む。])

#step(3, [群速度])[
  2つの波数を近づけると、$Delta omega \/ Delta k$ は、分散関係 $omega(k)$ の微分 $dif omega \/ upright(d) k$ に近づきます。これが、波のかたまりの速さです。
]

#definition(title: [定義　群速度])[
  分散関係 $omega(k)$ に従う波で、波数 $k$ のまわりの正弦波を重ねたかたまりが進む速さ
  $ v_"g" = (dif omega) / (dif k) $
  を、#strong[群速度]（group velocity）と呼びます。
]

#readeq[
  - #strong[意味]：$omega(k)$ のグラフで、位相速度 $omega \/ k$ は原点と点を結ぶ直線の傾き、群速度 $dif omega \/ upright(d) k$ は接線の傾きです（図9.2）。
  - #strong[単位]：$omega$ は rad/s、$k$ は rad/m なので、$v_"g"$ は m/s です。
  - #strong[確かめ]：分散のない $omega = v k$ では、$v_"g" = v_"p" = v$ です。ばねの床に乗った弦では、$v_"g" = v^2 k \/ omega$ で、$v_"g" < v < v_"p"$、$v_"p" v_"g" = v^2$ です。
]

#zu("9.2", fig92, [ばねの床に乗った弦の分散関係（青）。点 $(k_0, omega_0)$ で、原点からの直線（赤の破線）の傾きが位相速度、接線（橙）の傾きが群速度。$k$ が大きいと、点線の $omega = v k$ に近づく。])

#example("read-15",title: [おもりの列の群速度])[
  おもりの列の分散関係 $omega = 2 Omega sin(k a \/ 2)$ を微分すると
  $ v_"g" = (dif omega) / (dif k) = a Omega cos (k a) / 2 $
  です。波長が長いとき（$k a$ が小さい）は $v_"g" approx a Omega$ で、位相速度と同じです。$k a = pi \/ 2$（波長が間隔の4倍）では、$v_"p" = 2 sqrt(2) a Omega \/ pi approx 0.90 a Omega$、$v_"g" = a Omega \/ sqrt(2) approx 0.71 a Omega$ です。

  $k a = pi$（波長 $2 a$、隣どうしが逆向き）では、$v_"g" = 0$ です。この形は、かたまりとして進まず、その場で振動する定在波のようにふるまいます。
]

#stuck[
  #qa(
    [群速度は、いつも位相速度より遅いのですか。],
    [いいえ。おもりの列やばねの床の弦では遅いですが、群速度が位相速度より速い物体もあります。たとえば、張力のない細い棒を伝わる曲げの波（$omega$ が $k^2$ に比例）では、$v_"g" = 2 v_"p"$ です。どちらが速いかは、$k$ が大きいほど $v_"p"$ が速くなるか、遅くなるかで決まります（$omega = k v_"p"$ を $k$ で微分すると、$v_"g" = v_"p" + k dif v_"p" \/ upright(d) k$）。],
  )
]

#part[波束]

#step(4, [かたまりを、フーリエ変換で作る])[
  2つではなく、$k_0$ のまわりの幅 $Delta k$ の範囲の、たくさんの正弦波を重ねます。分散関係 $omega(k)$ に従う波は、正弦波ごとに $upright(e)^(ii (k x - omega(k) t))$ と進むので
  $ u(x, t) = integral A(k) upright(e)^(ii (k x - omega(k) t)) (dif k) / (2 pi) $
  です（実際のずれは、この実部です）。$t = 0$ とおくと、$A(k)$ は、はじめの形 $u(x, 0)$ のフーリエ変換だとわかります。

  $A(k)$ は $k_0$ のまわりにだけ大きい関数です。その範囲では、$omega_0 = omega(k_0)$、$v_"g" = omega'(k_0)$ として、1次の近似
  $ omega(k) approx omega_0 + v_"g" (k - k_0) $
  が使えます。入れると、$k x - omega t = k_0 x - omega_0 t + (k - k_0)(x - v_"g" t)$ なので
  $ u(x, t) approx upright(e)^(ii (k_0 x - omega_0 t)) F(x - v_"g" t), quad F(s) = integral A(k) upright(e)^(ii (k - k_0) s) (dif k) / (2 pi) $
  です。波数 $k_0$ の細かい波に、包絡線 $F$ がかかった形で、#strong[包絡線は形を変えずに、群速度 $v_"g"$ で進みます]。

  $F$ の広がりは、幅の反比例関係から $1 \/ Delta k$ くらいです。
]

#definition(title: [定義　波束])[
  波数がある値 $k_0$ のまわりに集まった正弦波を重ね合わせて、空間の限られた範囲にだけ振幅をもつようにした波を、#strong[波束]（wave packet）と呼びます。

  波束の包絡線は群速度で進み、中の細かい波は位相速度で進みます。
]

#step(5, [波束は、少しずつ広がる])[
  ステップ4では、$omega(k)$ を1次までで近似しました。2次の項 $(1 \/ 2) omega''(k_0)(k - k_0)^2$ まで考えると、波束の中で、波数の違う部分の群速度が $omega''(k_0) Delta k$ ほど違います。

  そのため、時間 $t$ のあいだに、波束の幅は $|omega''(k_0)| Delta k t$ ほど広がります。はじめの幅 $1 \/ Delta k$ と比べて、時間 $1 \/ (|omega''(k_0)| (Delta k)^2)$ ほどたつと、広がりが目立ってきます。

  分散のない $omega = v k$ では $omega'' = 0$ で、いつまでも広がりません（第3節）。
]

#misread[
  「波のかたまりは、山の頂上と同じ速さで進む」は誤りです。分散のある物体では、山の頂上は位相速度で、かたまりは群速度で進みます。

  2つが違うので、かたまりの後ろで生まれた山が、前へ進んで消えていく（またはその逆）ように見えます。
]

#summary[分散があると、位相速度 $omega \/ k$ と群速度 $dif omega \/ upright(d) k$ が違います。波数の近い正弦波を重ねた波束の包絡線は、群速度で進み、時間とともに少しずつ広がります。]

#part[確認問題]

#exercise("s9.1", [9.1])[
  深い水の表面の波は、重力加速度を $g$ として、分散関係 $omega = sqrt(g k)$ に従います。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　位相速度と群速度を求め、群速度が位相速度のちょうど半分であることを示しなさい。],
    [(2)　波長 10~m の波の、位相速度と群速度を求めなさい（$g = 9.8$~m/s²）。],
  )
]

#exercise("s9.2", [9.2])[
  ばねの床に乗った弦（$omega = sqrt(v^2 k^2 + omega_"c"^2)$）を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　群速度が $v^2 k \/ omega$ であることを示し、$v_"p" v_"g" = v^2$ を確かめなさい。],
    [(2)　$omega < omega_"c"$ の角振動数では、正弦波が進めないことを、分散関係から説明しなさい。],
    [(3)　$t = 0$ の形が $upright(e)^(ii k_0 x) F(x)$（$F$ はゆっくり変わる山）の波束の包絡線が、群速度で形を変えずに進むことを、その形のフーリエ変換と1次の近似で示しなさい。],
  )
]

#exercise("s9.3", [9.3])[
  おもりの列（$omega = 2 Omega sin(k a \/ 2)$）で、$k a = pi \/ 3$ と $pi \/ 2$ の2つの正弦波を重ねたとき、強弱の模様の速さ $Delta omega \/ Delta k$ を $a Omega$ を単位にして求め、2つの波数での群速度と比べなさい。
]

#exercise("s9.4", [9.4])[
  張力 $S$、線密度 $rho$ の弦がばねの床に乗っています。$v=sqrt(S \/ rho)$、$omega_"c">0$ とし、$omega^2=omega_"c"^2+v^2 k^2$ です。弦のエネルギー密度は、ばねのポテンシャルエネルギーを加えて
  $ e = 1 / 2 rho ((partial u) / (partial t))^2 + 1 / 2 S ((partial u) / (partial x))^2 + 1 / 2 rho omega_"c"^2 u^2 $
  で、流れは第7節と同じ $P = -S (partial u \/ partial x)(partial u \/ partial t)$ です。正弦波 $u = a cos(k x - omega t)$（この問題の $a$ は振幅です）について、$chevron.l P chevron.r \/ chevron.l e chevron.r$ が群速度 $v^2 k \/ omega$ に等しいことを示しなさい。エネルギーが群速度で運ばれることの例です。
]

#deepdive[
  光のパルスは、ガラスの中で群速度で進みます（第23巻第7節「光のパルス」）。ただし、光を強く吸収する振動数の近くでは、群速度が光速をこえたり負になったりしますが、早く出てくる山は、もとのパルスの前の部分から作られたもので、信号の先頭が光速をこえることはありません。

  量子力学の粒子は、波束として表され、粒子の速さは群速度になります（第38巻第3節「ド・ブロイの関係」）。

  ばねの床に乗った弦の分散関係 $omega^2 = v^2 k^2 + omega_"c"^2$ は、相対論のエネルギーと運動量の関係 $E^2 = p^2 c^2 + m^2 c^4$（第30巻第3節「静止エネルギー」）と同じ形で、$omega_"c"$ が質量の役をします。

  この形の波動方程式は、クライン-ゴルドン方程式と呼ばれます（第50巻第1節「クライン-ゴルドン方程式」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([分散のある物体で、位相速度が波長によって変わることを示せる], [ステップ1、確認問題9.1・9.2]),
  ([2つの正弦波の重ね合わせから、包絡線の速さを求め、群速度を説明できる], [ステップ2・3、図9.1・9.2、群速度の定義、式を読む、#study-ref("read-15")[解説例「おもりの列の群速度」]、手が止まりやすいところ、確認問題9.1・9.2・9.3]),
  ([波束が群速度で進むことを、1次の近似とフーリエ変換で導ける], [ステップ4・5、波束の定義、よくある誤解、確認問題9.2・9.4]),
)

#nextsec([第10節　3次元の波])[
  ここまでは、弦のように1つの向きにだけ広がった物体の波を見てきました。次の節では、空気の中の音のように、3次元の空間を伝わる波を考えます。

  波動方程式を3次元に広げ、平面の形で進む波（平面波）と、点から広がる波（球面波）を調べます。
]
]
