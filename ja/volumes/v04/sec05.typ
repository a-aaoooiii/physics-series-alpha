#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：放物運動。v0 = 20 m/s、α = 30°（g = 9.8）。到達距離 R、最高点の高さ H
#let fig51 = cetz.canvas(length: 1.2cm, {
  import cetz.draw: *
  let (sx, sz) = (0.16, 0.16)
  let v0 = 20.0
  let al = 30deg
  let g = 9.8
  let T = 2 * v0 * calc.sin(al) / g
  let pos(t) = (v0 * calc.cos(al) * t * sx, (v0 * calc.sin(al) * t - g * t * t / 2) * sz)
  line((-0.3, 0), (6.4, 0), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 1.4), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.4, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$x$])
  content((0, 1.4), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$z$])
  line(..range(0, 61).map(i => pos(T * i / 60)), stroke: (paint: c.blue, thickness: 1.3pt))
  line((0, 0), (1.4 * calc.cos(al), 1.4 * calc.sin(al)), stroke: (paint: c.red, thickness: 1.2pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  content((1.4 * calc.cos(al), 1.4 * calc.sin(al)), anchor: "south-east", lab(size: 8.5pt, fill: c.red)[$v_0$#h(2pt)])
  arc((0, 0), start: 0deg, stop: al, radius: 0.6, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.65, 0.1), anchor: "west", lab(size: 8pt)[$alpha$])
  let top = pos(T / 2)
  line(top, (top.at(0), 0), stroke: (paint: c.green, thickness: 0.7pt, dash: "dashed"))
  content((top.at(0) + 0.08, top.at(1) / 2), anchor: "west", lab(size: 8pt, fill: c.green)[$H$])
  line((0, -0.45), (pos(T).at(0), -0.45), stroke: (paint: c.orange, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.35))
  content((pos(T).at(0) / 2, -0.5), anchor: "north", lab(size: 8pt, fill: c.orange)[到達距離 $R$])
})

// 図5.2：速さに比例する抵抗力があるとき（赤）とないとき（青の破線）。v0 = 20 m/s、45°、τ = 1.0 s
#let fig52 = cetz.canvas(length: 1.45cm, {
  import cetz.draw: *
  let (sx, sz) = (0.15, 0.15)  // 縦と横の縮尺をそろえ、投げ出しの角 45° がそのまま見えるようにする
  let (vx, vz, g, ta) = (14.142, 14.142, 9.8, 1.0)
  let vt = g * ta
  line((-0.3, 0), (6.6, 0), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 2.0), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.6, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$x$])
  content((0, 2.0), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$z$])
  for (xv, lb) in ((10, [10]), (20, [20]), (30, [30]), (40, [40 m])) {
    line((xv * sx, 0), (xv * sx, -0.08), stroke: (paint: c.sub, thickness: 0.5pt))
    content((xv * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub, lb))
  }
  let T0 = 2 * vz / g
  line(..range(0, 61).map(i => { let t = T0 * i / 60; (vx * t * sx, (vz * t - g * t * t / 2) * sz) }), stroke: (paint: c.blue, thickness: 1.0pt, dash: "dashed"))
  let T1 = 2.162
  line(..range(0, 61).map(i => { let t = T1 * i / 60; (vx * ta * (1 - calc.exp(-t / ta)) * sx, ((vz + vt) * ta * (1 - calc.exp(-t / ta)) - vt * t) * sz) }), stroke: (paint: c.red, thickness: 1.3pt))
  line((vx * ta * sx, -0.05), (vx * ta * sx, 1.2), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((vx * ta * sx + 0.05, 1.1), anchor: "west", lab(size: 8pt, fill: c.sub)[$x = v_0 cos alpha dot tau$])
  content((3.4, 1.65), anchor: "west", lab(size: 8pt, fill: c.blue)[抵抗なし])
  content((0.9, 1.05), anchor: "east", lab(size: 8pt, fill: c.red)[抵抗あり#h(2pt)])
})

#opener(no: 5, title: [3次元の運動方程式], subtitle: [ベクトルの運動方程式を、成分ごとの3つの式に分けて解く])

#goals(time: [70〜90分],
  [#strong[3次元の運動方程式] $m bold(a) = bold(F)$ を、成分ごとの3つの式に分けて書ける],
  [一様な重力のもとでの#strong[放物運動]を解き、軌道・最高点の高さ・到達距離を求められる],
  [速さに比例する抵抗力を受けて飛ぶ物体の運動を、成分ごとに解いて、抵抗のない場合と比べられる],
)

#prereq[第1節（ベクトルの成分、力の合成）、第4節（速度・加速度のベクトル）、第1巻第7・8節（運動方程式、積分して解く）、第2巻第2節（自然対数）、第2巻第4節（$upright(e)^x$ の展開）、第3巻第3節（抵抗力、終端速度）、第3巻第4節（1階線形微分方程式）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

投げたボールは、前へ進みながら上がって下がります。高校の物理では、この運動を「水平には等速、鉛直には一定の加速度」と分けて考えました。

なぜそのように分けてよいのでしょうか。また、空気の抵抗があるとき、分けて考える方法はどこまで使えるのでしょうか。

この節では、運動方程式をベクトルの式として書き、それが成分ごとの3つの式であることを確かめます。そのうえで、一様な重力のもとでの放物運動と、速さに比例する抵抗力を受ける運動を解きます。

#recall(src: [第4節、第1巻第7・8節、第3巻第3・4節])[
  - 速度と加速度（第4節）：$bold(v) = upright(d) bold(r) \/ upright(d) t$、$bold(a) = upright(d) bold(v) \/ upright(d) t$ で、成分ごとに微分します。
  - 運動方程式（第1巻第7・8節）：直線の上では $m a = F$。力が時刻だけで決まるなら、加速度を2回積分し、初期条件で定数を決めて位置を求めました。
  - 抵抗力（第3巻第3節）：空気や水の中を動く物体は、速度と逆向きの抵抗力を受けます。速さに比例する形は $-b bold(v)$ と書けます（第3巻では直線の上の $-b v$）。落ちる物体の速さは、終端速度 $v_t = m g \/ b$ に近づきます。
  - 1階線形微分方程式（第3巻第4節）：$q$ を定数とすると、$v' + v \/ tau = q$ の一般解は $v = q tau + C upright(e)^(-t \/ tau)$（$C$ は定数）です。$C$ は $t = 0$ の値から決めます。
]

#part[運動方程式を成分に分ける]

#step(1, [ベクトルの運動方程式])[
  空間の中の物体に、いくつかの力がはたらいているとします。力の合成は矢印の和なので（第1節）、合力 $bold(F)$ もベクトルです。

  加速度もベクトルなので（第4節）、運動の法則は、ベクトルの等式
  $ m bold(a) = bold(F) $
  になります。ベクトルが等しいとは、成分がすべて等しいことなので、これは次の3つの式と同じです。
  $ m (dif^2 x) / (dif t^2) = F_x, quad m (dif^2 y) / (dif t^2) = F_y, quad m (dif^2 z) / (dif t^2) = F_z $
]

