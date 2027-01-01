#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図9.1：z 軸のまわりに角速度 ω で回る物体。軸から距離 s の小さな部分は、半径 s の円を速さ sω で回る
#let fig91 = cetz.canvas(length: 1.05cm, {
  import cetz.draw: *
  let P3(x, y, z) = (y - 0.5 * x, z - 0.35 * x)
  // 物体（なめらかな輪郭）
  catmull((-1.9, 0.3), (-0.6, -0.45), (1.2, -0.3), (2.0, 0.9), (1.6, 2.3), (0.2, 2.75), (-1.7, 1.95), close: true, tension: 0.5, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.7pt))
  // 回転軸
  line(P3(0, 0, -0.6), P3(0, 0, 3.3), stroke: (paint: c.ink, thickness: 0.8pt), mark: (end: "stealth", fill: c.ink, scale: 0.45))
  content(P3(0, 0, 3.35), anchor: "south", lab(size: 8.5pt)[$z$（回転軸）])
  // 小さな部分が描く円（高さ 1.4、半径 s = 1.3）
  let s = 1.3
  let h = 1.4
  line(..range(73).map(i => P3(s * calc.cos(5deg * i), s * calc.sin(5deg * i), h)), close: true, stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
  let ph = -30deg
  let Pm = P3(s * calc.cos(ph), s * calc.sin(ph), h)
  let Ax = P3(0, 0, h)
  line(Ax, Pm, stroke: (paint: c.orange, thickness: 1.1pt))
  content(((Ax.at(0) + Pm.at(0)) / 2, (Ax.at(1) + Pm.at(1)) / 2 + 0.06), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$s$])
  // 速度（円の接線の向き）
  let tx = -calc.sin(ph)
  let ty = calc.cos(ph)
  let Q = P3(s * calc.cos(ph) + 1.0 * tx, s * calc.sin(ph) + 1.0 * ty, h)
  line(Pm, Q, stroke: (paint: c.red, thickness: 1.2pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  content((Q.at(0) + 0.05, Q.at(1) - 0.12), anchor: "north-east", lab(size: 8.5pt, fill: c.red)[$v = s omega$])
  rect((Pm.at(0) - 0.09, Pm.at(1) - 0.09), (Pm.at(0) + 0.09, Pm.at(1) + 0.09), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  content((Pm.at(0) - 0.14, Pm.at(1) - 0.1), anchor: "east", lab(size: 8pt, fill: c.orange)[$Delta m$])
  // 回る向き
  let arr = range(9).map(i => P3(0.45 * calc.cos(-90deg + 30deg * i), 0.45 * calc.sin(-90deg + 30deg * i), 3.0))
  line(..arr, stroke: (paint: c.ink, thickness: 0.7pt), mark: (end: "stealth", fill: c.ink, scale: 0.4))
  content((0.62, 3.08), anchor: "west", lab(size: 8.5pt)[$omega$])
})

// 図9.2：平行軸の定理（軸の向きから見た図）。重心 G を通る軸と、そこから d 離れた平行な軸 A
#let fig92 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  catmull((-1.6, -0.6), (0.2, -1.2), (1.8, -0.5), (1.9, 0.9), (0.4, 1.5), (-1.4, 1.0), close: true, tension: 0.5, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  let G = (0.15, 0.1)
  let A = (2.9, 1.3)
  // G を原点とする座標軸
  line((G.at(0) - 0.4, G.at(1)), (G.at(0) + 3.4, G.at(1)), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((G.at(0), G.at(1) - 0.4), (G.at(0), G.at(1) + 2.0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((G.at(0) + 3.45, G.at(1)), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((G.at(0), G.at(1) + 2.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  line(G, A, stroke: (paint: c.green, thickness: 1.1pt))
  content(((G.at(0) + A.at(0)) / 2 + 0.05, (G.at(1) + A.at(1)) / 2 + 0.08), anchor: "south-east", lab(size: 8.5pt, fill: c.green)[$d$])
  circle(G, radius: 0.08, fill: c.red, stroke: none)
  content((G.at(0) - 0.1, G.at(1) - 0.08), anchor: "north-east", lab(size: 8.5pt, fill: c.red)[G])
  circle(A, radius: 0.08, fill: c.blue, stroke: none)
  content((A.at(0) + 0.12, A.at(1)), anchor: "west", lab(size: 8.5pt, fill: c.blue)[A$(a, b)$])
  let P = (-0.8, 0.7)
  rect((P.at(0) - 0.08, P.at(1) - 0.08), (P.at(0) + 0.08, P.at(1) + 0.08), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  content((P.at(0), P.at(1) + 0.12), anchor: "south", lab(size: 8pt, fill: c.orange)[$(x, y)$])
  line(P, A, stroke: (paint: c.orange, thickness: 0.6pt, dash: "dashed"))
  line(P, G, stroke: (paint: c.orange, thickness: 0.6pt, dash: "dashed"))
})

#opener(no: 9, title: [慣性モーメント], subtitle: [回る物体のエネルギーと、質量の分布の広がり])

#goals(time: [80〜100分],
  [軸のまわりに回る物体の#strong[回転の運動エネルギー]が $(1 \/ 2) I omega^2$ になることを導き、#strong[慣性モーメント] $I$ の意味を説明できる],
  [棒・円板・球などの慣性モーメントを、体積積分（棒では1変数、板では面積の積分）で計算できる],
  [#strong[平行軸の定理]を導き、重心を通らない軸のまわりの慣性モーメントを求められる],
)

#prereq[第8節（密度、連続体の重心）、第6・7節（極座標の面積要素、円筒座標・球座標と体積要素）、第4節（等速円運動する質点の角運動量）、第4巻第4節（角速度）、第1巻第9節（運動エネルギー）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

同じ質量の2つの円板でも、質量が縁のほうに集まった円板（車の輪のような形）は、まん中に集まった円板よりも、回すのに大きなエネルギーが要ります。

回っている物体の運動エネルギーは、質量だけでは決まらず、質量が回転軸からどれだけ離れて分布しているかで決まります。

この節では、形の変わらない物体が軸のまわりに回るときの運動エネルギーを計算し、その中に現れる「質量の分布の広がり」を表す量（慣性モーメント）を定義します。

慣性モーメントは、第8節の重心と同じように、体積積分で計算できます。

#recall(src: [第4・6・7・8節、第4巻第4節、第1巻第9節])[
  - 角速度と等速円運動（第4巻第4節）：半径 $s$ の円を角速度 $omega$ で回る点の速さは $v = s omega$ です。
  - 運動エネルギー（第1巻第9節）：質量 $m$、速さ $v$ なら $(1 \/ 2) m v^2$ です。
  - 円運動の角運動量（第4節）：半径 $s$ の円を角速度 $omega$ で回る質点の、円の中心のまわりの角運動量の大きさは $m s^2 omega$ です。
  - 面積要素（第6節）：平面の極座標 $(r, phi)$ では $r dif r dif phi$ です。
  - 体積要素（第7節）：円筒座標で $s dif s dif phi dif z$、球座標で $r^2 sin theta dif r dif theta dif phi$ です。球座標では、$z$ 軸からの距離は $s = r sin theta$ です。
  - 密度と重心（第8節）：質量は $M = integral.triple rho dif V$、重心は $bold(R) = (1 \/ M) integral.triple rho bold(r) dif V$ です。
]

#part[回転の運動エネルギー]

#step(1, [回る物体を小さな部分に分ける])[
  形の変わらない物体が、止まった $z$ 軸のまわりに角速度 $omega$ で回るとします。物体を小さな部分に分けると、$i$ 番目の部分（質量 $Delta m_i$）は、軸からの距離 $s_i$ を半径とする円の上を、速さ $v_i = s_i omega$ で回ります（図9.1）。

  形が変わらないので、どの部分も同じ角速度 $omega$ で回ります。運動エネルギーの和は
  $ K = sum_i 1 / 2 Delta m_i (s_i omega)^2 = 1 / 2 (sum_i Delta m_i s_i^2) omega^2 $
  です。かっこの中は、物体の質量の分布（どこにどれだけの質量があるか）と軸だけで決まり、回る速さによりません。
]

#zu("9.1", fig91, [$z$ 軸のまわりに角速度 $omega$ で回る物体。軸から距離 $s$ の小さな部分（質量 $Delta m$）は、半径 $s$ の円（破線）の上を速さ $v = s omega$ で回る。])

#definition(title: [定義　慣性モーメント])[
  回転軸からの距離を $s$ として
  $ I = sum_i m_i s_i^2 quad "（質点の集まり）", quad I = integral.triple_V rho s^2 dif V quad "（連続体）" $
  を、その軸のまわりの#strong[慣性モーメント]（moment of inertia）と呼びます。単位は $"kg" dot "m"^2$ です。軸を変えると、値が変わります。
]

#definition(title: [定義　回転の運動エネルギー])[
  軸のまわりに角速度 $omega$ で回る、形の変わらない物体の運動エネルギー
  $ K = 1 / 2 I omega^2 $
  を、#strong[回転の運動エネルギー]（rotational kinetic energy）と呼びます。
]

#readeq[
  - #strong[意味]：直線運動の $(1 \/ 2) m v^2$ で、質量 $m$ が慣性モーメント $I$ に、速さ $v$ が角速度 $omega$ に置きかわった形です。同じ $omega$ でも、質量が軸から遠くに分布しているほど $I$ が大きく、運動エネルギーは大きくなります。
  - #strong[符号]：$I > 0$、$omega^2 >= 0$ なので $K >= 0$ です。回る向きを逆にしても（$omega -> -omega$）、$K$ は変わりません。
  - #strong[単位]：$"kg" dot "m"^2 times ("rad/s")^2$ で、rad は単位のない数なので $"kg" dot "m"^2"/s"^2 = "J"$ です。
  - #strong[確かめ]：半径 $R$ の細い輪（質量 $M$）を軸のまわりに回すと、どの部分も $s = R$ なので $I = M R^2$ で、$K = (1 \/ 2) M R^2 omega^2 = (1 \/ 2) M (R omega)^2$ です。どの部分も速さ $R omega$ で動くので、質点の運動エネルギーと同じになります。
]

各部分の角運動量を、軸の上の1点 O のまわりで考えます。O から見た位置は、その部分が回る円の中心から見た位置に、$z$ 軸に平行なベクトルを足したものです。

足した分と運動量の外積は $z$ 軸に垂直なので、角運動量の $z$ 成分は、円の中心のまわりと同じ $Delta m_i s_i^2 omega$ です（第4節の円運動の式）。

足し合わせると $L_z = I omega$ で、慣性モーメントは、軸の向きの角運動量（回る勢い）も決めています。

#part[慣性モーメントの計算]

#example("read-26",title: [一様な細い棒])[
  長さ $L$、質量 $M$ の一様な細い棒を考えます。線密度は $lambda = M \/ L$ です。棒のまん中を通り、棒に垂直な軸のまわりでは、棒に沿って $-L \/ 2 <= x <= L \/ 2$ ととると、軸からの距離は $|x|$ なので
  $ I = integral_(-L \/ 2)^(L \/ 2) lambda x^2 dif x = M / L [x^3 / 3]_(-L \/ 2)^(L \/ 2) = M / L times L^3 / 12 = 1 / 12 M L^2 $
  です。
]

#example("read-27",title: [一様な円板])[
  半径 $R$、質量 $M$ の一様な薄い円板の、中心を通り板に垂直な軸のまわりの慣性モーメントを求めます。

  面密度は $sigma = M \/ (pi R^2)$ です。軸からの距離は極座標の $r$ で、面積要素 $r dif r dif phi$ をかけて積分すると
  $ I = integral_0^(2 pi) (integral_0^R sigma r^2 times r dif r) dif phi = sigma times R^4 / 4 times 2 pi = M / (pi R^2) times (pi R^4) / 2 = 1 / 2 M R^2 $
  です。同じ質量と半径の輪（$M R^2$）の半分です。円板では、質量の多くが軸に近いところにあるからです。

  厚さのある一様な円柱でも、どの高さの断面も同じ円板なので、軸のまわりの慣性モーメントは $(1 \/ 2) M R^2$ です。
]

