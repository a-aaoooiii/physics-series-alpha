#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：鉛直な軸（z 軸）のまわりに回る、傾いた軽い棒の両端の2つのおもり（横から見た図、x z の面）。
// おもりの位置は ±(a, 0, b)。角速度 ω（緑）は z の向き、角運動量 L（青）は棒に垂直で、z 軸から傾く
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.3
  let b = 0.75
  // 回転の軸
  line((0, -1.6), (0, 1.9), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  arr((0, 1.3), (0, 2.2), color: c.green, w: 1.2pt)
  content((0.1, 2.1), anchor: "west", lab(size: 8.5pt, fill: c.green)[$bold(omega)$])
  // 回る向き
  line(..range(0, 31).map(i => { let t = 200deg + 140deg * i / 30; (0.45 * calc.cos(t), 1.55 + 0.12 * calc.sin(t)) }), stroke: (paint: c.green, thickness: 0.6pt), mark: (end: "stealth", fill: c.green, scale: 0.35))
  // 棒とおもり
  line((-a, -b), (a, b), stroke: (paint: c.ink, thickness: 1pt))
  for p in ((a, b), (-a, -b)) {
    circle(p, radius: 0.16, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.8pt))
  }
  content((a + 0.22, b), anchor: "west", lab(size: 8pt, fill: c.orange)[$m$])
  content((-a - 0.22, -b), anchor: "east", lab(size: 8pt, fill: c.orange)[$m$])
  // 角運動量（棒に垂直な向き (−b, a)）
  let n = calc.sqrt(a * a + b * b)
  arr((0, 0), (-1.7 * b / n, 1.7 * a / n), color: c.blue, w: 1.2pt)
  content((-1.7 * b / n - 0.08, 1.7 * a / n), anchor: "east", lab(size: 8.5pt, fill: c.blue)[$bold(L)$])
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((0.1, -0.1), anchor: "north-west", lab(size: 8pt)[O])
  // 座標
  line((a + 0.9, -1.4), (a + 1.5, -1.4), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.35))
  content((a + 1.55, -1.4), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((a + 0.9, -1.4), (a + 0.9, -0.8), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.35))
  content((a + 0.9, -0.75), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
})

// 図7.2：一様な直方体（辺の長さ a > b > c）と、重心を通る3本の主軸。
// 主軸1（いちばん長い辺の向き）の慣性モーメントがいちばん小さく、主軸3（いちばん短い辺の向き）がいちばん大きい
// 奥行き（x）の向きは (−0.35, −0.35)。面の対角線の傾き（0.625）と離して、奥行きの主軸が頂点を通る対角線に見えないようにする
#let P3(v) = (v.at(1) - 0.35 * v.at(0), v.at(2) - 0.35 * v.at(0))
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 直方体：x の向きに c、y の向きに a、z の向きに b（a = 2.4、b = 1.5、c = 0.9）
  let hx = 0.45
  let hy = 1.2
  let hz = 0.75
  let V(i, j, k) = P3((i * hx, j * hy, k * hz))
  let faces = (
    ((1, -1, -1), (1, 1, -1), (1, 1, 1), (1, -1, 1)),
    ((-1, 1, -1), (1, 1, -1), (1, 1, 1), (-1, 1, 1)),
    ((-1, -1, 1), (1, -1, 1), (1, 1, 1), (-1, 1, 1)),
  )
  for f in faces {
    line(..f.map(p => V(..p)), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.7pt))
  }
  // 見えない辺
  for (p, q) in (((-1, -1, -1), (1, -1, -1)), ((-1, -1, -1), (-1, 1, -1)), ((-1, -1, -1), (-1, -1, 1))) {
    line(V(..p), V(..q), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dotted"))
  }
  // 主軸
  let ax = (((0, 1, 0), [主軸1], 2.1), ((0, 0, 1), [主軸2], 1.45), ((1, 0, 0), [主軸3], 3.4))
  for (d, nm, len) in ax {
    let p = P3((d.at(0) * len, d.at(1) * len, d.at(2) * len))
    let q = P3((-d.at(0) * len, -d.at(1) * len, -d.at(2) * len))
    line(q, p, stroke: (paint: c.red, thickness: 0.9pt, dash: "dashed"), mark: (end: "stealth", fill: c.red, scale: 0.4))
    content((p.at(0) * 1.08, p.at(1) * 1.08 + 0.05), anchor: if d.at(0) > 0.5 { "north-east" } else if d.at(1) > 0.5 { "west" } else { "south" }, lab(size: 8pt, fill: c.red, nm))
  }
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
})

