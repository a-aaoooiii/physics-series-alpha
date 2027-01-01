#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 立体の図は、fig63 と同じ斜めの投影 (x, y, z) ↦ (y − 0.5x, z − 0.35x)
#let P3(x, y, z) = (y - 0.5 * x, z - 0.35 * x)
#let axes3(L: 2.3, Lx: 2.6) = {
  import cetz.draw: *
  let st = (paint: c.ink, thickness: 0.6pt)
  line(P3(0, 0, 0), P3(Lx, 0, 0), stroke: st, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  line(P3(0, 0, 0), P3(0, L, 0), stroke: st, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  line(P3(0, 0, 0), P3(0, 0, L), stroke: st, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  content(P3(Lx + 0.1, 0, 0), anchor: "north-east", lab(size: 8.5pt)[$x$])
  content(P3(0, L + 0.08, 0), anchor: "west", lab(size: 8.5pt)[$y$])
  content(P3(0, 0, L + 0.08), anchor: "south", lab(size: 8.5pt)[$z$])
  content((-0.06, 0.05), anchor: "south-east", lab(size: 8pt)[O])
}

// 図7.1：円筒座標。P を xy 平面に下ろした点 Q を極座標 (s, φ) で表し、高さ z を足す
#let fig71 = cetz.canvas(length: 1.35cm, {
  import cetz.draw: *
  axes3()
  let s = 1.6
  let ph = 55deg
  let h = 1.4
  let Q = P3(s * calc.cos(ph), s * calc.sin(ph), 0)
  let P = P3(s * calc.cos(ph), s * calc.sin(ph), h)
  // 半径 s の円（z = 0 と z = h）
  for zz in (0, h) {
    line(..range(73).map(i => P3(s * calc.cos(5deg * i), s * calc.sin(5deg * i), zz)), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  }
  line((0, 0), Q, stroke: (paint: c.blue, thickness: 1.2pt))
  line(Q, P, stroke: (paint: c.green, thickness: 1.2pt))
  line(P3(0, 0, h), P, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line(..range(11).map(i => P3(0.55 * calc.cos(ph * i / 10), 0.55 * calc.sin(ph * i / 10), 0)), stroke: (paint: c.ink, thickness: 0.7pt))
  circle(P, radius: 0.05, fill: c.ink, stroke: none)
  circle(Q, radius: 0.035, fill: c.ink, stroke: none)
  content((P.at(0) + 0.08, P.at(1) + 0.05), anchor: "south-west", lab(size: 8.5pt)[P$(s, phi, z)$])
  content((Q.at(0) + 0.06, Q.at(1) - 0.04), anchor: "north-west", lab(size: 8.5pt)[Q])
  content((0.55, -0.27), anchor: "north", lab(size: 8.5pt, fill: c.blue)[$s$])
  content((Q.at(0) + 0.07, (Q.at(1) + P.at(1)) / 2), anchor: "west", lab(size: 8.5pt, fill: c.green)[$z$])
  content(P3(0.62 * calc.cos(ph / 2), 0.62 * calc.sin(ph / 2), 0), anchor: "north", lab(size: 8.5pt)[$phi$])
})

// 図7.2：球座標。r は O からの距離、θ は z 軸からの角、φ は Q の向きの角（円筒座標と同じ）
#let fig72 = cetz.canvas(length: 1.35cm, {
  import cetz.draw: *
  axes3()
  let r = 2.0
  let th = 40deg
  let ph = 55deg
  let sp(rr, t, p) = P3(rr * calc.sin(t) * calc.cos(p), rr * calc.sin(t) * calc.sin(p), rr * calc.cos(t))
  let P = sp(r, th, ph)
  let Q = P3(r * calc.sin(th) * calc.cos(ph), r * calc.sin(th) * calc.sin(ph), 0)
  line((0, 0), P, stroke: (paint: c.blue, thickness: 1.2pt))
  line(P, Q, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, 0), Q, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line(P3(0, 0, r * calc.cos(th)), P, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle(Q, radius: 0.035, fill: c.ink, stroke: none)
  line(..range(11).map(i => sp(0.75, th * i / 10, ph)), stroke: (paint: c.red, thickness: 0.8pt))
  line(..range(11).map(i => P3(0.5 * calc.cos(ph * i / 10), 0.5 * calc.sin(ph * i / 10), 0)), stroke: (paint: c.ink, thickness: 0.7pt))
  circle(P, radius: 0.05, fill: c.ink, stroke: none)
  content((P.at(0) + 0.08, P.at(1) + 0.05), anchor: "south-west", lab(size: 8.5pt)[P$(r, theta, phi)$])
  content((P.at(0) / 2 + 0.05, P.at(1) / 2 - 0.03), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[$r$])
  let tl = sp(0.95, th / 2, ph)
  content((tl.at(0) + 0.02, tl.at(1)), anchor: "south-west", lab(size: 8.5pt, fill: c.red)[$theta$])
  content(P3(0.58 * calc.cos(ph / 2), 0.58 * calc.sin(ph / 2), 0), anchor: "north", lab(size: 8.5pt)[$phi$])
  content((Q.at(0) + 0.06, Q.at(1) - 0.04), anchor: "north-west", lab(size: 8.5pt)[Q])
})

// 図7.3：球座標の小さな部分を、2つの向きから見る。
// 左：z 軸と P を含む平面（r: 1.9〜2.6、θ: 45°〜60°）。右：上から見た図（半径 s = r sin θ の水平な円、φ: 25°〜45°）
#let fig73 = cetz.canvas(length: 1.2cm, {
  import cetz.draw: *
  let st-ax = (paint: c.ink, thickness: 0.6pt)
  // 左のパネル
  let r0 = 1.9
  let r1 = 2.6
  let t0 = 45deg
  let t1 = 60deg
  let mp(r, t) = (r * calc.sin(t), r * calc.cos(t))
  line((-0.2, 0), (2.9, 0), stroke: st-ax)
  line((0, -0.2), (0, 3.0), stroke: st-ax, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  content((0, 3.05), anchor: "south", lab(size: 8.5pt)[$z$])
  content((2.9, -0.08), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$x y$ 平面])
  content((-0.08, -0.05), anchor: "north-east", lab(size: 8pt)[O])
  let N = 12
  let inner = range(N + 1).map(i => mp(r0, t0 + (t1 - t0) * i / N))
  let outer = range(N + 1).map(i => mp(r1, t1 - (t1 - t0) * i / N))
  line(..inner, ..outer, close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.7pt))
  line((0, 0), mp(r0, t0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, 0), mp(r0, t1), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line(mp(r0, t0), mp(r1, t0), stroke: (paint: c.red, thickness: 1.6pt))
  line(..inner, stroke: (paint: c.green, thickness: 1.6pt))
  circle(mp(r0, t0), radius: 0.045, fill: c.ink, stroke: none)
  content((mp(r0, t0).at(0) - 0.04, mp(r0, t0).at(1) + 0.03), anchor: "south-east", lab(size: 8pt)[P])
  arc((0, 0), start: 90deg - t0, stop: 90deg, radius: 0.5, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt))
  content(mp(0.68, t0 / 2), anchor: "south-west", lab(size: 8pt)[$theta$])
  arc((0, 0), start: 90deg - t1, stop: 90deg - t0, radius: 1.05, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt))
  content(mp(1.12, (t0 + t1) / 2), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8pt)[$Delta theta$]))
  line((0, mp(r0, t0).at(1)), mp(r0, t0), stroke: (paint: c.orange, thickness: 0.6pt, dash: "dashed"))
  content((0.06, mp(r0, t0).at(1) + 0.04), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$r sin theta$])
  let a = mp((r0 + r1) / 2, t0)
  content((a.at(0) - 0.1, a.at(1) + 0.06), anchor: "south-east", lab(size: 8pt, fill: c.red)[$Delta r$])
  let b = mp(r0, (t0 + t1) / 2)
  content((b.at(0) - 0.12, b.at(1) - 0.02), anchor: "east", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.green)[$r Delta theta$]))
  content((1.35, 3.45), anchor: "south", lab(size: 8pt)[$z$ 軸と P を含む平面])
  // 右のパネル（上から見た図）
  let ox = 4.3
  let s = 2.0
  let p0 = 25deg
  let p1 = 45deg
  let tp(r, p) = (ox + r * calc.cos(p), r * calc.sin(p))
  line((ox - 0.2, 0), (ox + 2.8, 0), stroke: st-ax, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  line((ox, -0.2), (ox, 2.8), stroke: st-ax, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  content((ox + 2.85, 0), anchor: "west", lab(size: 8.5pt)[$x$])
  content((ox, 2.85), anchor: "south", lab(size: 8.5pt)[$y$])
  content((ox - 0.08, -0.05), anchor: "north-east", lab(size: 8pt)[O])
  arc((ox, 0), start: 0deg, stop: 90deg, radius: s, anchor: "origin", stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((ox, 0), tp(s, p0), stroke: (paint: c.sub, thickness: 0.6pt))
  line((ox, 0), tp(s, p1), stroke: (paint: c.sub, thickness: 0.6pt))
  arc((ox, 0), start: p0, stop: p1, radius: s, anchor: "origin", stroke: (paint: c.orange, thickness: 1.6pt))
  arc((ox, 0), start: 0deg, stop: p0, radius: 0.5, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt))
  content(tp(0.62, p0 / 2), anchor: "west", lab(size: 8pt)[$phi$])
  arc((ox, 0), start: p0, stop: p1, radius: 0.95, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt))
  content(tp(1.02, (p0 + p1) / 2), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8pt)[$Delta phi$]))
  content(tp(s + 0.08, (p0 + p1) / 2), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$r sin theta Delta phi$])
  let m = tp(s * 0.62, p0)
  content((m.at(0) + 0.05, m.at(1) - 0.06), anchor: "north-west", lab(size: 8pt, fill: c.orange)[$r sin theta$])
  content((ox + 1.3, 3.45), anchor: "south", lab(size: 8pt)[上から見た図])
})

