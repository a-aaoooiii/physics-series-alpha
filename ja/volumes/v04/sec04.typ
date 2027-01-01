#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：位置ベクトル r(t)、r(t + Δt) と、変位 Δr。Δt を小さくすると、Δr の向きは軌道の接線の向きに近づく
#let fig41 = cetz.canvas(length: 1.3cm, {
  import cetz.draw: *
  // 原点 O を軌道から離して置き、r(t)・r(t + Δt)・Δr・v(t) の向きが見分けられるようにする
  let path(s) = (0.3 + 4.4 * s, 1.3 + 2.4 * s - 2.4 * s * s)
  line(..range(0, 41).map(i => path(i / 40)), stroke: (paint: c.ink, thickness: 1.1pt))
  let O = (0, 0)
  let P = path(0.3)
  let Q = path(0.62)
  circle(O, radius: 0.05, fill: c.ink, stroke: none)
  content(O, anchor: "north-east", lab(size: 8.5pt)[O])
  line(O, P, stroke: (paint: c.blue, thickness: 1.1pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  line(O, Q, stroke: (paint: c.orange, thickness: 1.1pt), mark: (end: "stealth", fill: c.orange, scale: 0.5))
  line(P, Q, stroke: (paint: c.red, thickness: 1.3pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  // 接線（速度の向き）：path の微分 (4.4, 2.4 − 4.8 s) の s = 0.3 での値
  let d = (4.4, 2.4 - 4.8 * 0.3)
  let nd = calc.sqrt(d.at(0) * d.at(0) + d.at(1) * d.at(1))
  let T = (P.at(0) + 1.5 * d.at(0) / nd, P.at(1) + 1.5 * d.at(1) / nd)
  line(P, T, stroke: (paint: c.green, thickness: 1.3pt), mark: (end: "stealth", fill: c.green, scale: 0.55))
  content((P.at(0) * 0.5 - 0.08, P.at(1) * 0.5 + 0.02), anchor: "south-east", lab(size: 8.5pt, fill: c.blue)[$bold(r)(t)$])
  content((Q.at(0) * 0.55 + 0.12, Q.at(1) * 0.55 - 0.05), anchor: "north-west", lab(size: 8.5pt, fill: c.orange)[$bold(r)(t + Delta t)$])
  content(((P.at(0) + Q.at(0)) / 2 + 0.05, (P.at(1) + Q.at(1)) / 2 - 0.08), anchor: "north", lab(size: 8.5pt, fill: c.red)[$Delta bold(r)$])
  content(T, anchor: "south-west", lab(size: 8.5pt, fill: c.green)[$bold(v)(t)$])
  content((path(1.0).at(0) + 0.06, path(1.0).at(1)), anchor: "west", lab(size: 8pt, fill: c.sub)[軌道])
})

// 図4.2：等速円運動。速度は円の接線の向き、加速度は中心の向き
#let fig42 = cetz.canvas(length: 1.35cm, {
  import cetz.draw: *
  let R = 1.6
  let th = 40deg
  circle((0, 0), radius: R, stroke: (paint: c.sub, thickness: 0.7pt))
  line((-2.1, 0), (2.3, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.0), (0, 2.2), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.3, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$x$])
  content((0, 2.2), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$y$])
  let P = (R * calc.cos(th), R * calc.sin(th))
  line((0, 0), P, stroke: (paint: c.blue, thickness: 1.2pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  let v = (-calc.sin(th), calc.cos(th))
  line(P, (P.at(0) + 1.1 * v.at(0), P.at(1) + 1.1 * v.at(1)), stroke: (paint: c.green, thickness: 1.3pt), mark: (end: "stealth", fill: c.green, scale: 0.55))
  // 加速度：点 P から中心の向き。半径の線（r）と重ならないよう、時計回りの側へ少しずらして描く
  let off = (0.14 * calc.sin(th), -0.14 * calc.cos(th))
  line((P.at(0) + off.at(0), P.at(1) + off.at(1)), (P.at(0) * 0.45 + off.at(0), P.at(1) * 0.45 + off.at(1)), stroke: (paint: c.red, thickness: 1.3pt), mark: (end: "stealth", fill: c.red, scale: 0.55))
  arc((0, 0), start: 0deg, stop: th, radius: 0.5, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.55, 0.18), anchor: "west", lab(size: 8pt)[$omega t$])
  content((P.at(0) * 0.55 - 0.1, P.at(1) * 0.55 + 0.08), anchor: "south-east", lab(size: 8.5pt, fill: c.blue)[$bold(r)$])
  content((P.at(0) + 1.1 * v.at(0), P.at(1) + 1.1 * v.at(1)), anchor: "south-east", lab(size: 8.5pt, fill: c.green)[$bold(v)$])
  content((P.at(0) * 0.72 + off.at(0) + 0.1, P.at(1) * 0.72 + off.at(1) - 0.05), anchor: "north-west", lab(size: 8.5pt, fill: c.red)[$bold(a)$])
})

