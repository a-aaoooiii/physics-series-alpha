#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.1：ステップ3の積分路。極は q = k の少し上と q = −k の少し下。実軸と上半分の大きな半円で閉じる。
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((-3.4, 0), (3.6, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.0), (0, 3.4), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.65, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$op("Re") q$])
  content((0.12, 3.35), anchor: "west", lab(size: 8pt, fill: c.sub)[$op("Im") q$])
  let R = 2.8
  line((-R, 0), (R, 0), stroke: 1.3pt + c.blue)
  arc((0, 0), start: 0deg, stop: 180deg, radius: R, anchor: "origin", stroke: 1.3pt + c.blue)
  line((0.6, 0), (1.0, 0), stroke: 1.3pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.55))
  line((-1.0, 0), (-0.6, 0), stroke: 1.3pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.55))
  line((R * calc.cos(95deg), R * calc.sin(95deg)), (R * calc.cos(100deg), R * calc.sin(100deg)), stroke: 1.3pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.55))
  circle((1.6, 0.28), radius: 0.08, fill: c.orange, stroke: none)
  circle((-1.6, -0.28), radius: 0.08, fill: c.orange, stroke: none)
  content((1.6, 0.42), anchor: "south", lab(size: 8pt, fill: c.orange)[$q = k$の少し上])
  content((-1.6, -0.42), anchor: "north", lab(size: 8pt, fill: c.orange)[$q = -k$の少し下])
  content((R * calc.cos(40deg) + 0.12, R * calc.sin(40deg) + 0.1), anchor: "south-west", lab(size: 8pt, fill: c.blue)[大きな半円（積分は0）])
})