#definition(title: [定義　3次元の運動方程式])[
  質量 $m$ の物体の位置ベクトルを $bold(r)(t)$、物体にはたらく力の合力を $bold(F)$ として
  $ m (dif^2 bold(r)) / (dif t^2) = bold(F) $
  を、#strong[3次元の運動方程式]（equation of motion in three dimensions）と呼びます。

  成分で書くと、$x$・$y$・$z$ についての3つの運動方程式です。
]

各成分の式は、それぞれ第1巻の直線の上の運動方程式と同じ形です。とくに、$F_x$ が $x$、$v_x$ と時刻だけで決まるように、各成分の力が、ほかの向きの位置や速度によらないときは、3つの式を別々に解けます。

高校の物理で「水平と鉛直に分けて考えた」のは、このためです。

#part[放物運動]

#step(2, [一様な重力のもとで解く])[
  水平に $x$ 軸、鉛直上向きに $z$ 軸をとり、原点から、$x z$ 平面の中で、水平から角 $alpha$ 上向きに速さ $v_0$ で物体を投げます。

  空気の抵抗を無視すると、力は重力 $bold(F) = (0, 0, -m g)$ だけで、運動方程式は
  $ (dif^2 x) / (dif t^2) = 0, quad (dif^2 y) / (dif t^2) = 0, quad (dif^2 z) / (dif t^2) = -g $
  です。初期条件は $bold(r)(0) = bold(0)$、$bold(v)(0) = (v_0 cos alpha, 0, v_0 sin alpha)$ です。各成分を2回積分し、初期条件で定数を決めると、次のようになります。
  $ x = v_0 cos alpha dot t, quad y = 0, quad z = v_0 sin alpha dot t - 1 / 2 g t^2 $
]

