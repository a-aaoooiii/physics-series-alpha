#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：μ_A、μ_B（a_A = 3.0e-4、a_B = 9.0e-4 J/(mol·K⁴)、ε = 8.0 J/mol）。20 K で交わる（どちらも −4.0 J/mol）
#let fig-mu = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.24
  let sy = 0.17
  let Q(T, m) = (T * sx, m * sy)
  let st = (paint: c.sub, thickness: 0.5pt)
  line(Q(0, 0), (26 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -12.5 * sy), (0, 11 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((26 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$T$（K）])
  content((0, 11 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$mu$（J/mol）])
  for T in (10, 20) {
    line((T * sx, -0.05), (T * sx, 0.05), stroke: st)
    content((T * sx, 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[$#T$])
  }
  for (m, t) in ((8, [$epsilon$]), (0, [$0$])) {
    content((-0.12, m * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  let A(T) = -3.0e-4 * calc.pow(T, 4) / 12
  let B(T) = 8 - 9.0e-4 * calc.pow(T, 4) / 12
  curve(T => Q(T, A(T)), 0, 20, stroke: 1.8pt + c.blue)
  curve(T => Q(T, A(T)), 20, 25, stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  curve(T => Q(T, B(T)), 0, 20, stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  curve(T => Q(T, B(T)), 20, 22.6, stroke: 1.8pt + c.orange)
  circle(Q(20, -4), radius: 0.06, fill: c.ink, stroke: none)
  content((20 * sx - 0.1, -4 * sy - 0.08), anchor: "north-east", lab(size: 8pt)[$T_upright(t)$])
  content(Q(8, 8.3), anchor: "south", lab(size: 8.5pt, fill: c.orange)[B])
  content(Q(8, -0.9), anchor: "north", lab(size: 8.5pt, fill: c.blue)[A])
})

// 図2：共存する圧力 P* = 8.0e7 [1 − (T/20)⁴] Pa
#let fig-p = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.22
  let sy = 0.36
  let st = (paint: c.sub, thickness: 0.5pt)
  let P(T) = 8 * (1 - calc.pow(T / 20, 4))
  line((0, 0), (24 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 10.4 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((24 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$T$（K）])
  content((0, 10.4 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$P$（$10^7$~Pa）])
  for T in (10, 20) {
    line((T * sx, -0.05), (T * sx, 0.05), stroke: st)
    content((T * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$#T$])
  }
  for m in (4, 8) {
    line((-0.05, m * sy), (0.05, m * sy), stroke: st)
    content((-0.12, m * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#m$])
  }
  curve(T => (T * sx, P(T) * sy), 0, 20, stroke: 1.4pt + c.ink)
  content((8 * sx, 3.6 * sy), lab(size: 8.5pt, fill: c.blue)[A])
  content((19.3 * sx, 6.4 * sy), lab(size: 8.5pt, fill: c.orange)[B])
  content((0.15, 8 * sy + 0.08), anchor: "south-west", lab(size: 8pt)[傾き0で始まる])
})

#solution([6], level: "hyojun", title: [温度0での差から、転移の熱を言い当てる], aim: [熱容量と第三法則だけから、2つの相の化学ポテンシャルを組み立てること。測った潜熱と比べて、仮定のどこを疑うかを考えること。], fuda: "33-4, 33-6, 33-7", back: [第4節の熱力学第三法則、第6節の相平衡、第7節の潜熱とクラウジウス-クラペイロンの式])[
  #plan[
    1 mol あたりの化学ポテンシャルは $mu = h - T s$ です。熱容量がわかれば、$h$ は $c_P dif T$ を、$s$ は $c_P dif T \/ T$ を積分して作れます。このとき、$s$ の積分定数を決めるのが第三法則です。どちらの形も、温度0では $s = 0$ から始まります。

    2つの $mu$ が等しい温度が転移の温度です。(5) では、圧力の分 $P v$ を足して、もう一度、等しいとおきます。
  ]
  #solve[
    #strong[(1)]　A と B をまとめて $i$ と書きます。第三法則から $s_i (0) = 0$ なので
    $ s_i (T) = integral_0^T (a_i T'^3) / T' dif T' = a_i / 3 T^3, quad h_i (T) = h_i (0) + integral_0^T a_i T'^3 dif T' = h_i (0) + a_i / 4 T^4 $
    です。$mu_i = h_i - T s_i$ に入れると
    $ mu_i (T) = h_i (0) + (1 / 4 - 1 / 3) a_i T^4 = h_i (0) - a_i / 12 T^4 $
    です。$h_upright(A) (0) = 0$、$h_upright(B) (0) = epsilon$ なので
    $ mu_upright(A) = -a_upright(A) / 12 T^4, quad mu_upright(B) = epsilon - a_upright(B) / 12 T^4 $
    です。どちらも水平に始まり（傾き $-s_i$ が0）、温度とともに下がります。B は高いところから始まりますが、$a_upright(B)$ が大きいので、速く下がって、A を追いこします。
    #zu([1], fig-mu, [A と B の化学ポテンシャル（$a_upright(A) = 3.0 times 10^(-4)$、$a_upright(B) = 9.0 times 10^(-4) space "J/(mol·K"^4")"$、$epsilon = 8.0$~J/mol で描いた）。太い線が、低いほうの形。])
    #kotae[$mu_upright(A) = -a_upright(A) T^4 \/ 12$、$mu_upright(B) = epsilon - a_upright(B) T^4 \/ 12$（図1）。]

    #strong[(2)]　$mu_upright(A) = mu_upright(B)$ とおくと、$(a_upright(B) - a_upright(A)) T^4 \/ 12 = epsilon$ です。
    $ T_upright(t) = ((12 epsilon) / (a_upright(B) - a_upright(A)))^(1 \/ 4) $
    これより低い温度では $mu_upright(A)$ が、高い温度では $mu_upright(B)$ が低くなります。
    #kotae[$T_upright(t)^4 = 12 epsilon \/ (a_upright(B) - a_upright(A))$。]

    #strong[(3)]　エントロピーの差からは
    $ L = T_upright(t) (s_upright(B) - s_upright(A)) = T_upright(t) dot (a_upright(B) - a_upright(A)) / 3 T_upright(t)^3 = (a_upright(B) - a_upright(A)) / 3 T_upright(t)^4 $
    です。(2) から $(a_upright(B) - a_upright(A)) T_upright(t)^4 = 12 epsilon$ なので、$L = 4 epsilon$ です。

    エンタルピーの差からは
    $ L = h_upright(B) - h_upright(A) = epsilon + (a_upright(B) - a_upright(A)) / 4 T_upright(t)^4 = epsilon + 3 epsilon = 4 epsilon $
    です。同じ値になりました。温度0での差 $epsilon$ が、転移の温度では4倍に育っています。
    #kotae[どちらでも $L = 4 epsilon$。ちょうど4倍。]

    #strong[(4)]　(2) から $epsilon$、(1) からエントロピーの差を求めます。
    $ epsilon = (6.0 times 10^(-4) times 20^4) / 12 "J/mol" = 8.0 "J/mol" $
    $ s_upright(B) - s_upright(A) = (6.0 times 10^(-4) times 20^3) / 3 "J/(mol·K)" = 1.6 "J/(mol·K)" $
    潜熱は $L = 20 times 1.6 = 32$~J/mol で、$4 epsilon$ と合います。熱容量を測るだけで、転移の熱が言い当てられました。

    測った潜熱が 45 J/mol なら、20 K でのエントロピーの差は $45 \/ 20 = 2.25$~J/(mol·K) です。温度0から20 K までに熱容量から生まれる差は 1.6 J/(mol·K) なので、残りの
    $ 2.25 - 1.6 = 0.65 "J/(mol·K)" $
    は、温度0でもう差があったように見えます。B のほうが大きくなります。

    第三法則は、平衡にある物質なら、差が0だと言っています。だから、まず疑うのは、測っていない低い温度の熱容量です。$a_i T^3$ の形が、とても低い温度まで続いていなければ、そこで生まれたエントロピーを数え落とします。次に疑うのは、低い温度の B が、本当に平衡にあったかどうかです。冷やすのが速すぎて、中の並び方が平衡からずれたまま止まっていれば、第三法則をそのまま使うことはできません。
    #kotae[$epsilon = 8.0$~J/mol、エントロピーの差 1.6 J/(mol·K)、$L = 32$~J/mol。見かけの差は 0.65 J/(mol·K)（B が大きい）。\ 低い温度の熱容量に $T^3$ のほかの分がないか、B が平衡にあったかを疑う。]

    #strong[(5)]　圧力の分を足します。温度一定で $dif mu = v dif P$ で、体積の差は一定なので、$mu_upright(B) - mu_upright(A)$ は、圧力をかけると $-abs(Delta v) P$ だけ変わります（$abs(Delta v) = 1.0 times 10^(-7)$~m³/mol）。共存する条件は
    $ epsilon - (a_upright(B) - a_upright(A)) / 12 T^4 - abs(Delta v) P^* = 0 $
    です。$P^*$ について解いて、(2) の $T_upright(t)$ を使うと
    $ P^* (T) = epsilon / abs(Delta v) (1 - T^4 / T_upright(t)^4) = 8.0 times 10^7 [1 - (T / (20 "K"))^4] "Pa" $
    です。0 K で $8.0 times 10^7$~Pa、20 K で0になります。圧力をかけると、体積の小さい B が有利になるので、線の上側が B、下側が A です。
    #zu([2], fig-p, [共存する圧力。温度0の近くでは、ほとんど水平。])

    この曲線の傾きは、クラウジウス-クラペイロンの式で決まります。
    $ (dif P^*) / (dif T) = (s_upright(B) - s_upright(A)) / (v_upright(B) - v_upright(A)) $
    温度を0に近づけても、体積の差は0になりません。けれども、エントロピーの差は、第三法則から0に近づきます。だから、傾きも0に近づきます。
    #kotae[$8.0 times 10^7$~Pa から始まって右下がりの曲線（図2）。上側が B、下側が A。\ 温度0の近くで傾きは0に近づく。エントロピーの差が0に近づくから。]
  ]
  #verify(
    unit: [$a_i T^4$ は J/(mol·K⁴)·K⁴ $=$ J/mol で、$mu$ や $epsilon$ とそろっています。$epsilon \/ abs(Delta v)$ は (J/mol)÷(m³/mol) $=$ J/m³ $=$ Pa です。],
    limit: [$epsilon -> 0$ では $T_upright(t) -> 0$ で、どの温度でも B が現れます。$a_upright(B) -> a_upright(A)$ では $T_upright(t) -> infinity$ で、転移は起こりません。],
    number: [図2の曲線の、20 K での傾きを2通りで求めます。$P^*$ の式を微分すると、$-4 times 8.0 times 10^7 \/ 20 = -1.6 times 10^7$~Pa/K です。エントロピーの差を体積の差で割ると、$1.6 \/ (-1.0 times 10^(-7)) = -1.6 times 10^7$~Pa/K で、合います。],
  )
  #pitfall[
    #slip([潜熱は、温度0でのエンタルピーの差 $epsilon$ に等しいとする], [熱容量が違うので、2つのエンタルピーの差は、温度とともに広がります。], [$L = 8.0$~J/mol となり、$T_upright(t) Delta s = 32$~J/mol と合いません。])
    #slip([$mu$ の中の $-T s$ を忘れて、$h_upright(A) = h_upright(B)$ から転移の温度を求める], [圧力と温度を決めたときに低くなるのは $h$ ではなく、$mu = h - T s$ です。], [$h_upright(B) - h_upright(A) = epsilon + (a_upright(B) - a_upright(A)) T^4 \/ 4$ は、いつも正なので、転移の温度が見つかりません。])
  ]
  #further[
    「4倍」の4は、熱容量が $T^3$ に比例することから来ます。$T^k$ に比例するなら $k + 1$ 倍です。また、$L$ は $T_upright(t)$ が低いほど、$T_upright(t)^4$ に比例して小さくなります。低い温度で起こる転移ほど、熱の出入りは目立ちません。
  ]
]