#example("read-28",title: [一様な球])[
  半径 $R$、質量 $M$ の一様な球の、中心を通る軸（$z$ 軸）のまわりの慣性モーメントを求めます。

  密度は $rho = M \/ ((4 \/ 3) pi R^3)$ です。球座標で、軸からの距離は $s = r sin theta$ なので
  $ rho s^2 dif V = rho (r sin theta)^2 times r^2 sin theta dif r dif theta dif phi = rho r^4 sin^3 theta dif r dif theta dif phi $
  です。それぞれの変数だけの関数の積なので、第8節の#study-ref("read-24")[解説例「一様な半球の重心」]と同じように、積分を変数ごとに分けて書くと
  $ I =integral_0^(2 pi) dif phi integral_0^pi sin^3 theta dif theta integral_0^R rho r^4 dif r = 2 pi times 4 / 3 times (rho R^5) / 5 $
  です。$theta$ の積分は、置換積分（第1巻第6節）を使います。$u = cos theta$ とおくと $sin^3 theta dif theta = -(1 - u^2) dif u$ で、$theta$ が 0 から $pi$ まで動くとき、$u$ は 1 から $-1$ まで動きます。積分の上と下を入れかえるとマイナスが消えるので
  $ integral_0^pi sin^3 theta dif theta = integral_(-1)^1 (1 - u^2) dif u = 2 - 2 / 3 = 4 / 3 $
  です。$rho$ を入れると
  $ I = (8 pi) / 15 times (3 M) / (4 pi R^3) times R^5 = 2 / 5 M R^2 $
  です。
]