#opener(no: 4, title: [位置・速度・加速度のベクトル], subtitle: [位置を時刻の関数のベクトルで表し、成分ごとに微分する])

#goals(time: [70〜90分],
  [点の位置を#strong[位置ベクトル]で表し、#strong[速度ベクトル]と#strong[加速度ベクトル]を、成分ごとの微分で求められる],
  [速度ベクトルが軌道の接線の向きを向き、その大きさが速さであることを説明できる],
  [#strong[等速円運動]の加速度が中心を向き、大きさが $v^2 \/ R = R omega^2$ であることを、#strong[角速度] $omega$ を使って導ける],
)

#prereq[第1・2節（成分、内積、直交）、第1巻第2節（速度と導関数、平均の速度）、第1巻第3節（積の微分、合成関数の微分）、第1巻第4節（加速度）、第2巻第3節（三角関数の微分）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第1巻では、直線の上を動く点の位置を $x(t)$ で表し、速度を $dif x \/ upright(d) t$、加速度を $dif^2 x \/ upright(d) t^2$ としました。空間の中を動く点では、位置は3つの数の組、つまりベクトルです。速度や加速度も、向きをもつベクトルになるはずです。

この節では、位置をベクトルで表し、それを時刻で微分して、速度と加速度をベクトルとして求めます。

円の上を一定の速さで回る点を調べると、速さが変わらなくても、向きが変わるので加速度が0にならないことがわかります。

#recall(src: [第1・2節、第1巻第2〜4節、第2巻第3節])[
  - 速度と加速度（第1巻第2・4節）：直線の上では、速度は $v = upright(d) x \/ upright(d) t$、加速度は $a = upright(d) v \/ upright(d) t = upright(d)^2 x \/ upright(d) t^2$ です。速度の大きさ $|v|$ を速さと呼びました。
  - 積の微分と合成関数の微分（第1巻第3節）：積は $(f g)' = f' g + f g'$ で、合成関数は $(f(g(t)))' = f'(g(t)) g'(t)$ です。
  - 三角関数の微分（第2巻第3節）：$(cos omega t)' = -omega sin omega t$、$(sin omega t)' = omega cos omega t$。
  - 成分と内積（第1・2節）：ベクトルの計算は成分ごとにでき、$bold(A) dot bold(A) = |bold(A)|^2$、内積が0なら直交です。
]

#part[位置・速度・加速度]

#step(1, [位置をベクトルで表す])[
  原点 O を決めておくと、時刻 $t$ の点の位置は、O から点への矢印、つまり座標を成分とするベクトルで表せます。点が動くと、このベクトルは時刻とともに変わります。
]

#definition(title: [定義　位置ベクトル])[
  原点 O から、時刻 $t$ に点がいる位置への矢印のベクトル
  $ bold(r)(t) = (x(t), y(t), z(t)) $
  を、点の#strong[位置ベクトル]（position vector）と呼びます。点が描く道すじを軌道と呼びます。
]

