#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：円筒座標の z が一定の面（z 軸の上から見た図）の、小さな曲がった長方形（青）を反時計回りにたどる。
// 内側の弧の長さ sΔφ、外側の弧の長さ (s + Δs)Δφ。半径の向きの2つの辺の長さ Δs。
#let fig61 = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.3, 0), (2.9, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.3), (0, 2.6), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.96, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.66), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  let s1 = 1.3
  let s2 = 2.3
  let a1 = 22deg
  let a2 = 52deg
  let pts = (
    ..range(11).map(i => (s1 * calc.cos(a1 + (a2 - a1) * i / 10), s1 * calc.sin(a1 + (a2 - a1) * i / 10))),
    ..range(11).map(i => (s2 * calc.cos(a2 - (a2 - a1) * i / 10), s2 * calc.sin(a2 - (a2 - a1) * i / 10))),
  )
  line(..pts, close: true, fill: c.blue.lighten(88%), stroke: (paint: c.blue, thickness: 1pt))
  line((0, 0), (s1 * calc.cos(a1), s1 * calc.sin(a1)), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
  line((0, 0), (s1 * calc.cos(a2), s1 * calc.sin(a2)), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
  let am = 37deg
  // 向き：外の弧は φ が増える向き、内の弧は減る向き、半径の辺は a1 で外へ、a2 で内へ
  arr((s2 * calc.cos(am - 3deg), s2 * calc.sin(am - 3deg)), (s2 * calc.cos(am + 3deg), s2 * calc.sin(am + 3deg)), color: c.blue, w: 1pt, s: 0.6)
  arr((s1 * calc.cos(am + 4deg), s1 * calc.sin(am + 4deg)), (s1 * calc.cos(am - 4deg), s1 * calc.sin(am - 4deg)), color: c.blue, w: 1pt, s: 0.6)
  let sm = (s1 + s2) / 2
  arr(((sm - 0.12) * calc.cos(a1), (sm - 0.12) * calc.sin(a1)), ((sm + 0.12) * calc.cos(a1), (sm + 0.12) * calc.sin(a1)), color: c.blue, w: 1pt, s: 0.6)
  arr(((sm + 0.12) * calc.cos(a2), (sm + 0.12) * calc.sin(a2)), ((sm - 0.12) * calc.cos(a2), (sm - 0.12) * calc.sin(a2)), color: c.blue, w: 1pt, s: 0.6)
  content((s2 * calc.cos(am) + 0.1, s2 * calc.sin(am) + 0.05), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[$(s + Delta s) Delta phi$])
  content((s1 * calc.cos(am) - 0.15, s1 * calc.sin(am) + 0.03), anchor: "east", box(fill: white, inset: (x: 1pt, y: 0.5pt), lab(size: 8.5pt, fill: c.blue)[$s thin Delta phi$]))
  content((sm * calc.cos(a1) + 0.05, sm * calc.sin(a1) - 0.08), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[$Delta s$])
})

#opener(no: 6, title: [曲線座標の回転とラプラシアン], subtitle: [曲がった道の循環と、勾配の発散])

#goals(time: [80〜100分],
  [座標面の上の小さな曲がった長方形の循環から、曲線座標の#strong[回転]の式を導き、円筒座標と球座標で書ける],
  [ラプラシアン $nabla^2 f = op("div") (nabla f)$ を曲線座標で書き、球座標と円筒座標の式を導ける],
  [渦の場や剛体の速度の場の回転、$1 \/ r$ や $ln s$ のラプラシアンを曲線座標で計算し、直交座標の結果と比べられる],
)

#prereq[第2節（小さな長方形の循環から回転を作る手順）、第5節（スケール因子、曲線座標の勾配と発散）、第15巻第8節（ラプラシアン）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第5節で、曲線座標の勾配と発散を作りました。回転とラプラシアンも、曲線座標で書けると便利です。

まっすぐな導線のまわりの磁場は円筒座標の $hat(bold(phi))$ の向きを向くので、その回転は円筒座標で計算するのが自然です。

点電荷のポテンシャル $1 \/ r$ や、球の形をした問題のポテンシャルは、球座標のラプラシアンで調べます。

回転は、第2節と同じく小さな道の循環から作ります。ただし、道の辺の長さが場所によって変わることに注意します。ラプラシアンは、勾配の発散として、第5節の2つの式を組み合わせて作ります。

