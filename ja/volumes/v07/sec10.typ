#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図10.1：原点 O の原子核から反発するクーロン力を受ける粒子の軌道。軌道の式 1/r = C cos φ − A（φ は最も近い点 A の向きから測る）を、
// 入ってくる向きが x の向きになるように回して描く。b = 1、θ = 70°（tan(θ/2) = A b）、φ∞ = (π − θ)/2
#let fig101 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let th = 70deg
  let pinf = (180deg - th) / 2
  let A = calc.tan(th / 2)
  let C = 1 / calc.sin(pinf)
  let rho = pinf - 180deg
  let tr(p) = {
    let (x, y) = p
    let xr = x * calc.cos(rho) - y * calc.sin(rho)
    let yr = x * calc.sin(rho) + y * calc.cos(rho)
    (xr, -yr)
  }
  let pts = ()
  for i in range(0, 241) {
    let ph = -pinf + 0.25deg + (2 * pinf - 0.5deg) * i / 240
    let u = C * calc.cos(ph) - A
    if u > 0.22 {
      let r = 1 / u
      pts.push(tr((r * calc.cos(ph), r * calc.sin(ph))))
    }
  }
  // x 軸（O を通り、入ってくる向きに平行）
  line((-4.3, 0), (3.6, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line(..pts, stroke: (paint: c.blue, thickness: 1.1pt))
  // 最も近い点 A と、対称の軸
  let Ap = tr((1 / (C - A), 0))
  line((0, 0), (3.2 * Ap.at(0) / calc.sqrt(Ap.at(0) * Ap.at(0) + Ap.at(1) * Ap.at(1)), 3.2 * Ap.at(1) / calc.sqrt(Ap.at(0) * Ap.at(0) + Ap.at(1) * Ap.at(1))), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  circle(Ap, radius: 0.06, fill: c.blue, stroke: none)
  content((Ap.at(0) - 0.38, Ap.at(1) + 0.1), anchor: "center", lab(size: 8pt, fill: c.blue)[A])
  // 原子核
  circle((0, 0), radius: 0.1, fill: c.red, stroke: none)
  content((0.05, -0.15), anchor: "north", lab(size: 8pt)[O])
  // 衝突径数 b
  line((-3.9, 0), (-3.9, 1), stroke: (paint: c.orange, thickness: 0.9pt))
  line((-4.0, 0), (-3.8, 0), stroke: (paint: c.orange, thickness: 0.9pt))
  line((-4.0, 1), (-3.8, 1), stroke: (paint: c.orange, thickness: 0.9pt))
  content((-4.0, 0.5), anchor: "east", lab(size: 8.5pt, fill: c.orange)[$b$])
  // 出ていく漸近線の向きと散乱角
  let last = pts.at(pts.len() - 1)
  // 2本の漸近線は、対称の軸の上の点 X = (−A b, b) で交わる（入ってくる漸近線は y = b = 1、出ていく漸近線は X から角 θ の向き）
  let X = (-A, 1)
  let lam = (last.at(1) - 1) / calc.sin(th)
  line((-4.3, 1), X, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line(X, (X.at(0) + lam * calc.cos(th), last.at(1)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line(X, (X.at(0) + 1.7, 1), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  arc(X, start: 0deg, stop: th, radius: 0.9, anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt))
  content((X.at(0) + 1.05 * calc.cos(th / 2), X.at(1) + 1.05 * calc.sin(th / 2)), anchor: "west", lab(size: 8.5pt, fill: c.red)[$theta$])
  let first = pts.at(0)
  arr(first, (first.at(0) + 0.9, first.at(1)), color: c.blue, w: 1.1pt)
  content((first.at(0) + 0.9, first.at(1) + 0.12), anchor: "south", lab(size: 8pt, fill: c.blue)[$v_0$])
})

// 図10.2：衝突径数が b から b + db の輪（断面では幅 db の帯）を通る粒子は、散乱角が θ から θ + dθ の向きへ散乱され、
// 遠くの大きな球面の帯（立体角 2π sin θ dθ）に届く。O の近くの曲がる部分は小さいので省き、出ていく向きを O からの線で描く（上半分の断面）
#let fig102 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 3.0
  let t1 = 48deg
  let t2 = 60deg
  let b1 = 0.28
  let b2 = 0.44
  // 遠くの球面（断面の弧）
  arc((0, 0), start: 0deg, stop: 130deg, radius: R, anchor: "origin", stroke: (paint: c.line, thickness: 0.6pt))
  line((-4.2, 0), (R + 0.3, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle((0, 0), radius: 0.08, fill: c.red, stroke: none)
  content((0.05, -0.12), anchor: "north", lab(size: 8pt)[O])
  // 入ってくる帯（幅 db）
  rect((-4.0, b1), (-0.4, b2), fill: c.blue.transparentize(75%), stroke: none)
  line((-4.0, b1), (-0.4, b1), stroke: (paint: c.blue, thickness: 0.8pt))
  line((-4.0, b2), (-0.4, b2), stroke: (paint: c.blue, thickness: 0.8pt))
  content((-4.1, (b1 + b2) / 2), anchor: "east", lab(size: 8pt, fill: c.blue)[$dif b$])
  line((-3.4, 0), (-3.4, b1), stroke: (paint: c.orange, thickness: 0.8pt))
  content((-3.3, b1 / 2), anchor: "west", lab(size: 8pt, fill: c.orange)[$b$])
  // 出ていく向き（b + db → θ、b → θ + dθ）と、その間の帯
  let fan = (0, 0)
  line(fan, (R * calc.cos(t1), R * calc.sin(t1)), stroke: (paint: c.blue, thickness: 0.8pt))
  line(fan, (R * calc.cos(t2), R * calc.sin(t2)), stroke: (paint: c.blue, thickness: 0.8pt))
  arc((0, 0), start: t1, stop: t2, radius: R, anchor: "origin", stroke: (paint: c.green, thickness: 3pt))
  content((R * calc.cos(t2) + 0.08, R * calc.sin(t2) + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.green)[球面の帯 $upright(d) Omega$])
  arc((0, 0), start: 0deg, stop: t1, radius: 0.9, anchor: "origin", stroke: (paint: c.red, thickness: 0.7pt))
  content((1.05 * calc.cos(t1 / 2), 1.05 * calc.sin(t1 / 2)), anchor: "west", lab(size: 8pt, fill: c.red)[$theta$])
  arc((0, 0), start: t1, stop: t2, radius: 1.6, anchor: "origin", stroke: (paint: c.red, thickness: 0.7pt))
  content((1.6 * calc.cos(t2 + 4deg) - 0.04, 1.6 * calc.sin(t2 + 4deg)), anchor: "east", lab(size: 8pt, fill: c.red)[$upright(d) theta$])
})

#opener(no: 10, title: [ラザフォード散乱], subtitle: [原子核のクーロン力による散乱から、原子核の小ささを知る])

#goals(time: [80〜100分],
  [反発するクーロン力のもとで、衝突径数と散乱角の関係を、軌道の式から導ける],
  [#strong[立体角]と#strong[微分断面積]を定義し、衝突径数と散乱角の関係から微分断面積を求められる],
  [#strong[ラザフォードの散乱公式]を導き、散乱断面積の全体が無限大になる理由を説明できる],
)

#prereq[第9節（衝突径数、散乱角、散乱断面積、軌道の対称性）、第6巻第6節（距離の逆数 $u = 1 \/ r$ を使った軌道の式）、第5巻第5・7節（角運動量保存則、球座標）、第3巻第5節（単振動）、第1巻第3・6節（商の微分、合成関数の微分、置換積分）、高校の物理（クーロンの法則）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

1909年、ガイガーとマースデンは、ラザフォードの指導のもとで、薄い金の膜に α 粒子をぶつけ、散乱される向きを数えました。

当時は、原子の正の電気は原子全体に薄く広がっていると考えられていて、α 粒子はほとんど曲がらないはずでした。

ところが、ごくまれに、$90 degree$ より大きく、はね返るように散乱される α 粒子がありました。

ラザフォードは、正の電気と質量のほとんどが、原子の中心のとても小さな点（原子核）に集まっていれば、この散乱を説明できることを示しました。

この節では、第9節の考え方を、原子核のクーロン力に当てはめて、その計算をたどります。

#recall(src: [第9節、第6巻第6節、第5巻第7節、第1巻第6節、高校の物理])[
  - クーロンの法則（高校の物理）：電気量 $q_1$、$q_2$ の2つの小さな電荷が、距離 $r$ でおよぼし合う力の大きさは $abs(q_1 q_2) \/ (4 pi epsilon_0 r^2)$ で、同じ符号なら反発します。$epsilon_0$ は真空の誘電率で、$1 \/ (4 pi epsilon_0)$ はおよそ $8.99 times 10^9 "N" dot "m"^2"/C"^2$ です。
  - 散乱（第9節）：衝突径数 $b$ で入ってきた粒子が、散乱角 $theta$ で出ていきます。遠くでの速さを $v_0$ とすると、角運動量の大きさは $L = m v_0 b$ で、一定に保たれます。中心力の軌道は、最も近づく点と中心を結ぶ直線について対称です。散乱断面積は、単位時間に散乱される粒子の数を、流れ $J$ で割った面積です。
  - 距離の逆数で書いた軌道の式（第6巻第6節）：中心力の $r$ 成分を $f(r)$、角運動量の大きさを $L$ とし、$u = 1 \/ r$ を角 $phi$ の関数とみなすと、$r' = -(L \/ m)(upright(d) u \/ upright(d) phi)$ で、運動方程式は $-(L^2 u^2 \/ m)(upright(d)^2 u \/ upright(d) phi^2 + u) = f(1 \/ u)$ になります。
  - 球座標（第5巻第7節）：半径 $R$ の球面の上で、$theta$ を $upright(d) theta$、$phi$ を $upright(d) phi$ だけ変えると、辺の長さ $R dif theta$ と $R sin theta space upright(d) phi$ の小さな四角形ができます。
]

#part[クーロン力による散乱]

#step(1, [反発するクーロン力の軌道])[
  電気量 $q_1$ の粒子（α 粒子では $q_1 = 2 e$）が、電気量 $q_2$ の原子核（原子番号 $Z$ なら $q_2 = Z e$。$e$ は電気素量）に近づきます。

  原子核は十分重く、止まった中心 O とみなします（第9節）。力は O から遠ざかる向きで、$r$ 成分は
  $ f(r) = kappa / r^2, quad kappa = (q_1 q_2) / (4 pi epsilon_0) > 0 $
  です（第6巻第6節の引力 $-k \/ r^2$ で、$k$ を $-kappa$ にかえたものです）。$f(1 \/ u) = kappa u^2$ を、軌道の式に入れて、両辺を $-L^2 u^2 \/ m$ で割ると
  $ (dif^2 u) / (dif phi^2) + u = -(m kappa) / L^2 $
  です。$A = m kappa \/ L^2$ とおくと、$w = u + A$ は $upright(d)^2 w \/ upright(d) phi^2 = -w$ を満たします。これは、第6巻第6節のステップ4と同じく、変数が角 $phi$ で $omega = 1$ の単振動の式なので、定数 $C >= 0$ と $delta$ を使って $w = C cos(phi - delta)$ です。

  $u$ が最も大きい（粒子が最も近づく）向きから $phi$ を測ると $delta = 0$ で
  $ 1 / r = C cos phi - A $
  です。$1 \/ r > 0$ なので、軌道があるのは $C cos phi > A$ の範囲だけです。この軌道は双曲線で、第6巻第6節で、式を2乗したときに出てきて「軌道にならない」とした、もう1つの枝にあたります。

  反発する力のもとでは、こちらの枝が軌道になります（図10.1）。
]

#step(2, [入ってくる向きと出ていく向き])[
  $cos phi_infinity = A \/ C$（$0 < phi_infinity < pi \/ 2$）となる角 $phi_infinity$ をとると、$phi -> plus.minus phi_infinity$ で $1 \/ r -> 0$、つまり $r -> infinity$ です。粒子は $phi = -phi_infinity$ の向きの遠くから入ってきて、最も近い点 A（$phi = 0$。ステップ1の定数 $A$ とは別の、点の名前です）を通り、$phi = phi_infinity$ の向きの遠くへ去ります（図10.1）。

  入ってくるときは、粒子は O からとても遠く、粒子の進む直線と O の距離 $b$ は、O からの距離 $r$ に比べて無視できます。

  そのため、O から粒子へ向かう向きは粒子の進む向きのほぼ反対になり、$r$ の変わる速さは $r' -> -v_0$ です。一方
  $ r' = -L / m (dif u) / (dif phi), quad (dif u) / (dif phi) = -C sin phi $
  で、$phi = -phi_infinity$ では $upright(d) u \/ upright(d) phi = C sin phi_infinity$ なので
  $ v_0 = L / m C sin phi_infinity $
  です。$L = m v_0 b$ を入れると、$C sin phi_infinity = 1 \/ b$ です。$C cos phi_infinity = A$ と合わせると
  $ tan phi_infinity = 1 / (A b) $
  です。
]

#zu("10.1", fig101, [原子核 O（赤）から反発するクーロン力を受ける粒子の軌道（青）。粒子は、衝突径数 $b$（橙）で入ってきて、O に最も近い点 A を通り、散乱角 $theta$（赤）で出ていく。軌道は、O と A を結ぶ直線（点線）について対称になる。])

#step(3, [衝突径数と散乱角の関係])[
  入ってくる粒子の速度は、$phi = -phi_infinity$ の向きと反対（O に向かう向き）で、出ていく粒子の速度は $phi = phi_infinity$ の向きです。

  2つの向きのなす角が散乱角なので、$theta = pi - 2 phi_infinity$、つまり $phi_infinity = pi \/ 2 - theta \/ 2$ です。したがって $tan phi_infinity = 1 \/ tan(theta \/ 2)$ で、ステップ2の式から
  $ tan theta / 2 = A b = (m kappa) / L^2 b = (m kappa) / (m^2 v_0^2 b^2) b = kappa / (m v_0^2 b) $
  です。粒子の運動エネルギーを $E = (1 \/ 2) m v_0^2$ とすると、$m v_0^2 = 2 E$ なので
  $ b = kappa / (2 E) cot theta / 2 $
  です（$cot = 1 \/ tan$）。
]

#readeq[
  - #strong[意味]：衝突径数が小さいほど、原子核の近くを通って強い力を受け、大きな角で散乱されます。$kappa$ が大きい（電気量が大きい）ほど、$E$ が小さい（遅い）ほど、同じ $b$ でも大きく曲がります。
  - #strong[符号]：$0 < theta < pi$ では $cot(theta \/ 2) > 0$ で、$b > 0$ です。$theta$ が大きいほど $cot(theta \/ 2)$ は小さくなります。
  - #strong[単位]：$kappa$ は $"N" dot "m"^2 = "J" dot "m"$、$E$ は J なので、$kappa \/ E$ は m で、長さです。
  - #strong[確かめ]：$b -> 0$（正面に向かう）では $cot(theta \/ 2) -> 0$ で $theta -> pi$、まっすぐはね返ります。$b -> infinity$ では $theta -> 0$ で、曲がりません。
]