#step(2, [変位を時間で割り、極限をとる])[
  時刻 $t$ から $t + Delta t$ までの変位は $Delta bold(r) = bold(r)(t + Delta t) - bold(r)(t)$ です（図4.1）。これを $Delta t$ で割った $Delta bold(r) \/ Delta t$ は、成分ごとに見ると
  $ (Delta bold(r)) / (Delta t) = ((x(t + Delta t) - x(t)) / (Delta t), quad (y(t + Delta t) - y(t)) / (Delta t), quad (z(t + Delta t) - z(t)) / (Delta t)) $
  で、それぞれの成分は第1巻の平均の速度です。$Delta t -> 0$ とすると、各成分は導関数に近づきます。
]

#definition(title: [定義　速度ベクトルと加速度ベクトル])[
  位置ベクトルを成分ごとに時刻で微分したベクトル
  $ bold(v)(t) = (dif bold(r)) / (dif t) = ((dif x) / (dif t), (dif y) / (dif t), (dif z) / (dif t)) $
  を#strong[速度ベクトル]（velocity vector）と呼びます。速度ベクトルをもう1回微分した $bold(a)(t) = upright(d) bold(v) \/ upright(d) t = upright(d)^2 bold(r) \/ upright(d) t^2$ を、#strong[加速度ベクトル]（acceleration vector）と呼びます。
]

#zu("4.1", fig41, [時刻 $t$ と $t + Delta t$ の位置ベクトル（青・橙）と、そのあいだの変位 $Delta bold(r)$（赤）。$Delta t$ を小さくすると、$Delta bold(r)$ の向きは、軌道の接線の向き（緑の速度ベクトルの向き）に近づく。])

#readeq[
  - #strong[意味]：速度ベクトルの大きさ $|bold(v)| = sqrt(v_x^2 + v_y^2 + v_z^2)$ は、1秒あたりに軌道に沿って進む距離、つまり速さです。向きは、軌道の接線の向きで、点が進む向きです。$Delta t$ が小さいとき、変位 $Delta bold(r)$ は軌道の短い弦で、弦の向きは接線に、弦の長さは軌道に沿った長さに近づくからです。
  - #strong[符号]：速度の成分は負にもなります。$v_x < 0$ なら、点は $x$ が減る向きに動いています。
  - #strong[単位]：速度は m/s、加速度は m/s² です。
  - #strong[確かめ]：$y$ と $z$ がいつも0なら、$bold(v) = (dif x \/ upright(d) t, 0, 0)$ で、第1巻の直線の上の速度に戻ります。
]

ベクトルの関数の微分にも、ふつうの微分と同じ決まりがあります。$bold(A)(t)$、$bold(B)(t)$ と関数 $f(t)$ について、成分ごとに積の微分を使うと、次の2つの式が成り立ちます。
$ (f bold(A))' = f' bold(A) + f bold(A)', quad (bold(A) dot bold(B))' = bold(A)' dot bold(B) + bold(A) dot bold(B)' $
とくに、速さが一定なら $bold(v) dot bold(v) = |bold(v)|^2$ が一定なので、両辺を微分して $2 bold(v) dot bold(a) = 0$ です。速さが変わらず、速度も加速度も零ベクトルでないとき、2つは直交します。どちらかが零ベクトルなら内積は0ですが、なす角は定まりません。

#example("read-9",title: [投げたボールの位置・速度・加速度])[
  水平に $x$ 軸、鉛直上向きに $z$ 軸をとります。原点から、水平から角 $alpha$ 上向きに、速さ $v_0$ で投げたボールの位置が
  $ bold(r)(t) = (v_0 cos alpha dot t, quad 0, quad v_0 sin alpha dot t - 1 / 2 g t^2) $
  だとします。この式は次の第5節で運動方程式から導きます。成分ごとに微分すると
  $ bold(v)(t) = (v_0 cos alpha, quad 0, quad v_0 sin alpha - g t), quad bold(a)(t) = (0, 0, -g) $
  です。加速度はいつも鉛直下向きで、大きさは $g$ です。速度の水平成分は変わらず、鉛直成分だけが一定の割合で減ります。
]

#part[等速円運動]

