#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：緯線 θ0 = 60° に沿った平行移動を、緯線で球に接する円すいで考える。
// 左：球（半径 a）の断面と接する円すい（頂点は北極の上、母線の長さ a tan θ0）。
// 右：円すいを切り開いた扇形（中心角 2π cos θ0 = π）。扇形の上では平行移動は平らな平面の平行移動なので、矢印（緑）はどこでも同じ向き。
// 巻きもどすと、1周して戻った矢印は、はじめの矢印から 2π(1 − cos θ0) だけ回っている。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.2
  let t0 = 60deg
  circle((0, 0), radius: a, stroke: 0.8pt + c.ink)
  let P1 = (a * calc.sin(t0), a * calc.cos(t0))
  let P2 = (-a * calc.sin(t0), a * calc.cos(t0))
  let apex = (0, a / calc.cos(t0))
  line(P2, apex, P1, stroke: 1pt + c.orange)
  line(P2, P1, stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  circle(P1, radius: 0.045, fill: c.blue, stroke: none)
  circle(P2, radius: 0.045, fill: c.blue, stroke: none)
  line((0, 0), P1, stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((0, 0), apex, stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  arc((0, 0), start: 90deg, stop: 90deg - t0, radius: 0.2, anchor: "origin", stroke: 0.5pt + c.sub)
  content((0.19, 0.41), anchor: "center", lab(size: 8pt, fill: c.sub)[$theta_0$])
  content((apex.at(0) + 0.1, apex.at(1)), anchor: "west", lab(size: 7.5pt, fill: c.orange)[接する円すい])
  content((0, -a - 0.12), anchor: "north", lab(size: 8pt)[緯線（青）で球に接する円すい])
  // 切り開いた扇形（中心角 π、半径 L = a tan θ0 を縮めてかく）
  let cx = 4.6
  let cy = -0.25
  let L = 1.45
  arc((cx, cy), start: 0deg, stop: 180deg, radius: L, anchor: "origin", stroke: 1pt + c.blue, fill: c.orange-l)
  line((cx - L, cy), (cx + L, cy), stroke: 1pt + c.orange)
  circle((cx, cy), radius: 0.04, fill: c.ink, stroke: none)
  for ang in (40deg, 90deg, 140deg) {
    let Q = (cx + L * calc.cos(ang), cy + L * calc.sin(ang))
    line(Q, (Q.at(0) + 0.38, Q.at(1) + 0.18), stroke: 1.2pt + c.green, mark: (end: "stealth", fill: c.green, scale: 0.4))
  }
  let Qs = (cx + L, cy)
  let Qe = (cx - L, cy)
  line(Qs, (Qs.at(0) + 0.38, Qs.at(1) + 0.18), stroke: 1.4pt + c.green, mark: (end: "stealth", fill: c.green, scale: 0.45))
  line(Qe, (Qe.at(0) + 0.38, Qe.at(1) + 0.18), stroke: 1.4pt + c.green, mark: (end: "stealth", fill: c.green, scale: 0.45))
  content((Qs.at(0), Qs.at(1) - 0.08), anchor: "north", lab(size: 7.5pt)[出発])
  content((Qe.at(0), Qe.at(1) - 0.08), anchor: "north", lab(size: 7.5pt)[1周後])
  content((cx, cy - 0.5), anchor: "north", lab(size: 7.5pt)[中心角$2 pi cos theta_0$（$theta_0 = 60 degree$で$pi$）])
  content((cx, -a - 0.12), anchor: "north", lab(size: 8pt)[切り開いた円すい])
})

// 図6.2：北極の真上から見た球（正射影）。北緯 45° の2点 A（経度 0°）と B（経度 90°）を結ぶ、緯線に沿った道（橙の破線）と大円（青）。
// 大円は北極の側にふくらみ、短い。
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.25
  circle((0, 0), radius: a, stroke: 0.8pt + c.ink)
  let lat = 45deg
  let rr = a * calc.cos(lat)
  circle((0, 0), radius: rr, stroke: 0.4pt + c.line)
  arc((0, 0), start: 0deg, stop: 90deg, radius: rr, anchor: "origin", stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  // 大円：単位ベクトル A、B の間を球面上で補間して、xy 平面に射影
  let A = (calc.cos(lat), 0, calc.sin(lat))
  let B = (0, calc.cos(lat), calc.sin(lat))
  let om = calc.acos(A.at(0) * B.at(0) + A.at(1) * B.at(1) + A.at(2) * B.at(2))
  let pts = range(0, 41).map(k => {
    let t = k / 40
    let wa = calc.sin((1 - t) * om) / calc.sin(om)
    let wb = calc.sin(t * om) / calc.sin(om)
    (a * (wa * A.at(0) + wb * B.at(0)), a * (wa * A.at(1) + wb * B.at(1)))
  })
  line(..pts, stroke: 1.4pt + c.blue)
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((-0.08, -0.06), anchor: "north-east", lab(size: 7.5pt)[北極])
  circle((rr, 0), radius: 0.06, fill: c.ink, stroke: none)
  circle((0, rr), radius: 0.06, fill: c.ink, stroke: none)
  content((rr + 0.08, -0.05), anchor: "north-west", lab(size: 8pt)[A])
  content((-0.08, rr + 0.05), anchor: "south-east", lab(size: 8pt)[B])
  content((a + 0.15, 0.9), anchor: "west", lab(size: 7.5pt, fill: c.blue)[大円])
  content((a + 0.15, 0.5), anchor: "west", lab(size: 7.5pt, fill: c.orange)[緯線に沿った道])
})

