#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.1：球殻（半径 R）を、z 軸のまわりの細い円輪に分ける。円輪（中心 O から見た角 θ′）の上の点から、軸の上の点 P までの距離 ℓ。
#let fig81 = cetz.canvas(length: 1.4cm, {
  import cetz.draw: *
  let R = 1.0
  let tp = 60deg
  line((0, -1.3), (0, 2.35), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.03, 2.4), anchor: "south", lab(fill: c.sub)[$z$])
  circle((0, 0), radius: R, stroke: (paint: c.red, thickness: 1pt))
  let (rx, rz) = (R * calc.sin(tp), R * calc.cos(tp))
  circle((0, rz), radius: (rx, 0.1), stroke: (paint: c.red, thickness: 1.8pt))
  let P = (0, 1.9)
  circle(P, radius: 0.035, fill: c.ink, stroke: none)
  content((0.08, 1.92), anchor: "west", lab[P])
  line((0, 0), (rx, rz), stroke: (paint: c.sub, thickness: 0.5pt))
  line((rx, rz), P, stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  arc((0, 0), start: 90deg - tp, stop: 90deg, radius: 0.14, anchor: "origin", stroke: (paint: c.sub, thickness: 0.5pt))
  content((0.3 * calc.cos(60deg), 0.3 * calc.sin(60deg)), anchor: "center", lab(size: 8pt)[$theta'$])
  content((0.56, 0.24), anchor: "north-west", lab[$R$])
  content((0.5, 1.3), anchor: "south-west", lab(fill: c.blue)[$ell$])
  content((-0.08, 1.3), anchor: "east", lab[$r$])
  circle((0, 0), radius: 0.03, fill: c.ink, stroke: none)
  content((-0.06, -0.06), anchor: "north-east", lab[O])
})

#opener(no: 8, title: [ポテンシャルの計算], subtitle: [ベクトルの和の代わりに、数の和で求める])

#goals(time: [80〜100分],
  [点電荷と広がった電荷のポテンシャルを、#strong[ポテンシャルの重ね合わせ]の式で書き、電場を直接積分するより計算が簡単になる理由を説明できる],
  [円輪・円板・球殻のポテンシャルを積分で求め、$-nabla phi$ から第3・5節の電場に戻ることを確かめられる],
  [無限に長い直線の電荷では無限遠を基準にできないことを説明し、ポテンシャルの差を求められる],
)

#prereq[第2・3・7節（電荷密度、円輪と円板の電場、静電ポテンシャル）、第1巻第3節（合成関数の微分）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第3節では、円輪や円板の電場を積分で求めました。電場はベクトルなので、小さな部分の電場を足すときには向きも考える必要があり、対称性から打ち消し合う成分を見つけてから、残る成分を積分しました。

静電ポテンシャルは1つの数（スカラー）です。いくつもの電荷のポテンシャルは、向きを考えずに数として足すだけで求まります。

ポテンシャルがわかれば、電場は微分 $bold(E) = -nabla phi$ で求まります。この節では、この方法で第3節の結果を求め直し、第5節で対称性から求めた球殻の電場を、積分で直接確かめます。

#recall(src: [第1巻第3節、第7節])[
  - 合成関数の微分（第1巻第3節）：$y = f(u)$、$u = g(x)$ のとき、$y$ を $x$ で微分したものは $f'(u) g'(x)$ です。たとえば
    $ dif / (dif z) (z^2 + a^2)^(-1\/2) = -1 / 2 (z^2 + a^2)^(-3\/2) times 2 z = -z (z^2 + a^2)^(-3\/2) $
    です。
  - 点電荷のポテンシャル（第7節）：無限遠を基準にすると、点 $bold(r)'$ の点電荷 $q$ のポテンシャルは $q \/ (4 pi epsilon_0 abs(bold(r) - bold(r)'))$ です。電場は $bold(E) = -nabla phi$ で求まります。
]

#part[ポテンシャルの重ね合わせ]