// 図7.4：座標の取りかえ x = u + 0.12 v²、y = v + 0.1 u²。
// 左：uv 平面の小さな長方形。右：その行き先（曲がった四辺形）と、2つのベクトル a、b がつくる平行四辺形
#let fig74 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st-ax = (paint: c.ink, thickness: 0.6pt)
  // 左のパネル
  line((-0.2, 0), (3.4, 0), stroke: st-ax, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  line((0, -0.2), (0, 2.5), stroke: st-ax, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  content((3.45, 0), anchor: "west", lab(size: 8.5pt)[$u$])
  content((0, 2.55), anchor: "south", lab(size: 8.5pt)[$v$])
  rect((1.5, 1.0), (2.0, 1.5), fill: c.orange-l, stroke: (paint: c.orange, thickness: 1pt))
  for i in range(7) { line((0.5 * i, 0), (0.5 * i, 2.0), stroke: (paint: c.sub, thickness: 0.4pt)) }
  for j in range(5) { line((0, 0.5 * j), (3.0, 0.5 * j), stroke: (paint: c.sub, thickness: 0.4pt)) }
  content((1.75, 0.98), anchor: "north", lab(size: 8pt, fill: c.orange)[$Delta u$])
  content((2.03, 1.25), anchor: "west", lab(size: 8pt, fill: c.orange)[$Delta v$])
  line((3.6, 1.2), (4.3, 1.2), stroke: (paint: c.ink, thickness: 0.8pt), mark: (end: "stealth", fill: c.ink, scale: 0.5))
  // 右のパネル
  let ox = 4.8
  let M(u, v) = (ox + u + 0.12 * v * v, v + 0.1 * u * u)
  line((ox - 0.2, 0), (ox + 3.9, 0), stroke: st-ax, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  line((ox, -0.2), (ox, 3.2), stroke: st-ax, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  content((ox + 3.95, 0), anchor: "west", lab(size: 8.5pt)[$x$])
  content((ox, 3.25), anchor: "south", lab(size: 8.5pt)[$y$])
  let K = 10
  let cell = range(K + 1).map(i => M(1.5 + 0.5 * i / K, 1.0)) + range(K + 1).map(i => M(2.0, 1.0 + 0.5 * i / K)) + range(K + 1).map(i => M(2.0 - 0.5 * i / K, 1.5)) + range(K + 1).map(i => M(1.5, 1.5 - 0.5 * i / K))
  line(..cell, close: true, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1pt))
  for i in range(7) { line(..range(21).map(k => M(0.5 * i, 2.0 * k / 20)), stroke: (paint: c.sub, thickness: 0.4pt)) }
  for j in range(5) { line(..range(31).map(k => M(3.0 * k / 30, 0.5 * j)), stroke: (paint: c.sub, thickness: 0.4pt)) }
  let C = M(1.5, 1.0)
  let A = (C.at(0) + 0.5, C.at(1) + 0.15)
  let B = (C.at(0) + 0.12, C.at(1) + 0.5)
  line(A, (A.at(0) + 0.12, A.at(1) + 0.5), B, stroke: (paint: c.ink, thickness: 0.6pt, dash: "dashed"))
  line(C, A, stroke: (paint: c.red, thickness: 1.2pt), mark: (end: "stealth", fill: c.red, scale: 0.4))
  line(C, B, stroke: (paint: c.blue, thickness: 1.2pt), mark: (end: "stealth", fill: c.blue, scale: 0.4))
  content((A.at(0) + 0.05, A.at(1) - 0.05), anchor: "north-west", lab(size: 8pt, fill: c.red)[$bold(a)$])
  content((B.at(0) - 0.08, B.at(1)), anchor: "east", lab(size: 8pt, fill: c.blue)[$bold(b)$])
})

#opener(no: 7, title: [座標変換とヤコビアン], subtitle: [円柱や球に合った座標と、小さな部分の体積の倍率])

#goals(time: [90〜110分],
  [#strong[円筒座標]と#strong[球座標]を、直交座標との関係式とともに説明できる],
  [円筒座標と球座標の小さな部分の体積を図から導き、円柱や球の上の体積積分を計算できる],
  [座標の取りかえの#strong[ヤコビアン]を偏微分から計算し、#strong[体積要素]を求められる],
)

#prereq[第6節（重積分、極座標と面積要素）、第4巻第3節（外積、スカラー三重積と平行六面体の体積）、第4巻第6・7節（偏微分、全微分）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

円柱や球の形をした物体の体積や質量を、直交座標 $x$、$y$、$z$ で計算しようとすると、積分の範囲に根号が入って、計算が大変になります。

たとえば半径 $R$ の球では、$(x, y)$ を決めたときの $z$ の範囲が $-sqrt(R^2 - x^2 - y^2)$ から $sqrt(R^2 - x^2 - y^2)$ です。

第6節では、平面の円に極座標がぴったり合い、面積要素は $r dif r dif phi$ でした。この節では、空間の円柱と球に合った座標を作り、それぞれの小さな部分の体積を図から求めます。

さらに、どんな座標の取りかえ（座標変換）でも使える、小さな部分の面積や体積の倍率の計算法を、偏微分から作ります。

#recall(src: [第6節、第4巻第3・6・7節])[
  - 極座標（第6節）：$x = r cos phi$、$y = r sin phi$ で、面積要素は $dif A = r dif r dif phi$ です。
  - 外積とスカラー三重積（第4巻第3節）：外積は、成分で
    $ bold(A) times bold(B) = (A_y B_z - A_z B_y, quad A_z B_x - A_x B_z, quad A_x B_y - A_y B_x) $
    です。$|bold(A) times bold(B)|$ は $bold(A)$ と $bold(B)$ がつくる平行四辺形の面積です。$bold(A) dot (bold(B) times bold(C))$ の絶対値は、3つのベクトルがつくる平行六面体の体積です。
  - 偏微分と全微分（第4巻第6・7節）：$partial f \/ partial u$ は、ほかの変数を止めて $u$ だけで微分したものです。小さな変化では $Delta f approx (partial f \/ partial u) Delta u + (partial f \/ partial v) Delta v$ です。
]

#part[円筒座標]

#step(1, [円柱に合った座標])[
  空間の点 P $= (x, y, z)$ について、高さ $z$ はそのまま使い、P から $x y$ 平面に下ろした点 Q を極座標で表します（図7.1）。

  Q の原点からの距離を $s$（P の $z$ 軸からの距離と同じ）、$x$ 軸から測った角を $phi$ とすると
  $ x = s cos phi, quad y = s sin phi, quad z = z $
  です。$z$ 軸からの距離には、あとで出てくる「原点からの距離 $r$」と区別するために、$s$ という文字を使います。
]

