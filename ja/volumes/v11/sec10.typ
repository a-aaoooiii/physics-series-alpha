#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図10.1：xy 平面で見た平面波。山の位置（青の直線、波面）は波数ベクトル k（赤）に垂直で、間隔は波長 λ
#let fig101 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let ang = 35deg
  let ux = calc.cos(ang)
  let uy = calc.sin(ang)
  let lam = 1.1
  line((-0.3, 0), (6.2, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.3), (0, 4.4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.25, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 4.45), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  // 波面：k·r = m λ |k| ... 中心 (3, 2) を通る線から間隔 λ
  let cx = 3.0
  let cy = 2.0
  for m in range(-3, 4) {
    let px = cx + m * lam * ux
    let py = cy + m * lam * uy
    let L = 2.3
    line((px - L * uy, py + L * ux), (px + L * uy, py - L * ux), stroke: (paint: c.blue, thickness: 0.8pt))
  }
  line((cx - 1.8 * ux, cy - 1.8 * uy), (cx + 1.0 * ux, cy + 1.0 * uy), stroke: (paint: c.red, thickness: 1.2pt), mark: (end: "stealth", fill: c.red, scale: 0.55))
  content((cx + 0.55 * ux - 0.3 * uy, cy + 0.55 * uy + 0.3 * ux), anchor: "center", lab(size: 8pt, fill: c.red)[$bold(k)$])
  // 波長
  let qx = cx + 2 * lam * ux + 1.2 * uy
  let qy = cy + 2 * lam * uy - 1.2 * ux
  line((qx, qy), (qx + lam * ux, qy + lam * uy), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((qx + 0.5 * lam * ux + 0.12, qy + 0.5 * lam * uy - 0.05), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$lambda$])
})

// 図10.2：外へ広がる球面波の、ある時刻の形（中心からの距離 r の関数）。振れ幅は A/r（橙の破線）で小さくなる
#let fig102 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let A = 1.0
  line((0, 0), (8.6, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((8.65, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$r$])
  line((0, -1.9), (0, 2.0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 2.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$u$])
  curve(R => (R, A / R * calc.cos(5.0 * R - 1.0)), 0.55, 8.4, n: 500, stroke: (paint: c.blue, thickness: 0.9pt))
  curve(R => (R, A / R), 0.55, 8.4, n: 100, stroke: (paint: c.orange, thickness: 0.7pt, dash: "dashed"))
  curve(R => (R, -A / R), 0.55, 8.4, n: 100, stroke: (paint: c.orange, thickness: 0.7pt, dash: "dashed"))
  content((3.6, 0.42), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$A \/ r$])
})

#opener(no: 10, title: [3次元の波], subtitle: [平面の形で進む波と、点から広がる波])

#goals(time: [80〜100分],
  [膜の振動から2次元の波動方程式を導き、#strong[3次元の波動方程式]の形を説明できる],
  [#strong[平面波] $a cos(bold(k) dot bold(r) - omega t)$ を#strong[波数ベクトル]で書き、波面の向き、進む向き、$|bold(k)| = omega \/ v$ を説明できる],
  [球対称な解（#strong[球面波]）が $f(r - v t) \/ r$ の形になることを連鎖律で示し、振れ幅が $1 \/ r$ で小さくなる理由を、エネルギーで説明できる],
)

#prereq[第2・3・4・7節（弦の運動方程式、ダランベールの解、正弦波、波のエネルギー）、第4巻第2・6・7節（内積、偏微分、多変数の連鎖律）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

音は空気の中を、光は空間を、地震の波は地球の中を、3次元に広がって伝わります。小さなスピーカーの音は、離れるほど小さく聞こえます。

一方、遠くの太陽から来る光は、地上のどの場所でも同じ向きから、同じ強さで届きます。

この節では、波動方程式を3次元に広げます。まず、太鼓の膜のような2次元の物体で、弦と同じように小さな部分に運動方程式を立て、波動方程式の形を確かめます。

そのあと、3次元の波の2つの基本の形を調べます。平らな面の形で1つの向きに進む平面波と、1点から球の形に広がる球面波です。

#recall(src: [第2・4節、第4巻第2・6・7節])[
  - 弦の運動方程式（第2節）：小さな部分の両端を引く張力の縦の成分の差が $S (partial^2 u \/ partial x^2) Delta x$ で、$rho partial^2 u \/ partial t^2 = S partial^2 u \/ partial x^2$ でした。
  - 正弦波（第4節）：$a cos(k x - omega t)$ は、波数 $k$、角振動数 $omega$ の、右へ進む波です。波動方程式を満たすのは $omega = v k$ のときです。
  - 内積（第4巻第2節）：$bold(A) dot bold(B) = A_x B_x + A_y B_y + A_z B_z = |bold(A)| |bold(B)| cos theta$ です。$bold(B)$ の、$bold(A)$ の向きの成分は $bold(A) dot bold(B) \/ abs(bold(A))$ です。
  - 偏微分と連鎖律（第4巻第6・7節）：$u$ が、ある量 $r$ を通してだけ $x$ によるとき、次の式が成り立ちます。
    $ (partial u) / (partial x) = (partial u) / (partial r) (partial r) / (partial x) $
]

#part[膜と、3次元の波動方程式]

#step(1, [膜の小さな部分に運動方程式を立てる])[
  太鼓の膜のように、薄い膜を $x y$ 平面にぴんと張ります。膜の、長さ1の切れ目の両側は、たがいに大きさ $S$ の力で引き合っているとします（$S$ の単位は N/m です）。

  膜の面積1あたりの質量を $rho$（kg/m²）とし、面に垂直なずれを $u(x, y, t)$ とします。

  $x$ から $x + Delta x$、$y$ から $y + Delta y$ までの小さな長方形を考えます。$y$ の向きの2つの辺（長さ $Delta y$）は、大きさ $S Delta y$ の力で引かれ、第2節と同じく、その縦の成分の差は $S Delta y (partial^2 u \/ partial x^2) Delta x$ です。

  $x$ の向きの2つの辺についても同じで、$S Delta x (partial^2 u \/ partial y^2) Delta y$ です。運動方程式は
  $ rho Delta x Delta y (partial^2 u) / (partial t^2) = S ((partial^2 u) / (partial x^2) + (partial^2 u) / (partial y^2)) Delta x Delta y $
  で、2次元の波動方程式 $partial^2 u \/ partial t^2 = v^2 (partial^2 u \/ partial x^2 + partial^2 u \/ partial y^2)$（$v = sqrt(S \/ rho)$）が得られます。
]

