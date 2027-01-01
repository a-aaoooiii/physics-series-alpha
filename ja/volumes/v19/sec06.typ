#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1(a)：閉じた面 S の中に電流の位置 r' がある場合。r' を中心とする小さな球を除いた部分では、発散が0の場の流束は0。
// 小さな球の上では G は法線と平行（r' から放射状）。
#let fig61a = cetz.canvas(length: 1.0cm, {
  import cetz.draw: *
  catmull((-1.7, -0.2), (-0.9, -1.05), (0.6, -0.95), (1.75, -0.35), (1.55, 0.85), (0.2, 1.2), (-1.3, 0.95), close: true, tension: 0.5, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  content((1.55, 1.0), anchor: "south-west", lab(size: 8pt)[$S$])
  let p = (-0.2, 0.05)
  circle(p, radius: 0.42, fill: white, stroke: (paint: c.blue, thickness: 0.7pt, dash: "dashed"))
  for k in range(8) {
    let a = k * 45deg + 22.5deg
    arr((p.at(0) + 0.1 * calc.cos(a), p.at(1) + 0.1 * calc.sin(a)), (p.at(0) + 0.36 * calc.cos(a), p.at(1) + 0.36 * calc.sin(a)), color: c.green, w: 0.6pt, s: 0.45)
  }
  circle(p, radius: 0.04, fill: c.orange, stroke: none)
  content((p.at(0) + 0.02, p.at(1) - 0.53), anchor: "north", lab(size: 8pt, fill: c.blue)[小さな球])
  // 外向きの法線
  arr((1.75, -0.35), (2.3, -0.5), color: c.sub, w: 0.6pt)
  content((2.32, -0.5), anchor: "west", lab(size: 8pt)[$hat(bold(n))$])
  content((p.at(0) + 0.42, p.at(1) + 0.32), anchor: "south-west", lab(size: 8pt, fill: c.green)[$bold(G)$])
})
// 図6.1(b)：円電流の軸の近くの、小さな円筒（半径 s、高さ Δz）。上の面から出る流束は、下の面から入る流束より小さく、差は側面から出る。
#let fig61b = cetz.canvas(length: 1.0cm, {
  import cetz.draw: *
  let s = 0.55
  let h = 0.9
  line((0, -1.2), (0, 1.55), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((0.08, 1.52), anchor: "west", lab(size: 8pt)[$z$])
  rect((-s, 0), (s, h), fill: c.blue.lighten(88%), stroke: (paint: c.blue, thickness: 0.7pt))
  // 下の面から入る（長い）、上の面から出る（短い）
  for x in (-0.3, 0.3) {
    arr((x, -0.75), (x, -0.05), color: c.green, w: 0.8pt)
    arr((x, h + 0.05), (x, h + 0.5), color: c.green, w: 0.8pt)
  }
  // 側面から外へ
  arr((s + 0.04, h / 2), (s + 0.45, h / 2 + 0.06), color: c.green, w: 0.8pt)
  arr((-s - 0.04, h / 2), (-s - 0.45, h / 2 + 0.06), color: c.green, w: 0.8pt)
  content((s + 0.5, h / 2 + 0.06), anchor: "west", lab(size: 8pt, fill: c.green)[$B_s$])
  content((0.42, -0.42), anchor: "west", lab(size: 8pt, fill: c.green)[$B_z (z)$])
  content((0.42, h + 0.3), anchor: "west", lab(size: 8pt, fill: c.green)[$B_z (z + Delta z)$])
  line((0, h - 0.2), (s, h - 0.2), stroke: (paint: c.sub, thickness: 0.4pt))
  content((s / 2, h - 0.26), anchor: "north", lab(size: 8pt)[$s$])
  content((-s - 0.08, h / 2 - 0.2), anchor: "east", lab(size: 8pt)[$Delta z$])
})

#opener(no: 6, title: [磁場の発散], subtitle: [磁場には湧き出しがない])

#goals(time: [60〜80分],
  [ビオ-サバールの法則とベクトル解析の公式から、#strong[磁場の発散が0]（$op("div") bold(B) = 0$）であることを導ける],
  [閉じた面を通る磁場の流束がいつも0であることを、電流が面の中にある場合も含めて説明できる],
  [流束が0であることを使って、円電流の軸の近くの、軸に垂直な成分を求められる],
)

#prereq[第4節（ビオ-サバールの法則）、第15巻第1・3・4・7節（勾配、発散、ガウスの定理、点を除く方法）、第16巻第4・7節（勾配の回転、外積の発散）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

静電場では、ガウスの法則の微分形 $op("div") bold(E) = rho \/ epsilon_0$ が、「電荷が電場の湧き出し口である」ことを表していました（第17巻第6節）。