#part[立体角と微分断面積]

#step(4, [立体角])[
  散乱された粒子を数える検出器は、原子核から見て、ある範囲の向きを占めます。向きの範囲の広さを表すために、原子核を中心とする半径 $R$ の球を考え、その範囲が球面から切り取る面積を $R^2$ で割った量を使います。

  球面全体の面積は $4 pi R^2$ なので、すべての向きを合わせると $4 pi$ です。

  散乱角が $theta$ から $theta + upright(d) theta$ の向きは、球面の上で、$z$ 軸（入ってくる向き）のまわりを1周する細い帯になります。

  球座標から、帯の幅は $R dif theta$、1周の長さは $2 pi R sin theta$ なので、帯の面積は $2 pi R^2 sin theta space upright(d) theta$ です。$R^2$ で割ると、$2 pi sin theta space upright(d) theta$ です。
]

#definition(title: [定義　立体角])[
  1つの点から見た向きの範囲が、その点を中心とする半径 $R$ の球面から切り取る面積を $S$ とするとき、$Omega = S \/ R^2$ を、その範囲の#strong[立体角]（solid angle）と呼びます。

  単位は sr（ステラジアン）です。すべての向きの立体角は $4 pi$ で、散乱角が $theta$ から $theta + upright(d) theta$ の帯の立体角は $upright(d) Omega = 2 pi sin theta space upright(d) theta$ です。
]