#definition(title: [定義　3次元の波動方程式])[
  場所 $bold(r) = (x, y, z)$ と時刻 $t$ の関数 $u(bold(r), t)$ が満たす
  $ (partial^2 u) / (partial t^2) = v^2 ((partial^2 u) / (partial x^2) + (partial^2 u) / (partial y^2) + (partial^2 u) / (partial z^2)) $
  を、#strong[3次元の波動方程式]と呼びます。どの向きにも同じ性質の物体では、膜の2つの向きと同じ理由で、3つの向きの2階微分が同じ係数で並びます。

  空気の中の音（圧力の変化）や、空間を伝わる電磁波も、この方程式に従います。
]

#part[平面波]

#step(2, [平らな波面が、1つの向きに進む])[
  3つの数の組 $bold(k) = (k_x, k_y, k_z)$ を使って
  $ u = a cos(k_x x + k_y y + k_z z - omega t) = a cos(bold(k) dot bold(r) - omega t) $
  を考えます。$x$ で2回偏微分すると $-k_x^2 u$、$y$、$z$ でも同じなので、波動方程式に入れると
  $ omega^2 = v^2 (k_x^2 + k_y^2 + k_z^2) = v^2 |bold(k)|^2 $
  です。$omega = v |bold(k)|$ なら解です。

  時刻を止めると、位相 $bold(k) dot bold(r) - omega t$ が同じ点の集まりは、$bold(k) dot bold(r) = thick "一定"$ の平面で、$bold(k)$ に垂直です（内積の値が同じ点は、$bold(k)$ の向きの成分 $bold(k) dot bold(r) \/ abs(bold(k))$ が同じ点です）。

  $bold(k)$ の向きに距離 $s$ 進むと、位相は $|bold(k)| s$ だけ進むので、山の面の間隔は $2 pi \/ abs(bold(k))$ です（図10.1）。

  山の面は、$bold(k)$ の向きに速さ $omega \/ abs(bold(k)) = v$ で進みます。
]

#definition(title: [定義　平面波と波数ベクトル])[
  $u = a cos(bold(k) dot bold(r) - omega t + phi)$ の形の波を、#strong[平面波]（plane wave）と呼び、$bold(k)$ を#strong[波数ベクトル]（wave vector）と呼びます。

  波数ベクトルの向きが波の進む向き、大きさが波数 $|bold(k)| = 2 pi \/ lambda$ です。位相が同じ点の集まり（波面）は、$bold(k)$ に垂直な平面です。

  複素表示では $op("Re")[A upright(e)^(ii (bold(k) dot bold(r) - omega t))]$ と書きます。
]

#zu("10.1", fig101, [$x y$ 平面で見た平面波（$k_z = 0$）。山の位置（青の直線）は波数ベクトル $bold(k)$（赤）に垂直な平面で、間隔は波長 $lambda = 2 pi \/ abs(bold(k))$。山の面は、$bold(k)$ の向きに速さ $v$ で進む。])