#opener(no: 7, title: [慣性テンソル], subtitle: [角運動量と角速度を結ぶ、3行3列の慣性])

#goals(time: [80〜100分],
  [角速度 $bold(omega)$ で回る剛体の角運動量を $bold(L) = I bold(omega)$ と書き、#strong[慣性テンソル]の成分を計算できる],
  [慣性テンソルを対角化して#strong[主慣性モーメント]と主軸を求め、運動エネルギーを $(1 \/ 2) sum_i I_i omega_i^2$ と書ける],
  [座標軸を回したときの成分の変わり方 $I' = R I R^upright(T)$ を導き、#strong[2階のテンソル]が何かを説明できる],
)

#prereq[第5巻第9節（慣性モーメント）、第4巻第3節（ベクトル三重積、スカラー三重積）、第7巻第3節（角速度ベクトル）、第8巻第7・8節（クロネッカーのデルタ、基底変換）、第9巻第3節（実対称行列の対角化）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第7巻では、止まった軸のまわりに回る物体を、慣性モーメントという1つの数で扱いました。そのとき使ったのは、角運動量の軸の向きの成分 $L_z = I omega$ だけでした。

第7巻第1節の深追い注意で予告したように、物体の形によっては、角運動量が角速度と同じ向きを向きません。

車のタイヤは、ホイールにおもりを貼って「バランス」をとります。おもりの配置が悪いと、軸に対して物体が斜めに偏り、回すと角運動量の向きが軸からずれて、物体といっしょに回ります。

向きの変わる角運動量を生むには、軸受けがトルクを加え続けなければならず、それが振動になって伝わります。

この節では、角運動量と角速度を結ぶ「3行3列の慣性」である慣性テンソルを作ります。そして、角運動量が角速度と同じ向きを向く特別な軸（主軸）が、どんな物体にも3本あることを示します。

第9巻第5節の深追い注意で予告した「ぶれずに回れる軸」です。

#recall(src: [第5巻第9節、第4巻第3節、第7巻第3節、第8巻第7・8節、第9巻第3節])[
  - 慣性モーメント（第5巻第9節）：軸からの距離が $s_a$ の点（質量 $m_a$）の集まりの、その軸のまわりの慣性モーメントは $I = sum_a m_a s_a^2$ です。
  - ベクトル三重積（第4巻第3節）：$bold(a) times (bold(b) times bold(c)) = bold(b)(bold(a) dot bold(c)) - bold(c)(bold(a) dot bold(b))$ です。スカラー三重積は、順に入れかえても同じ値です（$bold(a) dot (bold(b) times bold(c)) = bold(b) dot (bold(c) times bold(a))$）。
  - 角速度ベクトル（第7巻第3節）：点 O のまわりに角速度 $bold(omega)$ で回る物体の、O から測った位置 $bold(r)$ の点の速度は $bold(v) = bold(omega) times bold(r)$ です。
  - クロネッカーのデルタ（第8巻第7節）：$i = j$ なら $delta_(i j) = 1$、$i != j$ なら $delta_(i j) = 0$ です。
  - 基底変換（第8巻第8節）：新しい正規直交基底 $bold(f)_1$、$bold(f)_2$、$bold(f)_3$ を列に並べた直交行列を $P$ とすると、ベクトルの新しい成分は $bold(x)' = P^upright(T) bold(x)$ です（「′」は新しい基底での成分の印で、時刻での微分ではありません）。
  - 実対称行列の対角化（第9巻第3節）：実対称行列 $A$ には、たがいに直交する3つの単位固有ベクトルがあり、それを列に並べた直交行列 $Q$ で $Q^upright(T) A Q$ が対角行列になります。
]

#part[角運動量と角速度]

#step(1, [回る物体の角運動量])[
  剛体の1点 O を止め、O のまわりに角速度 $bold(omega)$ で回っているとします。物体を小さな部分（質量 $m_a$、O から測った位置 $bold(r)_a$）に分けると、各部分の速度は $bold(omega) times bold(r)_a$ なので、O のまわりの角運動量は、ベクトル三重積を使って
  $ bold(L) = sum_a m_a bold(r)_a times (bold(omega) times bold(r)_a) = sum_a m_a (|bold(r)_a|^2 bold(omega) - (bold(r)_a dot bold(omega)) bold(r)_a) $
  です。すべての部分が、O を通り $bold(omega)$ に垂直な面の上にあれば、$bold(r)_a dot bold(omega) = 0$ で、$bold(L) = (sum_a m_a |bold(r)_a|^2) bold(omega)$ は $bold(omega)$ と同じ向きです。

  第5巻第9節の薄い円板は、この場合でした。一般には、2つめの項があるので、$bold(L)$ は $bold(omega)$ と同じ向きとは限りません。
]