#step(5, [微分断面積])[
  散乱角が $theta$ から $theta + upright(d) theta$ に散乱されるのは、衝突径数が $b$ から $b + upright(d) b$ の間の粒子です。流れに垂直な面の上で、これは半径 $b$、幅 $|upright(d) b|$ の細い輪で、面積は $2 pi b |upright(d) b|$ です（図10.2）。

  単位時間にこの輪を通る粒子の数 $J dot 2 pi b |upright(d) b|$ が、立体角 $upright(d) Omega$ の帯に散乱されます。この数を、流れ $J$ と立体角 $upright(d) Omega$ で割ると
  $ (2 pi b |upright(d) b|) / (2 pi sin theta space upright(d) theta) = b / (sin theta) abs((dif b) / (dif theta)) $
  です。散乱角と衝突径数の関係がわかれば、この量が計算できます。
]

#definition(title: [定義　微分断面積])[
  散乱角 $theta$ の向きの小さな立体角 $upright(d) Omega$ に、単位時間に散乱される粒子の数を $upright(d) N$ とするとき
  $ (dif sigma) / (dif Omega) = (dif N) / (J dif Omega) $
  を、#strong[微分断面積]（differential cross section）と呼びます。

  単位は $"m"^2"/sr"$ です。入ってくる向きのまわりに対称な散乱では、$(upright(d) sigma \/ upright(d) Omega) = (b \/ sin theta) |upright(d) b \/ upright(d) theta|$ です。
]

