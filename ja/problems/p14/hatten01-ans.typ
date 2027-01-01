#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：(a) 離心率 0.6、近点の向き φ0 = 35° の軌道 r = r0/(1 + e cos(φ − φ0)) と、O から描いたベクトル A。
// (b) 長半径が同じ（a = 1）で、離心率が 0、0.6、0.9 の軌道。近点の向きを右にそろえた。矢印は A（長さは e に比例）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // (a)
  let e = 0.6
  let ph0 = 35deg
  let r0 = 1.5
  let P(u) = (r0 / (1 + e * calc.cos(u)) * calc.cos(u + ph0), r0 / (1 + e * calc.cos(u)) * calc.sin(u + ph0))
  line((-3.2, 0), (2.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.75), (0, 2.0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  curve(u => P(u * 1deg), 0, 360, n: 160, stroke: (paint: c.blue, thickness: 1.2pt))
  let per = P(0deg)
  line((0, 0), (2.2 * calc.cos(ph0), 2.2 * calc.sin(ph0)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  arr((0, 0), (0.62 * calc.cos(ph0), 0.62 * calc.sin(ph0)), color: c.orange, w: 1.6pt)
  content((0.2, 0.36), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$bold(A)$])
  circle(per, radius: 0.06, fill: c.red, stroke: none)
  content((per.at(0) - 0.12, per.at(1) + 0.4), anchor: "south-west", lab(size: 8pt, fill: c.red)[近点])
  // 角 φ0
  curve(u => (1.6 * calc.cos(u * 1deg), 1.6 * calc.sin(u * 1deg)), 0, 35, n: 20, stroke: (paint: c.sub, thickness: 0.5pt))
  content((1.62, 0.42), anchor: "west", lab(size: 8pt, fill: c.sub)[$phi_0$])
  // 点 P と r
  let pp = P(115deg)
  line((0, 0), pp, stroke: (paint: c.blue, thickness: 0.7pt))
  circle(pp, radius: 0.06, fill: c.blue, stroke: none)
  content((pp.at(0) - 0.1, pp.at(1) + 0.06), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$(r, phi)$])
  content((pp.at(0) * 0.5 + 0.02, pp.at(1) * 0.5 + 0.12), anchor: "south", lab(size: 8pt, fill: c.blue)[$r$])
  circle((0, 0), radius: 0.055, fill: c.ink, stroke: none)
  content((0.06, -0.08), anchor: "north-west", lab(size: 8pt)[O])
  content((-0.4, -3.15), anchor: "north", lab(size: 8.5pt)[(a) $bold(A)$ は近点を指す])
  // (b)
  let ox = 7.9
  let s = 1.9
  let cols = ((0.0, c.sub, "dashed"), (0.6, c.blue, "solid"), (0.9, c.green, "solid"))
  for (ee, col, ds) in cols {
    curve(u => (ox + s * (1 - ee * ee) / (1 + ee * calc.cos(u)) * calc.cos(u), s * (1 - ee * ee) / (1 + ee * calc.cos(u)) * calc.sin(u)), 0, 2 * calc.pi, n: 240, stroke: (paint: col, thickness: 1.1pt, dash: ds))
  }
  arr((ox, 0), (ox + 0.9, 0), color: c.green, w: 2.4pt, s: 0.7)
  arr((ox, 0), (ox + 0.6, 0), color: c.blue, w: 1.2pt, s: 0.6)
  circle((ox, 0), radius: 0.055, fill: c.ink, stroke: none)
  content((ox - 0.08, -0.08), anchor: "north-east", lab(size: 8pt)[O])
  content((ox + 1.4, 1.42), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$e = 0$])
  content((ox - 2.2, 1.3), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$e = 0.6$])
  content((ox - 2.46, 0.0), anchor: "center", lab(size: 8pt, fill: c.green)[$e = 0.9$])
  content((ox - 0.6, -3.15), anchor: "north", lab(size: 8.5pt)[(b) 同じエネルギーの軌道])
})