#recall(src: [第2・5節、第15巻第8節])[
  - 回転の作り方（第2節）：小さな長方形の循環を1次の近似で書き、面積で割って縮めました。向きのそろわない小さな平らな道でも、面積あたりの循環は、道と右手の関係にある法線 $hat(bold(n))$ の成分 $(op("rot") bold(E)) dot hat(bold(n))$ です。
  - スケール因子（第5節）：$u_i$ を少し変えたとき、点は $bold(e)_i$ の向きに $h_i dif u_i$ 動きます。円筒座標 $(s, phi, z)$ では $(1, s, 1)$、球座標 $(r, theta, phi)$ では $(1, r, r sin theta)$ です。
  - 曲線座標の勾配と発散（第5節）：$nabla f$ の $bold(e)_i$ 成分は $(1 \/ h_i) partial f \/ partial u_i$ です。発散は $(1 \/ (h_1 h_2 h_3)) sum_i partial (h_j h_k E_i) \/ partial u_i$ です（$i$、$j$、$k$ は 1、2、3 を順に回したもの）。
  - ラプラシアン（第15巻第8節）：勾配の発散 $nabla^2 f = op("div") (nabla f)$ です。直交座標では、$f$ の $x$、$y$、$z$ での2階の偏微分の和です。
]

#part[回転]

#step(1, [曲がった長方形の循環])[
  $u_3$ が一定の面の上で、$u_1$ から $u_1 + Delta u_1$、$u_2$ から $u_2 + Delta u_2$ の小さな曲がった長方形を、$bold(e)_1$ から $bold(e)_2$ へ回す向きにたどります（図6.1）。

  $bold(e)_1$ の向きの辺の長さは $h_1 Delta u_1$ なので、その辺の線積分は $E_1 h_1 Delta u_1$ です。$h_1$ も場所によるので、$E_1$ と $h_1$ をいっしょにして $h_1 E_1$ として扱います。

  - $u_2$ の側の辺（$bold(e)_1$ の向きに進む）と、$u_2 + Delta u_2$ の側の辺（逆向きに進む）を合わせると、$-(partial (h_1 E_1) \/ partial u_2) Delta u_1 thin Delta u_2$ です。
  - $u_1 + Delta u_1$ の側の辺（$bold(e)_2$ の向きに進む）と、$u_1$ の側の辺（逆向きに進む）を合わせると、$(partial (h_2 E_2) \/ partial u_1) Delta u_1 thin Delta u_2$ です。

  長方形の面積は $h_1 h_2 Delta u_1 thin Delta u_2$ なので、面積で割って縮めると、$bold(e)_3$ の向きの回転の成分が得られます。
]

#zu("6.1", fig61, [円筒座標の $z$ が一定の面の、小さな曲がった長方形（青）。外側の弧 $(s + Delta s) Delta phi$ は、内側の弧 $s thin Delta phi$ より長い。2つの弧にそった線積分を足すと、外側と内側での $s E_phi Delta phi$ の差になる。])

#theorem(title: [定理　曲線座標の回転])[
  $bold(e)_1 times bold(e)_2 = bold(e)_3$ となる順に座標を並べると
  $ op("rot") bold(E) = & 1 / (h_2 h_3) ((partial (h_3 E_3)) / (partial u_2) - (partial (h_2 E_2)) / (partial u_3)) bold(e)_1 + 1 / (h_3 h_1) ((partial (h_1 E_1)) / (partial u_3) - (partial (h_3 E_3)) / (partial u_1)) bold(e)_2 \
  & + 1 / (h_1 h_2) ((partial (h_2 E_2)) / (partial u_1) - (partial (h_1 E_1)) / (partial u_2)) bold(e)_3 $
  です。円筒座標 $(s, phi, z)$ では、次のようになります。
  $ op("rot") bold(E) = & (1 / s (partial E_z) / (partial phi) - (partial E_phi) / (partial z)) hat(bold(s)) + ((partial E_s) / (partial z) - (partial E_z) / (partial s)) hat(bold(phi)) \
  & + 1 / s ((partial (s E_phi)) / (partial s) - (partial E_s) / (partial phi)) bold(e)_z $
]

球座標 $(r, theta, phi)$ では、$(h_1, h_2, h_3) = (1, r, r sin theta)$ を入れて、次のようになります。
$ (op("rot") bold(E))_r = 1 / (r sin theta) ((partial (sin theta thin E_phi)) / (partial theta) - (partial E_theta) / (partial phi)) $
$ (op("rot") bold(E))_theta = 1 / r (1 / (sin theta) (partial E_r) / (partial phi) - (partial (r E_phi)) / (partial r)), quad (op("rot") bold(E))_phi = 1 / r ((partial (r E_theta)) / (partial r) - (partial E_r) / (partial theta)) $