#readeq[
  - #strong[意味]：単位ベクトル $hat(bold(n))$ の向きに距離 $s$ 進むと、位相は $(bold(k) dot hat(bold(n))) s$ 進みます。同じ距離なら $bold(k)$ の向きでいちばん大きく進み、$bold(k)$ に垂直な向きには進みません。
  - #strong[単位]：$bold(k)$ の成分は rad/m で、$bold(k) dot bold(r)$ は rad です。
  - #strong[確かめ]：$bold(k) = (k, 0, 0)$ なら、$a cos(k x - omega t)$ で、第4節の正弦波に戻ります。$y$ と $z$ によらないので、$y z$ 平面に平行な、どこまでも広い平らな波面が $x$ の向きに進みます。
]

#example("read-16",title: [斜めに進む音])[
  空気中（音の速さ $v = 340$~m/s）の平面波で、$bold(k) = (3.0, 4.0, 0)$~rad/m とします。波数ベクトルの大きさは $|bold(k)| = 5.0$~rad/m なので
  $ lambda = (2 pi) / 5.0 "m" approx 1.26 "m", quad omega = v |bold(k)| = 1.7 times 10^3 "rad/s", quad f = omega / (2 pi) approx 271 "Hz" $
  です。進む向きは $bold(k) \/ abs(bold(k)) = (0.60, 0.80, 0)$ で、$x$ 軸から $53 degree$ の向きです。$x$ 軸に沿って測ると、山の間隔は $2 pi \/ k_x approx 2.1$~m で、波長より長くなります。
]

#part[球面波]

#step(3, [中心からの距離だけによる解])[
  点から四方へ広がる音のように、$u$ が中心からの距離 $r = sqrt(x^2 + y^2 + z^2)$ と時刻 $t$ だけによる解を探します。

  $y$、$z$ を止めて $r$ を $x$ で偏微分すると
  $ (partial r) / (partial x) = (2 x) / (2 sqrt(x^2 + y^2 + z^2)) = x / r $
  です。連鎖律から $partial u \/ partial x = (partial u \/ partial r)(x \/ r)$ で、もう1回 $x$ で偏微分すると（積の微分）
  $ (partial^2 u) / (partial x^2) = (partial^2 u) / (partial r^2) x^2 / r^2 + (partial u) / (partial r) (1 / r - x^2 / r^3) $
  です（$partial u \/ partial r$ の $x$ での微分にも連鎖律を使います。$x \/ r$ の微分は $1 \/ r - x \/ r^2 dot x \/ r$）。$y$、$z$ でも同じ形なので、3つを足すと、$x^2 + y^2 + z^2 = r^2$ から
  $ (partial^2 u) / (partial x^2) + (partial^2 u) / (partial y^2) + (partial^2 u) / (partial z^2) = (partial^2 u) / (partial r^2) + 2 / r (partial u) / (partial r) = 1 / r (partial^2 (r u)) / (partial r^2) $
  です（最後の等号は、$r u$ を $r$ で2回微分して確かめられます）。波動方程式は
  $ (partial^2 (r u)) / (partial t^2) = v^2 (partial^2 (r u)) / (partial r^2) $
  となり、$r u$ が1次元の波動方程式を満たします。第3節のダランベールの解から、$r u = f(r - v t) + g(r + v t)$ です。
]

#definition(title: [定義　球面波])[
  $r > 0$ で3次元の波動方程式を満たす
  $ u = (f(r - v t)) / r, quad u = (g(r + v t)) / r $
  の形の解を、#strong[球面波]（spherical wave）と呼びます。1つ目は中心から外へ広がる波、2つ目は中心へ集まる波で、波面は中心のまわりの球面です。
]

#zu("10.2", fig102, [外へ広がる球面波 $(A \/ r) cos(k r - omega t)$ の、ある時刻の形（青）。振れ幅は $A \/ r$（橙の破線）で、中心から離れるほど小さくなる。])

#step(4, [振れ幅が $1 \/ r$ になる理由])[
  正弦波の形の球面波 $u = (A \/ r) cos(k r - omega t)$（$omega = v k$）では、振れ幅が $A \/ r$ です（図10.2）。第7節で見たように、波が運ぶエネルギーは振幅の2乗に比例するので、波面の面積1あたり、1秒あたりに運ばれるエネルギー（波の強さ）は $1 \/ r^2$ に比例します。

  半径 $r$ の球面の面積は $4 pi r^2$ なので、球面全体を1秒に通るエネルギーは
  $ (1 / r^2 "に比例する強さ") times 4 pi r^2 = thick "一定" $
  で、半径によりません。中心から出たエネルギーが、失われずに、広がっていく球面に薄く分かれていくので、振れ幅は $1 \/ r$ で小さくなるのです。

  中心 $r = 0$ では、$f \/ r$ は限りなく大きくなり、波動方程式を満たしません。そこには、波を作り出すもの（スピーカーなどの波源）があります。
]