#zu("10.2", fig102, [衝突径数が $b$ から $b + upright(d) b$ の輪（断面では青い帯）を通る粒子は、散乱角が $theta$ から $theta + upright(d) theta$ の向きに散乱され、遠くの球面の帯（緑、立体角 $2 pi sin theta space upright(d) theta$）に届く。衝突径数が大きいほど、散乱角は小さい。O の近くで曲がる部分は省いている。])

#example("read-28",title: [剛体球の微分断面積])[
  第9節の剛体球では
  $ b = a cos theta / 2, quad (dif b) / (dif theta) = -a / 2 sin theta / 2 $
  です。$sin theta = 2 sin(theta \/ 2) cos(theta \/ 2)$ を使うと
  $ (dif sigma) / (dif Omega) = (a cos(theta \/ 2)) / (2 sin(theta \/ 2) cos(theta \/ 2)) dot a / 2 sin theta / 2 = a^2 / 4 $
  で、$theta$ によりません。剛体球は、粒子を、あらゆる向きに一様に散乱します。全体の立体角 $4 pi$ をかけると $pi a^2$ で、第9節の散乱断面積と一致します。
]

#part[ラザフォードの散乱公式]

#step(6, [クーロン力の微分断面積])[
  ステップ3の $b = (kappa \/ (2 E)) cot(theta \/ 2)$ を微分します。$cot x = cos x \/ sin x$ を商の微分で微分すると、$(-sin^2 x - cos^2 x) \/ sin^2 x = -1 \/ sin^2 x$ です。これと合成関数の微分から
  $ (dif b) / (dif theta) = kappa / (2 E) dot (-1 / (sin^2(theta \/ 2))) dot 1 / 2 = -kappa / (4 E sin^2(theta \/ 2)) $
  です。また、$sin theta = 2 sin(theta \/ 2) cos(theta \/ 2)$ から
  $ b / (sin theta) = kappa / (2 E) dot (cos(theta \/ 2)) / (sin(theta \/ 2)) dot 1 / (2 sin(theta \/ 2) cos(theta \/ 2)) = kappa / (4 E sin^2(theta \/ 2)) $
  です。2つをかけると、微分断面積は次のようになります。
]