#step(1, [点電荷がいくつもあるとき])[
  点電荷 $q_1, dots, q_N$ の電場は、1つずつの電場の和 $bold(E) = bold(E)_1 + dots + bold(E)_N$ です。1つずつの電場は、それぞれのポテンシャル $phi_i = q_i \/ (4 pi epsilon_0 abs(bold(r) - bold(r)_i))$ を使って $bold(E)_i = -nabla phi_i$ と書けます。勾配は和について分けられるので
  $ bold(E) = -nabla (phi_1 + dots + phi_N) $
  です。全体のポテンシャルは、1つずつのポテンシャルの和です。どれも無限遠を基準にしているので、和も無限遠で0になります。
]

#theorem(title: [ポテンシャルの重ね合わせ])[
  電荷が限られた範囲にだけあるとき、無限遠を基準とするポテンシャルは
  $ phi(bold(r)) = 1 / (4 pi epsilon_0) sum_(i = 1)^N q_i / abs(bold(r) - bold(r)_i), quad phi(bold(r)) = 1 / (4 pi epsilon_0) integral_V rho(bold(r)') / abs(bold(r) - bold(r)') dif V' $
  です（左は点電荷、右は広がった電荷）。面電荷なら $rho dif V'$ を $sigma dif S'$ に、線電荷なら $lambda dif ell'$ に置きかえます。

  これを#strong[ポテンシャルの重ね合わせ]（superposition of potentials）と呼びます。
]

#readeq[
  - #strong[意味]：小さな部分 $rho dif V'$ を点電荷とみなし、その点電荷のポテンシャルを、数として足し合わせたものです。向きを考える必要はありません。
  - #strong[符号]：負の電荷の部分は、負のポテンシャルを足します。
  - #strong[単位]：$"C/"("C"^2"/(N" dot "m"^2")" times "m") = "N" dot "m/C" = "V"$ です。
  - #strong[確かめ]：電荷から十分遠い点では、どの部分の $abs(bold(r) - bold(r)')$ も $r$ とみなせます。残る積分は全電荷 $Q$ なので、点電荷のポテンシャル $Q \/ (4 pi epsilon_0 r)$ に戻ります。
]

#part[円輪・円板・球殻]

#step(2, [円輪の軸の上])[
  半径 $a$ の円輪に全電荷 $Q$ が一様に広がっているとします。軸の上の点 $(0, 0, z)$ からは、円輪のどの部分も同じ距離 $sqrt(z^2 + a^2)$ にあるので、足し合わせると
  $ phi(z) = Q / (4 pi epsilon_0 sqrt(z^2 + a^2)) $
  です。向きを考えずに、距離だけで済みました。

  軸の上では、対称性から電場は軸の向きを向くので、$E_z$ だけを求めれば十分です。$E_z = -partial phi \/ partial z$ は、$z$ だけを動かしたときの変わり方なので、軸の上の $phi(z)$ を微分すれば求まります。合成関数の微分で
  $ E_z = -(dif phi) / (dif z) = (Q z) / (4 pi epsilon_0 (z^2 + a^2)^(3\/2)) $
  となり、第3節ステップ4の結果と一致します。
]

#step(3, [円板の軸の上])[
  半径 $a$、面電荷密度 $sigma$ の円板を、半径 $s'$、幅 $dif s'$ の細い円輪に分けます。円輪の電荷は $sigma 2 pi s' dif s'$ なので、ステップ2の式を足し合わせて
  $ phi(z) = 1 / (4 pi epsilon_0) integral_0^a (sigma 2 pi s' dif s') / sqrt(z^2 + s'^2) = sigma / (2 epsilon_0) [sqrt(z^2 + s'^2)]_0^a = sigma / (2 epsilon_0) (sqrt(z^2 + a^2) - abs(z)) $
  です（$sqrt(z^2 + s'^2)$ を $s'$ で微分すると $s' \/ sqrt(z^2 + s'^2)$ になることを使いました）。$z > 0$ で微分すると
  $ E_z = -(dif phi) / (dif z) = sigma / (2 epsilon_0) (1 - z / sqrt(z^2 + a^2)) $
  で、第3節ステップ5の結果に戻ります。
]