// 図8.2：(a) 遠くの点 r から見ると、|r − r'| は r より r̂·r' だけ短い。(b) 入ってくる波数ベクトル k、出ていく k'、その差 q。
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  circle((0, 0), radius: 1.0, fill: c.gray-l, stroke: none)
  content((0, -1.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$V$が0でない範囲])
  let th = 20deg
  let P = (4.6 * calc.cos(th), 4.6 * calc.sin(th))
  line((0, 0), P, stroke: 0.7pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  content((P.at(0) + 0.08, P.at(1)), anchor: "west", lab(size: 8pt)[$bold(r)$（遠くの点）])
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((-0.08, 0.0), anchor: "east", lab(size: 8pt)[O])
  let rp = (0.45, 0.72)
  let t = 0.45 * calc.cos(th) + 0.72 * calc.sin(th)
  let F = (t * calc.cos(th), t * calc.sin(th))
  line((0, 0), F, stroke: 2.2pt + c.orange)
  line(rp, F, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line(rp, P, stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
  circle(rp, radius: 0.06, fill: c.blue, stroke: none)
  content((rp.at(0) - 0.05, rp.at(1) + 0.02), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$bold(r)'$])
  content((1.1, 0.05), anchor: "north-west", lab(size: 8pt, fill: c.orange)[$hat(bold(r)) dot bold(r)'$])
  content((2.5, -0.9), anchor: "north", lab(size: 8.5pt)[(a)])
  let x0 = 7.9
  let K = 2.6
  let al = 50deg
  line((x0, 0), (x0 + K, 0), stroke: 1.1pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.45))
  content((x0 + K / 2, -0.1), anchor: "north", lab(size: 8pt, fill: c.blue)[$bold(k)$（入ってくる）])
  let Kp = (x0 + K * calc.cos(al), K * calc.sin(al))
  line((x0, 0), Kp, stroke: 1.1pt + c.orange, mark: (end: "stealth", fill: c.orange, scale: 0.45))
  content((x0 + 0.5 * K * calc.cos(al) - 0.15, 0.5 * K * calc.sin(al) + 0.1), anchor: "east", lab(size: 8pt, fill: c.orange)[$bold(k)'$（出ていく）])
  line((x0 + K, 0), Kp, stroke: 1.1pt + c.green, mark: (end: "stealth", fill: c.green, scale: 0.45))
  content((x0 + K - 0.05, 1.15), anchor: "west", lab(size: 8pt, fill: c.green)[$bold(q) = bold(k)' - bold(k)$])
  arc((x0, 0), start: 0deg, stop: al, radius: 0.7, anchor: "origin", stroke: 0.6pt + c.ink)
  content((x0 + 0.85 * calc.cos(25deg), 0.85 * calc.sin(25deg)), anchor: "west", lab(size: 8pt)[$theta$])
  content((x0 + 1.3, -0.9), anchor: "north", lab(size: 8.5pt)[(b)])
})

// 図8.3：電子と水素原子の散乱のボルン近似の散乱振幅（青）と、陽子1つによるラザフォードの散乱振幅 2/(a0 q²)（橙の破線）。
#let fig83 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let deh = ((0.0, 1.0000), (0.1, 0.9963), (0.2, 0.9852), (0.3, 0.9672), (0.4, 0.9430), (0.5, 0.9135), (0.6, 0.8796), (0.7, 0.8423), (0.8, 0.8026), (0.9, 0.7616), (1.0, 0.7200), (1.1, 0.6786), (1.2, 0.6380), (1.3, 0.5986), (1.4, 0.5608), (1.5, 0.5248), (1.6, 0.4908), (1.7, 0.4588), (1.8, 0.4289), (1.9, 0.4010), (2.0, 0.3750), (2.1, 0.3509), (2.2, 0.3286), (2.3, 0.3080), (2.4, 0.2889), (2.5, 0.2713), (2.6, 0.2550), (2.7, 0.2399), (2.8, 0.2260), (2.9, 0.2131), (3.0, 0.2012), (3.1, 0.1901), (3.2, 0.1799), (3.3, 0.1704), (3.4, 0.1616), (3.5, 0.1534), (3.6, 0.1457), (3.7, 0.1386), (3.8, 0.1320), (3.9, 0.1258), (4.0, 0.1200), (4.1, 0.1146), (4.2, 0.1095), (4.3, 0.1047), (4.4, 0.1003), (4.5, 0.0961), (4.6, 0.0921), (4.7, 0.0884), (4.8, 0.0849), (4.9, 0.0816), (5.0, 0.0785), (5.1, 0.0755), (5.2, 0.0727), (5.3, 0.0701), (5.4, 0.0676), (5.5, 0.0652), (5.6, 0.0630), (5.7, 0.0608), (5.8, 0.0588), (5.9, 0.0568), (6.0, 0.0550))
  let dru = ((1.500, 0.8889), (1.600, 0.7812), (1.700, 0.6920), (1.800, 0.6173), (1.900, 0.5540), (2.000, 0.5000), (2.100, 0.4535), (2.200, 0.4132), (2.300, 0.3781), (2.400, 0.3472), (2.500, 0.3200), (2.600, 0.2959), (2.700, 0.2743), (2.800, 0.2551), (2.900, 0.2378), (3.000, 0.2222), (3.100, 0.2081), (3.200, 0.1953), (3.300, 0.1837), (3.400, 0.1730), (3.500, 0.1633), (3.600, 0.1543), (3.700, 0.1461), (3.800, 0.1385), (3.900, 0.1315), (4.000, 0.1250), (4.100, 0.1190), (4.200, 0.1134), (4.300, 0.1082), (4.400, 0.1033), (4.500, 0.0988), (4.600, 0.0945), (4.700, 0.0905), (4.800, 0.0868), (4.900, 0.0833), (5.000, 0.0800), (5.100, 0.0769), (5.200, 0.0740), (5.300, 0.0712), (5.400, 0.0686), (5.500, 0.0661), (5.600, 0.0638), (5.700, 0.0616), (5.800, 0.0595), (5.900, 0.0575), (6.000, 0.0556))
  let sx = 1.0
  let sy = 3.0
  let P(x, y) = (x * sx, y * sy)
  line(P(0, 0), P(6.4, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(0, 0), P(0, 1.25), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(6.45, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$q a_0$])
  content((0.1, 1.25 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$f slash a_0$])
  for x in (2, 4, 6) {
    line(P(x, 0), (x * sx, -0.08), stroke: 0.5pt + c.sub)
    content((x * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[#str(x)])
  }
  content((0, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[0])
  for (y, t) in ((0.5, "0.5"), (1.0, "1")) {
    line(P(0, y), (-0.08, y * sy), stroke: 0.5pt + c.sub)
    content((-0.12, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#t])
  }
  line(..dru.map(((a, b)) => P(a, b)), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  line(..deh.map(((a, b)) => P(a, b)), stroke: 1.3pt + c.blue)
  content(P(0.35, 1.08), anchor: "west", lab(size: 8pt, fill: c.blue)[電子と水素原子（ボルン近似）])
  content(P(1.9, 0.72), anchor: "west", lab(size: 8pt, fill: c.orange)[陽子1つ：$2 slash (q a_0)^2$])
})

#opener(no: 8, title: [ボルン近似], subtitle: [ポテンシャルが弱いとき、散乱振幅はそのフーリエ変換で決まる])

#goals(time: [80〜100分],
  [#strong[外向き球面波のグリーン関数]を、フーリエ変換と留数定理で作り、シュレディンガー方程式を積分の形に書き直せる],
  [ポテンシャルが弱いとき、散乱振幅がポテンシャルのフーリエ変換になること（#strong[ボルン近似]）を導き、中心力の場合に計算できる],
  [遮蔽されたクーロン力からラザフォードの散乱公式を導き、ボルン近似が使える条件を見積もれる],
)

#prereq[#box[第7節]（散乱振幅）、#box[第27巻]#box[第7節]（3~次元のフーリエ変換、外へ向かう球面波）、#box[第25巻]#box[第10・11節]（留数定理、ジョルダンの補題）、#box[第7巻]#box[第10節]（ラザフォードの散乱公式）、#box[第40巻]#box[第6節]（運動量の固有状態）、#box[第43巻]#box[第8節]（電子の雲のポテンシャル。#study-ref("read-9")[解説例「電子と水素原子の散乱」]で言い直します）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第7節]で、散乱振幅$f$から微分断面積が決まることを見ました。では、$f$はポテンシャル$V$からどう計算すればよいのでしょうか。

遠くの形に条件をつけてシュレディンガー方程式を解くのは、一般にはむずかしい問題です。この節では、方程式を積分の形に書き直し、ポテンシャルが弱いときに使える近似を導きます。

結果は単純で、散乱振幅はポテンシャルのフーリエ変換で決まります。クーロン力に当てはめると、#box[第7巻]で古典力学から求めたラザフォードの散乱公式が、そのまま出てきます。

#recall(src: [#box[第27巻]#box[第7節]、#box[第25巻]#box[第10・11節]、#box[第7巻]#box[第10節]、#box[第40巻]#box[第6節]])[
  - 3~次元のフーリエ変換（#box[第27巻]#box[第7節]）：
    $ tilde(h)(bold(q)) = integral h ee^(-ii bold(q) dot bold(r)) dif V, quad h = integral tilde(h) ee^(ii bold(q) dot bold(r)) (dif^3 q) / (2 pi)^3 $
    です。#h(1.2pt)$nabla^2$は$-q^2$~倍に、$delta^3 (bold(r))$は1になります。向きの積分は
    $ integral ee^(ii q r cos alpha) dif Omega = 4 pi (sin q r) / (q r) $
    です（$alpha$は$bold(q)$と$bold(r)$のなす角）。
  - 外へ向かう球面波（#box[第27巻]#box[第7節]）：$(nabla^2 med + med k^2) (ee^(ii k r) slash (4 pi r)) = -delta^3 (bold(r))$です。
  - 留数定理とジョルダンの補題（#box[第25巻]#box[第10・11節]）：閉じた曲線に沿った反時計回りの積分は、内側の極の留数の和の$2 pi ii$~倍です。1位の極$z_0$の留数は、$z - z_0$をかけて$z -> z_0$とした値です。$r > 0$で、#h(1.2pt)$abs(q) -> infinity$のとき$g(q) -> 0$なら、上半分の大きな半円の上の$ee^(ii q r) g(q)$の積分は0に近づきます。
  - ラザフォードの散乱公式（#box[第7巻]#box[第10節]）：$kappa slash r^2$の力で、運動エネルギー$E$の粒子が散乱されるとき、$dif sigma slash upright(d) Omega = (kappa slash (4 E))^2 slash sin^4 (theta slash 2)$です（$kappa = q_1 q_2 slash (4 pi epsilon_0)$）。
  - 運動量の固有状態（#box[第40巻]#box[第6節]）：$chevron.l x|p chevron.r = ee^(ii p x slash ℏ) slash sqrt(2 pi ℏ)$です。3~次元では3~つの向きの積で、$chevron.l bold(r)|bold(p) chevron.r = ee^(ii bold(p) dot bold(r) slash ℏ) slash (2 pi ℏ)^(3 slash 2)$です。
]

#part[積分の形の方程式]

#step(1, [右辺を、波の源とみる])[
  シュレディンガー方程式$-(ℏ^2 slash (2 m)) nabla^2 psi + V psi = E psi$に$E = ℏ^2 k^2 slash (2 m)$を入れ、$2 m slash ℏ^2$をかけると
  $ (nabla^2 med + med k^2) psi = U(bold(r)) psi, quad U = (2 m) / ℏ^2 V $
  です。左辺は、#box[第27巻]#box[第7節]の、振動数ごとの波の方程式と同じ形です。右辺の$U psi$を波を出す源とみなすと、源から出る波を重ね合わせて$psi$を書けそうです。

  そのために、1~点の源に対する解（グリーン関数）を用意します。
]

#step(2, [フーリエ変換する])[
  グリーン関数$G$は、$(nabla^2 med + med k^2) G = -delta^3 (bold(r))$を満たす関数です。フーリエ変換すると$(-q^2 + k^2) tilde(G) = -1$なので、$tilde(G) = 1 slash (q^2 - k^2)$です。逆変換の積分
  $ G(bold(r)) = integral ee^(ii bold(q) dot bold(r)) / (q^2 - k^2) (dif^3 q) / (2 pi)^3 $
  は、$q = k$で分母が0になるので、このままでは決まりません。そこで$k^2$を$k^2 + ii epsilon$（$epsilon$は小さな正の数）に置きかえて計算し、最後に$epsilon -> 0$とします。

  どちらへずらすかで答えが変わることを、ステップ3で見ます。
]

#step(3, [留数で戻す])[
  向きについて積分すると
  $ G = 1 / (2 pi)^3 integral_0^infinity (4 pi q^2 sin q r) / (q r (q^2 - k^2 - ii epsilon)) dif q = 1 / (4 pi^2 r) integral_(-infinity)^infinity (q sin q r) / (q^2 - k^2 - ii epsilon) dif q $
  です（被積分関数は$q$について偶関数なので、#h(1.2pt)$-infinity$からの積分の半分にしました）。$sin q r = (ee^(ii q r) - ee^(-ii q r)) slash (2 ii)$の2~つの項は、2~つ目で$q$を$-q$に置きかえると、1~つ目と符号だけがちがう同じ積分になるので
  $ integral_(-infinity)^infinity (q sin q r) / (q^2 - k^2 - ii epsilon) dif q = 1 / ii integral_(-infinity)^infinity (q ee^(ii q r)) / (q^2 - k^2 - ii epsilon) dif q $
  です。分母が0になるのは$q = plus.minus q_+$、$q_+ = sqrt(k^2 + ii epsilon) approx k + ii epsilon slash (2 k)$で、$q_+$は実軸の少し上、#h(1.2pt)$-q_+$は少し下にあります（図8.1）。

  $r > 0$では、上半分の大きな半円で閉じるとその上の積分は0で（ジョルダンの補題）、内側の極は$q_+$だけです。

  $q^2 - q_+^2 = (q - q_+)(q + q_+)$なので、留数は$q_+ ee^(ii q_+ r) slash (2 q_+) = ee^(ii q_+ r) slash 2$で、$epsilon -> 0$で$ee^(ii k r) slash 2$です。積分は$2 pi ii times ee^(ii k r) slash 2 = pi ii ee^(ii k r)$なので
  $ G = 1 / (4 pi^2 r) times 1 / ii times pi ii ee^(ii k r) = ee^(ii k r) / (4 pi r) $
  です。#box[第27巻]#box[第7節]で、遅れて届く解の振動数ごとの成分として出てきた関数と同じです。$k^2$を上へずらすのは、原因のあとにだけ応答する解を選んだのと同じ選び方です。
]

#definition(title: [定義　外向き球面波のグリーン関数])[
  $ G_+ (bold(r)) = ee^(ii k r) / (4 pi r) $
  を、#strong[外向き球面波のグリーン関数]（outgoing Green's function）と呼びます。

  $(nabla^2 med + med k^2) G_+ = -delta^3 (bold(r))$を満たし、遠くでは外へ広がる球面波です。$k^2$を$k^2 - ii epsilon$にずらすと、中心へ集まる球面波$ee^(-ii k r) slash (4 pi r)$が出ます（確認問題8.1）。
]

#zu("8.1", fig81, [ステップ3の積分路。極は$q = k$の少し上と$q = -k$の少し下にある。実軸と上半分の大きな半円で閉じると、内側に入るのは$q = k$の近くの極だけで、外へ広がる球面波$ee^(ii k r)$が選ばれる。])

#step(4, [積分の形の方程式])[
  点$bold(r)'$の源$U(bold(r)') psi(bold(r)')$が出す波を重ね合わせ、入ってくる平面波を足すと
  $ psi(bold(r)) = ee^(ii k z) - integral G_+ (bold(r) - bold(r)') U(bold(r)') psi(bold(r)') dif V' $
  です。$(nabla^2 med + med k^2) ee^(ii k z) = 0$と$(nabla^2 med + med k^2) G_+ (bold(r) - bold(r)') = -delta^3 (bold(r) - bold(r)')$から、右辺に$nabla^2 med + med k^2$をはたらかせると$U(bold(r)) psi(bold(r))$になり、もとの方程式を満たします（確認問題8.1）。

  $G_+$を使ったので、散乱された部分は外へ広がる波です。ただし、$psi$が両辺に出てくるので、まだ解けたわけではありません。
]

#part[遠くでの形とボルン近似]

#step(5, [遠くで見る])[
  検出器は標的からとても遠く、$r$は、$V$が0でない範囲の$r'$よりずっと大きいとします。$bold(r)$の向きの単位ベクトルを$hat(bold(r))$とすると、$sqrt(1 + x) approx 1 + x slash 2$から
  $ abs(bold(r) - bold(r)') = r sqrt(1 - (2 hat(bold(r)) dot bold(r)') / r + r'^2 / r^2) approx r - hat(bold(r)) dot bold(r)' $
  です（$r'^2 slash r^2$の項は省きました。図8.2 (a)）。分母の$abs(bold(r) - bold(r)')$は$r$で置きかえてよいのですが、指数の中の$k hat(bold(r)) dot bold(r)'$は、距離$r$を増しても小さくならないので残します。

  出ていく向きの波数ベクトル$bold(k)' = k hat(bold(r))$を使うと、$G_+ (bold(r) - bold(r)') approx ee^(ii k r) ee^(-ii bold(k)' dot bold(r)') slash (4 pi r)$なので、ステップ4の式は遠くで$ee^(ii k z) + f ee^(ii k r) slash r$の形になり
  $ f(theta, phi) = -m / (2 pi ℏ^2) integral ee^(-ii bold(k)' dot bold(r)') V(bold(r)') psi(bold(r)') dif V' $
  です（$U slash (4 pi) = m V slash (2 pi ℏ^2)$）。遠くの形のほかには、まだ近似を使っていません。
]

#zu("8.2", fig82, [(a)遠くの点$bold(r)$から見ると、$bold(r)'$までの距離は、$r$より$hat(bold(r)) dot bold(r)'$（橙）だけ短い。(b)入ってくる波数ベクトル$bold(k)$と出ていく$bold(k)'$は長さが同じで、差$bold(q)$の長さは$2 k sin(theta slash 2)$。])

#step(6, [ボルン近似])[
  $V$が弱いと、標的の場所でも、散乱された波は入ってくる波よりずっと小さくなります。そこで、ステップ5の積分の中の$psi$を、入ってくる平面波$ee^(ii bold(k) dot bold(r)')$（$bold(k) = k hat(bold(z))$）で置きかえます。

  $bold(q) = bold(k)' - bold(k)$とすると
  $ f approx -m / (2 pi ℏ^2) integral ee^(-ii bold(q) dot bold(r)') V(bold(r)') dif V' = -m / (2 pi ℏ^2) tilde(V)(bold(q)) $
  で、ポテンシャルの3~次元のフーリエ変換になります。$bold(k)$と$bold(k)'$は長さが同じで、間の角が散乱角$theta$なので、$q = 2 k sin(theta slash 2)$です（図8.2 (b)）。
]

#theorem(title: [ボルン近似])[
  ポテンシャルが弱いとき、散乱振幅は
  $ f(theta, phi) approx -m / (2 pi ℏ^2) tilde(V)(bold(q)), quad bold(q) = bold(k)' - bold(k), quad q = 2 k sin theta / 2 $
  です。これを#strong[ボルン近似]（Born approximation）と呼びます。$ℏ bold(q)$は、散乱で粒子が受け取る運動量です。
]

#readeq[
  - #strong[意味]：$q$が大きい（角が大きい、粒子が速い）ほど$V$の短い距離での形が、$q$が小さいほど$V$の遠くまでの広がりが散乱振幅に強く表れます。
  - #strong[運動量表示]：$bold(p) = ℏ bold(k)$、$bold(p)' = ℏ bold(k)'$とすると、$chevron.l bold(p)'|hat(V)|bold(p) chevron.r = tilde(V)(bold(q)) slash (2 pi ℏ)^3$なので
    $ f = -4 pi^2 m ℏ chevron.l bold(p)'|hat(V)|bold(p) chevron.r $
    です。入ってくる運動量の状態から、出ていく運動量の状態へ、$V$が1~回はたらいて移る振幅です。
  - #strong[単位]：$tilde(V)$の次元はエネルギーと体積の積で、$m tilde(V) slash ℏ^2$は散乱振幅と同じ長さです。
  - #strong[使える条件]：標的の場所で、散乱された波が入ってくる波（大きさ1）よりずっと小さいことです。遅い粒子では、原点での散乱された波は$(2 m slash ℏ^2) integral_0^infinity r V dif r$ほどで、深さ$V_0$、半径$a$の井戸では$m V_0 a^2 slash ℏ^2$です（確認問題8.1）。
]

#step(7, [中心力のとき])[
  $V$が$r$だけによるときは、$bold(q)$の向きを軸にして向きの積分をすると（思い出そうの式で$q$を$-q$にしたもの）
  $ tilde(V)(q) = (4 pi) / q integral_0^infinity r V(r) sin q r dif r, quad f(theta) = -(2 m) / (ℏ^2 q) integral_0^infinity r V(r) sin q r dif r $
  です。$f$は散乱角$theta$だけで決まり、$phi$によりません。
]

#part[クーロン力の散乱]

#step(8, [遮蔽されたクーロン力])[
  原子核のクーロン力は、原子の外では電子に打ち消されます（#box[第7巻]#box[第10節]）。これを簡単に表す
  $ V(r) = kappa ee^(-r slash a) / r $
  を使います。$a$は打ち消しが目立ち始める距離（遮蔽の長さ）で、$r << a$ではクーロン力のポテンシャル$kappa slash r$と同じです。
  $ integral_0^infinity ee^(-r slash a) sin q r dif r = op("Im") integral_0^infinity ee^(-(1 slash a - ii q) r) dif r = op("Im") 1 / (1 slash a - ii q) = q / (q^2 + 1 slash a^2) $
  なので、ステップ7から
  $ f = -(2 m kappa) / ℏ^2 1 / (q^2 + 1 slash a^2) $
  です。
]

#step(9, [ラザフォードの散乱公式])[
  散乱角が小さすぎず、$q >> 1 slash a$のときは、分母の$1 slash a^2$を省けます。さらに、$E = ℏ^2 k^2 slash (2 m)$と$q^2 = 4 k^2 sin^2 (theta slash 2)$を入れると
  $ f approx -(2 m kappa) / (ℏ^2 q^2) = -(2 m kappa) / (4 ℏ^2 k^2 sin^2 (theta slash 2)) = -kappa / (4 E sin^2 (theta slash 2)) $
  なので
  $ (dif sigma) / (dif Omega) = (kappa / (4 E))^2 1 / (sin^4 (theta slash 2)) $
  で、#box[第7巻]で古典力学から求めたラザフォードの散乱公式と、まったく同じ式です。$ℏ$は消えています。

  遮蔽の影響が目立つのは$q$が$1 slash a$ほどまでの小さな角だけで、そこでは$dif sigma slash upright(d) Omega$は有限にとどまります（確認問題8.3）。
]

#example("read-9",split:false,title: [電子と水素原子の散乱])[
  水素原子に速い電子をぶつけます。#box[第43巻]#box[第8節]で求めたように、1sの電子の雲は、距離$r$の点電荷$-e$に、ポテンシャルエネルギー$(e^2 slash (4 pi epsilon_0)) (1 slash r - ee^(-2 r slash a_0) (1 slash r + 1 slash a_0))$を与えます（$a_0$はボーア半径）。

  原子核による$-e^2 slash (4 pi epsilon_0 r)$を足すと、入ってくる電子が感じるのは
  $ V(r) = -e^2 / (4 pi epsilon_0) ee^(-2 r slash a_0) (1 / r + 1 / a_0) $
  です（電子どうしの入れかわりの効果は、速い電子では小さいことが知られているので、考えません）。

  ステップ8の積分の$1 slash a$を$b$と書き、$b$で微分して$-1$をかけると$integral_0^infinity r ee^(-b r) sin q r dif r = 2 b q slash (b^2 + q^2)^2$で、ここでは$b = 2 slash a_0$です。

  2~つの積分を合わせ、$m e^2 slash (4 pi epsilon_0 ℏ^2) = 1 slash a_0$と$x = q^2 a_0^2$を使うと、ステップ7から
  $ f = (2 m e^2) / (4 pi epsilon_0 ℏ^2) a_0^2 (8 + x) / (4 + x)^2 = 2 a_0 (8 + x) / (4 + x)^2 $
  です（確認問題8.3）。$q -> 0$では$f -> a_0$と有限で、原子が全体として中性なので、遠くを通る電子はほとんど曲がりません。

  $q a_0 >> 1$では$f approx 2 slash (a_0 q^2)$で、陽子1~つによるラザフォードの散乱と同じです（図8.3）。
]