#example("read-29",title: [回る円板にたくわえられるエネルギー])[
  質量 100 kg、半径 0.50 m の一様な円板を考えます。この円板が、中心を通る軸のまわりに、角速度 300 rad/s で回っています（1秒に約48回転）。慣性モーメントは
  $ I = 1 / 2 times 100 times 0.50^2 = 12.5 "kg" dot "m"^2 $
  で、回転の運動エネルギーは
  $ K = 1 / 2 times 12.5 times 300^2 approx 5.6 times 10^5 "J" $
  です。このように、回る円板にエネルギーをたくわえ、必要なときに取り出すしくみが実際に使われています。
]

#part[平行軸の定理]

#step(2, [軸をずらすと、慣性モーメントはどう変わるか])[
  重心 G を原点にとり、回転軸を $z$ 軸に平行にとります（図9.2）。G を通る軸のまわりの慣性モーメントを $I_upright(G)$、点 $(a, b)$ を通る平行な軸 A のまわりの慣性モーメントを $I_upright(A)$ とします。

  点 $(x, y, z)$ の、軸 A からの距離の2乗は $(x - a)^2 + (y - b)^2$ なので
  $ I_upright(A) = integral.triple rho ((x - a)^2 + (y - b)^2) dif V $
  です。展開すると
  $ I_upright(A) = integral.triple rho (x^2 + y^2) dif V - 2 a integral.triple rho x dif V - 2 b integral.triple rho y dif V + (a^2 + b^2) integral.triple rho dif V $
  です。1つ目の項は $I_upright(G)$ です。G は重心で、原点にとったので、$integral.triple rho x dif V = M X = 0$、$integral.triple rho y dif V = 0$ で、2つ目と3つ目の項は0です。

  最後の項は、軸どうしの距離を $d = sqrt(a^2 + b^2)$ として $M d^2$ です。
]