磁場にも、同じように湧き出し口があるでしょうか。磁石には N 極と S 極がありますが、磁石を2つに割ると、それぞれがまた N 極と S 極をもつ磁石になり、N 極だけの磁石はできません。

この節では、ビオ-サバールの法則から、磁場の発散がいつも0であることを示します。この性質は、電場のガウスの法則と対になる、磁場の基本の性質です。

#recall(src: [第15巻第1・3・4・7節、第16巻第4・7節])[
  - 勾配（第15巻第1節）：$nabla (1 \/ r) = -hat(bold(r)) \/ r^2 = -bold(r) \/ r^3$ です。$bold(r)$ を $bold(r) - bold(r)'$ にずらすと、$nabla (1 \/ abs(bold(r) - bold(r)')) = -(bold(r) - bold(r)') \/ abs(bold(r) - bold(r)')^3$ です（$nabla$ は $bold(r)$ での微分）。
  - 発散（第15巻第3節）：点のまわりの小さな閉じた面から出ていく流束は、ほぼ「発散 $times$ 中の体積」です。発散は、流束 ÷ 体積の、面を縮めた極限です。
  - ガウスの定理（第15巻第4節）：$integral.surf_S (bold(E) dot hat(bold(n))) dif S = integral_V op("div") bold(E) dif V$ です。場が中の1点でなめらかでないときは、その点を中心とする小さな球を除いた部分に定理を使います（第15巻第7節）。
  - ベクトル解析の公式（第16巻第4・7節）：勾配の回転は $op("rot") (nabla f) = bold(0)$ で、外積の発散は
    $ op("div") (bold(E) times bold(F)) = bold(F) dot op("rot") bold(E) - bold(E) dot op("rot") bold(F) $
    です。
]

#part[磁場の発散]

#step(1, [ビオ-サバールの法則を、勾配で書き直す])[
  ビオ-サバールの法則（第4節）を、電流が体積に広がった形で書き、
  $ bold(G)(bold(r), bold(r)') = (bold(r) - bold(r)') / abs(bold(r) - bold(r)')^3 = -nabla 1 / abs(bold(r) - bold(r)') $
  とおきます（2つめの等号は「思い出そう」の勾配の式）。すると
  $ bold(B)(bold(r)) = mu_0 / (4 pi) integral bold(J)(bold(r)') times bold(G)(bold(r), bold(r)') dif V' $
  です。$bold(G)$ は、点 $bold(r)'$ から放射状に外を向き、大きさが距離の2乗に反比例する場で、$bold(r) = bold(r)'$ の1点だけでなめらかではありません。
]