#step(2, [傾いた棒の例])[
  質量の無視できる棒の両端に、質量 $m$ のおもりを1つずつつけ、おもりが $plus.minus (a, 0, b)$ にくるように、中点 O で $z$ 軸に斜めに取りつけます（図7.1）。

  $z$ 軸のまわりに $bold(omega) = omega bold(e)_z$ で回すと、どちらのおもりでも $|bold(r)|^2 = a^2 + b^2$、$bold(r) dot bold(omega) = plus.minus b omega$ なので、2つを合わせて
  $ bold(L) = 2 m ((a^2 + b^2) omega bold(e)_z - b omega (a, 0, b)) = 2 m omega (-a b, 0, a^2) $
  です。$bold(L)$ は $z$ 軸から傾き、棒の向き $(a, 0, b)$ に垂直です。物体が回ると、$bold(L)$ の水平な成分も物体といっしょに回るので、$bold(L)$ は時刻とともに向きを変えます。

  そのためのトルクを、軸受けが加え続けなければなりません。タイヤのバランスが悪いときの振動は、これです。
]

#zu("7.1", fig71, [鉛直な軸（$z$ 軸）のまわりに回る、傾いた軽い棒の両端のおもり（横から見た図）。角速度 $bold(omega)$（緑）は $z$ の向きだが、角運動量 $bold(L)$（青）は棒に垂直で、$z$ 軸から傾き、物体といっしょに回る。])

#step(3, [成分で書くと、行列になる])[
  ステップ1の式を、成分で書きます。$bold(r)_a = (x_(a 1), x_(a 2), x_(a 3))$ とすると、$i$ 番めの成分は
  $ L_i = sum_a m_a (|bold(r)_a|^2 omega_i - x_(a i) sum_(j = 1)^3 x_(a j) omega_j) = sum_(j = 1)^3 [sum_a m_a (|bold(r)_a|^2 delta_(i j) - x_(a i) x_(a j))] omega_j $
  です。$omega_i = sum_j delta_(i j) omega_j$ を使いました。かっこの中は、角速度にはよらず、点 O と座標軸を決めれば質量の分布だけで決まる9つの数で、角運動量は角速度に3行3列の行列をかけた形 $bold(L) = I bold(omega)$ になります。
]

#definition(title: [定義　慣性テンソル])[
  点 O のまわりの、剛体の#strong[慣性テンソル]（inertia tensor）を、次の9つの成分をもつ量 $I$ と定義します。
  $ I_(i j) = sum_a m_a (|bold(r)_a|^2 delta_(i j) - x_(a i) x_(a j)) $
  連続な物体では、和を密度 $rho$ の体積積分 $integral rho (|bold(r)|^2 delta_(i j) - x_i x_j) dif V$ に置きかえます。角運動量は $L_i = sum_j I_(i j) omega_j$ です。この節では、$I$ は慣性テンソルを表し、単位行列には使いません。
]

#readeq[
  - #strong[意味]：対角の成分 $I_(x x) = sum_a m_a (y_a^2 + z_a^2)$ は、$x$ 軸からの距離の2乗を使った、$x$ 軸のまわりの慣性モーメントです。対角でない成分 $I_(x y) = -sum_a m_a x_a y_a$ は、質量の分布の偏りを表し、慣性乗積（product of inertia）と呼ばれます。
  - #strong[符号]：$I_(i j) = I_(j i)$ で、慣性テンソルは実対称行列です。
  - #strong[単位]：質量に長さの2乗をかけたもので、kg·m² です。
  - #strong[確かめ]：ステップ2の棒では、慣性テンソルは次の行列です。$(0, 0, omega)$ にかけると、3列目に $omega$ をかけた $2 m omega (-a b, 0, a^2)$ になり、ステップ2の $bold(L)$ に戻ります。
    $ I = 2 m mat(b^2, 0, -a b; 0, a^2 + b^2, 0; -a b, 0, a^2) $
]