#readeq[
  - #strong[意味]：$bold(e)_3$ 成分は、$u_3$ が一定の面の上の小さな道の、面積あたりの循環です。
  - #strong[符号]：ステップ1の道は $bold(e)_1$ から $bold(e)_2$ へ回す向きなので、道と右手の関係にある法線は $bold(e)_1 times bold(e)_2$ の向きです。これが $bold(e)_3$ になるように、右手の順（$hat(bold(s)) times hat(bold(phi)) = bold(e)_z$、$hat(bold(r)) times hat(bold(theta)) = hat(bold(phi))$）に並べます。逆の順に並べると、どの成分も符号が逆になります。
  - #strong[単位]：$h_j dif u_j$ は長さなので、$(1 \/ h_j) partial \/ partial u_j$ は長さあたりの変化です。それを $h_k E_k$ にかけて $h_k$ で割るので、どの項も、場の単位 $div$ m になります。
  - #strong[確かめ]：直交座標では $h_1 = h_2 = h_3 = 1$ なので、第2節の式に戻ります。
]

#step(2, [円筒座標で、渦の場と剛体の回転])[
  第2節の渦の場 $(-y, x, 0) \/ (x^2 + y^2)$ は、円筒座標では $bold(E) = (1 \/ s) hat(bold(phi))$ です（確認問題5.3と同じように確かめられます）。

  $E_s = E_z = 0$、$E_phi = 1 \/ s$ なので、0でない可能性があるのは $bold(e)_z$ 成分だけで
  $ (op("rot") bold(E))_z = 1 / s (partial (s dot 1 \/ s)) / (partial s) = 1 / s (partial 1) / (partial s) = 0 $
  です（$s != 0$）。第2節で商の微分を何度も使った計算が、1行で済みました。剛体の回転 $omega (-y, x, 0) = omega s hat(bold(phi))$ では
  $ (op("rot") bold(E))_z = 1 / s (partial (omega s^2)) / (partial s) = 2 omega $
  で、第2節の結果と一致します。
]

#part[ラプラシアン]

#step(3, [勾配の発散として作る])[
  第5節の勾配の成分を、発散の式の $E_i$ に入れます。
  $ E_i = 1 / h_i (partial f) / (partial u_i), quad h_j h_k E_i = (h_j h_k) / h_i (partial f) / (partial u_i) $
  なので、次の式が得られます。
]

#theorem(title: [定理　曲線座標のラプラシアン])[
  $ nabla^2 f = 1 / (h_1 h_2 h_3) ((partial) / (partial u_1) ((h_2 h_3) / h_1 (partial f) / (partial u_1)) + (partial) / (partial u_2) ((h_3 h_1) / h_2 (partial f) / (partial u_2)) + (partial) / (partial u_3) ((h_1 h_2) / h_3 (partial f) / (partial u_3))) $
  球座標と円筒座標では、次のようになります。
  $ nabla^2 f = 1 / r^2 (partial) / (partial r) (r^2 (partial f) / (partial r)) + 1 / (r^2 sin theta) (partial) / (partial theta) (sin theta (partial f) / (partial theta)) + 1 / (r^2 sin^2 theta) (partial^2 f) / (partial phi^2) $
  $ nabla^2 f = 1 / s (partial) / (partial s) (s (partial f) / (partial s)) + 1 / s^2 (partial^2 f) / (partial phi^2) + (partial^2 f) / (partial z^2) $
]

#readeq[
  - #strong[意味]：勾配の発散で、$f$ とまわりの平均との差を測ります（第15巻第8節）。
  - #strong[符号]：正なら、その点の $f$ はまわりの平均より低くなっています。
  - #strong[単位]：$f$ の単位 $div$ m² です。角の項は $r^2$ や $s^2$ で割ってそろいます。
  - #strong[確かめ]：直交座標では $h_1 = h_2 = h_3 = 1$ で、2階の偏微分の和に戻ります。
]

#example("read-11",title: [球座標でラプラシアンを計算する])[
  $f = 1 \/ r$ は角によらないので、1つめの項だけが残ります。
  $ r^2 (partial f) / (partial r) = r^2 times (-1 / r^2) = -1, quad nabla^2 (1 / r) = 1 / r^2 (partial (-1)) / (partial r) = 0 quad (r != 0) $
  です。第15巻第8節の、直交座標で何度も微分した計算より、ずっと短く済みます。

  $f = z = r cos theta$ では、角の項も残ります。1つめの項と2つめの項は
  $ 1 / r^2 (partial (r^2 cos theta)) / (partial r) = (2 cos theta) / r, quad 1 / (r^2 sin theta) (partial) / (partial theta) (sin theta times (-r sin theta)) = -(2 cos theta) / r $
  で、合わせて $nabla^2 z = 0$ です。直交座標の結果（$z$ の2階微分は0）と一致します。
]