#zu("9.2", fig92, [軸の向き（$z$ 軸の向き）から見た図。重心 G を通る軸と、そこから距離 $d$ 離れた平行な軸 A。小さな部分 $(x, y)$（橙）の、それぞれの軸からの距離（破線）を比べる。])

#theorem(title: [平行軸の定理])[
  質量 $M$ の物体の、ある軸のまわりの慣性モーメント $I$ は、それに平行で重心を通る軸のまわりの慣性モーメント $I_upright(G)$ と、2つの軸の距離 $d$ を使って
  $ I = I_upright(G) + M d^2 $
  です。これを#strong[平行軸の定理]（parallel axis theorem）と呼びます。
]

#readeq[
  - #strong[意味]：重心を通る軸のまわりの値に、全質量が重心に集まったとして軸 A のまわりに回すときの値 $M d^2$ を足したものです。
  - #strong[符号]：$M d^2 >= 0$ なので $I >= I_upright(G)$ です。平行な軸のうちで慣性モーメントがいちばん小さいのは、重心を通る軸です。
  - #strong[単位]：$M d^2$ の単位は $"kg" dot "m"^2$ で、慣性モーメントの単位とそろいます。
  - #strong[確かめ]：$d = 0$（軸 A が重心を通る）なら $I = I_upright(G)$ に戻ります。
]

#misread[
  「慣性モーメントは、物体の質量と形だけで決まる」は誤りです。同じ物体でも、軸の位置や向きを変えると値が変わります。

  たとえば一様な細い棒は、まん中を通る軸のまわりでは $(1 \/ 12) M L^2$ ですが、端を通る軸のまわりでは、平行軸の定理から $(1 \/ 12) M L^2 + M (L \/ 2)^2 = (1 \/ 3) M L^2$ で、4~倍です。

  慣性モーメントを書くときは、必ず「どの軸のまわりか」を添えます。
]