#step(4, [運動エネルギーも、慣性テンソルで書ける])[
  運動エネルギーは $T = (1 \/ 2) sum_a m_a |bold(omega) times bold(r)_a|^2$ です。スカラー三重積の入れかえで、$(bold(omega) times bold(r)_a) dot (bold(omega) times bold(r)_a) = bold(omega) dot (bold(r)_a times (bold(omega) times bold(r)_a))$ なので
  $ T = 1 / 2 bold(omega) dot sum_a m_a bold(r)_a times (bold(omega) times bold(r)_a) = 1 / 2 bold(omega) dot bold(L) = 1 / 2 sum_(i = 1)^3 sum_(j = 1)^3 I_(i j) omega_i omega_j $
  です。運動エネルギーは、角速度の2次形式です。単位ベクトル $bold(n)$ の向きの軸のまわりに $bold(omega) = omega bold(n)$ で回るときは、$T = (1 \/ 2)(bold(n)^upright(T) I bold(n)) omega^2$ で、$bold(n)^upright(T) I bold(n)$ が、その軸のまわりの慣性モーメントです。
]

#part[主軸と主慣性モーメント]

#step(5, [慣性テンソルを対角化する])[
  慣性テンソルは実対称行列なので、たがいに直交する3つの単位固有ベクトル $bold(n)_1$、$bold(n)_2$、$bold(n)_3$ があり、$I bold(n)_k = I_k bold(n)_k$ を満たします。

  この3つの向きを座標軸に選ぶと、慣性テンソルは、固有値 $I_1$、$I_2$、$I_3$ を対角に並べた行列になり
  $ bold(L) = (I_1 omega_1, I_2 omega_2, I_3 omega_3), quad T = 1 / 2 (I_1 omega_1^2 + I_2 omega_2^2 + I_3 omega_3^2) $
  です。$I_k = bold(n)_k^upright(T) I bold(n)_k$ は $bold(n)_k$ のまわりの慣性モーメントなので、0以上です。
]

#definition(title: [定義　主軸と主慣性モーメント])[
  慣性テンソルの、たがいに直交する3つの固有ベクトルの向きを#strong[主軸]（principal axes）、その固有値 $I_1$、$I_2$、$I_3$ を#strong[主慣性モーメント]（principal moments of inertia）と呼びます。

  主軸を座標軸にとると、慣性テンソルは対角行列になります。
]

#step(6, [主軸のまわりなら、ぶれずに回れる])[
  物体が主軸 $bold(n)_k$ のまわりに $bold(omega) = omega bold(n)_k$ で回ると、$bold(L) = I_k omega bold(n)_k$ で、角運動量は角速度と同じ向きです。一定の角速度で回り続けるとき、$bold(L)$ は変わらないので、軸受けはトルクを加える必要がありません。

  主軸でない軸のまわりでは、ステップ2の棒のように $bold(L)$ が物体とともに回り、#box[トルク]が要ります。

  ステップ2の棒では、棒の向き $(a, 0, b)$ が固有値0の主軸です（棒の上のおもりは、棒のまわりに回っても動きません）。

  棒に垂直な向きは、どれも固有値 $2 m (a^2 + b^2)$ の主軸で、縮退しています。物体に対称性があると、主軸は形から読めます。
  - 物体が、O を通るある平面について鏡に映したように対称なら、O を通りその面に垂直な軸は主軸です。面を $z = 0$ とすると、$(x, y, z)$ と $(x, y, -z)$ に同じ質量があるので、$I_(x z) = -sum m x z$ と $I_(y z)$ が打ち消し合って0になり、$I bold(e)_z$ が $bold(e)_z$ の向きになるからです。
  - 円柱やこまのように、O を通る軸のまわりにどれだけ回しても同じ形の物体では、その軸が主軸で、軸に垂直な2つの主慣性モーメントは等しくなります（$I_1 = I_2$）。
]

