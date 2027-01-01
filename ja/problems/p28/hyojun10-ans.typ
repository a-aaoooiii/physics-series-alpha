#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：2つの光の道すじ。あとの光は、vT cosα だけ短い道のりで届く
#let fig-paths = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let al = 37deg
  let L = 3.0
  let p = (L * calc.cos(al), L * calc.sin(al))
  let xe = 7.2
  arr((0, 0), (xe, 0), color: c.red, w: 1.0pt, s: 0.5)
  arr(p, (xe, p.at(1)), color: c.red, w: 1.0pt, s: 0.5)
  line((0, 0), p, stroke: (paint: c.orange, thickness: 1.0pt))
  line(p, (p.at(0), 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  circle((0, 0), radius: 0.12, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.8pt))
  circle(p, radius: 0.14, fill: c.orange, stroke: none)
  content((-0.18, 0), anchor: "east", lab(size: 8pt)[O])
  content((p.at(0) / 2 - 0.1, p.at(1) / 2 + 0.1), anchor: "south-east", lab(fill: c.orange)[$v T$])
  arc((0, 0), start: 0deg, stop: al, radius: 0.7, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.84, 0.27), anchor: "west", lab[$alpha$])
  line((0, -0.32), (p.at(0), -0.32), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((p.at(0) / 2, -0.4), anchor: "north", lab[$v T cos alpha$])
  content((p.at(0) + 0.1, p.at(1) / 2), anchor: "west", lab[$v T sin alpha$])
  content((xe + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.red)[O を出た光])
  content((xe + 0.08, p.at(1)), anchor: "west", lab(size: 8pt, fill: c.red)[$T$ だけあとの光])
})

