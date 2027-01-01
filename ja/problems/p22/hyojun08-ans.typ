#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：H–B 平面の磁石の直線 B = μ0(H + M0)。H は M0 を、B は μ0M0 を1とする。真ん中の点で長方形の面積 −BH が最大。比べるための点 B = 0.85 の長方形（破線）
#let fig-line = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (5.0, 3.0)
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((-0.5 * sx, 0), (0, 0.5 * sy), fill: c.green-l, stroke: (paint: c.green, thickness: 0.8pt))
  rect((-0.15 * sx, 0), (0, 0.85 * sy), fill: none, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  line((-1.15 * sx, 0), (0.3 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 1.25 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.3 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$H_upright(m)$])
  content((0, 1.25 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$B_upright(m)$])
  line((-1.0 * sx, 0), (0.12 * sx, 1.12 * sy), stroke: (paint: c.blue, thickness: 1.5pt))
  circle((-0.5 * sx, 0.5 * sy), radius: 0.06, fill: c.green, stroke: none)
  circle((-0.15 * sx, 0.85 * sy), radius: 0.05, fill: c.sub, stroke: none)
  content((-0.5 * sx - 0.12, 0.5 * sy + 0.08), anchor: "south-east", lab(size: 8pt, fill: c.green)[面積がいちばん大きい])
  content((-0.325 * sx, 0.25 * sy), anchor: "center", lab(size: 8pt, fill: c.green)[$-B_upright(m) H_upright(m)$])
  content((-1.0 * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$-M_0$])
  content((-0.5 * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$-M_0 \/ 2$])
  line((-0.06, sy), (0.06, sy), stroke: st)
  content((0.14, sy - 0.03), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$mu_0 M_0 = 1.2$~T])
  line((0, 0.5 * sy), (0.08, 0.5 * sy), stroke: st)
  content((0.14, 0.5 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$0.60$~T])
})