#stuck[
  #qa(
    [慣性モーメントの積分の $s$ と、原点からの距離 $r$ は、どう違うのですか。],
    [$s$ は回転軸からの距離で、原点からの距離 $r$ とは違います。回転軸が $z$ 軸なら $s^2 = x^2 + y^2$ で、$r^2 = x^2 + y^2 + z^2$ にある $z^2$ の項がありません。球座標で計算するときは $s = r sin theta$ と書きかえます。軸の上にある点は、どんなに原点から遠くても $s = 0$ で、その点の質量を変えても慣性モーメントは変わりません。],
  )
]

#summary[軸のまわりに回る物体の運動エネルギーは $(1 \/ 2) I omega^2$ で、$I = integral.triple rho s^2 dif V$ です。\ 平行軸の定理 $I = I_upright(G) + M d^2$ で、重心を通らない軸のまわりの値を求められます。]

#exercise("E9-0", [2つの輪を合わせる],kind:[例題])[
質量がそれぞれ $m$ の細い輪を同じ平面に同心に置きます。半径は $R$ と $2R$。中心を通り面に垂直な軸のまわりの慣性モーメントを求めましょう。全質量を平均半径の円周に集めた値と一致しますか。
]

#part[確認問題]

#exercise("s9.1", [9.1])[
  長さ $L$、質量 $M$ の一様な細い棒の、一方の端を通り棒に垂直な軸のまわりの慣性モーメントを考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　棒を $0 <= x <= L$ に置き、積分で直接求めなさい。],
    [(2)　平行軸の定理で求め、(1) と一致することを確かめなさい。],
    [(3)　ステップ2の展開で、軸が重心を通ることを使ったのはどこかを答えなさい。そのうえで、棒の端から $L \/ 4$ の点を通り棒に垂直な軸のまわりの慣性モーメントを求めなさい。],
  )
]

#exercise("s9.2", [9.2])[
  質量 $M$、半径 $R$ の一様な薄い球殻の、中心を通る軸のまわりの慣性モーメントを求めなさい。球面の小さな部分の面積は $R^2 sin theta Delta theta Delta phi$ です（確認問題8.4）。

  また、同じ質量と半径の、中身の詰まった一様な球と比べて、どちらが大きいかを答えなさい。
]

#exercise("s9.3", [9.3])[
  質量 2.0 kg、半径 0.10 m の一様な円板が、中心を通り板に垂直な軸のまわりに、角速度 50 rad/s で回っています。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　回転の運動エネルギーを求めなさい。],
    [(2)　円板の縁の点の速さで、同じ円板がまっすぐ進むときの運動エネルギーを求め、(1) の何倍かを答えなさい。],
  )
]

#exercise("s9.4", [9.4])[
  縦 $a$、横 $b$、質量 $M$ の一様な薄い長方形の板の、中心を通り板に垂直な軸のまわりの慣性モーメントが $M (a^2 + b^2) \/ 12$ であることを、重積分で示しなさい。
]

#deepdive[
  この節では、回転軸が止まっていて、物体がその軸のまわりに回る場合だけを考えました。回転の運動方程式（トルクが角速度をどう変えるか）は、第7巻第1節「固定軸のまわりの回転とつり合い」で扱います。

  そこでは、慣性モーメントが「回しにくさ」として、直線運動の質量と同じ役割をします。また、軸の向きが決まっていない一般の回転では、慣性モーメントは1つの数ではなく、向きごとの値をまとめた量（慣性テンソル）になります（第13巻第7節「慣性テンソル」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([回転の運動エネルギーを導き、慣性モーメントの意味を説明できる], [ステップ1、図9.1、慣性モーメントと回転の運動エネルギーの定義、式を読む、#study-ref("read-29")[解説例「回る円板にたくわえられるエネルギー」]、確認問題9.3]),
  ([棒・円板・球などの慣性モーメントを積分で計算できる], [#study-ref("read-26")[解説例「一様な細い棒」]、#study-ref("read-27")[解説例「一様な円板」]、#study-ref("read-28")[解説例「一様な球」]、手が止まりやすいところ、確認問題9.1(1)・9.2・9.4]),
  ([平行軸の定理を導き、重心を通らない軸のまわりの値を求められる], [ステップ2、図9.2、定理「平行軸の定理」、よくある誤解、確認問題9.1(2)(3)]),
)

#nextsec([第10節　重心運動と相対運動])[
  この節では、物体全体が1つの軸のまわりに回る運動を考えました。次の節では、質点系の運動を「重心の運動」と「重心から見た運動」に分けます。

  運動量・角運動量・運動エネルギーが、それぞれ2つの部分の和に分かれることを示し、この巻の保存則をまとめます。
]
]