#theorem(title: [ラザフォードの散乱公式])[
  止まった中心からの、反発するクーロン力 $kappa \/ r^2$ で、運動エネルギー $E$ の粒子が散乱されるとき、微分断面積は
  $ (dif sigma) / (dif Omega) = (kappa / (4 E))^2 1 / (sin^4(theta \/ 2)) $
  です（$kappa = q_1 q_2 \/ (4 pi epsilon_0)$）。これを#strong[ラザフォードの散乱公式]（Rutherford scattering formula）と呼びます。
]

#readeq[
  - #strong[意味]：$1 \/ sin^4(theta \/ 2)$ は、$theta$ が小さいほど急に大きくなります。ほとんどの粒子は小さな角で散乱され、大きな角へは、まれにしか散乱されません。それでも0にはならず、はね返る向き（$theta = pi$）にも散乱されます。
  - #strong[符号]：$kappa^2$ と $sin^4$ なので、どの角でも正です。引き合うクーロン力（$kappa < 0$）では、粒子は O のほうへ曲がり、$tan(theta \/ 2) = abs(kappa) \/ (2 E b)$ となるので、同じ式になります。
  - #strong[単位]：$kappa \/ E$ は長さなので、$(kappa \/ (4 E))^2$ は $"m"^2$ で、sr あたりの面積です。
  - #strong[確かめ]：電気量が2倍になると $kappa$ が2倍で、微分断面積は4倍です。エネルギーが2倍になると、$1 \/ 4$ 倍です。どちらも、実験で確かめられました。
]