#step(2, [被積分関数の発散は0])[
  $op("div") bold(B)$ は、$bold(r)$ についての微分です。積分は $bold(r)'$ についての和なので、発散を積分記号の中に入れ、$bold(J)(bold(r)') times bold(G)$ の発散を調べます。外積の発散の公式から
  $ op("div") (bold(J)(bold(r)') times bold(G)) = bold(G) dot op("rot") bold(J)(bold(r)') - bold(J)(bold(r)') dot op("rot") bold(G) $
  です。$bold(J)(bold(r)')$ は $bold(r)$ によらない定数のベクトルなので、$bold(r)$ で微分した回転は $bold(0)$ です。$bold(G)$ は勾配なので、$op("rot") bold(G) = -op("rot") (nabla (1 \/ abs(bold(r) - bold(r)'))) = bold(0)$ です。

  したがって、$bold(r) != bold(r)'$ では
  $ op("div") (bold(J)(bold(r)') times bold(G)) = 0 $
  です。調べる点 $bold(r)$ が電流の外にあれば、積分のどこにも $bold(r) = bold(r)'$ の点がないので、$op("div") bold(B) = 0$ です。
]

#step(3, [電流の中の点も含めて、閉じた面の流束で示す])[
  電流の中の点では、積分の中に $bold(r) = bold(r)'$ の点が入るので、ステップ2だけでは足りません。そこで、閉じた面 $S$ を通る流束を、直接計算します。面の上の点では
  $ bold(B) dot hat(bold(n)) = mu_0 / (4 pi) integral (bold(J) times bold(G)) dot hat(bold(n)) dif V' = mu_0 / (4 pi) integral bold(J) dot (bold(G) times hat(bold(n))) dif V' $
  です。2つめの等号は、スカラー三重積の入れかえ $(bold(a) times bold(b)) dot bold(c) = bold(a) dot (bold(b) times bold(c))$ です。$bold(J)(bold(r)')$ は面の上の点によらないので、面積分を先に行うと
  $ integral.surf_S (bold(B) dot hat(bold(n))) dif S = mu_0 / (4 pi) integral bold(J)(bold(r)') dot (integral.surf_S bold(G) times hat(bold(n)) dif S) dif V' $
  です。かっこの中の面積分の $x$ 成分は、$(bold(G) times hat(bold(n)))_x = (bold(e)_x times bold(G)) dot hat(bold(n))$ なので、場 $bold(e)_x times bold(G)$ の流束です。この場の発散は、ステップ2と同じ計算で、$bold(r) != bold(r)'$ では0です。

  - $bold(r)'$ が $S$ の外にあるとき：ガウスの定理から、流束は0です。
  - $bold(r)'$ が $S$ の中にあるとき：$bold(r)'$ を中心とする小さな球を除いた部分にガウスの定理を使うと、$S$ を通る流束は、小さな球面を（外向きに）通る流束に等しくなります（図6.1(a)）。球面の上では $bold(G)$ は法線と平行なので、$(bold(e)_x times bold(G)) dot hat(bold(n)) = bold(e)_x dot (bold(G) times hat(bold(n))) = 0$ で、流束は0です。

  $y$、$z$ 成分も同じなので、かっこの中はいつも $bold(0)$ で、どんな閉じた面でも、磁場の流束は0です。

  発散は、小さな閉じた面の流束を体積で割った極限なので、電流の中の点でも $op("div") bold(B) = 0$ です。
]

#theorem(title: [定理　磁場の発散は0])[
  定常電流がつくる磁場は、どの点でも
  $ op("div") bold(B) = 0 $
  を満たします。積分の形で書くと、どんな閉じた面 $S$ についても
  $ integral.surf_S (bold(B) dot hat(bold(n))) dif S = 0 $
  です。
]

#readeq[
  - #strong[意味]：磁場には湧き出し口も吸いこみ口もありません。閉じた面に入る磁場の流束と、出る流束は、いつも等しくなります。
  - #strong[比べる]：電場では $op("div") bold(E) = rho \/ epsilon_0$ で、電荷が湧き出し口でした。磁場の式の右辺が0なのは、電荷にあたる「磁荷」がないことを表しています。
  - #strong[流線]：磁場の流線は、磁場が0でない点で始まったり終わったりしません（磁場が0の点には、流線が集まることがあります）。円電流やソレノイドの流線（第5節）は閉じていました（閉じずに、ある面の上をどこまでも回り続ける流線もあります）。
]

#zu("6.1", {
  set text(size: 9pt)
  grid(columns: 2, column-gutter: 14mm, row-gutter: 5pt, align: center + bottom,
    fig61a, fig61b,
    [(a) 面の中に $bold(r)'$ があるとき], [(b) 軸の近くの小さな円筒],
  )
}, [(a) 閉じた面 $S$ の中に電流の位置 $bold(r)'$（橙の点）があるときは、$bold(r)'$ を中心とする小さな球を除いて考える。球面の上では $bold(G)$（緑）は法線と平行。(b) 円電流の軸を軸とする、半径 $s$、高さ $Delta z$ の小さな円筒。上の面から出る流束が下の面から入る流束より小さいと、その差が側面から外へ出る。])

#part[流束が0であることを使う]

#example("read-11",title: [円電流の軸の近くの磁場])[
  第5節では、円電流の軸の上の磁場 $B_z (z) = mu_0 I R^2 \/ (2 (R^2 + z^2)^(3\/2))$ だけを求めました。軸から少し離れた点の、軸に垂直な成分 $B_s$（軸から遠ざかる向きを正）を、閉じた面の流束が0であることから求めます。

  軸を軸とする、半径 $s$（小さい）、高さ $Delta z$ の円筒をとります（図6.1(b)）。$s$ が小さいので、上下の面の上では $B_z$ を軸の上の値とみなせます。

  側面の上では、軸のまわりの対称性から、$B_s$ はどこも同じ値です。外向きの流束の合計は
  $ B_z (z + Delta z) pi s^2 - B_z (z) pi s^2 + B_s times 2 pi s Delta z = 0 $
  です。$Delta z$ で割って $Delta z -> 0$ とすると、$s$ について1次の近似で
  $ B_s approx -s / 2 (dif B_z) / (dif z) $
  です。円電流では $upright(d) B_z \/ upright(d) z = -3 mu_0 I R^2 z \/ (2 (R^2 + z^2)^(5\/2))$ なので
  $ B_s approx (3 mu_0 I R^2 s z) / (4 (R^2 + z^2)^(5\/2)) $
  です。$z > 0$ では $B_s > 0$ で、円の上側では流線が軸から広がっていき、図5.1(b) と合っています。

  軸の上の磁場が弱まっていくところでは、そのぶんの流束が横へ逃げていくのです。
]