#example("read-19",title: [球殻のポテンシャルを、積分で直接求める])[
  半径 $R$ の球殻に、面電荷密度 $sigma$ で全電荷 $Q = 4 pi R^2 sigma$ が広がっています。中心 O から距離 $r$ の点 P のポテンシャルを求めます。

  P が $z$ 軸の上にあるように座標をとり、球殻を、O から見て $z$ 軸からの角が $theta'$ と $theta' + dif theta'$ のあいだにある細い円輪に分けます（図8.1）。

  円輪の半径は $R sin theta'$、幅は $R dif theta'$ なので、電荷は $sigma 2 pi R^2 sin theta' dif theta'$ です。円輪のどの部分も P から同じ距離 $ell$ にあり、余弦定理から
  $ ell^2 = R^2 + r^2 - 2 R r cos theta' $
  です。足し合わせると
  $ phi = (sigma 2 pi R^2) / (4 pi epsilon_0) integral_0^pi (sin theta' dif theta') / ell $
  です。積分の変数を $theta'$ から $ell$ に変えます。余弦定理の式の両辺を微分すると
  $ 2 ell dif ell = 2 R r sin theta' dif theta', quad sin theta' dif theta' = (ell dif ell) / (R r) $
  です。積分の範囲は、$theta' = 0$ で $ell = abs(r - R)$、$theta' = pi$ で $ell = r + R$ なので
  $ integral_0^pi (sin theta' dif theta') / ell = 1 / (R r) integral_(abs(r - R))^(r + R) dif ell = (r + R - abs(r - R)) / (R r) $
  です。
  - 殻の外（$r > R$）：$r + R - (r - R) = 2 R$ なので、$phi = (sigma R^2 \/ (2 epsilon_0)) times 2 \/ r = Q \/ (4 pi epsilon_0 r)$ です。
  - 殻の中（$r < R$）：$r + R - (R - r) = 2 r$ なので、$phi = sigma R \/ epsilon_0 = Q \/ (4 pi epsilon_0 R)$ で、$r$ によりません。

  殻の外では点電荷と同じポテンシャル、殻の中では一定のポテンシャルです。殻の中で電場が0になること（第5節）が、積分から直接確かめられました。
]

#zu("8.1", fig81, [球殻（赤）を、$z$ 軸のまわりの細い円輪（太い赤）に分ける。円輪のどの点も、軸の上の点 P から同じ距離 $ell$ にある。])

#part[無限に広がった電荷]

#step(4, [無限に長い直線のポテンシャル])[
  $z$ 軸の上の $-L <= z' <= L$ に、線電荷密度 $lambda$ の電荷が広がっているとします。真ん中の平面の上で、軸から距離 $s$ の点のポテンシャルは
  $ phi(s) = lambda / (4 pi epsilon_0) integral_(-L)^L (dif z') / sqrt(s^2 + z'^2) $
  です。$ln(z' + sqrt(s^2 + z'^2))$ を $z'$ で微分すると $1 \/ sqrt(s^2 + z'^2)$ になる（確かめ方は、この節の「手が止まりやすいところ」に書きました）ので
  $ phi(s) = lambda / (4 pi epsilon_0) ln (sqrt(s^2 + L^2) + L) / (sqrt(s^2 + L^2) - L) = lambda / (4 pi epsilon_0) ln (sqrt(s^2 + L^2) + L)^2 / s^2 = lambda / (2 pi epsilon_0) ln (sqrt(s^2 + L^2) + L) / s $
  です（分母と分子に $sqrt(s^2 + L^2) + L$ をかけ、2乗を $ln$ の前に出しました）。

  $L$ が $s$ よりずっと大きいと、$sqrt(s^2 + L^2) + L approx 2 L$ なので、$phi(s) approx (lambda \/ (2 pi epsilon_0)) ln (2 L \/ s)$ です。$L -> infinity$ では限りなく大きくなり、無限に長い直線では、無限遠を基準にしたポテンシャルは決まりません。けれども、2点の差は
  $ phi(a) - phi(b) approx lambda / (2 pi epsilon_0) (ln (2 L) / a - ln (2 L) / b) = lambda / (2 pi epsilon_0) ln b / a $
  で、$L$ が消えます。確認問題7.2(2) で、電場の線積分から求めた差と同じです。電場が決めるのは差だけなので、無限に長い直線では、差か、直線から有限の距離にある点を基準にしたポテンシャルを使います。
]