#step(7, [全体の断面積は無限大])[
  散乱角が $theta_0$ より大きくなるのは、衝突径数が $b(theta_0)$ より小さい粒子なので、その断面積は
  $ sigma(theta > theta_0) = pi b(theta_0)^2 = pi (kappa / (2 E))^2 cot^2 theta_0 / 2 $
  です。$theta_0 -> 0$ では $cot(theta_0 \/ 2) -> infinity$ なので、散乱断面積の全体は無限大になります。クーロン力はどれだけ離れてもはたらくので、どんなに大きな衝突径数の粒子も、わずかに曲げられるからです。

  実際の原子では、原子核のまわりの電子が、原子の外（$10^(-10)$~m ほどより遠く）では原子核の電気を打ち消すので、とても小さな角の散乱は、この式より少なくなります。
]

#example("read-29",title: [金の原子核による α 粒子の散乱])[
  運動エネルギー $E = 8.0 times 10^(-13)$~J（5.0 MeV）の α 粒子（$q_1 = 2 e$）が、金の原子核（$q_2 = 79 e$）で散乱されます。

  $e^2 \/ (4 pi epsilon_0) = 2.31 times 10^(-28) "J" dot "m"$ を使うと
  $ kappa = 2 times 79 times 2.31 times 10^(-28) approx 3.65 times 10^(-26) "J" dot "m", quad kappa / (2 E) approx 2.3 times 10^(-14) "m" $
  です。散乱角が $90 degree$ になる衝突径数は $cot 45 degree = 1$ なので $2.3 times 10^(-14)$~m で、原子の大きさ（$10^(-10)$~m ほど）の数千分の1です。

  正面に向かってくる α 粒子が最も近づく距離 $r_"min"$ は、そこで止まるので、エネルギーの保存から $E = kappa \/ r_"min"$、つまり $r_"min" = kappa \/ E approx 4.6 times 10^(-14)$~m です。

  大きな角の散乱まで公式どおりになったことから、原子核の正の電気は、これより小さな範囲に集まっているとわかりました。
]

#misread[
  「大きな角で散乱される α 粒子は、原子核に正面からぶつかって、はね返されている」は誤りです。

  α 粒子は、原子核にさわることなく、離れたところからのクーロン力で向きを変えます。正面に向かってきた α 粒子でも、原子核の中心から $kappa \/ E$ の距離で止まり、引き返します。

  公式が成り立つのは、この距離が原子核の大きさより大きいときで、それを確かめたことが、原子核の小ささの証拠になりました。
]

#stuck[
  #qa(
    [$upright(d) sigma \/ upright(d) Omega$ は、何かを微分したものなのですか。],
    [散乱角の小さな範囲に対応する、衝突径数の輪の面積 $upright(d) sigma = 2 pi b |upright(d) b|$ を、その範囲の立体角 $upright(d) Omega$ で割った比です。立体角あたりの断面積と考えてください。ある範囲の向きに散乱される断面積は、それを立体角で足し合わせた（積分した）$integral (upright(d) sigma \/ upright(d) Omega) upright(d) Omega$ で、範囲をすべての向きにすると、散乱断面積の全体になります。],
  )
]

#summary[ラザフォードの散乱公式は $upright(d) sigma \/ upright(d) Omega = (kappa \/ (4 E))^2 \/ sin^4(theta \/ 2)$ です。\ クーロン力はどこまでも届くので、散乱断面積の全体は無限大になります。]

#part[確認問題]

#exercise("s10.1", [10.1])[
  立体角について答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$2 pi sin theta space upright(d) theta$ を $theta = 0$ から $pi$ まで積分して、すべての向きの立体角が $4 pi$ になることを確かめなさい。],
    [(2)　入ってくる向きから $30 degree$ 以内の向き（円錐の内側）の立体角を求めなさい。],
    [(3)　原子核から 0.10 m 離れたところに、向きに垂直に置いた面積 $1.0 times 10^(-4) space "m"^2$ の小さな検出器が占める立体角は、およそいくらですか。],
  )
]