#zu("8.3", fig83, [電子と水素原子の散乱の、ボルン近似の散乱振幅（青）と、陽子1~つによるラザフォードの散乱の散乱振幅$2 slash (a_0 q^2)$（橙の破線）。縦は$a_0$を単位とした値。小さな$q$では電子の雲が原子核の電荷を打ち消し、$f$は$a_0$にとどまる。])

#stuck[
  #qa(
    [ステップ6で$psi$を平面波に置きかえたあと、もっと正確にするには、どうすればよいですか。],
    [ステップ4の右辺に平面波を入れて得た$psi$（入ってくる波と、1~回散乱された波）を、右辺の$psi$にもう1回入れます。すると、ポテンシャルで2~回散乱される項が加わります。くり返すと、1~回、2~回、3~回…と散乱される項の和になり、$V$が弱ければ、項は速く小さくなります。1~回の項だけをとったものが、ボルン近似です。],
  )
  #qa(
    [クーロン力$kappa slash r$のままフーリエ変換しないのは、なぜですか。],
    [$kappa slash r$は遠くでゆっくりとしか0に近づかないので、#h(1.2pt)$integral_0^infinity sin q r dif r$が決まった値になりません。$ee^(-r slash a)$をかけて計算し、あとで$a -> infinity$とするのは、ステップ2で$ii epsilon$を足したのと同じ考え方です。実際の原子でも、原子核の電荷は電子に打ち消されるので、遮蔽は物理としても自然です。],
  )
]