#zu("7.1", fig71, [円筒座標。P を $x y$ 平面に下ろした点 Q の、原点からの距離 $s$（青）と角 $phi$、P の高さ $z$（緑）。$s$ が一定の点は、$z$ 軸を軸とする円柱の面の上にある（点線は半径 $s$ の円）。])

#definition(title: [定義　円筒座標])[
  空間の点を、$z$ 軸からの距離 $s$、$x$ 軸から測った角 $phi$、高さ $z$ の組 $(s, phi, z)$ で表すことを、#strong[円筒座標]（cylindrical coordinates）と呼びます。

  $x = s cos phi$、$y = s sin phi$、$z = z$ で、範囲は $s >= 0$、$0 <= phi < 2 pi$ です（$z$ はどんな数でもよい）。
]

#step(2, [円筒座標の小さな部分の体積])[
  $s$ から $s + Delta s$、$phi$ から $phi + Delta phi$、$z$ から $z + Delta z$ までの小さな部分は、底面が第6節の極座標の小片（面積 $s Delta s Delta phi$）で、高さが $Delta z$ の柱です。体積は
  $ Delta V approx s Delta s Delta phi Delta z $
  なので、円筒座標では $dif V = s dif s dif phi dif z$ と書きかえて積分します。
]

#example("read-18",title: [円柱の体積])[
  半径 $R$、高さ $h$ の円柱は、円筒座標では $0 <= s <= R$、$0 <= phi < 2 pi$、$0 <= z <= h$ で、範囲がどれもただの数になります。体積は
  $ integral_0^h (integral_0^(2 pi) (integral_0^R s dif s) dif phi) dif z = R^2 / 2 times 2 pi times h = pi R^2 h $
  で、よく知っている値と一致します。
]