#opener(no: 6, title: [平行移動と測地線], subtitle: [向きを変えずに運ぶことと、いちばんまっすぐな線])

#goals(time: [80〜100~分],
  [曲線に沿った#strong[平行移動]を共変微分で定義し、極座標と球面で計算できる],
  [球面の緯線に沿って1~周平行移動すると、ベクトルが回ることを示せる],
  [#strong[測地線]の方程式を、平行移動と長さの変分の両方から導き、大円が測地線になることを確かめられる],
)

#prereq[#box[第3節]（球面）、#box[第4節]（共変微分、球面のクリストッフェル記号）、#box[第7巻]#sym.wj;#box[第8節]（フーコーの振り子）、#box[第12巻]#sym.wj;#box[第3節]（オイラー-ラグランジュ方程式）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

平らな空間では、ベクトルを別の点へ「向きを変えずに」運ぶことは簡単です。成分をそのまま写せばよいからです。

曲がった面の上では、「同じ向き」の意味から決め直す必要があります。この節では、共変微分を使って、向きを変えずに運ぶ方法（平行移動）を決めます。

自分の進む向きを平行移動しながら進む曲線（測地線）は、曲がった面の上のいちばんまっすぐな線で、一般相対論では自由に落ちる物体の道すじになります。

#recall(src: [#box[第3・4節]、#box[第12巻]#sym.wj;#box[第3節]、#box[第7巻]#sym.wj;#box[第8節]])[
  - 球面（#box[第3・4節]）：半径$a$の球面の計量は$dif s^2 = a^2 dif theta^2 + a^2 sin^2 theta dif phi^2$で、0でないクリストッフェル記号は$Gamma^theta_(phi phi) = -sin theta cos theta$、$Gamma^phi_(theta phi) = Gamma^phi_(phi theta) = cos theta slash sin theta$です。
  - 共変微分（#box[第4節]）：$nabla_j V^k = partial_j V^k + Gamma^k_(j i) V^i$です。計量の共変微分は0です。
  - オイラー-ラグランジュ方程式（#box[第12巻]#sym.wj;#box[第3節]）：積分$integral L(x, dot(x)) dif s$（点は$s$での微分）を停留させる曲線は、次の式を満たします。
    $ dif / (dif s) (partial L) / (partial dot(x)^k) - (partial L) / (partial x^k) = 0 $
  - フーコーの振り子（#box[第7巻]#sym.wj;#box[第8節]）：北緯$lambda$では、振動面が地面に対して、上から見て時計回りに角速度$omega sin lambda$で回ります（$omega$は地球の自転の角速度）。
]

#part[平行移動]

#step(1, [曲線に沿った微分])[
  曲線を、パラメーター$s$の関数$x^i (s)$で表し、曲線の上の各点にベクトル$V^i (s)$があるとします。

  #box[第4節]の共変微分$nabla_j V^k$に$upright(d) x^j slash upright(d) s$をかけて足すと、連鎖律$(upright(d) x^j slash upright(d) s) partial_j V^k = upright(d) V^k slash upright(d) s$から
  $ (D V^k) / (dif s) = (dif V^k) / (dif s) + Gamma^k_(j i) (dif x^j) / (dif s) V^i $
  になります。曲線に沿って進んだときの、ベクトルとしての本当の変化の割合です。平らな空間では、ベクトル$bold(V)$そのものの微分の成分です。
]

