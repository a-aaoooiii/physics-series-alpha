#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：φ = V0 (s + k s(1 − s))、s = x/L、k = 0, 1, 2, −1（ρ = k ρ1）。V0 = 100 V
#let fig-k09 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (6.8, 0.037)
  let f(k) = s => 100 * (s + k * s * (1 - s))
  xy-axes(x0: 0, x1: 1, y0: 0, y1: 115, sx: sx, sy: sy, yt: (25, 50, 75, 100), xl: [$x$], yl: [$phi$（V）])
  for (x, t) in ((0.5, [$L \/ 2$]), (0.75, [$3 L \/ 4$]), (1, [$L$])) {
    line((x * sx, -0.06), (x * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((x * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  line((0.5 * sx, 0), (0.5 * sx, 100 * sy), stroke: (paint: c.line, thickness: 0.6pt))
  line((0.75 * sx, 0), (0.75 * sx, 112.5 * sy), stroke: (paint: c.line, thickness: 0.6pt))
  let styles = (
    (2, (paint: c.red, thickness: 1.4pt), [$2 rho_1$], (0.33, 80), "south-east"),
    (1, (paint: c.orange, thickness: 1.4pt, dash: "dash-dotted"), [$rho_1$], (0.37, 62), "south-east"),
    (0, (paint: c.ink, thickness: 1.2pt), [$rho = 0$], (0.31, 28), "north-west"),
    (-1, (paint: c.blue, thickness: 1.4pt, dash: "dashed"), [$-rho_1$], (0.63, 38), "north-west"),
  )
  for (k, st, t, p, an) in styles {
    fplot(f(k), 0, 1, sx: sx, sy: sy, stroke: st)
    circle((0.5 * sx, f(k)(0.5) * sy), radius: 0.06, fill: st.paint, stroke: none)
    content((p.at(0) * sx, p.at(1) * sy), anchor: an, lab(fill: st.paint, t))
  }
  circle((0.75 * sx, 112.5 * sy), radius: 0.07, fill: white, stroke: (paint: c.red, thickness: 1.1pt))
  content((0.75 * sx, 116 * sy), anchor: "south", lab(size: 8pt, fill: c.red)[113 V])
})

#solution([9], level: "kihon", title: [両端を決めると、中が決まる], aim: [ポアソン方程式を1次元で解き、答えを「両端の値」と「中の電荷」の2つの役に分けて読むこと。], fuda: "17-9", back: [第9節のポアソン方程式、解の一意性])[
  #plan[$phi$ が $x$ だけで決まるので、ポアソン方程式は $upright(d)^2 phi \/ upright(d) x^2 = -rho \/ epsilon_0$ です。2回積分すると定数が2つ出るので、両端の値で決めます。(2) では、2つの答えの差をとると電荷が消えることを使います。(3) と (4) は、傾きと曲がり方からグラフの形を読みます。]
  #solve[
    #strong[(1)]　右辺は定数なので、$x$ で1回積分すると $upright(d) phi \/ upright(d) x = -rho x \/ epsilon_0 + C_1$、もう1回積分すると
    $ phi = -(rho x^2) / (2 epsilon_0) + C_1 x + C_2 $
    です（$C_1$、$C_2$ は定数）。$x = 0$ で $phi = 0$ なので、$C_2 = 0$ です。$x = L$ で $phi = V_0$ なので
    $ -(rho L^2) / (2 epsilon_0) + C_1 L = V_0 quad "より" quad C_1 = V_0 / L + (rho L) / (2 epsilon_0) $
    です。これを戻して、$rho$ のかかる項をまとめると、問題文の形になります。
    $ phi = (V_0 x) / L + (rho L x) / (2 epsilon_0) - (rho x^2) / (2 epsilon_0) = (V_0 x) / L + (rho x (L - x)) / (2 epsilon_0) $

    1つ目の項は、2回微分すると0で、両端の値は0と $V_0$ です。電荷がなく、両端が0と $V_0$ の問題の答えです。2つ目の項は、2回微分すると $-rho \/ epsilon_0$ で、両端の値はどちらも0です。電荷 $rho$ があり、両端が0の問題の答えです。
    #kotae[問題文の式になる。1つ目は「電荷なし、両端が0と $V_0$」の答え。\ 2つ目は「電荷 $rho$、両端が0」の答え。]

    #strong[(2)]　同じ条件を満たす答えが2つ、$phi_1$ と $phi_2$ あったとします。差を $u = phi_1 - phi_2$ とすると、どちらの2階微分も $-rho \/ epsilon_0$ なので、引き算で消えて
    $ (upright(d)^2 u) / (dif x^2) = 0 $
    です。2回積分すると、$u$ は1次式 $u = C_1 x + C_2$ です。両端では $phi_1$ と $phi_2$ の値が同じなので、$u = 0$ です。$x = 0$ で0から $C_2 = 0$、$x = L$ で0から $C_1 L = 0$ となり、$u$ はどこでも0です。つまり、$phi_1 = phi_2$ です。
    #kotae[2つの答えの差は、両端で0の1次式なので、どこでも0。答えは1つだけ。]

    #strong[(3)]　$rho_1$ に数値を入れると、次のとおりです。
    $ rho_1 = (2 times 8.85 times 10^(-12) times 100) / (1.0 times 10^(-2))^2 = 1.8 times 10^(-5) space "C/m"^3 $
    $rho = k rho_1$（$k = 0, 1, 2, -1$）とおくと、$rho \/ (2 epsilon_0) = k V_0 \/ L^2$ なので、(1) の式は
    $ phi = V_0 (x / L + k x / L (1 - x / L)) $
    と書けます。まん中では $x \/ L = 1 \/ 2$ なので、$phi = V_0 (1 \/ 2 + k \/ 4)$ です。$rho = 0$、$rho_1$、$2 rho_1$、$-rho_1$ の順に、50 V、75 V、100 V、25 V になります。

    グラフの形は、両端での傾きも見て決めます。傾きは
    $ (dif phi) / (dif x) = V_0 / L (1 + k (1 - (2 x) / L)) $
    です。$k = 1$ なら右端で傾きが0、$k = -1$ なら左端で傾きが0になります。正の電荷なら上に凸、負の電荷なら下に凸です。
    #kotae[$rho_1 = 1.8 times 10^(-5) space "C/m"^3$。まん中は順に 50 V、75 V、100 V、25 V。\ グラフは図1。]
    #zu([1], fig-k09, [両端の値を 0 V と 100 V に保ったまま、電荷密度を変えたときの静電ポテンシャル。4本とも、両端では同じ点を通る。])

    #strong[(4)]　$k = 2$ のとき、傾きは $(V_0 \/ L)(3 - 4 x \/ L)$ です。これが0になる $x = (3 \/ 4) L$ で、$phi$ はいちばん高くなります。$x \/ L = 3 \/ 4$ を入れると
    $ phi = V_0 (3 / 4 + 2 times 3 / 4 times 1 / 4) = 9 / 8 V_0 = 113 "V" $
    で、$x = L$ の面の 100 V より高くなっています。

    正の電荷は、$phi$ の低いほうへ力を受けます。いちばん高い $x = (3 \/ 4) L$ を境に、それより左では左へ、右では右へ下り坂です。だから、$x < (3 \/ 4) L$ に置くと $x = 0$ の面へ、$x > (3 \/ 4) L$ に置くと $x = L$ の面へ動き始めます。ちょうど $x = (3 \/ 4) L$ では力が0ですが、少しでも外れると、そこから離れていきます。
    #kotae[$x = (3 \/ 4) L$（7.5 mm）で 113 V。\ それより左に置くと $x = 0$ の面へ、右に置くと $x = L$ の面へ動き始める。]
  ]
  #verify(
    unit: [$rho L^2 \/ epsilon_0$ は、C/m³ と m² をかけて C²/(N·m²) で割るので、N·m/C、つまり V です。],
    limit: [$rho$ を0に近づけると、2つ目の項が消えて直線になります。電場がどこでも同じ、電荷のないときの答えです。],
    number: [$rho_1$ と $-rho_1$ の答えを足して2で割ると、2つ目の項が打ち消し合い、電荷なしの直線になるはずです。まん中の値は $(75 + 25) \/ 2 = 50$~V で、合っています。],
  )
  #pitfall[
    #slip([ポアソン方程式の右辺を、$+rho \/ epsilon_0$ とする], [正の電荷のまわりでは、$phi$ はまわりより盛り上がります。2階微分は負です。], [$rho_1$ のまん中の値が、75 V ではなく 25 V になります。正の電荷を入れたのに、電荷のないときの 50 V より下がるので、気づけます。])
    #slip([(1) で、$C_1 = V_0 \/ L$ と、電荷のないときの傾きをそのまま使う], [電荷があると、傾きは場所によって変わります。定数は、両端の値だけから決めます。], [$rho_1$ のとき、$x = L$ での値が $V_0 - rho_1 L^2 \/ (2 epsilon_0) = 0$~V になり、100 V と合いません。])
    #slip([(4) で、「正の電荷は低いほうへ行くから、いつも 0 V の面へ向かう」とする], [力を決めるのは、面の値ではなく、置いた場所での傾きです。], [右端の近くでは、100 V の面のほうが、まわりより低くなっています。グラフの傾きの向きを見ると、気づけます。])
  ]
  #further[両端の値を決めて、あいだの電荷の量でポテンシャルの形を変えるしくみは、半導体の部品の中で使われています。正と負の電荷の層が接したところで、同じ計算から電場の強さと層の厚さが決まります（第53巻第9節「pn接合」）。]
]