#part[球座標]

#step(3, [球に合った座標])[
  点 P を、原点 O からの距離 $r$、$z$ 軸の正の向きと O から P への向きのなす角 $theta$、円筒座標と同じ角 $phi$ で表します（図7.2）。

  O、P と、P から $z$ 軸に下ろした垂線の足がつくる直角三角形から、P の高さは $z = r cos theta$、$z$ 軸からの距離は $s = r sin theta$ です。

  これを円筒座標の式 $x = s cos phi$、$y = s sin phi$ に入れると
  $ x = r sin theta cos phi, quad y = r sin theta sin phi, quad z = r cos theta $
  です。地球にたとえると、$theta$ は北極から測った角、$phi$ は経度にあたります。
]

#zu("7.2", fig72, [球座標。O からの距離 $r$（青）、$z$ 軸からの角 $theta$（赤）、$x$ 軸から測った Q の向きの角 $phi$。Q は P を $x y$ 平面に下ろした点。P から $z$ 軸に下ろした垂線（破線）の長さが $s = r sin theta$。])

#definition(title: [定義　球座標])[
  空間の点を、原点からの距離 $r$、$z$ 軸からの角 $theta$、$x$ 軸から測った角 $phi$ の組 $(r, theta, phi)$ で表すことを、#strong[球座標]（spherical coordinates）と呼びます。

  $x = r sin theta cos phi$、$y = r sin theta sin phi$、$z = r cos theta$ で、範囲は $r >= 0$、$0 <= theta <= pi$、$0 <= phi < 2 pi$ です。
]