#exercise("s10.2", [10.2])[
  ラザフォードの散乱公式について答えなさい。(1)・(2) では、同じ立体角の検出器で数えるとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　散乱角 $60 degree$ の向きに散乱される粒子は、$120 degree$ の向きに散乱される粒子の何倍ですか。],
    [(2)　α 粒子の運動エネルギーを2倍にすると、同じ向きに散乱される粒子の数は何倍になりますか。],
    [(3)　散乱角 $theta$ が小さいとき、ステップ3の関係は、$cot x approx 1 \/ x$ から $b approx kappa \/ (E theta)$ と近似できます。この関係から、ステップ5の式で微分断面積を求め、ラザフォードの散乱公式で $sin(theta \/ 2) approx theta \/ 2$ としたものと一致することを確かめなさい。],
  )
]

#exercise("s10.3", [10.3])[
  運動エネルギー $E=8.0 times 10^(-13)$~J の α 粒子を、静止した金の原子核で散乱させます。原子核の反動を無視し、反発力の大きさ $kappa \/ r^2$ の係数を $kappa=3.65 times 10^(-26)$~J・m とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　散乱角が $150 degree$ になる衝突径数を求めなさい。],
    [(2)　金の膜の厚さを $d$、膜の 1 $"m"^3$ あたりの原子核の数を $n$ とすると、散乱角が $90 degree$ より大きくなる α 粒子の割合は、1回の散乱だけを考えて $n sigma d$（$sigma$ はその角度範囲の断面積） です。$n = 5.9 times 10^28 space "m"^(-3)$、$d = 1.0 times 10^(-6)$~m のとき、この割合を求めなさい。],
  )
]

#exercise("s10.4", [10.4])[
  ラザフォードの散乱公式の微分断面積を、散乱角が $theta_0$ から $pi$ までの立体角で積分すると、ステップ7の $sigma(theta > theta_0) = pi (kappa \/ (2 E))^2 cot^2(theta_0 \/ 2)$ になることを、置換 $s = sin(theta \/ 2)$ を使って示しなさい。

  また、$theta_0 -> 0$ でこの断面積がどうなるかを答え、その理由を、クーロン力の性質から説明しなさい。
]

#deepdive[
  この節では、ニュートンの運動方程式で散乱を計算しました。原子や原子核の世界は、本当は量子力学にしたがいます。

  けれども、クーロン力による散乱では、量子力学で計算しても、ちょうど同じラザフォードの散乱公式が出てきます（第44巻「量子力学Ⅶ：遷移、同種粒子、散乱」）。

  これは、クーロン力に特有の幸運な一致で、ラザフォードが正しい結論にたどりつけた理由の1つでもあります。

  一方、α 粒子のエネルギーを上げて、原子核に十分近づけるようにすると、核力がはたらいて、公式からのずれが現れます。

  そのずれから、原子核の大きさが測られました。なお、この節で高校の物理として使ったクーロンの法則は、第17巻第1節「クーロンの法則」で、静電場の出発点として改めて扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([反発するクーロン力のもとで、衝突径数と散乱角の関係を、軌道の式から導ける], [ステップ1〜3、図10.1、式を読む（ステップ3のあと）、#study-ref("read-29")[解説例「金の原子核による α 粒子の散乱」]、よくある誤解、確認問題10.3(1)]),
  ([立体角と微分断面積を定義し、衝突径数と散乱角の関係から微分断面積を求められる], [ステップ4・5、立体角と微分断面積の定義、図10.2、#study-ref("read-28")[解説例「剛体球の微分断面積」]、手が止まりやすいところ、確認問題10.1・10.2(3)]),
  ([ラザフォードの散乱公式を導き、散乱断面積の全体が無限大になる理由を説明できる], [ステップ6・7、定理「ラザフォードの散乱公式」、式を読む（定理のあと）、確認問題10.2・10.3(2)・10.4]),
)

#nextsec([第8巻　線形代数Ⅰ：ベクトル空間と行列])[
  この巻では、剛体の回転と、回る立場や加速する立場から見た運動を調べ、最後に散乱で、力学を粒子の実験に結びつけました。

  剛体のつり合いでは連立方程式を、回転座標系では座標軸の回転を使いました。第8巻では、これらを行列という1つの道具で扱えるようにします。
]
]