#misread[
  「散乱の角度による分布を測れば、力が引力か斥力かがわかる」は、ボルン近似の範囲では誤りです。

  $V$の符号を変えると$f$の符号が変わるだけで、$dif sigma slash upright(d) Omega = abs(f)^2$は変わりません。ラザフォードの散乱公式も、$kappa$の2~乗しかふくみません。

  符号は、2~回散乱される項や、ほかの散乱の振幅との干渉で、はじめて現れます。
]

#summary[グリーン関数$ee^(ii k r) slash (4 pi r)$で方程式を積分の形にし、遠くの形から$f$を読みます。\ ボルン近似は$f = -m tilde(V)(bold(q)) slash (2 pi ℏ^2)$で、クーロン力ではラザフォードの式です。]

#exercise("E8-0", [半分になる角度から遮蔽の長さを測る],kind:[例題])[
ポテンシャル$V(r)=kappa ee^(-r slash a) slash r$で、ボルン近似が使えます。波数$k$で測ると、散乱角$pi slash 3$で微分断面積が真正面の半分でした。

$k a$を求めてください。波数を2~倍にしたとき、同じ角度での微分断面積は、新しい真正面の値の何倍になりますか。
]

#part[確認問題]

#exercise("s8.1", [8.1])[
  外向きのグリーン関数を$G_+ (bold(r))=ee^(ii k r) slash (4pi r)$、$U=2m V slash ℏ^2$とします。次の積分方程式を調べます。
  $ psi(bold(r))=ee^(ii k z)-integral G_+ (bold(r)-bold(r)') U(bold(r)') psi(bold(r)') dif V' $
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　この$psi$が、$(nabla^2 med + med k^2) psi = U psi$を満たすことを確かめなさい。],
    [(2)　$k^2$を$k^2 - ii epsilon$に置きかえると、逆変換の積分$G=(4pi^2 ii r)^(-1) integral_(-infinity)^infinity q ee^(ii q r) slash (q^2-k^2+ii epsilon) dif q$で上半平面に入る極が$q = -k$の近くのものになり、$G = ee^(-ii k r) slash (4 pi r)$になることを示しなさい。],
    [(3)　遅い粒子（$k -> 0$）で、積分方程式の右辺にある$psi$を1に置きかえると、原点での散乱された波が$(2 m slash ℏ^2) integral_0^infinity r V dif r$（符号を除く）になることを示し、深さ$V_0$、半径$a$の井戸で$m V_0 a^2 slash ℏ^2$を確かめなさい。],
  )
]