#stuck[
  #qa(
    [$partial r \/ partial x = x \/ r$ は、どう覚えればよいですか。],
    [$r$ は原点からの距離で、$x$ だけを $Delta x$ 増やすと、$r$ はその $x \/ r$ 倍（$bold(r)$ と $x$ 軸のなす角の $cos$ 倍）だけ増えます。$x$ 軸の上（$x = r$）では1、$x$ 軸に垂直な向き（$x = 0$）では0です。],
  )
]

#misread[
  「球面波の振れ幅が遠くで小さくなるのは、空気の抵抗でエネルギーが失われるから」は誤りです。抵抗がまったくなくても、振れ幅は $1 \/ r$ で小さくなります。

  エネルギーは保存されたまま、より大きな球面に広がって薄まるのです。
]

#summary[3次元の波の基本は、$bold(k)$ の向きに進む平面波 $a cos(bold(k) dot bold(r) - omega t)$（$omega = v |bold(k)|$）と、振れ幅が $1 \/ r$ で小さくなる球面波 $f(r - v t) \/ r$ です。]

#part[確認問題]

#exercise("s10.1", [10.1])[
  平面波 $u = a cos(2.0 x - 2.0 y + 1.0 z - omega t)$（$x$、$y$、$z$ は m、$t$ は s）が、速さ 3.0~m/s で進みます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　波数ベクトルの大きさ、波長、角振動数を求めなさい。],
    [(2)　波の進む向きの単位ベクトルを求めなさい。],
  )
]

#exercise("s10.2", [10.2])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$u = sin(bold(k) dot bold(r) - omega t)$ が3次元の波動方程式を満たすのは、$omega = v |bold(k)|$ のときだけであることを示しなさい（$omega > 0$）。],
    [(2)　面積1あたりの質量が $rho$ の一様な膜を、$x$ の向きには長さ1あたり $S_1$、$y$ の向きには $S_2$ の力で引いて張ります（$S_1 != S_2$）。ステップ1と同じように運動方程式を立て、$x$ の向きと $y$ の向きに進む平面波の速さを求めなさい。],
  )
]

#exercise("s10.3", [10.3])[
  すべての向きに同じように音を出す小さなスピーカーから 2.0~m の点で、音の強さ（面積1あたり、1秒あたりのエネルギー）は $1.0 times 10^(-3)$~W/m² でした。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　10~m の点での音の強さを求めなさい。],
    [(2)　スピーカーが1秒あたりに出している音のエネルギー（仕事率）を求めなさい。],
  )
]

#exercise("s10.4", [10.4])[
  波の速さを $v>0$、$k>0$、$omega>0$ とします。$u = sin(k r - omega t) \/ r$ について、ステップ3の式 $(1 \/ r) partial^2 (r u) \/ partial r^2$ を使って、$r > 0$ で3次元の波動方程式を満たすための条件を求めなさい。
]

#deepdive[
  $partial^2 u \/ partial x^2 + partial^2 u \/ partial y^2 + partial^2 u \/ partial z^2$ は、ラプラシアンと呼ばれ、第15巻第8節「ラプラシアン」で、名前と記号を決めます。球面波で行った計算は、球座標でラプラシアンを書く方法の、いちばん簡単な場合です（第16巻）。

  音と光がこの方程式に従うことは第59巻第12節「音波」と第23巻第1節「電磁波の波動方程式」で、小さな振動する電荷が、球面波のように電磁波を出すことは第28巻第2節「振動する電気双極子」で見ます。

  円い太鼓の膜の基準振動は、ベッセル関数で表されます（第27巻第3節「ベッセル関数」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([膜の振動から2次元の波動方程式を導き、3次元の波動方程式の形を説明できる], [ステップ1、3次元の波動方程式の定義、確認問題10.2]),
  ([平面波を波数ベクトルで書き、波面の向き、進む向き、$|bold(k)| = omega \/ v$ を説明できる], [ステップ2、平面波と波数ベクトルの定義、図10.1、式を読む、#study-ref("read-16")[解説例「斜めに進む音」]、確認問題10.1・10.2]),
  ([球面波の形を連鎖律で示し、振れ幅が $1 \/ r$ になる理由をエネルギーで説明できる], [ステップ3・4、球面波の定義、図10.2、手が止まりやすいところ、よくある誤解、確認問題10.3・10.4]),
)

#nextsec([第11節　干渉])[
  3次元の空間では、いくつもの波源から出た波が、同じ場所で重なります。最後の節では、同じ振動数の2つの波が重なると、強め合う場所と弱め合う場所が、規則正しく並ぶこと（干渉）を調べます。第4節の複素表示が、ここで力を発揮します。
]
]
