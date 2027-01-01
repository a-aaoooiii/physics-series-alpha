#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：エネルギー図 U = F0|y| と E = F0 y0
#let fig-v = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.3, 1.7)
  let st = (paint: c.sub, thickness: 0.5pt)
  // 動く範囲
  rect((-sx, 0), (sx, sy), fill: c.gray-l, stroke: none)
  line((-1.65 * sx, 0), (1.65 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 1.6 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.65 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$y$])
  content((0, 1.6 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  line((-1.45 * sx, 1.45 * sy), (0, 0), (1.45 * sx, 1.45 * sy), stroke: (paint: c.blue, thickness: 1.5pt))
  content((1.45 * sx + 0.08, 1.45 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$U = F_0 abs(y)$])
  line((-1.35 * sx, sy), (1.35 * sx, sy), stroke: (paint: c.orange, thickness: 1pt))
  content((-1.35 * sx - 0.08, sy), anchor: "east", lab(size: 8.5pt, fill: c.orange)[$E = F_0 y_0$])
  for (k, tx) in ((-1, [$-y_0$]), (1, [$y_0$])) {
    line((k * sx, 0), (k * sx, sy), stroke: (paint: c.orange, thickness: 0.5pt, dash: "dotted"))
    circle((k * sx, sy), radius: 0.055, fill: c.orange, stroke: none)
    content((k * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#tx])
  }
  // 真ん中での運動エネルギー
  line((0.12, 0.05), (0.12, sy - 0.03), stroke: (paint: c.red, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.35))
  content((0.2, 0.8 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[$m v_"max"^2 \/ 2$])
})

#solution([4], level: "hyojun", title: [板は、コンデンサーの中を行き来する], aim: [電池につないだときのポテンシャルエネルギーを、電池の仕事まで数えて作ること。そのエネルギー図から、運動の範囲・速さ・周期を読むこと。], fuda: "22-5, 1-10", back: [第5節の誘電体を引きこむ力（ポテンシャルの差一定・電荷一定）、第1巻第10節のエネルギー図と折り返し点])[
  #plan[
    静電容量を、板のある部分とない部分の並列とみて、ずれ $y$ の式で書きます。力が一定とわかれば、ポテンシャルエネルギーは力と逆の傾きをもつ直線で、右と左を合わせるとV字形になります。

    周期は、真ん中までの4分の1往復だけを計算して4倍します。一定の力なので、加速度も一定です。(4) では、電荷を一定にしたエネルギー $Q^2 \/ (2 C)$ を使い、放した点と真ん中で比べます。
  ]
  #solve[
    #strong[(1)]　ずれが右でも左でも、板と極板が重なっている長さは $L - abs(y)$ で、残りの長さ $abs(y)$ の部分は真空です。2つの部分を並列につないだものなので
    $ C(y) = (epsilon_0 w) / d (epsilon_upright(r) (L - abs(y)) + abs(y)) = (epsilon_0 w) / d (epsilon_upright(r) L - (epsilon_upright(r) - 1) abs(y)) $
    です。$y > 0$ では $abs(y) = y$ なので
    $ F = V^2 / 2 (dif C) / (dif y) = -(epsilon_0 (epsilon_upright(r) - 1) w V^2) / (2 d) $
    で、左向き、つまり真ん中へ向かう力です。$y < 0$ では $abs(y) = -y$ なので符号が逆になり、右向き、やはり真ん中へ向かう力です。どちらの式にも $y$ は入っていないので、大きさは一定です。
    #kotae[$y > 0$ では左向き、$y < 0$ では右向きで、大きさは $F_0 = epsilon_0 (epsilon_upright(r) - 1) w V^2 \/ (2 d)$。]

    #strong[(2)]　抜けているのは、電池の仕事です。ポテンシャルの差を一定に保つために、電池は極板に電荷を送ったり、極板から受け取ったりします。静電容量が $Delta C$ だけ増えるとき、電池は電荷 $V Delta C$ を送り、$V^2 Delta C$ の仕事をします。電池のもつエネルギーは、その分だけ減ります。

    コンデンサーのエネルギーは $V^2 Delta C \/ 2$ 増え、電池のエネルギーは $V^2 Delta C$ 減ります。合わせると $-V^2 Delta C \/ 2$ です。したがって、板のポテンシャルエネルギーは、定数を除いて $-C(y) V^2 \/ 2$ で、コンデンサーのエネルギーとは符号が逆です。$U(0) = 0$ となるように定数を選ぶと
    $ U(y) = V^2 / 2 (C(0) - C(y)) = V^2 / 2 dot (epsilon_0 w) / d (epsilon_upright(r) - 1) abs(y) = F_0 abs(y) $
    です。$F = -upright(d) U \/ upright(d) y$ は、$y > 0$ で $-F_0$、$y < 0$ で $+F_0$ となり、(1) と合います。

    エネルギー図は、真ん中を底とするV字形です（図2）。静かに放すので、力学的エネルギーは $E = U(y_0) = F_0 y_0$ です。$U(y) <= E$ となるのは $-y_0 <= y <= y_0$ で、板はこの範囲を行き来します。速さがいちばん大きいのは、$U$ がいちばん小さい $y = 0$ です。
    $ 1 / 2 m v_"max"^2 = F_0 y_0, quad "つまり" quad v_"max" = sqrt((2 F_0 y_0) / m) $
    #kotae[抜けているのは電池がする仕事。$U(y) = F_0 abs(y)$。\ 板は $-y_0$ と $y_0$ のあいだを動き、真ん中で $v_"max" = sqrt(2 F_0 y_0 \/ m)$。]

    #strong[(3)]　$y_0$ から真ん中までは、大きさ $F_0 \/ m$ の一定の加速度で動きます。かかる時間を $t_1$ とすると、静かに放したので
    $ y_0 = 1 / 2 F_0 / m t_1^2, quad "つまり" quad t_1 = sqrt((2 m y_0) / F_0) $
    です。真ん中を過ぎると、同じ大きさの力が逆向きにはたらき、同じ時間 $t_1$ をかけて $-y_0$ で止まります。帰りも同じなので、1往復は $t_1$ の4つ分です。
    $ T = 4 sqrt((2 m y_0) / F_0) $
    $T$ は $sqrt(y_0)$ に比例するので、$y_0$ を4倍にすると2倍になります。

    数を入れます。まず、力は
    $ F_0 = (8.85 times 10^(-12) times 4 times 0.20 times (2.0 times 10^3)^2) / (2 times 2.0 times 10^(-3)) approx 7.08 times 10^(-3) "N" $
    です。これを使うと
    $ v_"max" = sqrt((2 times 7.08 times 10^(-3) times 0.050) / 0.14) approx 0.071 "m/s" $
    $ T = 4 sqrt((2 times 0.14 times 0.050) / (7.08 times 10^(-3))) approx 5.6 "s" $
    です。板は、目で追えるくらいゆっくり行き来します。
    #kotae[$T = 4 sqrt(2 m y_0 \/ F_0)$ で、$y_0$ を4倍にすると2倍。\ $F_0 approx 7.1 times 10^(-3)$~N、$v_"max" approx 0.071$~m/s、$T approx 5.6$~s。]

    #strong[(4)]　電池を外すと、極板の電荷は、放した瞬間の $Q = C(y_0) V$ のまま変わりません。電池の仕事がないので、減ったコンデンサーのエネルギー $Q^2 \/ (2 C)$ が、そのまま板の運動エネルギー $K$ になります。真ん中では
    $ K = Q^2 / (2 C(y_0)) - Q^2 / (2 C(0)) = (C(y_0) V^2) / 2 (1 - C(y_0) / C(0)) = C(y_0) / C(0) dot V^2 / 2 (C(0) - C(y_0)) $
    です。最後の $(V^2 \/ 2)(C(0) - C(y_0))$ は、(2) の $U(y_0) = F_0 y_0$、つまり電池をつないだままのときの運動エネルギーです。したがって、運動エネルギーは $C(y_0) \/ C(0)$ 倍です。

    (1) の式から、静電容量の比は
    $ C(y_0) / C(0) = (epsilon_upright(r) L - (epsilon_upright(r) - 1) y_0) / (epsilon_upright(r) L) = (5 times 0.20 - 4 times 0.050) / (5 times 0.20) = 0.80 $
    です。運動エネルギーは速さの2乗に比例するので、速さは $sqrt(0.80) approx 0.89$ 倍です。

    遅くなるのは、板が入るにつれて静電容量が増え、電荷が一定なのでポテンシャルの差 $Q \/ C$ が下がるからです。真ん中では、はじめの 0.80 倍になります。板を引く力は、そのときのポテンシャルの差の2乗に比例するので、真ん中のすぐ近くでは $0.80^2 = 0.64$ 倍まで弱まります。電池をつないだままなら、力は弱まりません。
    #kotae[約0.89倍。板が入るとポテンシャルの差が下がり、引く力がだんだん弱くなるから。]
  ]
  #zu([2], fig-v, [エネルギー図。$U = F_0 abs(y)$（青）は、真ん中を底とするV字形。板は、$E = F_0 y_0$（橙）の線より $U$ が低い範囲（灰色）を行き来し、真ん中で運動エネルギー（赤）がいちばん大きくなる。])
  #verify(
    unit: [$epsilon_0 V^2$ の単位は $"C/(V·m)" times "V"^2 = "J/m"$、つまり N です。$w \/ d$ には単位がないので、$F_0$ は N です。$m y_0 \/ F_0$ は kg·m を kg·m/s² で割るので s² で、$T$ は s になります。],
    limit: [$epsilon_upright(r) -> 1$ とすると $F_0 -> 0$ で、$T$ は限りなく長くなります。真空と同じ板なら、引かれないので動き出しません。],
    number: [(3) の値で、静電容量は $C(0) = 8.85 times 10^(-10)$~F、$C(y_0) = 0.80 C(0)$ です。$(V^2 \/ 2)(C(0) - C(y_0)) approx 3.5 times 10^(-4)$~J は、$F_0 y_0 = 7.08 times 10^(-3) times 0.050 approx 3.5 times 10^(-4)$~J と一致します。],
  )
  #pitfall[
    #slip([(2) で、エネルギー図を $+C(y) V^2 \/ 2$ で描く], [電池がする仕事が抜けています。], [真ん中が頂上の山形になり、板は真ん中から逃げていくことになります。(1) で求めた、真ん中へ向かう力と合いません。])
    #slip([(3) で、ばねの運動と同じように考え、$T = 2 pi sqrt(m y_0 \/ F_0)$ とする], [ばねの力はずれに比例しますが、この力は一定なので、単振動ではありません。], [$T approx 6.2$~s と、正しい 5.6 s より少し長くなります。値が近いので、数だけでは気づけません。力の式に $y$ が入っていないことを確かめます。])
    #slip([(4) で、速さの比を 0.80 倍とする], [0.80 は運動エネルギーの比です。], [$K = m v^2 \/ 2$ に戻って、平方根をとります。])
  ]
  #further[
    大きさが一定で、いつも真ん中へ向かう力の運動は、床で弾むボールの運動と同じ形です。ボールも一定の力で落ち、もとの高さまで戻るなら、1回弾む時間は高さの平方根に比例します。V字形の底では力の向きが急に変わりますが、実際のコンデンサーでは、端の電場の広がり（間隔 $d$ くらいの範囲）のために、底は少し丸くなります。
  ]
]
