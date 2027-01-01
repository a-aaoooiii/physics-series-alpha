#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：準位 E/E1 と κ0L の関係。偶の準位は、z = kL/2 をパラメータに (2z/tan z, (2z/π)²)、E < 0 は y = κL/2 で (2y/tanh y, −(2y/π)²)。
// 奇の準位は 4、16（一定）。点は κ0L = 5.12 での −2.59 と 7.02。
#let fig-lev = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.62, 0.19)
  let xm = 12
  let st = (paint: c.sub, thickness: 0.5pt)
  let yb = -9.5
  line((0, yb * sy), ((xm + 0.6) * sx, yb * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(((xm + 0.7) * sx, yb * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$kappa_0 L$])
  line((0, 0), (xm * sx, 0), stroke: (paint: c.sub, thickness: 0.4pt))
  line((0, yb * sy), (0, 28.5 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 29 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$E \/ E_1$])
  for v in (-5, 1, 4, 9, 16, 25) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  for v in (2, 4, 6, 8, 10, 12) {
    line((v * sx, yb * sy - 0.06), (v * sx, yb * sy + 0.06), stroke: st)
    content((v * sx, yb * sy - 0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  for v in (4, 16) { line((0, v * sy), (xm * sx, v * sy), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed")) }
  let pi = calc.pi
  let even(z0, z1) = line(..range(0, 161).map(i => { let z = z0 + (z1 - z0) * i / 160; (2 * z / calc.tan(z), calc.pow(2 * z / pi, 2)) }).filter(p => p.at(0) >= -0.001 and p.at(0) <= xm).map(p => (p.at(0) * sx, p.at(1) * sy)), stroke: (paint: c.blue, thickness: 1.4pt))
  even(0.001, pi / 2)
  even(pi + 0.3, 1.5 * pi)
  even(2 * pi + 0.5, 2.5 * pi)
  line(..range(1, 101).map(i => { let y = 4.45 * i / 100; (2 * y / calc.tanh(y) * sx, -calc.pow(2 * y / pi, 2) * sy) }), stroke: (paint: c.blue, thickness: 1.4pt))
  line((5.12 * sx, yb * sy), (5.12 * sx, 25 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  for v in (-2.59, 7.02) { circle((5.12 * sx, v * sy), radius: 0.065, fill: c.ink, stroke: none) }
  content((5.2 * sx, 9.3 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[3番目（偶）])
  content((5.2 * sx, 2.2 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[2番目（奇）])
  content((7.1 * sx, -3.4 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[1番目（偶）])
  content((5.2 * sx, 13.6 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[4番目（奇）])
  content((5.2 * sx, 24.6 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[5番目（偶）])
})

#solution([8], level: "hyojun", title: [箱の中に、引力の点を置く], aim: [偶関数と奇関数に分けて、点の引力を感じる状態と感じない状態を見分けること。強い引力の点が、ほかの状態には壁としてはたらくことを説明すること。], fuda: "39-4, 39-6, 38-7", back: [第6節の傾きのとび、第4節の偶関数・奇関数と節、第38巻第7節の無限井戸])[
  #plan[
    ポテンシャルは左右対称なので、束縛された状態は偶関数か奇関数です。奇関数は $x = 0$ で0なので、そこにだけある引力を感じません。動くのは偶関数の準位だけです。

    偶関数は、右半分だけを考えれば足ります。右の壁で0になる形をはじめから使うと、決まっていない定数は振れ幅だけになり、傾きのとびの条件1つで $k$ や $kappa$ が決まります。
  ]
  #solve[
    #strong[(1)]　奇関数の状態は $phi(0) = 0$ です。傾きのとび $-2 kappa_0 phi(0)$ も0なので、引力がないのと同じ方程式を満たします。だから、奇関数の準位 $4 E_1$、$16 E_1$、…は動きません。

    偶関数の状態で $E > 0$ のとき、右の壁 $x = L \/ 2$ で0になる解は、$x > 0$ で $phi = sin k(L \/ 2 - x)$ です（左は左右を写したもの）。$x = 0$ のすぐ右の傾きは $-k cos(k L \/ 2)$、すぐ左はその逆の符号なので、傾きのとびは $-2 k cos(k L \/ 2)$ です。これが $-2 kappa_0 phi(0) = -2 kappa_0 sin(k L \/ 2)$ に等しいので
    $ tan (k L) / 2 = k / kappa_0 $
    です。$E < 0$ なら、$x > 0$ で $phi = sinh kappa(L \/ 2 - x)$ です。$(sinh u)' = cosh u$ なので、同じ計算で
    $ tanh (kappa L) / 2 = kappa / kappa_0 $
    となります。
    #kotae[奇関数の $4 E_1$、$16 E_1$、…は、$x = 0$ で $phi = 0$ なので動かない。\ 偶関数は、$E > 0$ で $tan(k L \/ 2) = k \/ kappa_0$、$E < 0$ で $tanh(kappa L \/ 2) = kappa \/ kappa_0$。]

    #strong[(2)]　$tanh(kappa L \/ 2)$ のグラフは、$kappa = 0$ での傾きが $L \/ 2$ で、そのあと傾きが小さくなっていきます。直線 $kappa \/ kappa_0$ の傾きは $1 \/ kappa_0$ です。2つが $kappa > 0$ で交わるのは、はじめに $tanh$ のほうが上へ出るとき、つまり $L \/ 2 > 1 \/ kappa_0$ のときだけです。$kappa_0 L > 2$ を $alpha$ で書くと
    $ alpha > (2 ℏ^2) / (m L) $
    です。$L = 1.0$~nm の電子では、$2 ℏ^2 \/ (m L) = 4 times 0.0381 \/ 1.0 approx 0.15$~eV·nm です。ちょうど $alpha = 2 ℏ^2 \/ (m L)$ のときは $E = 0$ で、$phi$ は、まんなかに頂点をもつ三角形になります。

    箱がなければ、弱い引力の束縛状態は $ee^(-kappa_0 abs(x))$ で、$1 \/ kappa_0$ の広さまで大きく広がります。広がるほど運動エネルギーが小さくて済むので、弱い引力でも $E < 0$ にできます。箱の中では、$L$ より広がれません。閉じこめられた分の運動エネルギーが残り、弱い引力では、それを打ち消せないのです。いちばん低い状態がなくなるのではなく、準位が0より上にあるだけです。
    #kotae[$alpha > 2 ℏ^2 \/ (m L)$。$L = 1.0$~nm の電子で約 0.15 eV·nm。\ 箱より広がれないので、閉じこめの運動エネルギーを、弱い引力では打ち消せない。]

    #strong[(3)]　いちばん低い準位では、$kappa L \/ 2 = 2.5275$ です。(1) の式の両辺は
    $ tanh 2.5275 = 0.9873, quad kappa / kappa_0 = 5.055 / 5.12 approx 0.9873 $
    で、一致します。3番目の準位では、$k L \/ 2 = 4.16$ です。両辺は
    $ tan 4.16 = 1.62, quad k / kappa_0 = 8.32 / 5.12 approx 1.63 $
    で、与えられた値の丸めの範囲で一致します。エネルギーは、順に
    $ E = -0.0381 times 5.055^2 "eV" approx -0.97 "eV", quad E = 0.0381 times 8.32^2 "eV" approx 2.6 "eV" $
    です。$E_1 = 0.0381 times pi^2 approx 0.376$~eV で割ると、約 $-2.6$ と約7.0です。

    図の描き方です。奇関数の準位は、4と16の水平な線です。偶関数の準位は、$alpha = 0$ で1、9、25から出発し、引力を強くすると下がります。1番目は $kappa_0 L = 2$ で0を通り、そのあとは $-(kappa_0 L \/ pi)^2$ に近い形で、速く下がります。3番目と5番目は、4と16に上から近づきます（図1）。

    3番目が4に触れないことも確かめます。$k L \/ 2 = pi$ では $tan$ が0なので、$kappa_0$ が有限なら、右辺の $k \/ kappa_0 > 0$ と等しくなれません。$k L \/ 2$ は、いつも $pi$ より大きいままです。1次元では、同じエネルギーの束縛状態が2つないことにも合っています。
    #kotae[$-0.97$~eV（$-2.6 E_1$）と 2.6 eV（$7.0 E_1$）。図1のように、偶関数の準位だけが下がり、3番目は $4 E_1$、5番目は $16 E_1$ に、上から近づく。]

    #zu([1], fig-lev, [引力の強さ $kappa_0 L$ と準位 $E \/ E_1$。青の実線が偶関数、橙の破線が奇関数の状態。黒い点は、(3) の $kappa_0 L = 5.12$ での値。])

    #strong[(4)]　$kappa_0 -> infinity$ では、$tan(k L \/ 2) = k \/ kappa_0 -> 0$ なので、$k L \/ 2 -> pi, 2 pi, dots$ です。偶関数の準位は $4 E_1$、$16 E_1$、…に近づき、奇関数の準位と2つずつそろいます。いちばん低い準位だけは、$tanh -> 1$ から $kappa -> kappa_0$ で、$-ℏ^2 kappa_0^2 \/ (2 m)$ となって、限りなく下がります。

    まんなかに通り抜けられない壁を立てると、幅 $L \/ 2$ の無限井戸が2つできます。その準位は $n^2 pi^2 ℏ^2 \/ (2 m (L \/ 2)^2) = 4 n^2 E_1$ で、左右の井戸に1つずつ、同じエネルギーの状態があります。$4 E_1$、$4 E_1$、$16 E_1$、$16 E_1$、…で、上の並びと同じです。

    1つめの見方は、節の位置です。3番目の状態 $sin k(L \/ 2 - abs(x))$ の節は $abs(x) = L \/ 2 - pi \/ k$ にあります。$alpha = 0$ では $k = 3 pi \/ L$ で $abs(x) = L \/ 6$ ですが、引力を強くすると $k -> 2 pi \/ L$ で、節は両側からまんなかへ寄っていきます。最後は、ほとんどの場所で、まんなかで $phi = 0$ の状態と同じ形になります。壁があるときの条件と同じです。

    2つめの見方は、反射率です。$kappa_0^2 \/ (kappa_0^2 + k^2)$ は、$kappa_0$ が $k$ よりずっと大きいと1に近づきます。この値は $kappa_0$ の2乗だけで決まるので、引力でも斥力でも同じです。強い引力の点に来た波は、ほとんどがはね返され、左右の部屋が切り離されます。
    #kotae[いちばん低い1つは限りなく下がり、残りは $4 E_1$、$4 E_1$、$16 E_1$、$16 E_1$、…。\ 節がまんなかに寄って $phi(0) approx 0$ になり、強い点は波をほとんどはね返すので、壁と同じ。]
  ]
  #verify(
    unit: [$kappa_0$ と $k$ は 1/長さなので、$k \/ kappa_0$ と $k L$ には単位がありません。$ℏ^2 \/ (m L)$ は eV·nm² を nm で割って eV·nm で、デルタ関数の強さ（エネルギー×長さ）と合います。],
    limit: [$kappa_0 -> 0$ では、$tan(k L \/ 2) -> infinity$ なので $k L \/ 2 -> pi \/ 2, 3 pi \/ 2, dots$ です。エネルギーは $E_1$、$9 E_1$、…で、引力のない箱に戻ります。],
    number: [箱がなければ、束縛状態のエネルギーは $-ℏ^2 kappa_0^2 \/ (2 m)$ で、(3) の強さでは $-0.0381 times 5.12^2 approx -1.00$~eV です。箱の中のいちばん低い準位は $-0.97$~eV で、少しだけ高くなっています。広がり $1 \/ kappa_0 approx 0.20$~nm は、中心から壁までの 0.50 nm より短いので、箱の影響は小さいはずで、これと合います。],
  )
  #pitfall[
    #slip([傾きのとびを片側の傾きだけと考えて、$tan(k L \/ 2) = k \/ (2 kappa_0)$ とする], [とびは、右の傾きから左の傾きを引いたものです。偶関数では、左右の傾きが逆の符号なので、2倍になります。], [(2) の境目が $kappa_0 L = 1$ になります。(3) の値を入れると、左辺の1.62に対して右辺が0.81で、合いません。])
    #slip([引力を強くすると、どの準位も下がり、3番目の準位が2番目を追いこすと考える], [2番目は動きませんが、3番目は $k L \/ 2 > pi$ のままなので、$4 E_1$ より下へは行けません。], [3番目が $4 E_1$ より下にあると、節が2つある状態が、節が1つの状態より低くなります。下から順に節が1つずつ増えることと合いません。])
  ]
  #further[
    引力のかわりに斥力（$alpha < 0$）を強くすると、$1 E_1$、$9 E_1$、…の準位が上がって、$4 E_1$、$16 E_1$、…に下から近づきます。こんどは限りなく下がる準位がなく、残る並びは引力のときと同じです。強い引力と強い斥力の違いは、深く落ちこんだ1つの状態があるかないかだけになります。
  ]
]