#step(4, [球座標の小さな部分の体積])[
  P の座標を1つずつ少し変えると、P は次のように動きます（図7.3）。
  - $r$ を $Delta r$ だけ増やすと、O から P への向きに $Delta r$ だけ進みます。
  - $theta$ を $Delta theta$ だけ増やすと、O を中心とする半径 $r$ の円（北極と南極を通る円）に沿って、弧の長さ $r Delta theta$ だけ進みます。
  - $phi$ を $Delta phi$ だけ増やすと、$z$ 軸を中心とする半径 $s = r sin theta$ の水平な円に沿って、弧の長さ $r sin theta Delta phi$ だけ進みます。
  1つ目と2つ目の向きは、円の半径と接線なので垂直です。3つ目の向きは、$z$ 軸と P を含む平面に垂直なので、その平面の中にある1つ目と2つ目の向きのどちらとも垂直です。

  したがって、小さな部分は、3辺が $Delta r$、$r Delta theta$、$r sin theta Delta phi$ のほぼ直方体で、体積は
  $ Delta V approx Delta r times r Delta theta times r sin theta Delta phi = r^2 sin theta Delta r Delta theta Delta phi $
  です。
]

#zu("7.3", fig73, [球座標の小さな部分（青）を2つの向きから見た図。左：$z$ 軸と P を含む平面で、$r$ を変えると $Delta r$（赤）、$theta$ を変えると半径 $r$ の円に沿って $r Delta theta$（緑）進む。右：上から見ると、$phi$ を変えたときは半径 $r sin theta$ の水平な円に沿って $r sin theta Delta phi$（橙）進む。])

#theorem(title: [円筒座標と球座標による体積積分])[
  空間の領域 $V$ の上の体積積分は、円筒座標と球座標では
  $ integral.triple_V f dif V = integral.triple_V f s dif s dif phi dif z = integral.triple_V f r^2 sin theta dif r dif theta dif phi $
  と計算できます（$f$ は、それぞれの座標で書き直したもの）。積分の範囲は、$V$ のどの点もちょうど1回ずつ表されるようにとります。
]

#readeq[
  - #strong[意味]：同じ $Delta s$、$Delta phi$、$Delta z$ でも、$z$ 軸から遠い小さな部分ほど大きいので、$s$ がかかります。球座標でも、原点から遠い（$r$ が大きい）ほど、また赤道に近い（$sin theta$ が大きい）ほど、小さな部分は大きくなります。
  - #strong[符号]：$s >= 0$、$0 <= theta <= pi$ なので、$s$ も $r^2 sin theta$ も負になりません。$z$ 軸の上（$s = 0$、$theta = 0$ と $pi$）では0で、小さな部分がつぶれています。
  - #strong[単位]：$phi$ と $theta$ は単位のない数なので、$s dif s dif phi dif z$ も $r^2 sin theta dif r dif theta dif phi$ も、単位は m³ で、体積の単位とそろいます。
  - #strong[確かめ]：$f = 1$ とすると体積です。円筒座標では、#study-ref("read-18")[解説例「円柱の体積」]のとおり $pi R^2 h$ に戻ります。球座標では、次の#study-ref("read-19")[解説例「球の体積」]で、よく知っている球の体積に戻ることを確かめます。
]

#example("read-19",title: [球の体積])[
  半径 $R$ の球は、球座標では $0 <= r <= R$、$0 <= theta <= pi$、$0 <= phi < 2 pi$ です。体積は、3つの積分に分かれて
  $ integral_0^(2 pi) (integral_0^pi (integral_0^R r^2 dif r) sin theta dif theta) dif phi = R^3 / 3 times [-cos theta]_0^pi times 2 pi = R^3 / 3 times 2 times 2 pi = 4 / 3 pi R^3 $
  です。範囲がどれもただの数になるので、直交座標で根号の範囲を扱うよりずっと簡単です。
]