#solution([10], level: "hyojun", title: [光より速く見える、明るいかたまり], aim: [出た時刻の間隔と、届く時刻の間隔を区別すること。観測した見かけの速さから、実際の速さの下限を求めること。], fuda: "28-9, 2-3", back: [第9節の遅れた時刻とリエナール-ヴィーヒェルトポテンシャル、第2巻第3節の三角関数の微分])[
  #plan[
    観測者は、光が届いた時刻でかたまりの動きを追います。かたまりは観測者に近づきながら動くので、あとから出た光ほど、進む道のりが短くなります。まず、届く時刻の間隔がどれだけ縮むかを、道のりの差から求めます。あとは、横に動いた距離をこの短い間隔で割るだけです。(4) では、(3) の最大の値が観測した値より小さくてはいけないことから、$v$ の下限を出します。
  ]
  #solve[
    #strong[(1)]　2つの光の道すじは図2です。時間 $T$ のあいだに、かたまりは視線の向きに $v T cos alpha$ だけ観測者へ近づきます。あとの光は、$T$ だけ遅く出ますが、進む道のりが $v T cos alpha$ だけ短いので
    $ Delta t = T - (v T cos alpha) / c, quad (Delta t) / T = 1 - v / c cos alpha $
    です。リエナール-ヴィーヒェルトポテンシャルの分母を $R$ で割ると、$1 - hat(bold(R)) dot bold(v) \/ c$ です。$hat(bold(R))$ は、かたまりから観測者へ向かう単位ベクトル、つまり視線の向きなので、$hat(bold(R)) dot bold(v) = v cos alpha$ で、同じ量になります。
    #zu([2], fig-paths, [2つの光の道すじ。$T$ だけあとに出た光は、道のりが $v T cos alpha$ だけ短い。])
    #kotae[$Delta t \/ T = 1 - (v \/ c) cos alpha$（図2）。リエナール-ヴィーヒェルトポテンシャルの $1 - hat(bold(R)) dot bold(v) \/ c$ と同じ。]

    #strong[(2)]　視線に垂直な向きに動いた距離は $v T sin alpha$ です。これを $Delta t$ で割ると、$T$ が消えます。
    $ v_upright(a) = (v T sin alpha) / (Delta t) = (v sin alpha) / (1 - (v \/ c) cos alpha) $
    $cos alpha = 0.80$ なら $sin alpha = sqrt(1 - 0.64) = 0.60$ なので
    $ v_upright(a) = (0.80 times 0.60) / (1 - 0.80 times 0.80) c = 0.48 / 0.36 c approx 1.33 c $
    です。かたまりは光より遅いのに、見かけの速さは光の速さをこえます。
    #kotae[$v_upright(a) = v sin alpha \/ [1 - (v \/ c) cos alpha]$。この場合は約 1.33 倍。]

    #strong[(3)]　$v_upright(a)$ を $alpha$ で微分します。商の微分の分子は
    $ cos alpha (1 - v / c cos alpha) - sin alpha dot v / c sin alpha = cos alpha - v / c $
    です（$cos^2 alpha + sin^2 alpha = 1$ を使いました）。分母は2乗なので正です。$alpha$ を0から大きくしていくと、$cos alpha > v \/ c$ のあいだは $v_upright(a)$ が増え、$cos alpha = v \/ c$ をすぎると減ります。したがって、ここで最大です。

    このとき $sin alpha = sqrt(1 - v^2 \/ c^2)$、$1 - (v \/ c) cos alpha = 1 - v^2 \/ c^2$ なので
    $ v_upright(a) = (v sqrt(1 - v^2 \/ c^2)) / (1 - v^2 \/ c^2) = v / sqrt(1 - v^2 \/ c^2) $
    です。(2) の場合は、$v \/ c$ も $cos alpha$ も 0.80 で、ちょうど最大の向きでした。
    #kotae[$cos alpha = v \/ c$ の向きで最大になり、$v \/ sqrt(1 - v^2 \/ c^2)$。]

    #strong[(4)]　横に動いた距離は（距離）×（角度）です。
    $ v_upright(a) = (4.8 times 10^23 times 1.0 times 10^(-7)) / (3.2 times 10^7) "m/s" = 1.5 times 10^9 "m/s" = 5.0 c $
    向き $alpha$ はわかりませんが、どの向きでも $v_upright(a)$ は (3) の最大の値をこえません。したがって
    $ (v \/ c) / sqrt(1 - v^2 \/ c^2) >= 5.0 $
    です。両辺を2乗し、分母をはらって整理します。
    $ v^2 / c^2 >= 25 (1 - v^2 / c^2) quad "より" quad v^2 / c^2 >= 25 / 26, quad v >= 5 / sqrt(26) c approx 0.98 c $

    光より速く動いたものはありません。かたまりは、自分が出した光を、光よりわずかに遅い速さで追いかけています。そのため、あとから出た光は、先の光のすぐうしろについて届きます。下限の速さと (3) の向きでは $Delta t \/ T = 1 - 25 \/ 26 = 1 \/ 26$ なので、観測者が1年で見た動きは、実際には26年かかった動きです。26年分の横の動きを1年で割ったので、大きな値になりました。
    #kotae[見かけの速さは 5.0 倍、実際の速さは少なくとも 0.98 倍。光の届く間隔が縮んで見えるだけで、かたまりも光も $c$ をこえていない。]
  ]
  #verify(
    unit: [$(v \/ c) cos alpha$ には単位がないので、$v_upright(a)$ は $v$ と同じ m/s です。],
    limit: [$v$ が $c$ よりずっと遅いと、分母は1に近づき、$v_upright(a) approx v sin alpha$ です。ふだんの速さでは、見かけの速さは、横向きの速さそのものです。],
    number: [(4) の下限で確かめます。$v = 0.981 c$、$sin alpha = 1 \/ sqrt(26) approx 0.196$ で、26年に横へ進む距離は、光が $26 times 0.981 times 0.196 approx 5.0$ 年かけて進む距離です。1年で割ると $5.0 c$ になります。],
  )
  #pitfall[
    #slip([見かけの速さを、横向きの速さ $v sin alpha$ とする], [観測者が使う時間は、出た時刻の差 $T$ ではなく、届いた時刻の差 $Delta t$ です。], [見かけの速さは、(2) の場合で $0.48 c$ です。この式では $c$ をこえることがなく、(4) の観測を説明できません。])
    #slip([道のりの差の符号を逆にし、$Delta t = T (1 + (v \/ c) cos alpha)$ とする], [近づいてくるので、あとの光の道のりは短くなります。プラスになるのは、遠ざかるときです。], [見かけの速さは、(2) の場合で $0.48 c \/ 1.64 approx 0.29 c$ になり、横向きの速さ $0.48 c$ より遅くなります。])
    #slip([(3) で、真横（$alpha = 90 degree$）に動くときがいちばん速く見えると考える], [真横では、光の届く間隔が縮みません。横の動きの大きさと、間隔の縮みの両方が影響します。], [$alpha = 90 degree$ では $v_upright(a) = v = 0.80 c$ で、(2) の $1.33 c$ より小さくなります。])
  ]
  #further[
    銀河の中心から反対向きに、同じ速さで飛び出したかたまりは、$cos alpha$ の符号が逆なので、見かけの速さは (2) の場合で約 $0.29 c$ です。同じ速さの2つが、$1.33 c$ と $0.29 c$ に見えるのです。出た時刻と届いた時刻を図で見分ける方法は、第29巻第5節「時空図」で学びます。
  ]
]