#misread[
  「球座標のラプラシアンは、$r$、$theta$、$phi$ での2階の偏微分の和」は誤りです。単位をそろえるスケール因子と、面の広さの因子が入ります。

  $f = 1 \/ r$ では、$r$ での2階微分は $2 \/ r^3$ ですが、正しいラプラシアンは0です。動径の項を展開すると
  $ 1 / r^2 (partial) / (partial r) (r^2 (partial f) / (partial r)) = (partial^2 f) / (partial r^2) + 2 / r (partial f) / (partial r) $
  で、2つめの項が、外ほど面が広がる効果を表します。
]

#stuck[
  #qa(
    [回転の式では、$h_1 E_1$ のようにスケール因子を1つだけ微分の中に入れました。発散の式では $h_2 h_3 E_1$ のように2つでした。なぜ違うのですか。],
    [足し合わせるものが違うからです。回転は辺に沿った線積分なので、$E_1$ にかかるのは辺の長さ $h_1 Delta u_1$ の因子 $h_1$ だけです。発散は面を通る流束なので、$E_1$ にかかるのは面積 $h_2 h_3 Delta u_2 Delta u_3$ の因子 $h_2 h_3$ です。どちらも、場所で変わる因子を場の成分といっしょにしてから、向かい合う辺や面の差をとります。],
  )
]

#summary[曲線座標の回転は、$h_i E_i$ の差を、道の面積 $h_j h_k$ で割ったものです。\ ラプラシアンは勾配の発散で、$r != 0$ での $nabla^2 (1 \/ r) = 0$ も1行で示せます。]

#exercise("E6-0", [軸で式が使えないとき],kind:[例題])[
円筒座標で $s>0$ のとき $f=s^2 sin(2phi)$ とし、軸上では $f=0$ とします。ラプラシアンを円筒座標で求め、軸上での値も調べてください。$f$ は $z$ によりません。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  回転の式を使って、次の場の回転を求めなさい（$a$、$omega$ は正の定数、$s>0$ とします）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(E) = s^n hat(bold(phi))$。回転が0になる $n$ を答えなさい。],
    [(2)　管の中の流れのように、軸の近くほど速い流れ $bold(E) = (a^2 - s^2) bold(e)_z$（$s < a$）。],
    [(3)　(2) の流れに浮かべた小さな羽根車は、軸をどの向きに向けるといちばん速く回り、どちら向きに回りますか。第2節の考え方で答えなさい。],
    [(4)　球座標で、$bold(E) = omega r sin theta thin hat(bold(phi))$（剛体の速度の場）の回転を求めなさい。],
  )
]

#exercise("s6.2", [6.2])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$r>0$ で、球座標のラプラシアンの式から$nabla^2 r^n = n (n + 1) r^(n - 2)$ を示しなさい。],
    [(2)　$nabla^2 r^2$ を、直交座標でも計算し、(1) と一致することを確かめなさい。],
    [(3)　$r != 0$ で $nabla^2 r^n = 0$ となる $n$ をすべて求めなさい。],
  )
]

#exercise("s6.3", [6.3])[
  円筒座標のラプラシアンの式を使います。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$s != 0$ で $nabla^2 ln s = 0$ を示しなさい。],
    [(2)　$s>0$ で、$n$ を正の整数として、$nabla^2 (s^n cos n phi) = 0$ を示しなさい。],
    [(3)　$n = 2$ のとき、$s^2 cos 2 phi$ を $x$、$y$ で書き、直交座標でも確かめなさい。],
  )
]

#deepdive[
  球座標のラプラシアンの $theta$ と $phi$ の項（角の部分）は、量子力学では角運動量の2乗と結びつき、原子の電子の状態を分類する道具になります（第41巻第4節「軌道角運動量の固有関数」）。

  電磁気学では、同じ部分から、多重極の展開に使う関数が出てきます（第26巻第7節「ルジャンドル多項式」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([曲線座標の回転を導き、円筒座標と球座標で書ける], [ステップ1、図6.1、定理「曲線座標の回転」、式を読む、確認問題6.1]),
  ([曲線座標のラプラシアンを導き、球座標と円筒座標で書ける], [ステップ3、定理「曲線座標のラプラシアン」、よくある誤解、手が止まりやすいところ]),
  ([いろいろな場の回転とラプラシアンを曲線座標で計算し、直交座標と比べられる], [ステップ2、#study-ref("read-11")[解説例「球座標でラプラシアンを計算する」]、確認問題6.1〜6.3]),
)

#nextsec([第7節　ベクトル解析の公式])[
  勾配・発散・回転を組み合わせた式には、よく使う公式がいくつもあります。次の節では、それらをまとめて導き、最後に、場が湧き出しと渦から組み立てられること（ヘルムホルツの定理）を示します。
]
]