#misread[
  「静電ポテンシャルが0の点では、電場も0」は誤りです。距離 $d$ だけ離れた電荷 $q$（$q > 0$）と $-q$ の真ん中では、2つのポテンシャルが打ち消して $phi = 0$ です。

  けれども電場は、どちらの電荷からも $q$ から $-q$ への向きで、大きさは $2 q \/ (4 pi epsilon_0 (d \/ 2)^2)$ です。電場を決めるのは、$phi$ の値ではなく、場所による変わり方（勾配）です。
]

#stuck[
  #qa(
    [ステップ4の $ln(z' + sqrt(s^2 + z'^2))$ の微分は、どう確かめますか。],
    [$u = z' + sqrt(s^2 + z'^2)$ とおくと、$upright(d) u \/ upright(d) z' = 1 + z' \/ sqrt(s^2 + z'^2) = u \/ sqrt(s^2 + z'^2)$ です。$ln u$ の微分は $(1 \/ u) upright(d) u \/ upright(d) z'$ なので、$1 \/ sqrt(s^2 + z'^2)$ になります。積分の両端の値を引くと、ステップ4の対数の比が出てきます。],
  )
]

#summary[ポテンシャルは、点電荷のポテンシャルを数として足すだけで求まります。\ 電場は $-nabla phi$ で求め、無限に長い直線の電荷ではポテンシャルの差を使います。]

#part[確認問題]

#exercise("s8.1", [8.1])[
  無限遠でポテンシャルを0とします。1辺 $a$ の正方形の頂点のうち、上の2つに電荷 $q$、下の2つに電荷 $-q$ があります（$q > 0$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　正方形の中心のポテンシャルを求めなさい。中心の電場は0ですか。],
    [(2)　上の辺の真ん中の点 M のポテンシャルを求めなさい。],
    [(3)　電荷 $Q$ を、中心から M までゆっくり運ぶのに要る仕事を求めなさい。],
  )
]

#exercise("s8.2", [8.2])[
  $x$ 軸の上の $0 <= x <= L$ に、線電荷密度 $lambda$ の電荷が一様に広がっています。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　無限遠を基準として、線の延長の上の点 $x = L + d$（$d > 0$）のポテンシャルを求めなさい。],
    [(2)　(1) を微分して電場を求め、第3節の確認問題3.2の結果と一致することを確かめなさい。],
  )
]

#exercise("s8.3", [8.3])[
  どちらも無限遠でポテンシャルを0とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　一様に帯電した球（半径 $R$、全電荷 $Q$）を、薄い球殻に分けて、中心のポテンシャルを求めなさい。球の内部の電場を積分した結果とも比べなさい。],
    [(2)　電荷密度 $rho = rho_0 r \/ R$ の球（半径 $R$）の、中心のポテンシャルを求めなさい。],
  )
]

#deepdive[
  電荷の広がりより十分遠い点のポテンシャルは、$1 \/ abs(bold(r) - bold(r)')$ を $r'$ が小さいとして展開すると、全電荷の項、双極子の項（第10節）、さらに細かい項の和に整理できます（第18巻第7節「多重極展開」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ポテンシャルの重ね合わせの式を書き、数として足せばよい理由を説明できる], [ステップ1、ポテンシャルの重ね合わせ、式を読む、確認問題8.1]),
  ([円輪・円板・球殻のポテンシャルを積分で求め、電場に戻せる], [ステップ2・3、#study-ref("read-19")[解説例「球殻のポテンシャルを、積分で直接求める」]、図8.1、確認問題8.2・8.3]),
  ([ポテンシャルが0でも電場が0とは限らないことを説明できる], [よくある誤解、確認問題8.1]),
  ([無限に長い直線では、ポテンシャルの差を使う理由を説明できる], [ステップ4、手が止まりやすいところ、確認問題7.2(2)]),
)

#nextsec([第9節　ポアソン方程式])[
  ガウスの法則の微分形 $op("div") bold(E) = rho \/ epsilon_0$ に $bold(E) = -nabla phi$ を入れると、ポテンシャルだけの微分方程式になります。次の節では、この方程式（ポアソン方程式）を作り、その解がただ1つに決まることを示します。
]
]