#definition(title: [定義　平行移動])[
  曲線に沿った共変微分が0になるように、つまり$D V^k slash upright(d) s = 0$となるようにベクトルを運ぶことを、#strong[平行移動]（parallel transport）と呼びます。成分で書くと
  $ (dif V^k) / (dif s) + Gamma^k_(j i) (dif x^j) / (dif s) V^i = 0 $
  です。出発点のベクトルを決めると、この1~階の微分方程式で、曲線の上のベクトルが決まります。
]

#step(2, [長さと角度は変わらない])[
  2~つのベクトル$U^i$、$V^i$を同じ曲線に沿って平行移動するとき、内積$g_(i j) U^i V^j$の変化の割合は、計量の共変微分が0なので
  $ dif / (dif s) (g_(i j) U^i V^j) = g_(i j) (D U^i) / (dif s) V^j + g_(i j) U^i (D V^j) / (dif s) = 0 $
  です（確認問題6.3(2)）。平行移動では、ベクトルの長さと、2~つのベクトルのなす角は変わりません。

  平らな空間では、平行移動は直交座標の成分を変えないことで、どの道を通っても同じ結果になります（確認問題6.1(1)）。
]

#step(3, [緯線に沿った平行移動])[
  半径$a$の球面の緯線$theta = theta_0$に沿って、$s = phi$として平行移動します。$dif theta slash upright(d) s = 0$、$dif phi slash upright(d) s = 1$なので、方程式は
  $ (dif V^theta) / (dif phi) - sin theta_0 cos theta_0 V^phi = 0, quad (dif V^phi) / (dif phi) + (cos theta_0) / (sin theta_0) V^theta = 0 $
  です。長さのある成分$u = a V^theta$（南向き）、$w = a sin theta_0 V^phi$（東向き）で書きかえると
  $ (dif u) / (dif phi) = cos theta_0 thin w, quad (dif w) / (dif phi) = -cos theta_0 thin u $
  です。解は$u = U cos(phi cos theta_0)$、$w = -U sin(phi cos theta_0)$で、ベクトルは、その場所の東西南北に対して、上から見て時計回りに角$phi cos theta_0$だけ回ります（はじめ南を向いていれば、次に西のほうへ向きます）。

  1~周（$phi$が$2 pi$）すると、その場所の東西南北に対して時計回りに$2 pi cos theta_0$~回り、もとの向きに戻りません。

  これは、反時計回りに$2 pi - 2 pi cos theta_0 = 2 pi (1 - cos theta_0)$~回った向きと同じです（図6.1）。
]

#zu("6.1", fig61, [緯線（青、$theta_0 = 60 degree$）に沿った平行移動。緯線で球に接する円すい（橙、確認問題3.1で$alpha = 90 degree - theta_0$）の上で平行移動の式を書くと、ステップ3と同じ式になる。切り開くと中心角$2 pi cos theta_0$の扇形で、その上では平らな平面の平行移動になる。同じ向きの矢印（緑）を巻きもどすと、1~周後の矢印は出発の矢印から反時計回りに$2 pi (1 - cos theta_0)$~回っている。])

#example("read-6",split:false,title: [フーコーの振り子と平行移動])[
  振り子の振動面の向きは、つり下げ点が地球の自転で緯線に沿って運ばれるあいだ、平行移動されます（振り子に、水平の向きを回すトルクははたらかないからです）。

  1~日に1~周すると、ステップ3から、振動面はその場所の東西南北に対して$2 pi cos theta_0$だけ回ります。北緯$lambda$では$cos theta_0 = sin lambda$なので、1~日に$2 pi sin lambda$、つまり角速度$omega sin lambda$です。

  #box[第7巻]で回転座標系の慣性力から求めた値と一致します。東京（北緯$35.7 degree$）では、1~日に$360 degree times sin 35.7 degree approx 210 degree$~回ります。
]

#part[測地線]

#step(4, [自分の向きを平行移動する曲線])[
  曲線の接ベクトル$dot(x)^i = upright(d) x^i slash upright(d) s$そのものを平行移動します。$D dot(x)^k slash upright(d) s = 0$から
  $ (dif^2 x^k) / (dif s^2) + Gamma^k_(i j) (dif x^i) / (dif s) (dif x^j) / (dif s) = 0 $
  です。進む向きを、面の上で変えずに進む曲線です。ステップ2から、$g_(i j) dot(x)^i dot(x)^j$（速さの2~乗）はこの曲線の上で一定なので、$s$は弧の長さに比例します。
]