#definition(title: [定義　放物運動])[
  一様な重力だけを受けて飛ぶ物体の運動を、#strong[放物運動]（projectile motion）と呼びます。水平の成分は等速、鉛直の成分は加速度 $-g$ の運動です。
]

#step(3, [軌道・最高点・到達距離])[
  $alpha != 90 degree$ なら $cos alpha != 0$ なので、$x$ の式から $t = x \/ (v_0 cos alpha)$ を $z$ の式に入れると、軌道の式
  $ z = x tan alpha - g / (2 v_0^2 cos^2 alpha) x^2 $
  が得られます。$x$ の2次式なので、軌道は放物線です（図5.1）。最高点では速度の $z$ 成分 $v_0 sin alpha - g t$ が0なので、$t = v_0 sin alpha \/ g$ で、高さは $H = v_0^2 sin^2 alpha \/ (2 g)$ です。

  地面（$z = 0$）に戻るのは $t = 2 v_0 sin alpha \/ g$ で、そのときの $x$ が到達距離
  $ R = v_0 cos alpha times (2 v_0 sin alpha) / g = (v_0^2 sin 2 alpha) / g $
  です（$2 sin alpha cos alpha = sin 2 alpha$）。
]

#zu("5.1", fig51, [速さ $v_0 = 20$~m/s、角 $alpha = 30 degree$ で投げた物体の軌道（$g = 9.8 space "m/s"^2$）。最高点の高さ $H$ と到達距離 $R$。])

#readeq[
  - #strong[意味]：到達距離は、投げる速さの2乗と $sin 2 alpha$ に比例します。$sin 2 alpha$ がいちばん大きいのは $alpha = 45 degree$ で、そのとき $R = v_0^2 \/ g$ です。
  - #strong[符号]：$0 < alpha < 90 degree$ では $sin 2 alpha > 0$ で、$R > 0$ です。$alpha$ と $90 degree - alpha$ では $sin 2 alpha$ が等しいので、到達距離も等しくなります。
  - #strong[単位]：$v_0^2 \/ g$ は $("m/s")^2 \/ ("m/s"^2) = "m"$ です。
  - #strong[確かめ]：真上に投げる（$alpha = 90 degree$）と、$R = 0$ で、もとの場所に落ちます。このときの $H = v_0^2 \/ (2 g)$ は、第1巻第10節の例題「投げ上げの高さを、エネルギーで求める」で、真上に投げ上げたボールについて求めた高さと一致します。
]

#example("read-11",title: [角 $30 degree$ で投げたボール])[
  速さ 20 m/s、水平から $30 degree$ で投げたボールでは
  $ H = (20^2 times sin^2 30 degree) / (2 times 9.8) approx 5.1 "m", quad R = (20^2 times sin 60 degree) / 9.8 approx 35 "m" $
  で、地面に戻るまでの時間は $2 times 20 times sin 30 degree \/ 9.8 approx 2.0$~s です。同じ速さで $45 degree$ に投げれば、到達距離はいちばん大きい $20^2 \/ 9.8 approx 41$~m になります。
]

#part[速さに比例する抵抗力を受ける運動]

#step(4, [抵抗力を入れても、成分は分かれる])[
  速さに比例する抵抗力 $-b bold(v)$ もはたらくとします。$tau = m \/ b$ とおくと、運動方程式を $m$ で割って
  $ (dif v_x) / (dif t) = -v_x / tau, quad (dif v_z) / (dif t) = -g - v_z / tau $
  です（$y$ 成分はいつも0です）。抵抗力の $x$ 成分は $v_x$ だけで、$z$ 成分は $v_z$ だけで決まるので、2つの式は別々に解けます。

  どちらも第3巻第4節の形 $v' + v \/ tau = q$ で、$x$ 成分は $q = 0$、$z$ 成分は $q = -g$ です。一般解は $v_x = C_1 upright(e)^(-t \/ tau)$、$v_z = -g tau + C_2 upright(e)^(-t \/ tau)$ で、$t = 0$ の値 $v_0 cos alpha$、$v_0 sin alpha$ から $C_1 = v_0 cos alpha$、$C_2 = v_0 sin alpha + g tau$ です。$v_t = g tau$（終端速度）と書くと
  $ v_x = v_0 cos alpha dot upright(e)^(-t \/ tau), quad v_z = -v_t + (v_0 sin alpha + v_t) upright(e)^(-t \/ tau) $
  です。$x(0) = z(0) = 0$ として、これを0から $t$ まで積分すると、位置は
  $ x = v_0 cos alpha dot tau (1 - upright(e)^(-t \/ tau)), quad z = (v_0 sin alpha + v_t) tau (1 - upright(e)^(-t \/ tau)) - v_t t $
  です。
]

