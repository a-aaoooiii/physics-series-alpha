#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：E(d)/E_α。y = κ/κ0 を媒介変数にする。偶：κ0 d = −ln(y − 1)/y（1 < y < 2）、奇：κ0 d = −ln(1 − y)/y（0 < y < 1）、E = −y² E_α。
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.45
  let sy = 1.15
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (5.35 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -4.35 * sy), (0, 0.45 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.35 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$kappa_0 d$])
  content((0, 0.45 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$E \/ E_alpha$])
  for k in (1, 2, 3, 4, 5) {
    line((k * sx, -0.05), (k * sx, 0.05), stroke: st)
    content((k * sx, 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for k in (-1, -2, -3, -4) {
    line((-0.05, k * sy), (0.05, k * sy), stroke: st)
    content((-0.1, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  line((0, -1 * sy), (5.2 * sx, -1 * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  let ev(y) = (-calc.ln(y - 1) / y * sx, -y * y * sy)
  let od(y) = (-calc.ln(1 - y) / y * sx, -y * y * sy)
  line(..range(0, 201).map(i => ev(2.0 - 0.99405 * calc.pow(i / 200, 1.0))), stroke: 1.4pt + c.blue)
  line(..range(0, 201).map(i => od(0.0005 + 0.9925 * i / 200)), stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  content((0.75 * sx, -2.6 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[偶関数（いつも1つ）])
  content((2.25 * sx, -0.5 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[奇関数（$kappa_0 d > 1$ だけ）])
  for (y, col) in ((-1.2296, c.blue), (-0.6349, c.orange)) { circle((2 * sx, y * sy), radius: 0.07, fill: col, stroke: none) }
})

// 図2：κ0 d = 2 の確率密度（規格化した |φ|²。単位は κ0）。y = 1.10886（偶）と 0.79681（奇）。
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.0
  let sy = 3.0
  let ch(q) = (calc.exp(q) + calc.exp(-q)) / 2
  let sh(q) = (calc.exp(q) - calc.exp(-q)) / 2
  let st = (paint: c.sub, thickness: 0.5pt)
  for (ox, y, even, ttl, col) in ((0, 1.10886, true, [偶関数の状態], c.blue), (7.4, 0.79681, false, [奇関数の状態], c.orange)) {
    let q = y
    let inn = if even { (1 + sh(2 * q) / (2 * q)) / calc.pow(ch(q), 2) } else { (-1 + sh(2 * q) / (2 * q)) / calc.pow(sh(q), 2) }
    let nn = 1 / q + inn
    let f(x) = {
      let ax = calc.abs(x)
      let v = if ax <= 1 { if even { ch(q * x) / ch(q) } else { sh(q * x) / sh(q) } } else { calc.exp(-q * (ax - 1)) }
      v * v / nn
    }
    line((ox - 3.1 * sx, 0), (ox + 3.2 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 3.2 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    for s in (-1, 1) {
      line((ox + s * sx, 0), (ox + s * sx, f(1.0) * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
      circle((ox + s * sx, 0), radius: 0.08, fill: c.ink, stroke: none)
      content((ox + s * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, if s < 0 { [$-d \/ 2$] } else { [$d \/ 2$] }))
    }
    line(..range(0, 301).map(i => { let x = -3 + 6 * i / 300; (ox + x * sx, f(x) * sy) }), stroke: 1.4pt + col)
    content((ox, 0.62 * sy), anchor: "south", lab(size: 8pt, fill: col, ttl))
    // 中心が引かれる向き
    let (a, b) = if even { (0.95, 0.35) } else { (1.05, 1.65) }
    for s in (-1, 1) { arr((ox + s * a * sx, -0.62), (ox + s * b * sx, -0.62), color: c.red, w: 1.1pt) }
  }
})

#solution([2], level: "hatten", title: [1個の電子が、2つの引力の中心を結びつける], aim: [左右対称な2つの中心を、偶関数と奇関数に分けて解くこと。エネルギーを距離の関数として読み、力と、行き来の時間を引き出すこと。], fuda: "39-2, 39-4, 39-6, 38-8", back: [第6節の傾きのとび、第4節のパリティ、第2節の厚い壁の透過率、第38巻の重ね合わせの時間変化])[
  #plan[
    ポテンシャルが左右対称なので、束縛状態は偶関数か奇関数のどちらかです。それぞれについて、中心のあいだは $cosh$ か $sinh$、外は $ee^(-kappa abs(x))$ と書き、右の中心で傾きのとびの条件を1つ使えば、$kappa$ の方程式が出ます。

    (2) は、$E(d)$ の傾きを調べます。$kappa$ の方程式は、解かずに、そのまま両辺を $d$ で微分します。(3) は、右だけにいる状態を2つの束縛状態の重ね合わせで書きます。
  ]
  #solve[
    #strong[(1)]　$V(-x) = V(x)$ なので、束縛状態は偶関数か奇関数です。中心のないところでは $phi'' = kappa^2 phi$ で、解は $ee^(plus.minus kappa x)$ の重ね合わせです。左右対称なので、右の中心 $x = d \/ 2$ でのつなぎだけを調べれば十分です。$phi(d \/ 2) = 1$ となるようにそろえます。

    #strong[偶関数]では、中心のあいだで $phi = cosh kappa x \/ cosh(kappa d \/ 2)$、右の外側で $phi = ee^(-kappa (x - d \/ 2))$ です。右の中心のすぐ左の傾きは $kappa tanh(kappa d \/ 2)$、すぐ右の傾きは $-kappa$ です。傾きのとびは $-(2 m alpha \/ ℏ^2) phi$、つまり $-2 kappa_0$ なので
    $ -kappa - kappa tanh (kappa d) / 2 = -2 kappa_0, quad "つまり" quad kappa (1 + tanh (kappa d) / 2) = 2 kappa_0 $
    です。かっこの中は、$tanh u = (ee^u - ee^(-u)) \/ (ee^u + ee^(-u))$ から
    $ 1 + tanh u = (2 ee^u) / (ee^u + ee^(-u)) = 2 / (1 + ee^(-2 u)) $
    です。$u = kappa d \/ 2$ として両辺に $(1 + ee^(-kappa d)) \/ 2$ をかけると
    $ kappa = kappa_0 (1 + ee^(-kappa d)) $
    です。#strong[奇関数]では、中心のあいだの形が $sinh kappa x \/ sinh(kappa d \/ 2)$ に変わります。右の中心のすぐ左の傾きは $kappa \/ tanh(kappa d \/ 2)$ です。$1 + 1 \/ tanh u = 2 \/ (1 - ee^(-2 u))$ なので、同じようにして
    $ kappa = kappa_0 (1 - ee^(-kappa d)) $
    です。これで、$kappa$ を決める方程式がそろいました。

    #strong[解の数]を調べます。偶関数の式で、左辺から右辺を引いた $kappa - kappa_0 - kappa_0 ee^(-kappa d)$ は、$kappa$ とともに増え続けます。$kappa = kappa_0$ で負、$kappa = 2 kappa_0$ で正なので、解は $kappa_0$ と $2 kappa_0$ のあいだに、いつもちょうど1つです。

    奇関数の式では、右辺 $kappa_0 (1 - ee^(-kappa d))$ は、$kappa = 0$ で0、傾き $kappa_0 d$ から始まり、傾きは減り続けます。左辺は傾き1の直線です。$kappa_0 d <= 1$ なら、右辺は $kappa > 0$ でいつも左辺より小さく、解はありません。

    $kappa_0 d > 1$ なら、はじめは右辺が大きく、右辺は $kappa_0$ をこえないので、あとで左辺に追いこされます。交わりはちょうど1つで、$0 < kappa < kappa_0$ です。奇関数の式は、$kappa = 0$ でもいつも成り立ちますが、遠くで0に近づかないので束縛状態ではありません。

    #strong[極限]は次のとおりです。$d -> 0$ では、偶関数の $kappa$ は $2 kappa_0$ に近づき、$E = -E_alpha (kappa \/ kappa_0)^2$ は $-4 E_alpha$ に近づきます。強さ $2 alpha$ の1つの中心と同じです。奇関数の状態は $kappa_0 d = 1$ で $E = 0$ にとどき、それより近いとなくなります。$d -> infinity$ では $ee^(-kappa d) -> 0$ なので、どちらも $kappa -> kappa_0$、$E -> -E_alpha$ です。

    #zu([1], fig1, [2つの束縛状態のエネルギー。偶関数の状態（青の実線）は、中心が近いほど低い。奇関数の状態（橙の破線）は、中心が近いほど高く、$kappa_0 d = 1$ で0にとどいて消える。点線は中心が1つのときの $-E_alpha$、丸は $kappa_0 d = 2$。])

    #kotae[偶関数は $kappa = kappa_0 (1 + ee^(-kappa d))$、奇関数は $kappa = kappa_0 (1 - ee^(-kappa d))$。\ 束縛状態は $kappa_0 d <= 1$ で1つ、$kappa_0 d > 1$ で2つ。\ 偶関数の $E$ は $-4 E_alpha$（$d -> 0$）から $-E_alpha$（$d -> infinity$）へ上がり、奇関数の $E$ は0（$kappa_0 d = 1$）から $-E_alpha$ へ下がる。グラフは図1。]

    #strong[(2)]　$E(d)$ はポテンシャルエネルギーの役をするので、距離を広げる向きの力を $F$ とすると、$F = -upright(d) E \/ upright(d) d$ です。$F < 0$ なら引き合い、$F > 0$ なら押し合います。$E = -ℏ^2 kappa^2 \/ (2 m)$ なので、$kappa$ を $d$ で微分すれば求められます。

    2つの方程式を、$kappa = kappa_0 plus.minus kappa_0 ee^(-kappa d)$ とまとめて書きます。$kappa$ も $d$ で変わることに気をつけて、両辺を $d$ で微分すると
    $ (dif kappa) / (dif d) = minus.plus kappa_0 ee^(-kappa d) (kappa + d (dif kappa) / (dif d)) $
    です。もとの方程式から $plus.minus kappa_0 ee^(-kappa d) = kappa - kappa_0$ なので、符号の違いが消えて、どちらの状態でも
    $ (dif kappa) / (dif d) = -(kappa - kappa_0) (kappa + d (dif kappa) / (dif d)) $
    です。$dif kappa \/ upright(d) d$ の項を左辺に集めて割ると
    $ (dif kappa) / (dif d) = -(kappa (kappa - kappa_0)) / (1 + (kappa - kappa_0) d) $
    です。力は $F = (ℏ^2 kappa \/ m)(dif kappa \/ upright(d) d)$ です。$ℏ^2 \/ m = 2 E_alpha \/ kappa_0^2$ と書きかえ、$y = kappa \/ kappa_0$、$s = kappa_0 d$ とおくと
    $ F = -2 E_alpha kappa_0 (y^2 (y - 1)) / (1 + s (y - 1)) $
    です。分母は、どちらの状態でも正です。偶関数では $y > 1$ なので、そのままわかります。奇関数では、分母は $1 - kappa_0 d ee^(-kappa d)$ です。(1) の交わりでは、右辺の曲線が傾き1の直線を上から下へ横切るので、曲線の傾き $kappa_0 d ee^(-kappa d)$ は1より小さく、分母は正です。

    したがって、$F$ の符号は $y - 1$ で決まります。偶関数（$y > 1$）では $F < 0$ で引き合い、奇関数（$y < 1$）では $F > 0$ で押し合います。

    $s = 2$ では、$ee^(-2 times 1.109) = 0.109$、$ee^(-2 times 0.797) = 0.203$ なので、$1.109 = 1 + 0.109$ が偶関数、$0.797 = 1 - 0.203$ が奇関数です。$2 E_alpha kappa_0 = 10.24$~eV/nm を使うと、力の大きさは
    $ "偶関数"： 10.24 times (1.109^2 times 0.109) / (1 + 2 times 0.109) approx 1.13 "eV/nm" $
    $ "奇関数"： 10.24 times (0.797^2 times 0.203) / (1 - 2 times 0.203) approx 2.2 "eV/nm" $
    です。1 eV は $1.60 times 10^(-19)$~J、1 nm は $10^(-9)$~m なので、1 eV/nm は $1.60 times 10^(-10)$~N です。力は、それぞれ約 $1.8 times 10^(-10)$~N と約 $3.6 times 10^(-10)$~N になります。

    #strong[向きの説明]。電子は中心に引かれるので、中心も電子に引かれます。中心は、すぐ左とすぐ右のうち、電子が多いほうへ引かれます。図2で、右の中心のすぐ左（2つの中心のあいだ）とすぐ右（外側）の確率密度をくらべます。

    偶関数では、あいだの $cosh$ はゆるやかにしか減らず、外側の $ee^(-kappa x)$ より密度が大きくなります。あいだに多い電子が、2つの中心を内側へ引き寄せます。奇関数では、まんなかに節があるので、あいだの密度は外側より急に減ります。外側に多い電子が、2つの中心を引き離します。

    #zu([2], fig2, [$kappa_0 d = 2$ の確率密度。黒い丸が2つの中心、赤い矢印が、中心が電子から受ける力の向き。偶関数の状態では中心のあいだに電子が多く、奇関数の状態では外側に多い。])

    #kotae[偶関数の状態では引き合い、$1.8 times 10^(-10)$~N（1.13 eV/nm）。\ 奇関数の状態では押し合い、$3.6 times 10^(-10)$~N（2.2 eV/nm）。\ 中心は電子の多い側へ引かれる。偶関数ではあいだに、奇関数では外側に多い。]

    #strong[(3)]　$kappa_0 d >> 1$ では $ee^(-kappa d)$ がとても小さいので、方程式の右辺の $kappa$ を $kappa_0$ でおきかえて $kappa approx kappa_0 (1 plus.minus ee^(-kappa_0 d))$ です。2乗して、$ee^(-kappa_0 d)$ の2乗を無視すると
    $ E approx -E_alpha (1 plus.minus 2 ee^(-kappa_0 d)), quad Delta E = 4 E_alpha ee^(-kappa_0 d) $
    です。$Delta E$ は、奇関数の状態と偶関数の状態のエネルギーの差です。

    規格化した偶関数の状態を $phi_"偶"$、奇関数の状態を $phi_"奇"$（右側で正）とします。遠く離れていると、2つは右の中心のまわりではほぼ同じ形で、左の中心のまわりでは符号だけが逆です。そこで、$phi_"偶" + phi_"奇"$ は右だけに、$phi_"偶" - phi_"奇"$ は左だけに残ります。はじめの状態は $psi = (phi_"偶" + phi_"奇") \/ sqrt(2)$ です。

    定常状態は、それぞれのエネルギーで位相が回ります。全体に共通の位相を外に出すと、時刻 $t$ では
    $ psi = 1 / sqrt(2) ee^(-ii E_"偶" t \/ ℏ) (phi_"偶" + ee^(-ii Delta E t \/ ℏ) phi_"奇") $
    です。$Delta E t \/ ℏ = pi$ で $phi_"偶" - phi_"奇"$ となって左へ移りきり、$2 pi$ で右へ戻ります。戻るまでの時間 $tau$ は
    $ tau = (2 pi ℏ) / (Delta E) = (pi ℏ) / (2 E_alpha) ee^(kappa_0 d) $
    です。$d = 1.17$~nm では $kappa_0 d = 5.12 times 1.17 approx 6.0$ なので
    $ tau = (3.14 times 6.6 times 10^(-16)) / (2 times 1.0) times 403 "s" approx 4.2 times 10^(-13) "s" $
    です。$d$ を 0.20 nm 広げるごとに、約2.8倍に延びます。

    時間の逆数は $ee^(-kappa_0 d)$ に比例し、透過率の $ee^(-2 kappa a)$ の指数の半分です。違いは、振幅で決まるか、確率で決まるかにあります。片方の中心の $phi$ が、もう一方の中心のところに残す#strong[振幅]は $ee^(-kappa_0 d)$ です。2つの状態のエネルギーの差は、この振幅に比例します。

    左右の中心は同じエネルギーなので、しみ出した振幅は、いつも同じ位相で左に足されていきます。左の振幅は、はじめ $Delta E t \/ (2 ℏ)$ のように時間に比例して増え、時間 $pi ℏ \/ Delta E$ で1になります。

    厚い壁の透過率は、壁の向こうへ出ていって戻らない波の#strong[確率]の割合です。確率は振幅の2乗なので、指数が2倍になります。

    #kotae[$tau = (pi ℏ \/ (2 E_alpha)) ee^(kappa_0 d)$ で、$d = 1.17$~nm では $4.2 times 10^(-13)$~s。\ 逆数は $ee^(-kappa_0 d)$ に比例する。同じ位相で足される振幅で決まるので、確率で決まる透過率とくらべて、指数が半分になる。]
  ]
  #verify(
    unit: [$kappa d$ は (1/m)·m で単位がありません。$F prop E_alpha kappa_0$ は J/m $=$ N、$tau prop ℏ \/ E_alpha$ は (J·s)/J $=$ s です。],
    limit: [(2) で $d -> infinity$ とすると、$y -> 1$ なので、どちらの状態でも力は0に近づきます。離れた中心は、たがいに影響しません。],
    number: [距離を少し広げて $kappa_0 d = 2.1$ とすると、偶関数の解は、$kappa_0 d = 2$ の $y = 1.1089$ から $1.0994$ へ、0.0095 小さくなります。$E = -E_alpha y^2$ は約 0.021 eV 上がり、距離は $0.1 \/ 5.12 = 0.0195$~nm 広がるので、傾きは約 1.1 eV/nm です。(2) の値と合います。],
    other: [(2) の説明は、数でも確かめられます。中心が受ける力は、規格化した $abs(phi)^2$ の傾き（中心のすぐ左とすぐ右の平均）に $alpha$ をかけたものになるはずです。これを計算すると、内側へ 1.13 eV/nm、外側へ 2.2 eV/nm となり、$E(d)$ の微分と一致します。],
  )
  #pitfall[
    #slip([$d -> 0$ で、中心が2つだから $E -> -2 E_alpha$ とする], [エネルギーは強さの2乗に比例します。強さが $2 alpha$ になると4倍です。], [偶関数の方程式に $d = 0$ を入れると $kappa = 2 kappa_0$ で、$E = -4 E_alpha$ になることで気づけます。])
    #slip([(2) で、$ee^(-kappa d)$ の中の $kappa$ を止めて微分する], [$d$ が変わると $kappa$ も変わります。止めると分母の $1 + s(y - 1)$ が抜けます。], [$kappa_0 d = 2$ の力が、偶関数で 1.4 eV/nm、奇関数で 1.3 eV/nm になります。$kappa_0 d$ を 2.1 にして解き直した $E$ の差とくらべると、合わないことで気づけます。])
    #slip([(3) で、行き来の割合を透過率と同じ $ee^(-2 kappa_0 d)$ に比例させる], [行き来は、同じ位相で足される振幅の現象です。確率を1回ごとに足す計算は、出ていった波が戻らないときのものです。], [時間が $ee^6 approx 400$ 倍の約 $1.7 times 10^(-10)$~s になります。2つの準位の差 $Delta E$ から出した周期と合わないことで気づけます。])
  ]
  #further[
    中心どうしが押し合う力を加えると、偶関数の状態では、引き合う力とつり合う距離ができます。電子が2つの原子核を結びつけて分子を作るしくみの、いちばん簡単な形です（第55巻第4節「分子の結合」）。2つの中心を行き来する電子は、第40巻第4節「演算子と行列」では、2行2列の行列で表します。
  ]
]