#step(5, [長さを停留させる曲線])[
  曲線の長さは$integral sqrt(g_(i j) dot(x)^i dot(x)^j) dif s$です。速さが一定のパラメーターをとると、この積分を停留させる曲線は、$L = (1 slash 2) g_(i j) dot(x)^i dot(x)^j$の積分を停留させる曲線と同じです（#h(1.2pt)$sqrt(2 L)$の微分は$L$の微分の$1 slash sqrt(2 L)$~倍で、#h(1.2pt)$sqrt(2 L)$が一定ならオイラー-ラグランジュ方程式は同じ形になるからです）。$L$でオイラー-ラグランジュ方程式を書くと
  $ dif / (dif s) (g_(k i) dot(x)^i) - 1 / 2 partial_k g_(i j) dot(x)^i dot(x)^j = g_(k i) dot.double(x)^i + partial_j g_(k i) dot(x)^j dot(x)^i - 1 / 2 partial_k g_(i j) dot(x)^i dot(x)^j = 0 $
  です。第2~項を$i$と$j$について対称な形$(1 slash 2)(partial_j g_(k i) + partial_i g_(k j)) dot(x)^i dot(x)^j$に書きかえ、$g^(l k)$をかけると、#box[第4節]の定理の$Gamma^l_(i j)$がそのまま現れて、ステップ4の式になります。
]

#theorem(title: [定理　測地線の方程式])[
  次の方程式を満たす曲線を、#strong[測地線]（geodesic）と呼びます。
  $ (dif^2 x^k) / (dif s^2) + Gamma^k_(i j) (dif x^i) / (dif s) (dif x^j) / (dif s) = 0 $
  測地線は、接ベクトルを平行移動しながら進む曲線（いちばんまっすぐな線）で、2~点を結ぶ曲線のうち長さが停留するものです。

  測地線の短い部分は、両端を結ぶいちばん短い線です。$s$は弧の長さに比例します。
]

#readeq[
  - #strong[確かめ]：平面の直交座標では$Gamma = 0$なので$dif^2 x^k slash upright(d) s^2 = 0$で、測地線は直線です。
]

#step(6, [球面の測地線は大円])[
  赤道$theta = pi slash 2$、$phi = s$を入れると、$theta$の式は$dot.double(theta) + Gamma^theta_(phi phi) dot(phi)^2 = 0 - sin(pi slash 2) cos(pi slash 2) = 0$、$phi$の式は$dot.double(phi) + 2 Gamma^phi_(theta phi) dot(theta) dot(phi) = 0$で、どちらも満たします。球面を回しても、方程式の形（計量）は変わらないので、赤道を回した大円（球の中心を通る平面と球面の交わり）は、すべて測地線です（図6.2）。

  一方、緯線$theta = theta_0 != pi slash 2$は、$theta$の式の第2~項が0でないので、測地線ではありません。
]

#zu("6.2", fig62, [北極の真上から見た球。北緯$45 degree$で経度が$90 degree$ちがう2~点A、Bを結ぶ道。大円（青）は北極の側にふくらみ、緯線に沿った道（橙）より短い。])

#stuck[
  #qa(
    [なぜ、長さの積分ではなく$L = (1 slash 2) g_(i j) dot(x)^i dot(x)^j$の積分を使ってよいのですか。],
    [長さの積分は根号を含み、パラメーターを取りかえても値が変わらないので、方程式がパラメーターを決めず、扱いにくいからです。速さが一定のパラメーターでは、2~つの積分を停留させる曲線は同じです（ステップ5）。],
  )
]

#misread[
  「測地線は、どの2~点を結ぶ線の中でも、いつもいちばん短い」は誤りです。大円の上の2~点は、短いほうの弧でも、長いほうの弧でも結べます。

  どちらも測地線ですが、短いのは一方だけです。近くの2~点でも、長いほうの弧は測地線です。いちばん短いと言えるのは、測地線の短い部分です。
]

#summary[平行移動は、曲がった面の上で向きを変えずにベクトルを運ぶ方法です。\ 自分の接ベクトルを平行移動する曲線が測地線で、長さを停留させます。]

