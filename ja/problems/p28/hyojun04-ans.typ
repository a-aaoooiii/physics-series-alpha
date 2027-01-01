#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：2つの動かし方の加速度（左、D/T² を単位）と速さ（右、D/T を単位）
#let fig-move = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 4.0
  // 左：加速度
  let sy = 0.2
  line((-0.2, 0), (sx + 0.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.5), (0, 1.6), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((sx + 0.55, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((0, 1.65), anchor: "south", lab(size: 8pt, fill: c.sub)[加速度（$D \/ T^2$）])
  for k in (-6, -4, 4, 6) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  line((0, 4 * sy), (sx / 2, 4 * sy), (sx / 2, -4 * sy), (sx, -4 * sy), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  line((0, 6 * sy), (sx, -6 * sy), stroke: (paint: c.blue, thickness: 1.5pt))
  line((sx, -0.06), (sx, 0.06), stroke: st)
  content((sx, 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[$T$])
  // 右：速さ
  let ox = 6.6
  let oy = -1.3
  let sv = 1.3
  line((ox - 0.2, oy), (ox + sx + 0.5, oy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, oy - 0.2), (ox, 1.6), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + sx + 0.55, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((ox, 1.65), anchor: "south", lab(size: 8pt, fill: c.sub)[速さ（$D \/ T$）])
  for (k, tx) in ((1, [$1$]), (1.5, [$1.5$]), (2, [$2$])) {
    line((ox - 0.06, oy + k * sv), (ox + 0.06, oy + k * sv), stroke: st)
    content((ox - 0.12, oy + k * sv), anchor: "east", lab(size: 8pt, fill: c.sub)[#tx])
  }
  line((ox, oy), (ox + sx / 2, oy + 2 * sv), (ox + sx, oy), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  curve(q => (ox + q * sx, oy + sv * 6 * q * (1 - q)), 0, 1, stroke: (paint: c.blue, thickness: 1.5pt))
  line((ox + sx, oy - 0.06), (ox + sx, oy + 0.06), stroke: st)
  content((ox + sx, oy - 0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$T$])
  content((ox + 0.86 * sx, oy + 1.35), anchor: "west", lab(size: 8pt, fill: c.blue)[(2)])
  content((ox + 0.56 * sx, oy + 2.5), anchor: "west", lab(size: 8pt, fill: c.orange)[(1)])
})

#solution([4], level: "hyojun", title: [電荷を静かに運ぶ：放射がいちばん少ない動かし方], aim: [放射するエネルギーを「加速度の2乗の積分」とみて、いちばん小さくする動かし方を選び、それが最小であることを、ずれの2乗が負にならないことから示すこと。], fuda: "28-5, 12-2", back: [第5節のラーモアの公式、第12巻第2節の変分])[
  #plan[
    速さの条件も距離の条件も、加速度の積分で書けます。そうすれば、相手にする関数は $a(t)$ 1つになります。(3) では、条件を満たす動かし方を「(2) の $a^*$ と、そこからのずれ $eta$ の和」と書きます。$a^*$ が最小なら、ずれの1次の項は消えるはずです。どちらの条件にも、$a^*$ と同じ「$t$ の1次式」の重みがついていることが、消える理由になります。
  ]
  #solve[
    #strong[(1)]　速さは $v(t) = integral_0^t a(s) dif s$ なので、$v(T) = 0$ が1つ目の条件です。距離は $D = integral_0^T v dif t$ です。1をかけたとみて、1の原始関数に $t - T$ を選んで部分積分します。
    $ D = [(t - T) v]_0^T - integral_0^T (t - T) a dif t = integral_0^T (T - t) a dif t $
    端の項は、$t = T$ では $t - T = 0$、$t = 0$ では $v = 0$ なので消えました。重み $T - t$ は、時刻 $t$ に増えた速さが、そのあと移動距離を増やす時間です。

    前半の加速度を $a_0$、後半を $-a_0$ とします。前半で進む距離は $a_0 (T \/ 2)^2 \/ 2 = a_0 T^2 \/ 8$ で、後半も同じだけ進むので、$D = a_0 T^2 \/ 4$、つまり $a_0 = 4 D \/ T^2$ です。
    $ integral_0^T a^2 dif t = a_0^2 T = (16 D^2) / T^3 $
    #kotae[条件は $v(T) = 0$ と、部分積分した $D = integral_0^T v dif t$。加速と減速を半分ずつなら $16 D^2 \/ T^3$。]

    #strong[(2)]　1つ目の条件から、$beta$ を $alpha$ で書けます。
    $ alpha T + (beta T^2) / 2 = 0 quad "より" quad beta = -(2 alpha) / T, quad a^* = alpha (1 - (2 t) / T) $
    これを2つ目の条件に入れると
    $ D = alpha integral_0^T (T - t) (1 - (2 t) / T) dif t = alpha (T^2 - (3 T^2) / 2 + (2 T^2) / 3) = (alpha T^2) / 6 $
    なので、$alpha = 6 D \/ T^2$ です。また、$integral_0^T (1 - 2 t \/ T)^2 dif t = T \/ 3$ から
    $ integral_0^T (a^*)^2 dif t = ((6 D) / T^2)^2 T / 3 = (12 D^2) / T^3 $
    です。(1) の $16 D^2 \/ T^3$ と比べると、$12 \/ 16 = 3 \/ 4$ 倍です。
    #zu([1], fig-move, [加速度（左）と速さ（右）。橙の破線は (1) の動かし方、青は (2) の動かし方。速さのグラフの下の面積は、どちらも $D$。])
    #kotae[$a^* (t) = (6 D \/ T^2) (1 - 2 t \/ T)$、$integral_0^T (a^*)^2 dif t = 12 D^2 \/ T^3$ で、(1) の $3 \/ 4$ 倍（図1）。]

    #strong[(3)]　2つの条件を満たす動かし方を1つとり、$a(t) = a^* (t) + eta(t)$ と書きます。$a$ も $a^*$ も同じ条件を満たすので、差をとると、ずれ $eta$ は
    $ integral_0^T eta dif t = 0, quad integral_0^T (T - t) eta dif t = 0 $
    を満たします。$a^2$ を展開して積分すると
    $ integral_0^T a^2 dif t = integral_0^T (a^*)^2 dif t + 2 integral_0^T a^* eta dif t + integral_0^T eta^2 dif t $
    です。$a^*$ は $t$ の1次式なので、$T - t$ と定数を使って書けます。
    $ a^* = (6 D) / T^2 (1 - (2 t) / T) = (12 D) / T^3 (T - t) - (6 D) / T^2 $
    そのため、$integral_0^T a^* eta dif t$ は、$eta$ の2つの条件の積分の組み合わせになり、0です。残るのは $integral_0^T eta^2 dif t$ で、これは2乗の積分なので負になりません。したがって
    $ integral_0^T a^2 dif t = (12 D^2) / T^3 + integral_0^T eta^2 dif t >= (12 D^2) / T^3 $
    です。等号が成り立つのは $eta = 0$、つまり $a = a^*$ のときです。
    #kotae[ずれ $eta$ の1次の項が、2つの条件のために0になり、2次の項 $integral_0^T eta^2 dif t$ は負にならない。だから $a^*$ が最小。]

    #strong[(4)]　(2) の速さは $v = (6 D \/ T^2) (t - t^2 \/ T)$ で、$t = T \/ 2$ でいちばん大きく、$3 D \/ (2 T)$ です。したがって
    $ K = 1 / 2 m ((3 D) / (2 T))^2 = (9 m D^2) / (8 T^2), quad W / K = m tau (12 D^2) / T^3 dot (8 T^2) / (9 m D^2) = 32 / 3 tau / T $
    です。$D$ が消え、割合はかけた時間だけで決まります。電子では
    $ W / K = 32 / 3 times (6.27 times 10^(-24)) / (1.0 times 10^(-12)) approx 6.7 times 10^(-11) $
    です（いちばん大きい速さは $1.5 times 10^6$~m/s で、光の速さの $1 \/ 200$ です）。

    $T$ を2倍にすると、$W$ は $1 \/ T^3$ に比例するので $1 \/ 8$ 倍です。$K$ も $1 \/ 4$ 倍に小さくなるので、割合は $1 \/ 2$ 倍になります。ゆっくり運ぶほど、放射は、量でも割合でも小さくなります。
    #kotae[$W \/ K = (32 \/ 3) (tau \/ T)$、電子では $6.7 times 10^(-11)$。時間を2倍にすると、$W$ は $1 \/ 8$ 倍、$W \/ K$ は $1 \/ 2$ 倍。]
  ]
  #verify(
    unit: [$D^2 \/ T^3$ は m²/s³ で、$a^2$ に時間をかけた (m/s²)²·s とそろいます。$m tau D^2 \/ T^3$ は kg·s·m²/s³、つまり J です。],
    limit: [$T -> infinity$ で $W$ も $W \/ K$ も0に近づきます。限りなくゆっくり運べば放射しない、という見込みと合います。],
    number: [なめらかに動き出して止まる $a = (2 pi D \/ T^2) sin(2 pi t \/ T)$ も、2つの条件を満たします。$integral_0^T a^2 dif t = 2 pi^2 D^2 \/ T^3 approx 19.7 D^2 \/ T^3$ で、12 より小さくありません。],
  )
  #pitfall[
    #slip([(1) で $D = a_0 T^2 \/ 2$ から $a_0 = 2 D \/ T^2$ とする], [これは、時刻 $T$ まで加速し続けたときの距離です。半分の時間で速くし、残りで遅くするので、もっと大きい加速度が要ります。], [$integral a^2 dif t = 4 D^2 \/ T^3$ となり、(3) で示した最小の値 $12 D^2 \/ T^3$ より小さくなってしまいます。])
    #slip([「加速度を小さく一定にするのがいちばん静か」と考える], [一定の加速度では、時刻 $T$ に止まれません。条件を満たす動かし方の中で比べます。], [(1) の1つ目の条件に $a = $（一定）を入れると、$a = 0$ しか残りません。])
    #slip([なめらかに動き出すほど放射が少ないと考える], [端で加速度を0にすると、そのぶん途中の加速度を大きくしなければなりません。], [確かめの $sin$ の動かし方は 19.7 で、(1) の 16 より大きくなります。])
  ]
  #further[
    途中で1度止まって休むと、放射はどれだけ増えるでしょうか。距離 $D \/ 2$ を時間 $T \/ 2$ で運ぶことを2回くり返すと、$2 times 12 (D \/ 2)^2 \/ (T \/ 2)^3 = 48 D^2 \/ T^3$ で、4倍です。止まったり動いたりをくり返すと、同じ平均の速さでも、放射は大きくなります。
  ]
]