#zu("5.2", fig52, [速さ 20 m/s、角 $45 degree$ で投げた物体。抵抗がないとき（青の破線）は約 41 m 先に落ちるが、$tau = 1.0$~s の抵抗力があるとき（赤）は約 12.5 m 先に落ちる。$x$ は $v_0 cos alpha dot tau approx 14$~m（点線）を超えられず、落ちる側は急になる。])

速さに比例する抵抗力があると、水平の速さは $upright(e)^(-t \/ tau)$ で減るので、物体は、水平には $v_0 cos alpha dot tau$ より遠くへ行けません。

落ちる側では、水平の速さが0に近づいていくのに、鉛直の速度は0ではなく終端速度 $-v_t$ に近づくので、軌道は、上がる側より急になります（図5.2）。

図の場合、最高点に着くのは $v_z = 0$ となる時刻 $tau ln (1 + v_0 sin alpha \/ v_t) approx 0.89$~s（確認問題5.4(3)）で、高さは約 5.4 m（抵抗がなければ 10.2 m）です。

地面に戻るのは約 2.2 s 後で、そのとき $x approx 12.5$~m です。

抵抗が弱いときは、放物運動に戻ります。抵抗が弱いとは、飛んでいるあいだの時刻 $t$ が、いつも $tau$ よりずっと小さいことです。

飛ぶ時間はおよそ $2 v_0 sin alpha \/ g$ なので、このとき $v_0 sin alpha$ も $v_t = g tau$ よりずっと小さくなります。$upright(e)^(-t \/ tau) approx 1 - t \/ tau + t^2 \/ (2 tau^2)$ を $x$ と $z$ の式に入れ、$t^2$ の項まで残します。$z$ の1次の項では $v_t t$ と $-v_t t$ が打ち消し合い、$t^2$ の項で $v_t \/ tau = g$ を使うと、次のようになります。
$ x approx v_0 cos alpha dot t (1 - t / (2 tau)), quad z approx v_0 sin alpha dot t - 1 / 2 g t^2 (1 + (v_0 sin alpha) / v_t) $
かっこの中の $t \/ (2 tau)$ と $v_0 sin alpha \/ v_t$ は1よりずっと小さいので、これらを0とおくと、$x approx v_0 cos alpha dot t$、$z approx v_0 sin alpha dot t - g t^2 \/ 2$ となり、放物運動の式に戻ります。

#misread[
  「空気の抵抗があっても、水平と鉛直に分けて考えれば、それぞれ第3巻の結果がそのまま使える」は、速さに比例する抵抗力のときだけ正しい言い方です。

  速さの2乗に比例する抵抗力 $-c |bold(v)| bold(v)$ では、$x$ 成分 $-c |bold(v)| v_x$ に、$v_z$ を含む速さ $|bold(v)|$ が入るので、2つの式が結びついて、別々には解けません。
]

#stuck[
  #qa(
    [抵抗力の式 $-b bold(v)$ は、第3巻の $-b v$ と同じものですか。],
    [同じものです。第3巻では直線の上だったので、速度の向きを符号で表して $-b v$ と書きました。空間では、速度と逆向きであることを、ベクトルの $-b bold(v)$ で表します。大きさは $b |bold(v)|$ で、速さに比例します。],
  )
]

#summary[$m bold(a) = bold(F)$ は成分ごとの3つの式で、放物運動の到達距離は $v_0^2 sin 2 alpha \/ g$ です。\ 速さに比例する抵抗力なら、成分ごとに分けて解けます。]