#step(3, [円の上を回る点])[
  $x y$ 平面の上で、原点を中心とする半径 $R$ の円の上を回る点を考えます。点の位置を、$x$ 軸から反時計回りに測った角 $theta(t)$ で表すと、$bold(r) = (R cos theta, R sin theta, 0)$ です。

  角が時刻に比例して $theta = omega t$（$omega$ は正の定数）で増えるとき、点は一定の速さで回ります（図4.2）。
]

#definition(title: [定義　角速度と等速円運動])[
  円の上を回る点の角 $theta$ が1秒あたりに変わる量
  $ omega = (dif theta) / (dif t) $
  を、#strong[角速度]（angular velocity）と呼びます（単位 rad/s）。

  角速度が一定の円の上の運動 $bold(r) = (R cos omega t, R sin omega t, 0)$ を、#strong[等速円運動]（uniform circular motion）と呼びます。
]

#step(4, [速度と加速度を求める])[
  成分ごとに微分すると
  $ bold(v) = (-R omega sin omega t, quad R omega cos omega t, quad 0), quad bold(a) = (-R omega^2 cos omega t, quad -R omega^2 sin omega t, quad 0) $
  です。速さは
  $ |bold(v)| = R omega sqrt(sin^2 omega t + cos^2 omega t) = R omega $
  で一定です。$bold(v) dot bold(r) = -R^2 omega sin omega t cos omega t + R^2 omega cos omega t sin omega t = 0$ なので、速度は半径と直交し、円の接線の向きです。加速度は、位置ベクトルと見比べると
  $ bold(a) = -omega^2 bold(r) $
  です。
]

#zu("4.2", fig42, [等速円運動。位置ベクトル $bold(r)$（青）に対して、速度 $bold(v)$（緑）は円の接線の向き、加速度 $bold(a)$（赤）は中心の向きを向く。])

#readeq[
  - #strong[意味]：加速度は、いつも円の中心を向いています。大きさは $|bold(a)| = R omega^2$ で、速さ $v = R omega$ を使うと $v^2 \/ R$ です。
  - #strong[符号]：$-omega^2 bold(r)$ のマイナスは、位置ベクトルと逆向き、つまり中心向きであることを表します。
  - #strong[単位]：$R omega^2$ は $"m" times ("rad/s")^2$ で、rad は単位のない数なので m/s² です。$v^2 \/ R$ も $("m/s")^2"/m" = "m/s"^2$ です。
  - #strong[確かめ]：速さ $v$ を変えずに半径 $R$ を大きくしていくと、$v^2 \/ R$ は0に近づき、まっすぐ進む運動（加速度0）に近づきます。また、加速度は中心向き、速度は接線の向きで、上で見た「速さが一定なら $bold(v) dot bold(a) = 0$」とも合っています。
]

#example("read-10",title: [カーブを曲がる自動車])[
  半径 200 m のカーブを、速さ 20 m/s（時速 72 km）で曲がる自動車の加速度の大きさは
  $ (v^2) / R = 20^2 / 200 = 2.0 space "m/s"^2 $
  で、重力の加速度の約 0.2 倍です。向きはカーブの中心向きです。また、角速度は、速さを半径で割った $omega = 0.10$~rad/s です。
]

#misread[
  「速さが一定なら、加速度は0」は誤りです。加速度は速度ベクトルの変化の割合なので、向きが変われば、速さが一定でも加速度は0になりません。

  等速円運動の加速度は、大きさ $v^2 \/ R$ で中心を向いています。
]

#stuck[
  #qa(
    [速度ベクトルの矢印を、図では点の位置から描いています。位置ベクトルのように原点から描かないのはなぜですか。],
    [ベクトルとしては、どこに描いても同じです。速度は「その位置で、どちらへ進むか」を表すので、点の位置から描くと、軌道の接線の向きであることがひと目でわかります。加速度も、同じ理由で点の位置から描きます。],
  )
]

#summary[速度 $bold(v) = upright(d) bold(r) \/ upright(d) t$ は軌道の接線の向きで、大きさは速さです。\ 等速円運動の加速度 $bold(a) = upright(d) bold(v) \/ upright(d) t$ は $-omega^2 bold(r)$ で、中心向き、大きさ $v^2 \/ R$ です。]

