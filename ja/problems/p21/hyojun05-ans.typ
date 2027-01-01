#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：v_E/c = 2x/(1 + x²)（x = R/R0、横軸は対数の目盛り。1目盛りで10倍）
#let fig-ve = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.75
  let sy = 2.3
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-2.1 * sx, 0), (2.1 * sx + 0.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((-2.1 * sx, 0), (-2.1 * sx, 1.12 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.1 * sx + 0.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$R \/ R_0$])
  content((-2.1 * sx, 1.12 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$v_"E" \/ c$])
  for (k, tx) in ((-2, [$0.01$]), (-1, [$0.1$]), (0, [$1$]), (1, [$10$]), (2, [$100$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#tx])
  }
  for (k, tx) in ((0.5, [$0.5$]), (1, [$1$])) {
    line((-2.1 * sx - 0.06, k * sy), (-2.1 * sx + 0.06, k * sy), stroke: st)
    content((-2.1 * sx - 0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#tx])
  }
  line((-2.1 * sx, sy), (2.1 * sx, sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  let f(k) = 2 / (calc.pow(10.0, k) + calc.pow(10.0, -k))
  curve(k => (k * sx, f(k) * sy), -2.1, 2.1, stroke: (paint: c.blue, thickness: 1.4pt))
  for k in (-1, 0, 1) { circle((k * sx, f(k) * sy), radius: 0.07, fill: c.blue, stroke: none) }
  content((-1.05 * sx, 0.3 * sy), anchor: "south-east", lab(size: 8pt)[$6.0 thin Omega$])
  content((1.05 * sx, 0.3 * sy), anchor: "south-west", lab(size: 8pt)[$600 thin Omega$])
  content((0, 1.06 * sy), anchor: "south", lab(size: 8pt)[$60 thin Omega$])
  content((-1.27 * sx, 0.64 * sy), lab(size: 8pt, fill: c.green)[ほとんどが \ 磁場のエネルギー])
  content((1.35 * sx, 0.64 * sy), lab(size: 8pt, fill: c.orange)[ほとんどが \ 電場のエネルギー])
})

#solution([5], level: "hyojun", title: [エネルギーは、どれくらいの速さで流れるか], aim: [エネルギーの流れ $bold(S)$ と密度 $u$ を比べて、流れる速さを読むこと。電場と磁場のつり合いが、その速さを決めることを知ること。], fuda: "21-3, 21-4", back: [第3節の光の速さ、第4節のエネルギー密度・ポインティングベクトル・同軸ケーブル])[
  #plan[
    (1) では、$u$ が2つの2乗の和、$abs(bold(S))$ が積 $E B$ までの大きさであることに注目します。和と積の大小は、「2乗は0以上」から出せます。(2) では、電場のエネルギーと磁場のエネルギーを別々に求め、その比を先に調べます。比の形から、$R_0$ が自然に現れます。(4) は、この比で説明します。
  ]
  #solve[
    #strong[(1)]　$bold(E)$ と $bold(B)$ のあいだの角を $theta$ とすると、外積の大きさは $E B sin theta$ で、$E B$ 以下です。したがって
    $ abs(bold(S)) = (E B sin theta) / mu_0 <= (E B) / mu_0 $
    です。いっぽう、$c u - E B \/ mu_0$ を計算します。$epsilon_0 = 1 \/ (mu_0 c^2)$ なので、$u = (E^2 \/ c^2 + B^2) \/ (2 mu_0)$ と書けて
    $ c u - (E B) / mu_0 = c / (2 mu_0) (E^2 / c^2 + B^2 - (2 E B) / c) = c / (2 mu_0) (E / c - B)^2 >= 0 $
    です。2つを合わせると、$abs(bold(S)) <= E B \/ mu_0 <= c u$ となります。

    等号には、両方の不等号が等号になることが要ります。1つめは $sin theta = 1$、2つめは $E \/ c = B$ のときです。
    #kotae[$c u - E B \/ mu_0$ が2乗の形で0以上だから。等号は、$bold(E)$ と $bold(B)$ が垂直で、$E = c B$ のとき。]

    #strong[(2)]　ケーブルの電圧を $V$、電流を $I = V \/ R$ とします。内側の導体の長さあたりの電荷を $lambda$ とすると、導体のあいだの電場は $lambda \/ (2 pi epsilon_0 s)$、電圧は $V = lambda ln (b \/ a) \/ (2 pi epsilon_0)$ です。$lambda$ を消すと、電場と磁場の大きさは
    $ E = V / (s ln (b \/ a)), quad B = (mu_0 I) / (2 pi s) $
    です。場があるのは導体のあいだだけです。長さあたりのエネルギーは、エネルギー密度に、半径 $s$、幅 $dif s$ の輪の面積 $2 pi s dif s$ をかけて、$s = a$ から $b$ まで足します。電場の分 $W_"E"$ と磁場の分 $W_"B"$ は
    $ W_"E" = integral_a^b epsilon_0 / 2 dot V^2 / (s^2 (ln (b \/ a))^2) dot 2 pi s dif s = (pi epsilon_0 V^2) / (ln (b \/ a)) $
    $ W_"B" = integral_a^b 1 / (2 mu_0) dot (mu_0^2 I^2) / (4 pi^2 s^2) dot 2 pi s dif s = (mu_0 I^2) / (4 pi) ln b / a $
    です。どちらの積分も、$integral_a^b dif s \/ s = ln (b \/ a)$ を使いました。

    2つの比をとり、$I = V \/ R$ を入れます。
    $ W_"B" / W_"E" = mu_0 / epsilon_0 ((ln (b \/ a)) / (2 pi))^2 1 / R^2 = (R_0 / R)^2, quad R_0 = 1 / (2 pi) sqrt(mu_0 / epsilon_0) ln b / a $
    これで $R_0$ が決まりました。長さあたりのエネルギーの合計は $W_"E" (1 + (R_0 \/ R)^2)$ です。

    ケーブルが運ぶ仕事率は、抵抗で熱になる仕事率 $V I = V^2 \/ R$ です。これを $W_"E"$ で割ると、$ln (b \/ a) \/ (pi epsilon_0 R)$ です。$R_0$ の式から $ln (b \/ a) = 2 pi R_0 sqrt(epsilon_0 \/ mu_0)$ なので
    $ (V I) / W_"E" = (2 R_0) / R dot 1 / epsilon_0 sqrt(epsilon_0 / mu_0) = (2 R_0) / R dot 1 / sqrt(mu_0 epsilon_0) = (2 c R_0) / R $
    です。残りの $1 + (R_0 \/ R)^2$ で割り、分子と分母に $(R \/ R_0)^2$ をかけると、問題文の形になります。
    $ v_"E" = (2 c thin (R_0 \/ R)) / (1 + (R_0 \/ R)^2) = (2 c thin (R \/ R_0)) / (1 + (R \/ R_0)^2) $

    場のエネルギーがそろって速さ $v$ で進むとすると、1秒間に断面を通るのは、長さ $v$ の部分に入っているエネルギーです。つまり、（運ぶ仕事率）=（長さあたりのエネルギー）$times v$ です。逆に、仕事率を長さあたりのエネルギーで割れば、流れる速さが出ます。
    #kotae[$R_0 = (1 \/ 2 pi) sqrt(mu_0 \/ epsilon_0) ln (b \/ a)$。\ （仕事率）=（長さあたりのエネルギー）$times$（速さ）なので、流れる速さと読める。]

    #strong[(3)]　$ln (b \/ a) = 1$ なので $R_0 = 377 \/ (2 pi) approx 60 thin Omega$ です。$R \/ R_0$ は、順に $1$、$10$、$0.10$ なので
    $ (2 times 1) / (1 + 1) = 1, quad (2 times 10) / (1 + 100) approx 0.20, quad (2 times 0.10) / (1 + 0.010) approx 0.20 $
    です。$600 thin Omega$ と $6.0 thin Omega$ は、同じ速さになりました（図1）。$R \/ R_0$ を、その逆数に置きかえても、$v_"E"$ の式は変わらないからです。
    #kotae[$R_0 approx 60 thin Omega$。$v_"E"$ は、順に $c$ の1倍、0.20倍、0.20倍。]

    #zu([1], fig-ve, [エネルギーが流れる速さ $v_"E"$ と、抵抗 $R$ の関係。横軸は、1目盛りで10倍になる対数の目盛り。$R = R_0$ で最大の $c$ になり、左右対称に小さくなる。])

    #strong[(4)]　(2) から、$W_"E" \/ W_"B" = (R \/ R_0)^2$ です。$R = 600 thin Omega$ では、電場のエネルギーが磁場のエネルギーの100倍です。電圧のわりに電流が小さく、磁場が弱いのです。$R = 6.0 thin Omega$ では反対に、磁場のエネルギーが電場のエネルギーの100倍です。

    エネルギーを運ぶ $bold(S)$ は、電場と磁場の#strong[積]で決まります。いっぽう、たまるエネルギーは、それぞれの場の#strong[2乗]で決まります。電池の電圧 $V$ を一定にして、この2つを比べます。

    $R$ を0に近づけると、電流 $V \/ R$ が大きくなります。運ぶ仕事率 $V I$ は $1 \/ R$ に比例して増えますが、磁場のエネルギー $W_"B"$ は $I^2$、つまり $1 \/ R^2$ に比例して、もっと速く増えます。$R$ を限りなく大きくすると、電流が流れなくなって磁場が消え、仕事率は0に近づきます。それでも、電圧で決まる電場のエネルギー $W_"E"$ は残ります。

    どちらでも、たまっているエネルギーのわりに、流れるエネルギーがとても少なくなるので、$v_"E"$ は0に近づきます。
    #kotae[$600 thin Omega$ では電場、$6.0 thin Omega$ では磁場のエネルギーが、もう一方の100倍。\ 両端では片方の場ばかりになり、たまるエネルギーのわりに、流れる分が少ないから。]
  ]
  #verify(
    unit: [$sqrt(mu_0 \/ epsilon_0)$ は Ω、$ln (b \/ a)$ は単位のない数なので、$R_0$ は Ω です。$R \/ R_0$ には単位がなく、$v_"E"$ は $c$ と同じ m/s になります。],
    limit: [導体のあいだの電場と磁場は、どちらも $1 \/ s$ に比例するので、比 $E \/ (c B)$ は場所によりません。計算すると $R \/ R_0$ になります。$R = R_0$ のときは、どこでも $E = c B$ です。これは (1) の等号の条件なので、$v_"E" = c$ になることと合います。],
    number: [$ln (b \/ a) = 1$、$V = 60$~V、$R = 60 thin Omega$ とすると、電流は 1.0 A、仕事率は 60 W です。$W_"E" = pi epsilon_0 V^2$ も $W_"B" = mu_0 I^2 \/ (4 pi)$ も、約 $1.0 times 10^(-7)$~J/m です。$60 \/ (2.0 times 10^(-7)) = 3.0 times 10^8$~m/s で、光の速さになります。],
  )
  #pitfall[
    #slip([電場のエネルギーだけを数えて、$v_"E" = V I \/ W_"E" = 2 c R_0 \/ R$ とする], [電流が流れているので、磁場のエネルギーもたまっています。], [$R = 60 thin Omega$ で $2 c$、$6.0 thin Omega$ で $20 c$ となり、(1) で示した上限 $c$ をこえてしまいます。])
    #slip([「電磁場のエネルギーは、いつも光の速さで流れる」と考える], [速さが $c$ になるのは、各点で $bold(E)$ と $bold(B)$ が垂直で、$E = c B$ のときだけです。], [$R = 600 thin Omega$ で長さあたりのエネルギーを $V I \/ c$ とすると、本当の値の約5分の1になり、(2) の $W_"E" + W_"B"$ と合いません。])
  ]
  #further[
    (1) の等号の条件、つまり垂直で $E = c B$ という組み合わせは、第23巻第2節「平面電磁波」で、光の電場と磁場として出てきます。光は、エネルギーが上限の速さで流れている場です。
  ]
]