#exercise("E6-0", [トーラスを1周する測地線],kind:[例題])[
トーラスの計量は$dif s^2=(3+cos v)^2 dif u^2+upright(d) v^2$です。$u=t,v=v_0$とおき、$0 <= v_0 < 2 pi$のうち、この円が測地線になる値をすべて求めてください。それぞれの円の長さも求めましょう。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  平面の極座標で調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　半径$R$の円$r = R$に沿って$s = phi$として平行移動する方程式を書き、$V^r = cos phi$、$V^phi = -sin phi slash R$（$x$の向きの一定のベクトル）が解になることを確かめなさい。],
    [(2)　直線$x = 1$を$y = s$で表すと、$r = sqrt(1 + s^2)$、$phi = arctan s$です。これが、極座標の測地線の方程式を満たすことを確かめなさい。],
    [(3)　(2)の直線で、速さの2~乗$dot(r)^2 + r^2 dot(phi)^2$を求め、速さが変わらないことを確かめなさい。],
  )
]

#exercise("s6.2", [6.2])[
  半径$a$の球面で、北極からの角を$theta$、経度を$phi$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　緯線$theta=theta_0$に沿って東へ運びます。南向きと東向きの単位ベクトルに沿う成分$u = U cos(phi cos theta_0)$、$w = -U sin(phi cos theta_0)$が、平行移動の方程式$upright(d) u slash upright(d) phi=w cos theta_0$、$upright(d) w slash upright(d) phi=-u cos theta_0$を満たすことを確かめなさい。$theta_0 = 60 degree$で1~周したとき、ベクトルはその場所の東西南北に対して何度回っていますか。],
    [(2)　$L=a^2 (dot(theta)^2+sin^2 theta thin dot(phi)^2) slash 2$が$phi$を含まないことから、球面の測地線の上で$sin^2 theta thin dot(phi)$が一定になることを示しなさい。経線（$phi$が一定）が測地線になることも確かめなさい。],
    [(3)　地球を半径6371~kmの球とし、北緯$45 degree$で経度が$90 degree$ちがう2~点を結ぶ、緯線に沿った道と大円の道の長さを求めなさい。],
  )
]

#exercise("s6.3", [6.3])[
  測地線の性質を確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　極座標で、$L = (1 slash 2)(dot(r)^2 + r^2 dot(phi)^2)$のオイラー-ラグランジュ方程式を書き、加速度の両成分を0とおいた式と一致することを確かめなさい。],
    [(2)　曲線に沿って2つのベクトルの内積$g_(i j) U^i V^j$を微分し、両ベクトルの共変微分で表すとき、#h(1.2pt)$nabla g = 0$がどこで使われているかを説明しなさい。],
    [(3)　半径$b$の円柱$dif s^2 = b^2 dif phi^2 + dif z^2$で、$phi = s$、$z = k s$（$k$は定数）のらせんが測地線になることを示し、円柱を切り開くと何に見えるかを答えなさい。],
  )
]

#deepdive[
  1~周で回る角$2 pi (1 - cos theta_0)$は、緯線が囲む北極側の面積$2 pi a^2 (1 - cos theta_0)$（#box[第3節]の確認問題3.2）に、曲がりの大きさ$1 slash a^2$をかけたものです。

  #box[第7節]で、小さな閉じた曲線について導きます。時空の測地線は、#box[第48巻]#sym.wj;#box[第4節]「自由落下は測地線」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([平行移動を共変微分で定義し、極座標と球面で計算できる], [ステップ1〜3、定義（平行移動）、確認問題6.1(1)・6.2(1)・6.3(2)]),
  ([緯線に沿って1~周平行移動するとベクトルが回ることを示せる], [ステップ3、図6.1、#study-ref("read-6")[解説例「フーコーの振り子と平行移動」]、確認問題6.2(1)]),
  ([測地線の方程式を2~通りに導き、大円が測地線になることを確かめられる], [ステップ4〜6、定理（測地線の方程式）、図6.2、手が止まりやすいところ、よくある誤解、確認問題6.1(2)(3)・6.2(2)(3)・6.3(1)(3)]),
)

#nextsec([第7節　曲率])[
  小さな閉じた曲線に沿ってベクトルを1~周平行移動したときの回り方から、曲がりを表すテンソル（リーマン曲率テンソル）を作ります。共変微分の順番を入れかえた差としても表し、球面と平面で計算します。
]
]