#exercise("s8.2", [8.2])[
  ボルン近似で散乱振幅を計算します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$r < a$で$V = -V_0$、ほかで0の井戸で、$f = (2 m V_0 slash ℏ^2) (sin q a - q a cos q a) slash q^3$を示しなさい。],
    [(2)　$q -> 0$で$f -> 2 m V_0 a^3 slash (3 ℏ^2)$となることを示しなさい。$2 m V_0 a^2 slash ℏ^2 = 0.50$のとき、$f$は$a$の何倍で、遅い粒子の全体の断面積は$a^2$の何倍か求めなさい。],
    [(3)　$V = V_0 ee^(-r^2 slash b^2)$のフーリエ変換は$tilde(V) = pi^(3 slash 2) b^3 V_0 ee^(-q^2 b^2 slash 4)$です。$k b = 10$のとき、$dif sigma slash upright(d) Omega$が真正面の値の$1 slash ee$になる散乱角を求めなさい。],
  )
]

#exercise("s8.3", [8.3])[
  クーロン力と遮蔽を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$q^2 = 2 k^2 (1 - cos theta)$から、散乱角が$theta$と$theta + upright(d) theta$のあいだの帯の立体角$2 pi sin theta dif theta$が$pi upright(d) (q^2) slash k^2$になることを示し、ポテンシャル$V=kappa ee^(-r slash a) slash r$のボルン近似で全断面積が$sigma = 16 pi m^2 kappa^2 a^4 slash (ℏ^4 (1 + 4 k^2 a^2))$になることを示しなさい。$a -> infinity$ではどうなりますか。],
    [(2)　$k a = 10$のとき、遮蔽されたクーロン力の$dif sigma slash upright(d) Omega$が、ラザフォードの式の半分になる散乱角を求めなさい。],
    [(3)　速い電子と水素原子の散乱で、$V(r)=-(ℏ^2 slash (m a_0)) ee^(-2 r slash a_0)(1 slash r+1 slash a_0)$とします。電子の交換は無視します。$r V(r)$の2つの項を別々に積分し、ボルン近似の振幅$f$を求めなさい。$q a_0 = 4$のとき、$f$を$a_0$の単位で求め、陽子1~つによるラザフォードの散乱の値$2 slash (a_0 q^2)$とくらべなさい。],
  )
]