#misread[
  「球座標では、$theta$ も $phi$ も 0 から $2 pi$ まで動く」は誤りです。$theta$ は北極（$theta = 0$）から南極（$theta = pi$）までで、$phi$ が1周すると、どの向きもちょうど1回ずつ表されます。

  $theta$ を $2 pi$ まで動かすと、どの点も2回ずつ表されてしまいます。しかも $pi < theta < 2 pi$ では $sin theta < 0$ なので、$r^2 sin theta$ をそのまま積分すると $integral_0^(2 pi) sin theta dif theta = 0$ となり、球の体積が0になってしまいます。
]

#part[ヤコビアン]

#step(5, [一般の座標の取りかえ（平面）])[
  平面の点を、2つの数 $(u, v)$ で $x = x(u, v)$、$y = y(u, v)$ と表すとします。位置ベクトルを $bold(r)(u, v) = (x(u, v), y(u, v), 0)$ と書きます。$u v$ 平面の小さな長方形（$u$ から $u + Delta u$、$v$ から $v + Delta v$）は、$x y$ 平面の小さな曲がった四辺形に移ります（図7.4）。

  その角 $bold(r)(u, v)$ から、$u$ だけを $Delta u$ 増やした点までのずれは、成分ごとの全微分から
  $ bold(r)(u + Delta u, v) - bold(r)(u, v) approx (partial bold(r)) / (partial u) Delta u $
  です（$partial bold(r) \/ partial u$ は、各成分を $u$ で偏微分したベクトル）。$v$ についても同じです。したがって、曲がった四辺形は、2つのベクトル $bold(a) = (partial bold(r) \/ partial u) Delta u$ と $bold(b) = (partial bold(r) \/ partial v) Delta v$ がつくる平行四辺形にほぼ等しく、その面積は
  $ |bold(a) times bold(b)| = lr(|(partial bold(r)) / (partial u) times (partial bold(r)) / (partial v)|) Delta u Delta v $
  です。この外積は $z$ 成分だけをもち、その値は $(partial x \/ partial u)(partial y \/ partial v) - (partial x \/ partial v)(partial y \/ partial u)$ です。
]

#zu("7.4", fig74, [座標の取りかえ $x = u + 0.12 v^2$、$y = v + 0.1 u^2$ の例。左の小さな長方形（橙）は、右の曲がった四辺形に移る。四辺形は、$bold(a) = (partial bold(r) \/ partial u) Delta u$（赤）と $bold(b) = (partial bold(r) \/ partial v) Delta v$（青）がつくる平行四辺形（破線）にほぼ等しい。])

#definition(title: [定義　ヤコビアン（平面）])[
  座標の取りかえ $x = x(u, v)$、$y = y(u, v)$ について
  $ J = (partial x) / (partial u) (partial y) / (partial v) - (partial x) / (partial v) (partial y) / (partial u) $
  を、この取りかえの#strong[ヤコビアン]（Jacobian）と呼びます。$(partial bold(r) \/ partial u) times (partial bold(r) \/ partial v)$ の $z$ 成分です。

  小さな部分の面積は $|J| Delta u Delta v$ なので、面積要素は $dif A = |J| dif u dif v$ です。
]

#readeq[
  - #strong[意味]：$|J|$ は、小さな長方形の面積 $Delta u Delta v$ が、$x y$ 平面で何倍になるかを表します。
  - #strong[符号]：$u$ と $v$ を入れかえると $J$ の符号が変わるので、面積には $|J|$ を使います。
  - #strong[単位]：極座標では $phi$ に単位がないので、$J = r$ の単位は m で、$|J| dif r dif phi$ は m² です。
  - #strong[確かめ]：極座標 $x = r cos phi$、$y = r sin phi$ では、$(u, v) = (r, phi)$ として
    $ J = cos phi times r cos phi - (-r sin phi) times sin phi = r (cos^2 phi + sin^2 phi) = r $
    で、第6節で扇形の面積から求めた $dif A = r dif r dif phi$ と一致します。
]

#step(6, [空間の場合はスカラー三重積])[
  空間の点を、3つの数 $(u, v, w)$ で表すときも同じです。$u v w$ の小さな直方体は、3つのベクトル $(partial bold(r) \/ partial u) Delta u$、$(partial bold(r) \/ partial v) Delta v$、$(partial bold(r) \/ partial w) Delta w$ がつくる平行六面体にほぼ等しくなります。その体積は、スカラー三重積の絶対値なので
  $ Delta V approx lr(|(partial bold(r)) / (partial u) dot ((partial bold(r)) / (partial v) times (partial bold(r)) / (partial w))|) Delta u Delta v Delta w $
  です。
]