#exercise("E5-0", [真横から風を受けたら],kind:[例題])[
水平面内で、質量 2 kg の物体が初速度 $(3,0)$~m/s で動きます。一定の合力 $(0,4)$~N が 2 s はたらく間の変位を求めてください。初速度が0の方向にも進むでしょうか。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  地面から、速さ 14 m/s、水平から $60 degree$ 上向きにボールを投げます（$g = 9.8 space "m/s"^2$、空気の抵抗は無視します）。

  地面に戻るまでの時間、最高点の高さ、到達距離を求めなさい（$sin 60 degree = 0.866$）。
]

#exercise("s5.2", [5.2])[
  速さ $v_0$ で投げるとき、角 $alpha$ と $90 degree - alpha$ で到達距離が等しいことを示しなさい。また、$v_0 = 20$~m/s で到達距離を 20 m にするには、どの角で投げればよいかを2つ答えなさい。$g = 9.8 space "m/s"^2$ とします。$sin 2 alpha = 0.49$ を満たす角は $2 alpha approx 29.3 degree$ と $150.7 degree$ です。
]

#exercise("s5.3", [5.3])[
  高さ 19.6 m のがけの上から、水平に速さ 10 m/s でボールを投げます（$g = 9.8 space "m/s"^2$、空気の抵抗は無視します）。

  投げた点を原点とし、投げた向きに $x$ 軸、鉛直上向きに $z$ 軸をとります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　運動方程式を成分ごとに書いて $x(t)$、$z(t)$ を求め、軌道の式（$z$ を $x$ で表す式）を書きなさい。],
    [(2)　地面に着くまでの時間と、がけから水平に進んだ距離を求めなさい。],
    [(3)　地面に着く直前の速度ベクトルと速さを求めなさい。また、その速度が水平から下向きになす角を $beta$ として、$tan beta$ を求めなさい。],
  )
]

#exercise("s5.4", [5.4])[
  ステップ4の速さに比例する抵抗力のもとでの運動について答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ステップ4の $v_x$、$v_z$ が、それぞれの運動方程式を満たすことと、$t = 0$ でそれぞれ $v_0 cos alpha$、$v_0 sin alpha$ になることを確かめなさい。],
    [(2)　$t -> infinity$ で、$x$ と $v_z$ はどんな値に近づきますか。],
    [(3)　$v_z = 0$ となる時刻が $t = tau ln (1 + v_0 sin alpha \/ v_t)$ であることを示しなさい。また、抵抗が弱く $v_0 sin alpha \/ v_t$ が1よりずっと小さいとき、この時刻が、抵抗のない場合の最高点の時刻 $v_0 sin alpha \/ g$ に近いことを確かめなさい（$u$ が小さいとき $ln (1 + u) approx u$ です）。],
  )
]

#deepdive[
  速さの2乗に比例する抵抗力では、成分の式が結びつくので、真上や真下に動く場合を除いて、式の形で解くことはできません。

  そのような運動方程式を、計算機で少しずつ時刻を進めて解く方法は、第63巻第7節「常微分方程式の数値解法」で扱います。

  また、地球の自転を考えると、長い距離を飛ぶ物体は横にそれます。回る座標系から見たときに現れるこの効果は、第7巻第7節「回転座標系」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([運動方程式をベクトルの式で書き、成分ごとの3つの式に分けられる], [ステップ1、3次元の運動方程式の定義と、そのあとの段落、確認問題5.3(1)]),
  ([放物運動を解き、軌道・最高点の高さ・到達距離を求められる], [ステップ2・3、放物運動の定義、図5.1、式を読む、#study-ref("read-11")[解説例「角 $30 degree$ で投げたボール」]、確認問題5.1〜5.3]),
  ([抵抗力が速さに比例する運動を成分ごとに解き、抵抗のない場合と比べられる], [ステップ4、図5.2とそのあとの段落、よくある誤解、確認問題5.4]),
)

#nextsec([第6節　偏微分])[
  ここまでは、時刻1つの関数を微分してきました。けれども、山の高さや部屋の温度のように、場所によって決まる量は、$x$、$y$、$z$ の3つの変数の関数です。

  次の節では、そのような関数を、1つの変数だけを動かして微分する偏微分を導入します。仕事とエネルギーを空間へ広げるための道具です。
]
]