#misread[
  「磁石の磁場の流線は、N 極から出て S 極に入って終わる」は誤りです。磁石の外では N 極から S 極へ向かいますが、流線は磁石の中を S 極から N 極へ通り抜けて、つながっています。

  終わる点はありません。磁石の磁場のもとは、中の原子がもつ小さな磁石のはたらきで、第10節の小さな円電流と同じ形の磁場をつくります。
]

#stuck[
  #qa(
    [ステップ3で、小さな球を除く必要があるのはなぜですか。ステップ2で、発散は0だとわかっています。],
    [ステップ2の計算は、$bold(G)$ がなめらかな $bold(r) != bold(r)'$ の点でしか使えません。$bold(r) = bold(r)'$ では $bold(G)$ が無限大になり、発散が定義できないからです。実際、$bold(G)$ そのものも、$bold(r) != bold(r)'$ では発散が0なのに、$bold(r)'$ を囲む面の流束は $4 pi$ です（第15巻第7節の逆2乗の場）。だから、1点を除いた計算だけでは、その点を囲む面の流束が0とは言えません。$bold(e)_x times bold(G)$ の場合は、小さな球面の流束を直接計算して0とわかるので、どんな面の流束も0と言えます。],
  )
]

#summary[ビオ-サバールの法則から、磁場の発散は0で、閉じた面の流束はいつも0です。\ 磁場の流線は、磁場が0でない点で始まったり終わったりしません。]

#part[確認問題]

#exercise("s6.1", [6.1])[
  $c != 0$ は定数です。(e) だけは原点を除きます。次の場のうち、磁場になりうるもの（発散が0のもの）をすべて選びなさい。
  #grid(columns: (1fr, 1fr), row-gutter: 10pt,
    [(a)　$c (x, y, -2 z)$], [(b)　$c (y, -x, 0)$],
    [(c)　$c (x, y, z)$], [(d)　$c (y z, z x, x y)$],
    [(e)　$bold(k) times bold(r) \/ r^3$（$bold(k)$ は定数のベクトル）], [],
  )
]

#exercise("s6.2", [6.2])[
  場 $bold(B) = c (x, y, -2 z)$ と、$z$ 軸を軸とする半径 $a$、$0 <= z <= h$ の円筒の閉じた面を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　側面、上の面、下の面を外向きに通る流束を、それぞれ求めなさい。],
    [(2)　3つの和が0になることを確かめなさい。],
    [(3)　円筒の中を電流が通るときも、3つの和は0です。なぜそう言えるのかを、ステップ3の小さな球を使って説明しなさい。],
  )
]

#exercise("s6.3", [6.3])[
  長いソレノイド（半径 $R$、長さあたりの巻き数 $n$、電流 $I>0$）が $z <= 0$ の部分にあり、端が $z = 0$ にあります。

  第5節から、軸の上の磁場は $B_z (z) = (mu_0 n I \/ 2)(1 - z \/ sqrt(R^2 + z^2))$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　軸からの距離 $s$ が $R$ に比べて小さいとき、$B_s$ を $s$ の1次まで求めなさい。],
    [(2)　端の面（$z = 0$）での $B_s$ を、$mu_0 n I$ を使って表しなさい。流線はどちらへ曲がりますか。],
  )
]

#deepdive[
  磁荷（磁気単極子、magnetic monopole）があれば、$op("div") bold(B)$ はその密度に比例するはずです。

  1931年にディラックは、磁気単極子が1つでもあれば、電荷の大きさがとびとびの値になることの説明になると示しました。

  素粒子の理論の中にも、磁気単極子がありうるとするものがあります。しかし、これまでの探索では見つかっていません。

  $op("div") bold(B) = 0$ は、時間とともに変わる場でも成り立ち、マクスウェル方程式の1つになります（第21巻）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ビオ-サバールの法則から、磁場の発散が0であることを導ける], [ステップ1・2、定理、確認問題6.1]),
  ([閉じた面の流束が、電流が中にあっても0であることを説明できる], [ステップ3、図6.1(a)、手が止まりやすいところ、確認問題6.2]),
  ([流束が0であることから、軸の近くの磁場を求められる], [#study-ref("read-11")[解説例「円電流の軸の近くの磁場」]、図6.1(b)、よくある誤解、確認問題6.3]),
)

#nextsec([第7節　アンペールの法則])[
  次の節では、磁場の回転を調べます。磁場の回転は電流密度に比例する（アンペールの法則）ことを、ビオ-サバールの法則から導きます。
]
]