#definition(title: [定義　ヤコビアン（空間）と体積要素])[
  座標の取りかえ $bold(r) = bold(r)(u, v, w)$ について、スカラー三重積
  $ J = (partial bold(r)) / (partial u) dot ((partial bold(r)) / (partial v) times (partial bold(r)) / (partial w)) $
  を、この取りかえのヤコビアンと呼びます。$dif V = |J| dif u dif v dif w$ を、座標 $(u, v, w)$ での#strong[体積要素]（volume element）と呼びます。

  直交座標では $dif x dif y dif z$、円筒座標では $s dif s dif phi dif z$、球座標では $r^2 sin theta dif r dif theta dif phi$ です。
]

#theorem(title: [座標の取りかえと体積積分])[
  $(u, v, w)$ の領域の点と $V$ の点が、なめらかな取りかえで1つずつ対応しているなら
  $ integral.triple_V f dif V = integral.triple f(bold(r)(u, v, w)) |J| dif u dif v dif w $
  です。平面の重積分でも、$|J| dif u dif v$ を使って同じことが成り立ちます。1つずつ対応しない点が、領域の境目や軸の上のような、体積が0の部分にしかないなら構いません。

  体積が0の部分を除いても、積分の値は変わらないからです。たとえば球座標では、$z$軸上で$phi$を変えても同じ点を表します。原点では$theta$と$phi$の両方を変えても同じです。
]

#example("read-20",title: [球座標のヤコビアン])[
  球座標 $bold(r) = (r sin theta cos phi, r sin theta sin phi, r cos theta)$ の偏微分は
  $ (partial bold(r)) / (partial r) &= (sin theta cos phi, sin theta sin phi, cos theta) \
  (partial bold(r)) / (partial theta) &= (r cos theta cos phi, r cos theta sin phi, -r sin theta) \
  (partial bold(r)) / (partial phi) &= (-r sin theta sin phi, r sin theta cos phi, 0) $
  です。外積を成分で計算すると
  $ (partial bold(r)) / (partial theta) times (partial bold(r)) / (partial phi) = (r^2 sin^2 theta cos phi, r^2 sin^2 theta sin phi, r^2 sin theta cos theta) $
  です（$z$ 成分では $cos^2 phi + sin^2 phi = 1$ を使いました）。これと $partial bold(r) \/ partial r$ の内積は
  $ J = r^2 sin^3 theta (cos^2 phi + sin^2 phi) + r^2 sin theta cos^2 theta = r^2 sin theta (sin^2 theta + cos^2 theta) = r^2 sin theta $
  で、ステップ4で図から求めた体積と一致します。
]

#example("read-21",title: [斜めの正方形の上の積分])[
  4本の直線 $x + y = plus.minus 1$、$x - y = plus.minus 1$ で囲まれた正方形 $D$（頂点は $(plus.minus 1, 0)$ と $(0, plus.minus 1)$）の上で、$integral.double_D (x + y)^2 dif A$ を求めます。$u = x + y$、$v = x - y$ とおくと、$D$ は $-1 <= u <= 1$、$-1 <= v <= 1$ の正方形になります。

  $x = (u + v) \/ 2$、$y = (u - v) \/ 2$ なので
  $ J = 1 / 2 times (-1 / 2) - 1 / 2 times 1 / 2 = -1 / 2, quad |J| = 1 / 2 $
  です。したがって
  $ integral.double_D (x + y)^2 dif A = integral_(-1)^1 (integral_(-1)^1 u^2 times 1 / 2 dif u) dif v = 1 / 2 times 2 / 3 times 2 = 2 / 3 $
  です。同じ取りかえで $f = 1$ とすると、$D$ の面積は $(1 \/ 2) times 2 times 2 = 2$ で、対角線が2と2のひし形の面積と一致します。
]

#stuck[
  #qa(
    [ヤコビアン $J$ が負になったのですが、計算を間違えたのでしょうか。],
    [間違いとはかぎりません。$u$ を増やす向き $bold(a)$ から $v$ を増やす向き $bold(b)$ へ回る向きが、$x$ 軸から $y$ 軸へ回る向き（反時計回り）と同じなら $J > 0$、逆（時計回り）なら $J < 0$ です。#study-ref("read-21")[解説例「斜めの正方形の上の積分」]では、$bold(a)$ が $(1, 1)$、$bold(b)$ が $(1, -1)$ の向きで、$bold(a)$ から $bold(b)$ へは時計回りなので、$J = -1 \/ 2$ です。面積や体積は正の量なので、積分には絶対値 $|J|$ を使います。],
  )
]

#summary[円筒座標の体積要素は $s dif s dif phi dif z$、球座標では $r^2 sin theta dif r dif theta dif phi$ です。\ 一般には、偏微分のスカラー三重積（ヤコビアン）の絶対値が体積の倍率です。]