#part[確認問題]

#exercise("s4.1", [4.1])[
  点の位置ベクトルが $bold(r)(t) = (2 t, t^2 - 1, 3)$ です（単位は m と s）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　速度ベクトルと加速度ベクトルを求めなさい。],
    [(2)　$t = 1$~s での速さを求めなさい。],
    [(3)　軌道が、平面 $z = 3$ の上の放物線 $y = x^2 \/ 4 - 1$ であることを示しなさい。また、$t = 1$~s での速度ベクトルが、その点での放物線の接線の向きを向いていることを、接線の傾きと比べて確かめなさい。],
  )
]

#exercise("s4.2", [4.2])[
  $x y$ 平面の上で、原点を中心とする半径 0.50 m の円の上を、1秒に 2.0 回の割合で反時計回りに回る等速円運動を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　角速度と速さを求めなさい。],
    [(2)　加速度の大きさを求めなさい。],
    [(3)　位置ベクトルが $(0.50, 0, 0)$~m の瞬間の、速度ベクトルと加速度ベクトルを求めなさい。],
  )
]

#exercise("s4.3", [4.3])[
  点の位置ベクトルが $bold(r)(t) = (R cos omega t, R sin omega t, c t)$（$R$、$omega$、$c$ は正の定数）のとき、点はらせんを描きます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　速度ベクトルと速さを求めなさい。速さは一定ですか。],
    [(2)　加速度ベクトルを求め、速度ベクトルと直交することを、内積で確かめなさい。また、(1) の結果から、内積を計算しなくても直交するとわかる理由を、内積の微分を使って説明しなさい。],
  )
]

#exercise("s4.4", [4.4])[
  速さが変わる円運動を考えます。点の角を時刻の関数 $theta(t)$ とすると、位置は
  $ bold(r) = (R cos theta, R sin theta, 0) $
  です。$omega = upright(d) theta \/ upright(d) t$ として、合成関数の微分を使い、加速度が
  $ bold(a) = -R omega^2 (cos theta, sin theta, 0) + R (dif omega) / (dif t) (-sin theta, cos theta, 0) $
  となることを示しなさい。2つの項は、それぞれどの向きを向いていますか。
]

#deepdive[
  ステップ4の計算は、円の上の運動を、中心からの距離と角で表す見方（極座標）の入口です。距離も変わる運動（たとえば楕円軌道）の速度と加速度は、第6巻第4節「極座標の運動方程式」で求めます。

  また、回転の軸の向きまで含めて、角速度をベクトルで表すと、円運動の速度は外積で書けます。それは第7巻第3節「角速度ベクトル」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([位置ベクトルを成分ごとに微分して、速度と加速度を求められる], [ステップ1・2、位置ベクトルと速度・加速度ベクトルの定義、#study-ref("read-9")[解説例「投げたボールの位置・速度・加速度」]、確認問題4.1]),
  ([速度ベクトルが接線の向きで、大きさが速さであることを説明できる], [図4.1、式を読む、確認問題4.1(2)(3)・4.3(1)]),
  ([速さが一定なら速度と加速度の内積が0になることを、内積の微分で示せる], [定義のあとの段落（ベクトルの関数の微分）、確認問題4.3(2)]),
  ([等速円運動の加速度は中心向きで、大きさ $v^2 \/ R = R omega^2$ だと導ける], [ステップ3・4、角速度と等速円運動の定義、図4.2、#study-ref("read-10")[解説例「カーブを曲がる自動車」]、確認問題4.2・4.4]),
)

#nextsec([第5節　3次元の運動方程式])[
  速度と加速度をベクトルで表せたので、運動方程式も空間へ広げられます。次の節では、運動方程式をベクトルの式 $m bold(a) = bold(F)$ として書き、成分ごとの3つの式に分けて解きます。

  投げたボールの放物運動と、空気の抵抗を受けるボールの運動を求めます。
]
]