#example("read-6",title: [一様な直方体])[
  辺の長さが $a$、$b$、$c$（$x$、$y$、$z$ の向き）、質量 $M$ の一様な直方体を、重心を原点にして考えます。

  3つの座標面について鏡に映したように対称なので、3本の座標軸が主軸で、慣性乗積はすべて0です。

  $I_(x x) = rho integral (y^2 + z^2) dif V$ で、$integral_(-b \/ 2)^(b \/ 2) y^2 dif y = b^3 \/ 12$ なので、$rho integral y^2 dif V = rho a c b^3 \/ 12 = M b^2 \/ 12$（$M = rho a b c$）です。同じように計算して
  $ I_1 = M / 12 (b^2 + c^2), quad I_2 = M / 12 (a^2 + c^2), quad I_3 = M / 12 (a^2 + b^2) $
  です。$a > b > c$ なら $I_1 < I_2 < I_3$ で、いちばん長い辺の向きのまわりの慣性モーメントがいちばん小さくなります（図7.2）。
]

#zu("7.2", fig72, [一様な直方体と、重心を通る3本の主軸（赤の破線）。主軸1はいちばん長い辺、主軸3はいちばん短い辺の向きで、主軸1のまわりの慣性モーメントがいちばん小さく、主軸3のまわりがいちばん大きい。])

#part[2階のテンソル]

#step(7, [座標軸を回すと、成分はどう変わるか])[
  座標軸を回して、正規直交な新しい軸 $bold(f)_1$、$bold(f)_2$、$bold(f)_3$ をとります。それを列に並べた直交行列を $P$ とし、$R = P^upright(T)$ と書くと、どのベクトルの成分も $bold(a)' = R bold(a)$ と変わります（$R$ も直交行列で、$R^upright(T) R = P P^upright(T)$ は単位行列です）。

  角運動量と角速度も $bold(L)' = R bold(L)$、$bold(omega)' = R bold(omega)$ なので、$bold(omega) = R^upright(T) bold(omega)'$ を使うと
  $ bold(L)' = R I bold(omega) = R I R^upright(T) bold(omega)' $
  です。新しい軸での慣性テンソルは
  $ I' = R I R^upright(T), quad I'_(i j) = sum_(k = 1)^3 sum_(l = 1)^3 R_(i k) R_(j l) I_(k l) $
  です。定義から直接計算しても同じになります。$x'_i = sum_k R_(i k) x_k$、$|bold(r)'|^2 = |bold(r)|^2$ で、$R R^upright(T)$ も単位行列なので $delta_(i j) = sum_(k, l) R_(i k) R_(j l) delta_(k l)$ だからです。

  主軸を求めることは、$P$ を固有ベクトルを並べた $Q$ に選び、$I' = Q^upright(T) I Q$ を対角行列にすることです。
]

#definition(title: [定義　2階のテンソル])[
  座標軸を回してベクトルの成分が $bold(a)' = R bold(a)$ と変わるとき、成分が $T' = R T R^upright(T)$（$T'_(i j) = sum_(k, l) R_(i k) R_(j l) T_(k l)$）と変わる、3行3列の9つの成分をもつ量を、#strong[2階のテンソル]（second-rank tensor）と呼びます。

  慣性テンソルは、その最初の例です。ベクトル（1階）は成分が $R$ を1回、2階のテンソルは2回受けて変わります。
]

#misread[
  「慣性テンソルの9つの成分は、物体だけで決まる」は誤りです。成分は、座標軸の選び方によって $I' = R I R^upright(T)$ のように変わり、点 O の選び方によっても変わります。

  変わらないのは、成分の変わり方の規則と、それが表す物体の性質（たとえば、ある向きの軸のまわりの慣性モーメント $bold(n)^upright(T) I bold(n)$）です。
]

#stuck[
  #qa(
    [3つの主慣性モーメントが等しいと、どうなりますか。],
    [慣性テンソルの成分が $I_0 delta_(i j)$（対角に $I_0$ が並ぶ）なら、どんな $R$ でも $R R^upright(T)$ は単位行列なので、$R I R^upright(T)$ の成分もまた $I_0 delta_(i j)$ です。どの向きの軸も主軸で、角運動量はいつも角速度と同じ向きです。球はもちろん、重心のまわりの一様な立方体もこの場合です（#study-ref("read-6")[解説例「一様な直方体」]で $a = b = c$）。立方体は、慣性については球と同じように回ります。],
  )
]

#summary[剛体の角運動量は $bold(L) = I bold(omega)$、運動エネルギーは $(1 \/ 2) bold(omega)^upright(T) I bold(omega)$ です。\ 慣性テンソルは2階のテンソルで、主軸では対角になります。]

#exercise("E7-0", [慣性モーメントの測定記録を疑う],kind:[例題])[
同じ点を通り互いに直交する3軸について、剛体の慣性モーメントが $I_x=2I_0$、$I_y=3I_0$、$I_z=6I_0$ と記録されました。