#part[確認問題]

#exercise("s7.1", [7.1])[
  半径 $R$、高さ $h$ の円柱を、円筒座標で考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　密度が、軸からの距離とともに $rho = rho_0 (1 + s^2 \/ R^2)$ と変わるとき、円柱の質量を求めなさい。],
    [(2)　底面の半径 $R$、高さ $h$ の円錐（頂点が上）は、高さ $z$ で半径 $R (1 - z \/ h)$ の円を断面にもちます。円筒座標で範囲を決め、体積が $pi R^2 h \/ 3$ になることを確かめなさい。],
    [(3)　円筒座標の小さな部分の体積 $s Delta s Delta phi Delta z$ を、ステップ4と同じように、$s$、$phi$、$z$ を1つずつ少し変えたときに点が動く向きと長さから導き直しなさい。],
  )
]

#exercise("s7.2", [7.2])[
  半径 $R$ の球を、球座標で考えます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　密度が中心からの距離とともに $rho = rho_0 (1 - r \/ R)$ と変わるとき、球の質量を求め、どこでも $rho_0$ の球の何倍かを答えなさい。],
    [(2)　内側の半径 $a$、外側の半径 $b$ の球殻（2つの球面のあいだの部分）の体積を求めなさい。],
    [(3)　$integral.triple_V z^2 dif V$ を求めなさい（$V$ は半径 $R$ の球）。],
  )
]

#exercise("s7.3", [7.3])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　円筒座標 $bold(r) = (s cos phi, s sin phi, z)$ のヤコビアンを、スカラー三重積で計算し、$s$ になることを確かめなさい。],
    [(2)　平面の取りかえ $x = 2 u + v$、$y = u + 3 v$ のヤコビアンを求めなさい。また、$u v$ 平面の正方形 $0 <= u, v <= 1$ が移る平行四辺形の面積を、2つの辺のベクトル $(2, 1)$ と $(1, 3)$ の外積から求め、$|J|$ と一致することを確かめなさい。],
  )
]

#exercise("s7.4", [7.4])[
  $a$、$b$、$c$ を正の定数とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　平面の取りかえ $x = a s cos phi$、$y = b s sin phi$ のヤコビアンを求めなさい。また、楕円 $x^2 \/ a^2 + y^2 \/ b^2 <= 1$ の面積が $pi a b$ であることを示しなさい。],
    [(2)　空間の取りかえ $x = a r sin theta cos phi$、$y = b r sin theta sin phi$、$z = c r cos theta$ のヤコビアンが $a b c r^2 sin theta$ であることを示し、楕円体 $x^2 \/ a^2 + y^2 \/ b^2 + z^2 \/ c^2 <= 1$ の体積を求めなさい。],
  )
]

#deepdive[
  ヤコビアンは、偏微分を縦横に並べた表（行列）から計算する「行列式」という量です（第8巻第5節「行列式」）。

  行列式を使うと、変数がいくつあっても同じ形で書けます。また、円筒座標や球座標のように、座標を1つずつ変えたときの動く向きが互いに垂直な座標では、体積要素は、座標を1つずつ変えたときに動く長さの倍率（たとえば球座標では、$Delta r$、$r Delta theta$、$r sin theta Delta phi$ の倍率 $1$、$r$、$r sin theta$）の積で決まります。

  この3つの倍率は、勾配や発散を曲がった座標で書くときにも使います（第16巻第5節「曲線座標の勾配と発散」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([円筒座標と球座標を、直交座標との関係式とともに説明できる], [ステップ1・3、図7.1・7.2、円筒座標と球座標の定義、よくある誤解]),
  ([小さな部分の体積を図から導き、円柱や球の上の体積積分を計算できる], [ステップ2・4、図7.3、定理「円筒座標と球座標による体積積分」、式を読む（体積要素）、#study-ref("read-18")[解説例「円柱の体積」]、#study-ref("read-19")[解説例「球の体積」]、確認問題7.1・7.2]),
  ([ヤコビアンを偏微分から計算し、体積要素を求められる], [ステップ5・6、図7.4、ヤコビアンと体積要素の定義、式を読む（ヤコビアン）、定理「座標の取りかえと体積積分」、#study-ref("read-20")[解説例「球座標のヤコビアン」]、#study-ref("read-21")[解説例「斜めの正方形の上の積分」]、手が止まりやすいところ、確認問題7.3・7.4]),
)

#nextsec([第8節　連続体の質量と重心])[
  円筒座標と球座標で、円柱や球の上の体積積分が計算できるようになりました。次の節では、これまで使ってきた密度を、連続的に広がった物体（連続体）の言葉として定義し直し、物体の質量と重心を体積積分で求めます。
]
]