#solution([1], level: "hatten", title: [軌道の向きを覚えているベクトル], aim: [保存量どうしの括弧を、積の規則と回転の生成子で短く計算し、微分方程式を解かずに、保存量だけから軌道の形・向き・エネルギーの決まり方を読み取ること。], fuda: "14-2, 14-4, 14-9, 6-6", back: [第4節のポアソン括弧の規則とポアソンの定理、第9節の回転の生成子と角運動量のポアソン括弧、第2節の中心力のハミルトニアン、第6巻第6節の軌道の方程式と離心率])[
  #plan[
    括弧を定義のまま偏微分で計算すると、項がたくさん出ます。積の規則で小さな括弧に分けると、短くなります。いちばん役に立つのは、$ell_z$ が回転を生み出すことです。$ell_z$ との括弧では、$x$ と $y$、$p_x$ と $p_y$ が同じ形で入れかわり、$r$ や $H$ は変わりません。

    (2) は、$bold(A)$ と位置ベクトルの内積を作ります。運動量が $ell_z$ にまとまって、$r$ と $phi$ だけの式が残ります。

    (3) で長いのは ${A_x, A_y}$ だけです。4つの組に分けて計算し、残った項を $H$ でまとめます。
  ]
  #solve[
    #strong[(1)]　先に、${ell_z, H} = 0$ を確かめます。$ell_z$ は、位置と運動量を同じ角だけ回す変換を生み出します。$H$ は、回しても変わらない $p_x^2 + p_y^2$ と $r$ だけでできているので、変わりません。したがって、積の規則 ${f g, h} = {f, h} g + f {g, h}$ から
    $ {p_y ell_z, H} = {p_y, H} ell_z + p_y {ell_z, H} = {p_y, H} ell_z $
    です。$A_x$ の括弧は、${p_y, H}$ と ${x \/ r, H}$ の2つに分かれます。

    1つめは、$partial r \/ partial y = y \/ r$ を使って、次のようになります。
    $ {p_y, H} = -(partial H) / (partial y) = -alpha / r^2 dot y / r = -(alpha y) / r^3 $

    2つめでは、$x \/ r$ が座標だけの関数なので、$H$ のうち運動量を含む項だけが残ります。偏微分は
    $ (partial) / (partial x) (x / r) = 1 / r - x^2 / r^3 = y^2 / r^3, quad (partial) / (partial y) (x / r) = -(x y) / r^3 $
    です（1つめで $r^2 - x^2 = y^2$ を使いました）。$partial H \/ partial p_x = p_x \/ m$、$partial H \/ partial p_y = p_y \/ m$ をかけて足すと
    $ {x / r, H} = (y^2 p_x - x y p_y) / (m r^3) = -(y (x p_y - y p_x)) / (m r^3) = -(y ell_z) / (m r^3) $
    です。2つを合わせます。
    $ {A_x, H} = ell_z / (m alpha) {p_y, H} - {x / r, H} = -(y ell_z) / (m r^3) + (y ell_z) / (m r^3) = 0 $

    $A_y$ も同じ手順です。${p_x, H} = -alpha x \/ r^3$ で、${y \/ r, H} = (x^2 p_y - x y p_x) \/ (m r^3) = x ell_z \/ (m r^3)$ なので
    $ {A_y, H} = -ell_z / (m alpha) {p_x, H} - {y / r, H} = (x ell_z) / (m r^3) - (x ell_z) / (m r^3) = 0 $
    です。$A_x$ と $A_y$ は時刻をじかに含まないので、括弧が0なら、運動のあいだ一定です。

    #kotae[${A_x, H} = {A_y, H} = 0$。運動量が力で変わる分と、位置の向き $x \/ r$、$y \/ r$ が変わる分が、ちょうど打ち消し合う。]

    #strong[(2)]　位置ベクトル $(x, y)$ と $bold(A)$ の内積を計算します。
    $ x A_x + y A_y = ((x p_y - y p_x) ell_z) / (m alpha) - (x^2 + y^2) / r = ell_z^2 / (m alpha) - r $
    運動量は $ell_z$ にまとまりました。右辺は、一定の量と $r$ だけです。

    左辺を、角で書きます。$bold(A)$ の大きさを $abs(bold(A))$、$x$ 軸から測った向きの角を $phi_0$ とします。(1) から、どちらも一定です。物体の向きの角は $phi$ なので、内積は $r abs(bold(A)) cos(phi - phi_0)$ です。
    $ r abs(bold(A)) cos(phi - phi_0) = ell_z^2 / (m alpha) - r $
    $r$ の項を左辺に集めて、$r$ について解くと
    $ r = r_0 / (1 + abs(bold(A)) cos(phi - phi_0)), quad r_0 = ell_z^2 / (m alpha) $
    です。時間での積分も、$r$ についての微分方程式も使わずに、軌道の式が出ました。

    大きさは、成分の2乗を足します。
    $ A_x^2 + A_y^2 = ((p_x^2 + p_y^2) ell_z^2) / (m^2 alpha^2) - (2 ell_z (x p_y - y p_x)) / (m alpha r) + (x^2 + y^2) / r^2 $
    まん中の項は $-2 ell_z^2 \/ (m alpha r)$、最後の項は1です。はじめの2つの項を $2 ell_z^2 \/ (m alpha^2)$ でくくると、残りがちょうど $H$ になります。
    $ abs(bold(A))^2 = 1 + (2 ell_z^2) / (m alpha^2) ((p_x^2 + p_y^2) / (2 m) - alpha / r) = 1 + (2 H ell_z^2) / (m alpha^2) $

    軌道の式で、$r$ がいちばん小さくなるのは $phi = phi_0$ のときです。つまり $bold(A)$ は、O から近点（いちばん近い点）へ向かう向きを指します。また、軌道の式は、近点の向きから測った角の $cos$ に離心率 $e$ がかかる、円錐曲線の式と同じ形です。比べると、$abs(bold(A))$ が離心率 $e$ です（図1(a)）。$bold(A) = bold(0)$ のときは円で、近点の向きはありません。

    #zu([1], fig1, [(a) $e = 0.6$ の軌道と、O から描いた $bold(A)$。$bold(A)$ は一定なので、近点の向き $phi_0$ は動かない。(b) エネルギーが同じ3つの軌道。長半径が同じで、離心率が違う。近点の向きは右にそろえた。矢印は、それぞれの $bold(A)$（$e = 0$ では $bold(0)$）。])

    #kotae[$r = r_0 \/ (1 + abs(bold(A)) cos(phi - phi_0))$、$r_0 = ell_z^2 \/ (m alpha)$（$phi_0$ は $bold(A)$ の向きの角）。\ $abs(bold(A)) = sqrt(1 + 2 H ell_z^2 \/ (m alpha^2))$。向きは近点の向き、大きさは離心率。]

    #strong[(3)]　#strong[$ell_z$ との括弧。]　定義から、$ell_z$ との括弧は次のとおりです。
    $ {ell_z, x} = y, quad {ell_z, y} = -x, quad {ell_z, p_x} = p_y, quad {ell_z, p_y} = -p_x $
    また、${ell_z, r} = 0$、${ell_z, ell_z} = 0$ です。$A_x$ と $A_y$ の中の $x$、$y$、$p_x$、$p_y$ だけが、この規則で入れかわるので
    $ {ell_z, A_x} = -(p_x ell_z) / (m alpha) - y / r = A_y, quad {ell_z, A_y} = -(p_y ell_z) / (m alpha) + x / r = -A_x $
    です。$bold(A)$ は、位置や運動量と同じように、回転で向きを変えるベクトルだとわかります。

    #strong[$A_x$ と $A_y$ の括弧。]　1次の性質で、4つの組に分けます。座標だけの関数どうしの括弧 ${x \/ r, y \/ r}$ は0なので
    $ {A_x, A_y} = -1 / (m^2 alpha^2) {p_y ell_z, p_x ell_z} - 1 / (m alpha) {p_y ell_z, y / r} + 1 / (m alpha) {x / r, p_x ell_z} $
    です。右辺の3つの括弧を、積の規則で順に計算します。

    1つめ。${p_y, p_x} = 0$、${ell_z, ell_z} = 0$ なので、$ell_z$ と運動量の組だけが残ります。
    $ {p_y ell_z, p_x ell_z} = p_y {ell_z, p_x} ell_z + p_x {p_y, ell_z} ell_z = (p_x^2 + p_y^2) ell_z $

    2つめ。${p_y, y \/ r} = -partial (y \/ r) \/ partial y = -x^2 \/ r^3$ と ${ell_z, y \/ r} = -x \/ r$ から
    $ {p_y ell_z, y / r} = -(x^2 ell_z) / r^3 - (x p_y) / r $

    3つめ。${x \/ r, p_x} = partial (x \/ r) \/ partial x = y^2 \/ r^3$ と ${x \/ r, ell_z} = -y \/ r$ から
    $ {x / r, p_x ell_z} = (y^2 ell_z) / r^3 - (y p_x) / r $

    3つめから2つめを引くと、$x^2 + y^2 = r^2$ と $x p_y - y p_x = ell_z$ で、$2 ell_z \/ r$ にまとまります。したがって
    $ {A_x, A_y} = -((p_x^2 + p_y^2) ell_z) / (m^2 alpha^2) + (2 ell_z) / (m alpha r) = -(2 ell_z) / (m alpha^2) ((p_x^2 + p_y^2) / (2 m) - alpha / r) = -(2 H) / (m alpha^2) ell_z $
    です。保存量どうしの括弧なので、答えも保存量だけで書けました（ポアソンの定理のとおりです）。

    #strong[$bold(K)$ の作り方。]　$H$ だけで決まる量を $kappa(H)$ とし、$bold(K) = kappa bold(A)$ とおきます。$H$ と $ell_z$、$A_x$、$A_y$ の括弧はどれも0なので、$kappa(H)$ との括弧も0です。そこで、$kappa$ は定数と同じように括弧の外に出せます。
    $ {K_x, K_y} = kappa^2 {A_x, A_y} = kappa^2 dot (-2 H) / (m alpha^2) ell_z $
    これが $ell_z$ になるように、$kappa = sqrt(m alpha^2 \/ (-2 H))$ と選びます。$H < 0$ なので、根号の中は正です。残りの2つは、$ell_z$ との括弧に $kappa$ をかけるだけです。
    $ {K_x, K_y} = ell_z, quad {K_y, ell_z} = K_x, quad {ell_z, K_x} = K_y $
    2つめは、${K_y, ell_z} = -{ell_z, K_y} = K_x$ と計算しました。$K_x$、$K_y$、$ell_z$ を、この順に $L_x$、$L_y$、$L_z$ とみると、角運動量の括弧と同じ形です。

    #strong[$H$ を表す。]　(2) の大きさの式に $kappa^2$ をかけます。
    $ K_x^2 + K_y^2 = (m alpha^2) / (-2 H) (1 + (2 H ell_z^2) / (m alpha^2)) = (m alpha^2) / (-2 H) - ell_z^2 $
    $ell_z^2$ を左辺に移し、$H$ について解くと、$H$ が2乗の和だけで決まります。
    $ H = -(m alpha^2) / (2 (K_x^2 + K_y^2 + ell_z^2)) $

    #strong[同じエネルギーの軌道。]　長半径 $a$ は、いちばん近い距離 $r_0 \/ (1 + e)$ と、いちばん遠い距離 $r_0 \/ (1 - e)$ の平均なので、$a = r_0 \/ (1 - e^2)$ です。(2) の $r_0$ と $e^2 = abs(bold(A))^2$ を入れると
    $ a = ell_z^2 / (m alpha) dot (m alpha^2) / (-2 H ell_z^2) = alpha / (-2 H) $
    で、エネルギーが同じなら、長半径も同じです。

    違うのは、$K_x^2 + K_y^2 + ell_z^2$ を一定に保ったままの、3つの量の分け方です。$ell_z$ の分が大きければ円に近く、$bold(K)$ の分が大きければ細長い楕円になります（図1(b)）。$bold(K)$ の向き、つまり近点の向きも、エネルギーには関係しません。

    こうなる理由も、括弧から読めます。$ell_z$ は、軌道の向きを回す変換を生み出します。$K_x$ が生み出す変換では、$delta ell_z = epsilon {ell_z, K_x} = epsilon K_y$ のように $ell_z$ が変わり、離心率が変わります。どちらも $H$ との括弧が0なので、これらの変換で、エネルギーは変わりません。

    #kotae[${ell_z, A_x} = A_y$、${ell_z, A_y} = -A_x$、${A_x, A_y} = -2 H ell_z \/ (m alpha^2)$。$bold(K) = sqrt(m alpha^2 \/ (-2 H)) bold(A)$。\ $H = -m alpha^2 \/ (2 (K_x^2 + K_y^2 + ell_z^2))$。同じエネルギーなら長半径が同じで、離心率と近点の向きが違う。]
  ]
  #verify(
    unit: [$alpha$ の単位は J·m $=$ kg·m³/s² です。$p_y ell_z \/ (m alpha)$ は、(kg·m/s)(kg·m²/s) を kg²·m³/s² で割るので、単位のない数です。$sqrt(m alpha^2 \/ (-2 H))$ の単位は kg·m²/s で、角運動量と同じです。だから、$bold(K)$ と $ell_z$ を並べて2乗の和が作れます。],
    limit: [円軌道では、$p_y^2 \/ m = alpha \/ r$（$(x, y) = (r, 0)$ にいる瞬間）で、$A_x = r p_y^2 \/ (m alpha) - 1 = 0$ です。円には近点がないことと合います。$ell_z -> 0$ では $abs(bold(A)) -> 1$ で、O に向かってまっすぐ落ちる細長い軌道に近づきます。],
    number: [$m = alpha = 1$ の単位で、$x = 1$、$y = 0$ の点から、$p_x = 0$、$p_y = sqrt(1.5)$ で出発させてみます。エネルギーは $0.75 - 1 = -0.25$、角運動量の2乗は 1.5 で、$A_x = 0.5$、$A_y = 0$ です。軌道の式は $r = 1.5 \/ (1 + 0.5 cos phi)$ なので、いちばん近い距離は1、いちばん遠い距離は3で、長半径は2です。これは $alpha \/ (-2 H) = 2$ と一致します。また、$K_x^2 = 2 times 0.25 = 0.5$ なので、2乗の和は $0.5 + 1.5 = 2$ で、$m alpha^2 \/ (-2 H) = 2$ と合います。],
  )
  #pitfall[
    - (3) で、一定だからといって $ell_z$ を数とみなし、括弧の外に出してしまう誤り：$ell_z$ は、運動のあいだ一定でも、$x$ や $p_x$ の関数なので、括弧の中では微分されます。数とみなすと ${A_x, A_y} = ell_z \/ (m alpha r)$ となり、運動とともに変わる $r$ が残ります。保存量どうしの括弧は保存量のはずなので、ここで気づけます。
    - $x \/ r$ の微分で、$r$ も $x$ の関数であることを忘れ、$partial (x \/ r) \/ partial x = 1 \/ r$ とする誤り：(1) で ${x \/ r, H} = p_x \/ (m r)$ となり、${A_x, H}$ が0になりません。$x \/ r$ は $cos phi$ なので、O からまっすぐ遠ざかる動きでは変わらないはずです。誤った式では、このときも0にならないことで気づけます（円軌道で試すと、誤った式でも ${A_x, H} = 0$ になり、気づけません）。
    - 括弧の順を取り違えて、${ell_z, A_x}$ を $-A_y$ とする誤り：$ell_z$ が生み出す変換は $delta A_x = epsilon {A_x, ell_z}$ です。小さな回転では $delta A_x = -epsilon A_y$ になるはずなので、これと合うのは $+A_y$ のほうです。${ell_z, x} = y$ と同じ形になっているかを見ると気づけます。
  ]
  #further[
    $H > 0$ の軌道では、$bold(K) = sqrt(m alpha^2 \/ (2 H)) bold(A)$ とすると、${K_x, K_y} = -ell_z$ と、1つだけ符号が変わります。このとき軌道は閉じず、双曲線です。量子力学では、水素原子のエネルギーが角運動量の大きさによらないことが、この $bold(K)$ と同じ形の量から説明できます（第41巻第6節「水素原子のエネルギー」）。
  ]
]