$I_0>0$ です。$I_x+I_y-I_z$ を各質点の座標で表し、この記録がありうるか判定してください。
]

#part[確認問題]

#exercise("s7.1", [7.1])[
  原点を O、$a>0$ とします。質量 $m$ のおもり2つを $(a, a, 0)$ と $(-a, -a, 0)$ に置き、O を通る軽い棒でつなぎます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　O のまわりの慣性テンソルの成分を求めなさい。],
    [(2)　原点を固定し、$bold(omega) = omega bold(e)_x$（$omega>0$）で回る瞬間の角運動量と運動エネルギーを求め、$bold(L)$ と $bold(omega)$ のなす角を答えなさい。],
    [(3)　主軸と主慣性モーメントを求め、(2) の運動エネルギーを $(1 \/ 2) sum_i I_i omega_i^2$ で確かめなさい。],
  )
]

#exercise("s7.2", [7.2])[
  質量 $M$、1辺 $a$ の一様な立方体の1つの頂点を原点 O にとり、3本の辺の向きを $x$、$y$、$z$ 軸にします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　O のまわりの慣性テンソルの成分 $I_(x x)$ と $I_(x y)$ を、積分で求めなさい。ほかの成分は、立方体の形から答えなさい。],
    [(2)　主慣性モーメントと主軸を求めなさい。],
    [(3)　(2) の、$(1, 1, 1)$ の向きの主慣性モーメントが、重心のまわりの立方体の慣性モーメント $M a^2 \/ 6$ と等しい理由を答えなさい。],
  )
]

#exercise("s7.3", [7.3])[
  原点 O の両側に質量 $m$ のおもりを $plus.minus(a,a,0)$（$a>0$）に置きます。O のまわりの慣性テンソル $I$ を、$z$ 軸のまわりに $45 degree$ 回した座標軸で書きます。新しい軸は $bold(f)_1 = (1, 1, 0) \/ sqrt(2)$、$bold(f)_2 = (-1, 1, 0) \/ sqrt(2)$、$bold(f)_3 = (0, 0, 1)$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　新しい単位ベクトルを列に並べた行列を $P$ とし、$R = P^upright(T)$ を書き、$I' = R I R^upright(T)$ を計算しなさい。],
    [(2)　(1) の結果から主軸と主慣性モーメントを読み、対角成分の1つが0になる理由をおもりの配置から説明しなさい。],
  )
]

#deepdive[
  2階のテンソルは、この先、いろいろな場面で現れます。弾性体の中の力は、面の向きと力の向きの2つの向きをもつ応力テンソルで表します（第59巻第2節「応力テンソル」）。

  相対論では、時間と空間をまとめた4次元のベクトルとテンソルを使い（第30巻第1節「4元ベクトル」）、曲がった空間では、一般の座標変換のもとでのテンソルに広げます（第47巻第1節「テンソル」）。

  点 O を重心から $bold(d)$ だけずらすと、慣性テンソルは $M (|bold(d)|^2 delta_(i j) - d_i d_j)$ だけ増えます（第5巻の平行軸の定理を、テンソルに広げたもの）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([角運動量を $bold(L) = I bold(omega)$ と書き、慣性テンソルの成分を計算できる], [ステップ1〜3、図7.1、慣性テンソルの定義、式を読む、確認問題7.1・7.2]),
  ([主軸と主慣性モーメントを求め、運動エネルギーを主慣性モーメントで書ける], [ステップ4〜6、主軸と主慣性モーメントの定義、#study-ref("read-6")[解説例「一様な直方体」]、図7.2、手が止まりやすいところ、確認問題7.1・7.2]),
  ([$I' = R I R^upright(T)$ を導き、2階のテンソルを説明できる], [ステップ7、2階のテンソルの定義、よくある誤解、確認問題7.3]),
)

#nextsec([第8節　オイラーの運動方程式])[
  慣性テンソルで、角運動量と角速度が結べました。次の節では、トルクが角運動量をどう変えるかから、角速度の変わり方の式（オイラーの運動方程式）を作ります。

  慣性テンソルは物体に固定した軸では一定なので、物体といっしょに回る座標系で書きます。トルクがなくても、主軸でない向きに回る物体の角速度は変わり続けること、そして、3本の主軸のうち1本のまわりの回転だけが不安定であることを示します。
]
]