#solution([8], level: "hyojun", title: [すき間に磁場をつくる、いちばん小さな磁石], aim: [「$bold(B)$ の流束が続く」と「$bold(H)$ の循環が0」の2つだけで、装置全体を解くこと。2つの量の積がいちばん大きくなるところを選んで、設計に使うこと。], fuda: "22-7, 22-8", back: [第8節のすき間のある鉄の輪と境界条件（磁場）、第7節の自由な電流がないときの $bold(H)$])[
  #plan[
    使う法則は2つです。$op("div") bold(B) = 0$ から、どの断面でも磁束が同じこと。自由な電流がないので、1周する道で $bold(H)$ の循環が0になること。それぞれから、磁石とすき間を結ぶ式が1つずつ出ます。

    2つの式をかけ合わせると、断面積と長さが体積にまとまります。すると、「磁石の体積を小さくする」という問いが、「$-B_upright(m) H_upright(m)$ を大きくする」という問いに変わります。
  ]
  #solve[
    #strong[(1)]　鉄の中の磁場 $B$ は、磁束が続くので、磁石の中やすき間と同じくらいの大きさです。鉄の中の磁場の強さは $H = B \/ (mu_upright(r) mu_0)$ なので、$mu_upright(r)$ がとても大きいと、すき間の $H = B \/ mu_0$ と比べて無視できるほど小さくなります。

    磁場は外へもれないので、磁石を通る磁束が、そのまますき間を通ります。
    $ B_upright(m) A_upright(m) = B_upright(g) A_upright(g) $
    次に、図1の破線を1周します。破線を縁とする面を通る自由な電流はないので、$bold(H)$ の循環は0です。鉄の中の分は0とみなせるので、磁石の分とすき間の分だけが残ります。
    $ H_upright(m) ell_upright(m) + H_upright(g) g = 0, quad "つまり" quad H_upright(m) ell_upright(m) = -H_upright(g) g $
    磁化の向きに磁束が通るので、すき間の $B_upright(g)$ は正で、$H_upright(g) = B_upright(g) \/ mu_0$ も正です。したがって $H_upright(m)$ は負です。磁石の中の $bold(H)$ は、磁化と逆を向きます。
    #kotae[鉄では $H = B \/ (mu_upright(r) mu_0)$ で、$mu_upright(r)$ がとても大きいから。\ $B_upright(m) A_upright(m) = B_upright(g) A_upright(g)$、$H_upright(m) ell_upright(m) = -H_upright(g) g$ で、$H_upright(m)$ は負。]

    #strong[(2)]　2つの式の、左辺どうし、右辺どうしをかけます。
    $ B_upright(m) A_upright(m) H_upright(m) ell_upright(m) = -B_upright(g) A_upright(g) H_upright(g) g $
    左辺の $A_upright(m) ell_upright(m)$ は $V_upright(m)$、右辺の $A_upright(g) g$ は $V_upright(g)$ です。すき間は真空なので $H_upright(g) = B_upright(g) \/ mu_0$ を入れ、両辺に $-1$ をかけると
    $ -B_upright(m) H_upright(m) V_upright(m) = B_upright(g)^2 / mu_0 V_upright(g) $
    となり、示す式になります。
    #kotae[磁束の式と循環の式をかけ合わせ、$H_upright(g) = B_upright(g) \/ mu_0$ を入れて、示せた。]

    #strong[(3)]　$B_upright(m) = mu_0 (H_upright(m) + M_0)$ は、傾き $mu_0$ の直線です。$H_upright(m) = 0$ で $B_upright(m) = mu_0 M_0$、$H_upright(m) = -M_0$ で $B_upright(m) = 0$ を通ります（図2）。$H_upright(m)$ は負、$B_upright(m)$ は正なので、磁石はこのあいだの部分で使われます。

    (2) の式の右辺は、$B_upright(g)$ と $V_upright(g)$ で決まっています。だから、$-B_upright(m) H_upright(m)$ が大きいほど、磁石の体積は小さくてすみます。$H_upright(m) = (B_upright(m) - mu_0 M_0) \/ mu_0$ を入れて、平方完成します。
    $ -B_upright(m) H_upright(m) = (B_upright(m) (mu_0 M_0 - B_upright(m))) / mu_0 = 1 / mu_0 (((mu_0 M_0)^2) / 4 - (B_upright(m) - (mu_0 M_0) / 2)^2) $
    いちばん大きいのは $B_upright(m) = mu_0 M_0 \/ 2 = 0.60$~T のときで、その値は $(mu_0 M_0)^2 \/ (4 mu_0)$ です。図2では、直線の上の点を角とする長方形の面積が $-B_upright(m) H_upright(m)$ にあたり、直線の真ん中で最大になります。

    これを (2) の式に入れて、$V_upright(m)$ について解きます。
    $ ((mu_0 M_0)^2) / (4 mu_0) V_upright(m) = B_upright(g)^2 / mu_0 V_upright(g), quad "つまり" quad V_upright(m) = (4 B_upright(g)^2) / ((mu_0 M_0)^2) V_upright(g) $
    #kotae[グラフは図2の直線。$B_upright(m) = mu_0 M_0 \/ 2 = 0.60$~T のとき、$V_upright(m) = 4 B_upright(g)^2 V_upright(g) \/ (mu_0 M_0)^2$。]

    #strong[(4)]　$B_upright(m) = 0.60$~T なので、断面積は磁束の式から $A_upright(m) = B_upright(g) A_upright(g) \/ (0.60 "T")$ です。長さは、循環の式の両辺に $mu_0$ をかけて求めます。磁石の中では $-mu_0 H_upright(m) = 1.2 - 0.60 = 0.60$~T、すき間では $mu_0 H_upright(g) = B_upright(g)$ です。したがって
    $ 0.60 "T" times ell_upright(m) = B_upright(g) g, quad "つまり" quad ell_upright(m) = (B_upright(g) g) / (0.60 "T") $
    です。すき間の体積は $V_upright(g) = 4.0 times 0.50 = 2.0$~cm³ なので、次の表のようになります。
    #align(center, table(columns: 5, align: (center, center, center, center, center), inset: (x: 8pt, y: 4pt), stroke: 0.5pt + c.sub,
      [$B_upright(g)$], [$A_upright(m)$], [$ell_upright(m)$], [$V_upright(m)$], [$V_upright(m) \/ V_upright(g)$],
      [0.60 T], [4.0 cm²], [5.0 mm], [2.0 cm³], [1],
      [1.2 T], [8.0 cm²], [10 mm], [8.0 cm³], [4],
    ))
    すき間の磁場を2倍にすると、断面積も長さも2倍になり、体積は4倍要ります。

    導線を巻いたときは、循環は囲む自由な電流 $N I$ に等しくなります。鉄の中の分は0とみなせるので、すき間の分だけが残ります。
    $ N I = H_upright(g) g = (B_upright(g) g) / mu_0 = (1.2 times 5.0 times 10^(-3)) / (4 pi times 10^(-7)) approx 4.8 times 10^3 "A" $
    たとえば、1000回巻いた導線に 4.8 A を流し続けなければなりません。

    磁石では、中の $H_upright(m)$ が磁化と逆を向くので、$-H_upright(m) ell_upright(m)$ が、この $N I$ と同じ $4.8 times 10^3$~A になります。すき間を横切るのに要る $bold(H)$ の線積分を、磁石は電流なしで受けもっています。電流を流し続けなくてよいので、導線の抵抗による発熱もありません。
    #kotae[$0.60$~T では $A_upright(m) = 4.0$~cm²、$ell_upright(m) = 5.0$~mm、$V_upright(m) = 2.0$~cm³。\ $1.2$~T では $A_upright(m) = 8.0$~cm²、$ell_upright(m) = 10$~mm、$V_upright(m) = 8.0$~cm³。\ $N I approx 4.8 times 10^3$~A。磁石は、すき間の分の $bold(H)$ の線積分を、電流なしで受けもつ。]
  ]
  #zu([2], fig-line, [磁石の中の $H_upright(m)$ と $B_upright(m)$ の関係（青の直線）。直線の上の点を角とする長方形の面積が $-B_upright(m) H_upright(m)$。真ん中の点の長方形（緑）がいちばん大きく、ほかの点の長方形（破線）は、縦に長くても横に長くても、面積が小さくなる。])
  #verify(
    unit: [$B H$ の単位は T·A/m です。T は N/(A·m) なので、N/m² = J/m³ で、体積をかけるとエネルギーの単位になります。(2) は、両辺とも J でそろっています。],
    limit: [すき間をなくす（$g -> 0$）と、循環の式から $H_upright(m) -> 0$、$B_upright(m) -> mu_0 M_0$ です。すき間のない輪の磁石では、磁化が途切れる面がなく、中に逆向きの $bold(H)$ が生まれないことと合います。],
    number: [(4) の $1.2$~T の場合を、もとの式に戻します。磁束（T·cm²）は、磁石で $0.60 times 8.0 = 4.8$、すき間で $1.2 times 4.0 = 4.8$ と等しくなります。$mu_0 H$ と長さの積（T·mm）の大きさも、磁石で $0.60 times 10 = 6.0$、すき間で $1.2 times 5.0 = 6.0$ と等しくなります。],
  )
  #pitfall[
    #slip([(3) で、磁石をいちばん強く使おうとして $B_upright(m) = mu_0 M_0 = 1.2$~T とする], [このとき $H_upright(m) = 0$ なので、すき間の分の線積分を受けもつものがなくなります。], [$-B_upright(m) H_upright(m) = 0$ となり、(2) の式から、磁石の体積が限りなく大きくなってしまいます。])
    #slip([(1) で、$H_upright(m) ell_upright(m) = H_upright(g) g$ とする], [循環が0なので、2つの分は打ち消し合わなければなりません。磁束の式と同じ形だと思いこむと、符号を落とします。], [$H_upright(m)$ が正になり、(2) の左辺が負、右辺が正となって合いません。])
    #slip([(4) で「磁場を2倍にするには、磁石も2倍の体積があればよい」とする], [すき間の磁場を2倍にすると、磁束も、すき間の $bold(H)$ の線積分も2倍になります。前者は断面積、後者は長さで受けもつので、両方が2倍要ります。], [(3) の式で、$V_upright(m)$ が $B_upright(g)^2$ に比例していることを確かめます。])
  ]
  #further[
    実際の装置では、磁場の一部が、すき間を通らずに外へもれます。そのため、磁石の体積は、ここで求めた値より大きくしなければなりません。磁石をすき間のすぐそばに置くと、もれを減らせます。また、$-B_upright(m) H_upright(m)$ の最大値（この磁石では約 $2.9 times 10^5$~J/m³）は、磁石の材料の強さを比べる数としてよく使われます。
  ]
]
