#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2 (a)：平行四辺形の面積 ＝ 縦の間隔 × 上の辺の横の長さ。(b)：A-σ 図のサイクル
#let fig2a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let A = (0.6, 2.7)
  let B = (3.1, 1.9)
  let h = 1.066
  // 断熱線の向き (0.36, −0.95)。真下に下ろした平行四辺形の下の辺は、同じ等温線の上
  let D = (A.at(0) + 0.36, A.at(1) - 0.95)
  let C = (B.at(0) + 0.36, B.at(1) - 0.95)
  // A の真下の点：直線 DC（傾き −0.32）の上。y = D.y + 0.32×0.36
  let Dv = (A.at(0), D.at(1) + 0.32 * 0.36)
  let Cv = (B.at(0), C.at(1) + 0.32 * 0.36)
  line(A, B, Cv, D, close: true, fill: c.blue-l, stroke: none)
  line(B, C, Cv, close: true, fill: c.orange-l, stroke: none)
  line(A, D, Dv, close: true, fill: c.orange-l, stroke: none)
  line(A, B, stroke: (paint: c.red, thickness: 1.3pt))
  line(Dv, C, stroke: (paint: c.blue, thickness: 1.3pt))
  line(A, D, stroke: (paint: c.sub, thickness: 1.1pt, dash: "dashed"))
  line(B, C, stroke: (paint: c.sub, thickness: 1.1pt, dash: "dashed"))
  line(A, Dv, stroke: (paint: c.sub, thickness: 0.6pt))
  line(B, Cv, stroke: (paint: c.sub, thickness: 0.6pt))
  for (p, t, an, dx, dy) in ((A, [A], "south", 0, 0.08), (B, [B], "south-west", 0.04, 0.04), (C, [C], "north-west", 0.03, -0.03), (D, [D], "north", 0, -0.08)) {
    circle(p, radius: 0.05, fill: c.ink, stroke: none)
    content((p.at(0) + dx, p.at(1) + dy), anchor: an, lab(size: 8.5pt, t))
  }
  line((A.at(0) - 0.14, A.at(1)), (Dv.at(0) - 0.14, Dv.at(1)), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((A.at(0) - 0.22, (A.at(1) + Dv.at(1)) / 2), anchor: "east", lab(size: 8.5pt)[縦の間隔])
  line((A.at(0), 0.5), (B.at(0), 0.5), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content(((A.at(0) + B.at(0)) / 2, 0.44), anchor: "north", lab(size: 8.5pt)[$Delta V$])
  content((1.5, -0.2), anchor: "north", lab(size: 8pt)[(a)　仕事になる面積])
})
#let fig2b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let (x0, x1, y0, y1) = (0.8, 2.9, 1.3, 2.1)
  let sh = 0.45
  line((x0, y0), (x1, y0), (x1 + sh, y1), (x0 + sh, y1), close: true, fill: c.blue-l, stroke: none)
  line((-0.1, 0), (4.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 2.85), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.06, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$A$])
  content((0, 2.91), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$sigma$])
  line((0, y0), (x0, y0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((0, y1), (x0 + sh, y1), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((-0.1, y0), anchor: "east", lab(size: 8.5pt, fill: c.red)[$sigma(T)$])
  content((-0.1, y1), anchor: "east", lab(size: 8.5pt, fill: c.blue)[$sigma(T - Delta T)$])
  arr((x0, y0), (x1, y0), color: c.red, w: 1.3pt)
  arr((x1 + sh, y1), (x0 + sh, y1), color: c.blue, w: 1.3pt)
  line((x1, y0), (x1 + sh, y1), stroke: (paint: c.sub, thickness: 1.1pt, dash: "dashed"))
  line((x0 + sh, y1), (x0, y0), stroke: (paint: c.sub, thickness: 1.1pt, dash: "dashed"))
  content(((x0 + x1) / 2, y0 - 0.12), anchor: "north", lab(size: 8pt, fill: c.red)[温度 $T$ で広げる])
  content(((x0 + x1) / 2 + sh, y1 + 0.13), anchor: "south", lab(size: 8pt, fill: c.blue)[温度 $T - Delta T$ で縮める])
  line((x0, 0.42), (x1, 0.42), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content(((x0 + x1) / 2, 0.36), anchor: "north", lab(size: 8.5pt)[$Delta A$])
  content((1.9, -0.2), anchor: "north", lab(size: 8pt)[(b)　表面のサイクル])
})
#let fig2 = grid(columns: (auto, auto), column-gutter: 20pt, align: bottom, fig2a, fig2b)

#solution([3], level: "hatten", title: [うすいカルノーサイクルで、物質の性質をしぼり出す], display: [うすいカルノーサイクルで、\ 物質の性質をしぼり出す], aim: [カルノーの定理を、熱機関の効率でなく、物質の性質を調べる道具として使うこと。同じ組み立てを、気体でない系に自分で移すこと。], fuda: "32-3, 32-5, 32-7, 4-6", back: [第3節の第一法則と $P$-$V$ 図の面積、第5節のカルノーサイクル、第7節のカルノーの定理、第4巻の偏微分])[
  #plan[
    カルノーの定理から、このサイクルの効率は、物質が何であっても $Delta T \/ T$ です。いっぽう、仕事は囲まれた面積から、入る熱は第一法則から、それぞれ物質の性質を使って書けます。2つを比べると、物質の性質どうしの関係が残ります。

    (2) は、その関係を、体積と温度の役が分かれた $U = u V$ に使います。(3) は、圧力と体積のかわりに、$sigma$ と表面の広さで、同じサイクルを組み直します。押すと縮む気体と違って、表面は、広げるのに仕事が要ります。符号に注意します。
  ]
  #solve[
    #strong[(1)]　#strong[仕事]　1周で外にする仕事 $W'$ は、サイクルが囲む面積です。$Delta T$ と $Delta V$ が小さいので、4つの辺はまっすぐで、向かい合う辺は平行とみなせます。曲がりの分は、もっと高い次数です。

    平行四辺形の面積を求めます。2本の等温線の縦の間隔は、体積を止めて温度を $Delta T$ だけ変えたときの圧力の差なので、$(partial P \/ partial T)_V Delta T$ です。図2(a) のように、右の三角形を左へ移すと、縦の辺をもつ平行四辺形になります。面積は、縦の間隔 $times$ 横の長さ $Delta V$ です。断熱線の傾きには関係しません。
    $ W' = ((partial P) / (partial T))_V Delta T Delta V $

    #zu([2], fig2, [(a) 平行四辺形 ABCD の面積は、右の三角形を左へ移して、縦の間隔 $times Delta V$ と求められる。(b) 表面を広げたり縮めたりするサイクル。横軸は表面の広さ $A$、縦軸は $sigma$。破線は断熱の過程。])

    #strong[入る熱]　A→B では温度が $T$ のままなので、内部エネルギーは $(partial U \/ partial V)_T Delta V$ だけ増えます。物質が外にする仕事は $P Delta V$ です。第一法則から、入る熱 $Q_"H"$ は、この2つの和です。
    $ Q_"H" = [((partial U) / (partial V))_T + P] Delta V $

    #strong[比べる]　2つの温度は $T$ と $T - Delta T$ なので、カルノーの定理から、効率は
    $ W' / Q_"H" = 1 - (T - Delta T) / T = (Delta T) / T $
    です。$T W' = Q_"H" Delta T$ と書き直して、上の2つの式を入れると、両辺の $Delta T Delta V$ が消えます。
    $ T ((partial P) / (partial T))_V = ((partial U) / (partial V))_T + P $

    #kotae[$(partial U \/ partial V)_T = T (partial P \/ partial T)_V - P$]

    #strong[(2)]　体積 $V$ の空洞の内部エネルギーは $U = u V$ です。$u$ は温度だけで決まるので、温度を止めて体積で微分すると、$(partial U \/ partial V)_T = u$ です。圧力も温度だけで決まるので、$(partial P \/ partial T)_V = (1 \/ 3) dif u \/ upright(d) T$ で、ふつうの微分になります。(1) の式に入れます。
    $ u = T / 3 (dif u) / (dif T) - u / 3 $
    $u \/ 3$ を左辺に移して3倍すると $4 u = T dif u \/ upright(d) T$ です。これは変数分離の形なので、$u$ と $T$ を分けて積分します。
    $ integral (dif u) / u = 4 integral (dif T) / T, quad ln u = 4 ln T + "定数" $
    したがって $u$ は $T^4$ に比例します。温度を2倍にすると、1 m³ あたりの内部エネルギーも圧力も、16倍になります。

    #strong[断熱で広げる]　熱が入らない準静的な過程では、内部エネルギーの変化は、された仕事に等しくなります。$U = u V$ の変化を、積の微分で書きます。
    $ V dif u + u dif V = -u / 3 dif V $
    $u dif V$ の項を右辺にまとめ、$u V$ で割ります。
    $ (dif u) / u = -4 / 3 (dif V) / V $
    積分すると、$u$ は $V^(-4 \/ 3)$ に比例します。$u$ は $T^4$ に比例するので、$T$ は $V^(-1 \/ 3)$ に比例します。体積が8倍なら、温度は $8^(-1 \/ 3) = 1 \/ 2$ 倍です。

    #kotae[$u$ は $T$ の4乗に比例する。体積を8倍に広げると、温度は $1 \/ 2$ 倍。]

    #strong[(3)]　#strong[サイクルを組む]　表面の広さを $A$ とします。温度を保って $Delta A$ だけ広げるとき、外は表面に $sigma Delta A$ の仕事をします。縮めるときは、表面が外に仕事をします。横軸に $A$、縦軸に $sigma$ をとると、$sigma$ は温度だけで決まるので、等温の過程は横にまっすぐな線です（図2(b)）。
    + 温度 $T$ のまま、$Delta A$ だけ広げます。このとき入る熱を、1 m² あたり $q$ とします。
    + 熱の出入りなしに、広さを少しだけ変えて、温度を $T - Delta T$ まで下げます（右の破線）。
    + 温度 $T - Delta T$ のまま、縮めます。
    + 熱の出入りなしに、広さを少しだけ変えて、はじめの状態に戻します（左の破線）。

    #strong[仕事]　表面は、広げるときに、外から $sigma(T) Delta A$ の仕事をされます。縮めるときには、外に $sigma(T - Delta T) Delta A$ の仕事をします。2本の断熱の辺は平行とみなせるので、そこでの仕事は打ち消し合います。1周で外にする仕事は、次のとおりです。
    $ W' = [sigma(T - Delta T) - sigma(T)] Delta A = -(dif sigma) / (dif T) Delta T Delta A $

    #strong[比べる]　高温側で入る熱は $Q_"H" = q Delta A$ です。$T W' = Q_"H" Delta T$ に入れると、$Delta T Delta A$ が消えます。
    $ q = -T (dif sigma) / (dif T) $
    1 m² 広げるときの内部エネルギーの増加 $e$ は、第一法則から、入る熱と、される仕事の和です。
    $ e = q + sigma = sigma - T (dif sigma) / (dif T) $

    #strong[数値]　293 K の水では、次のようになります。
    $ q = 293 times 1.5 times 10^(-4) approx 0.044 "J", quad e = 0.0728 + 0.0440 approx 0.117 "J" $
    水の表面を 1 m² 作るのに要るエネルギーのうち、仕事は6割ほどで、残りは、温度を保つためにまわりから入る熱です。

    #strong[熱の出入りなしに広げるとき]　$S$ は状態量なので、2段階の道で考えます。まず、温度を保って広げると、熱 $q > 0$ が入るので、エントロピーは増えます。熱の出入りのない準静的な過程では、エントロピーは変わりません。そこで、同じ広さのまま熱を取り去って、増えた分を元に戻すと、断熱で広げた終わりの状態に着きます。熱を取り去るので、温度は下がります。

    #kotae[入る熱は $-T dif sigma \/ upright(d) T$ で 0.044 J、内部エネルギーの増加は $sigma - T dif sigma \/ upright(d) T$ で 0.117 J。熱の出入りなしに広げると、温度は下がる。]
  ]
  #verify(
    unit: [$T (partial P \/ partial T)_V$ は K·(Pa/K) $=$ Pa です。$(partial U \/ partial V)_T$ は J/m³ $=$ N/m² $=$ Pa で、そろっています。$T dif sigma \/ upright(d) T$ は N/m $=$ J/m² で、$sigma$ と同じです。],
    limit: [理想気体を (1) に入れると、$T dot n R \/ V - P = 0$ で、内部エネルギーは体積によりません（ジュールの法則）。(3) で $sigma$ が温度によらないなら、$q = 0$ で、された仕事がそのまま内部エネルギーになります。],
    number: [(2) を、エントロピーで確かめます。温度を保って 1 m³ 広げると、入る熱は $u + P = 4 u \/ 3$ なので、エントロピーは $4 u V \/ (3 T)$ で、$T^3 V$ に比例します。断熱で広げると、これが変わりません。温度が $1 \/ 2$ 倍、体積が8倍なら、$(1 \/ 2)^3 times 8 = 1$ で、合っています。],
  )
  #pitfall[
    #slip([A→B で入る熱を $P Delta V$ だけとする], [内部エネルギーの増加を忘れています。], [理想気体では、増加が0なので気づけません。熱放射では、$u$ が $T$ の1乗に比例することになります。1 m³ あたりの $u$ が決まっているのに、広げても内部エネルギーが増えないのは、おかしいと気づけます。])
    #slip([(3) の仕事を $[sigma(T) - sigma(T - Delta T)] Delta A$ とする], [気体と違って、表面は広げるときに仕事をされ、縮むときに仕事をします。], [$q = T dif sigma \/ upright(d) T = -0.044$~J、$e = 0.029$~J となります。縮めるのは、$sigma$ が大きい低温側です。外にする仕事のほうが、広げるときにされる仕事より大きいはずなので、$W'$ が負になるのはおかしいと気づけます。])
    #slip([表面 1 m² の内部エネルギーを、$sigma$ そのもの（0.0728 J）とする], [温度を保つために入る熱を数えていません。], [上の「極限」のとおり、正しいのは、$sigma$ が温度によらないときだけです。])
  ]
  #further[
    偏微分の順序を入れかえるだけで (1) の関係を出す方法を、第33巻第3節「マクスウェルの関係式」で学びます。$u$ が $T^4$ の何倍かは、熱力学だけでは決まらず、第45巻第9節「放射の法則」で求めます。
  ]
]