#deepdive[
  クーロン力でボルン近似が使えるのは、$kappa slash (ℏ v)$（$v$は粒子の速さ）が1よりずっと小さいときです（この条件は、この巻では導きません）。

  #box[第7巻]の5.0 MeVの α 粒子と金の原子核では、この量は約22で、条件はまったく満たされていません。

  それでもラザフォードの公式が正しいのは、クーロン力では、近似を使わずに解いても$abs(f)^2$が同じ式になるからで、ちがうのは$f$の位相だけです。

  $kappa slash (ℏ v)$が大きいことは、最も近づく距離が波長よりずっと長いことでもあり、古典力学の軌道の考えが使えます。

  原子核の電荷の広がりを電子の散乱で測る方法は#box[第56巻]#box[第1節]「原子核の大きさと構成」で、遮蔽されたクーロン力と同じ形のポテンシャルで核力を表す考えは、#box[第56巻]#box[第3節]「核力」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([外向き球面波のグリーン関数を作り、方程式を積分の形に書き直せる], [ステップ1〜4、定義、図8.1、確認問題8.1(1)(2)]),
  ([ボルン近似を導き、中心力の場合に散乱振幅を計算できる], [ステップ5〜7、定理、図8.2、式を読む、手が止まりやすいところ、確認問題8.2]),
  ([遮蔽されたクーロン力からラザフォードの散乱公式を導き、ボルン近似が使える条件を見積もれる], [ステップ8・9、#study-ref("read-9")[解説例「電子と水素原子の散乱」]、図8.3、式を読む、よくある誤解、確認問題8.1(3)・8.3]),
)

#nextsec([第9節　部分波展開])[
  中心力のときは、波動関数を、角運動量の大きさ$l$ごとの波に分けられます。それぞれの波が受ける影響は「位相のずれ」という1~つの数で表され、散乱振幅をそれで書けます。

  ボルン近似が使えない強いポテンシャルでも、遅い粒子なら$l = 0$の波だけで計算できることを見ます。
]
]
