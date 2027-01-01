#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：κ = 4 のエネルギー図。横は x/L、縦は U/(mgL)：u = −ξ（ξ ≤ 1）、u = −ξ + 2(ξ − 1)²（ξ > 1）。E = 0 は横軸
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.0
  let sy = 1.9
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  let u(xi) = if xi <= 1 { -xi } else { -xi + 2 * (xi - 1) * (xi - 1) }
  line((-0.2, 0), (2.35 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.35 * sy), (0, 0.9 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.35 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 0.9 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$U$])
  // E = 0（横軸と重なる）
  line((0, 0), (2.35 * sx, 0), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  content((0.12, 0.08), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$E = 0$])
  // 目盛り（曲線が横軸より下にあるところは、上に字を置く）
  for (k, tx) in ((1, [$L$]), (1.25, [$5 L \/ 4$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, 0.1), anchor: "south", lab(size: 8pt, fill: c.sub, tx))
  }
  line((2 * sx, -0.06), (2 * sx, 0.06), stroke: st)
  content((2 * sx - 0.06, 0.1), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$2 L$])
  line((-0.06, -sy), (0.06, -sy), stroke: st)
  content((-0.12, -sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$-m g L$])
  line((0, -sy), (sx, -sy), stroke: dot)
  line((sx, 0), (sx, -sy), stroke: dot)
  // U(x)
  curve(xi => (xi * sx, u(xi) * sy), 0, 2.27, n: 160, stroke: (paint: c.blue, thickness: 1.4pt))
  content((0.5 * sx, -0.22 * sy), anchor: "south-west", lab(fill: c.blue)[$U(x)$])
  // いちばん速いところの K
  line((1.25 * sx, -1.125 * sy), (1.25 * sx, -0.04), stroke: (paint: c.orange, thickness: 0.9pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.45))
  content((1.25 * sx + 0.08, -0.3 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$K = 9 m g L \/ 8$])
  circle((sx, -sy), radius: 0.05, fill: c.blue, stroke: none)
  circle((2 * sx, 0), radius: 0.06, fill: c.red, stroke: none)
  circle((0, 0), radius: 0.06, fill: c.red, stroke: none)
  content((sx - 0.08, -sy - 0.08), anchor: "north-east", lab(size: 8pt)[ひもが張る])
  content((1.25 * sx, -1.125 * sy - 0.1), anchor: "north", lab(size: 8pt)[いちばん速い])
  content((2 * sx + 0.1, -0.12), anchor: "north-west", lab(size: 8pt)[いちばん下])
})

// 図2：κ = 4 の a-x グラフ。a/g = 1（ξ ≤ 1）、1 − 4(ξ − 1)（1 < ξ ≤ 2）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.2
  let sy = 0.55
  let st = (paint: c.sub, thickness: 0.5pt)
  // 面積の色
  rect((0, 0), (sx, sy), fill: c.blue-l, stroke: none)
  line((sx, 0), (sx, sy), (1.25 * sx, 0), close: true, fill: c.blue-l, stroke: none)
  line((1.25 * sx, 0), (2 * sx, -3 * sy), (2 * sx, 0), close: true, fill: c.red-l, stroke: none)
  line((-0.2, 0), (2.3 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -3.4 * sy), (0, 2.0 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.3 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.0 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$a$])
  line((sx, -0.06), (sx, 0.06), stroke: st)
  content((sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$L$])
  line((1.25 * sx, -0.06), (1.25 * sx, 0.06), stroke: st)
  content((1.25 * sx + 0.05, 0.06), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$5 L \/ 4$])
  line((2 * sx, -0.06), (2 * sx, 0.06), stroke: st)
  content((2 * sx, 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[$2 L$])
  for (k, tx) in ((1, [$g$]), (-3, [$-3 g$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, tx))
  }
  line((0, -3 * sy), (2 * sx, -3 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((0, sy), (sx, sy), (2 * sx, -3 * sy), stroke: (paint: c.blue, thickness: 1.4pt))
  content((0.5 * sx, 0.5 * sy), anchor: "center", lab(size: 8pt)[$g L$])
  line((1.08 * sx, 0.3 * sy), (1.2 * sx, 1.35 * sy), stroke: (paint: c.sub, thickness: 0.4pt))
  content((1.2 * sx + 0.03, 1.35 * sy), anchor: "west", lab(size: 8pt)[$g L \/ 8$])
  content((1.75 * sx, -0.9 * sy), anchor: "center", lab(size: 8pt)[$-9 g L \/ 8$])
})

#solution([1], level: "sogo", title: [バンジージャンプを設計する], aim: [途中で力の式が変わる運動を、ポテンシャルエネルギーとエネルギー図で1つにつなぎ、いちばん下・いちばん速い・加速度の最大を図から順に読んで、設計の条件に結びつけること。], fuda: "1", back: [第8節の一定の力のもとでの運動、第10節のポテンシャルエネルギーとエネルギー図、第4節の速くなる・遅くなる、第9節の仕事と運動エネルギーの関係])[
  #plan[
    ひもがたるんでいるあいだは重力だけの、一定の力のもとでの運動です。張ってからは、ばねと同じ形の力が加わります。力の式が $x = L$ で変わるので、ポテンシャルエネルギーも途中で式が変わりますが、エネルギー図にすれば、運動の全体を1つの図で見通せます。

    いちばん下の位置は $U = E$ から、いちばん速い位置は力が0（$U$ の谷の底）から、加速度の最大はいちばん下から、と順に読み、最後に条件 $3 g$ から $k$ を決めます。(7) は、加速度を位置で積分すると速さの2乗が出ることを、グラフの面積として使います。
  ]
  #solve[
    #strong[(1)]　ひもがたるんでいるあいだ、人にはたらく力は重力 $m g$（下向き、つまり正の向き）だけです。運動方程式 $m a = m g$ から $a = g$ で一定です。初期条件 $v(0) = 0$、$x(0) = 0$ で積分すると
    $ v(t) = g t, quad x(t) = 1 / 2 g t^2 $
    です。ひもが張るのは $x = L$ のときなので、その時刻 $t_L$ と速さ $v_L$ は
    $ t_L = sqrt((2 L) / g) = sqrt(40 / 9.8) approx 2.02 "s", quad v_L = g t_L = sqrt(2 g L) = sqrt(392) approx 19.8 "m/s" $
    です。

    #kotae[$v(t) = g t$、$x(t) = (1 \/ 2) g t^2$。ひもが張る時刻は 2.02 s、そのときの速さは 19.8 m/s。]

    #strong[(2)]　ひもが伸びているとき（$x > L$）、伸びは $x - L$ で、ひもは人を上向き、つまり負の向きに大きさ $k (x - L)$ で引きます。合力は
    $ F(x) = m g quad (0 <= x <= L), quad F(x) = m g - k (x - L) quad (x > L) $
    です。

    原点を基準とするので、ポテンシャルエネルギーは $U(x) = -integral_0^x F(x') dif x'$ です（積分の変数を $x'$ と書きました）。$0 <= x <= L$ では
    $ U(x) = -integral_0^x m g dif x' = -m g x $
    です。$x > L$ では、力の式が $L$ で変わるので、積分の区間を $L$ で分けます。
    $ U(x) &= -integral_0^L m g dif x' - integral_L^x (m g - k (x' - L)) dif x' \
      &= -m g L - [m g (x' - L) - k / 2 (x' - L)^2]_L^x $
    角かっこは、$x' = x$ での値 $m g (x - L) - (k \/ 2)(x - L)^2$ から、$x' = L$ での値0を引いたものです。まとめると
    $ U(x) = -m g L - m g (x - L) + k / 2 (x - L)^2 = -m g x + k / 2 (x - L)^2 $
    です。

    $x = L$ を入れると、どちらの式も値は $-m g L$ です。傾きは、$0 <= x <= L$ の式では $-m g$、$x > L$ の式では $-m g + k (x - L)$ で、$x = L$ ではどちらも $-m g$ です。ひもの力は、張った瞬間には0から始まるので、力（傾き）も切れ目なくつながるのです。

    #kotae[$0 <= x <= L$ では $F = m g$、$U = -m g x$。\
    $x > L$ では $F = m g - k (x - L)$、$U = -m g x + k (x - L)^2 \/ 2$。\
    $x = L$ で、値（$-m g L$）も傾き（$-m g$）もつながっている。]

    #strong[(3)]　はじめは速さ0、$U(0) = 0$ なので、$E = 0$ です。エネルギー図は図1のようになります。$0 <= x <= L$ では傾き $-m g$ の直線で下がり、$x > L$ では、その直線になめらかにつながる放物線になって、底を通ってから上がります。$E = 0$ の線は横軸です。

    #zu([1], fig1, [$k = 4 m g \/ L$（$kappa = 4$）のときのエネルギー図。$E = 0$ の線（破線）は横軸と重なる。人は $x = 0$ と $x = 2 L$（いちばん下）のあいだを動く。いちばん速いのは $U$ がいちばん低い $x = 5 L \/ 4$ で、そこでの運動エネルギーは $9 m g L \/ 8$。])

    人が動けるのは $U(x) <= 0$ の範囲で、$U = 0$ となる点で折り返します。$x = 0$ は出発点で、ここでは力 $m g$ が下向きにはたらいています。もう1つの折り返し点は、ひもが伸びた $x > L$ の側にあります。$s = x - L > 0$ とおくと、$U = 0$ は
    $ -m g (L + s) + k / 2 s^2 = 0 quad "つまり" quad k / 2 s^2 - m g s - m g L = 0 $
    です。2次方程式の解の公式から
    $ s = (m g plus.minus sqrt(m^2 g^2 + 2 k m g L)) / k = (m g) / k (1 plus.minus sqrt(1 + (2 k L) / (m g))) $
    です。マイナスのほうは $s < 0$ になり、ひもが伸びているという仮定に合わないので、プラスのほうをとります。$m g \/ k = L \/ kappa$、$2 k L \/ (m g) = 2 kappa$ なので
    $ s = L / kappa (1 + sqrt(1 + 2 kappa)), quad x_"max" = L + s = L (1 + (1 + sqrt(1 + 2 kappa)) / kappa) $
    です。空気の抵抗を無視しているので、人は $x = 0$ と $x_"max"$ のあいだを行き来します。

    #kotae[$E = 0$、エネルギー図は図1。いちばん下の位置は $x_"max" = L (1 + (1 + sqrt(1 + 2 kappa)) \/ kappa)$。]

    #strong[(4)]　運動エネルギーは $K = E - U = -U$ なので、速さがいちばん大きいのは $U$ がいちばん小さいところです。$0 <= x <= L$ では $U$ は下がり続けるので、そこにはありません。$x > L$ では
    $ (dif U) / (dif x) = -m g + k (x - L) $
    が0になる $x = L + m g \/ k$ で $U$ はいちばん小さくなります（その左では傾きが負、右では正）。この位置は、力 $F = -upright(d) U \/ upright(d) x$ が0になる位置でもあります。そこでの $U$ は
    $ U = -m g (L + (m g) / k) + k / 2 ((m g) / k)^2 = -m g L - (m^2 g^2) / (2 k) $
    なので、$(1 \/ 2) m v^2 = -U$ から
    $ v_"max"^2 = 2 g L + (m g^2) / k = g L (2 + 1 / kappa), quad v_"max" = sqrt(g L (2 + 1 / kappa)) $
    です（$m g^2 \/ k = g dot m g \/ k = g L \/ kappa$ を使いました）。

    ひもが張った直後（$x$ が $L$ を少しこえたところ）では、ひもの伸びが小さいので、ひもの力 $k (x - L)$ はまだ重力 $m g$ より小さく、合力は下向き（正）です。速度も下向き（正）なので、$v a > 0$ で、人はまだ速くなっています。合力が上向きに変わる $x = L + m g \/ k$ をこえてはじめて、$v a < 0$ になって遅くなります。

    #kotae[$x = L + m g \/ k$ で、$v_"max" = sqrt(g L (2 + 1 \/ kappa))$。張った直後は $v > 0$、$a > 0$ で、人はまだ速くなっている。]

    #strong[(5)]　加速度は $a = F \/ m$ です。$0 <= x <= L$ では $a = g$ です。$x > L$ では
    $ a = g - k / m (x - L) $
    で、$x$ とともに一定の割合で減ります。

    いちばん下では、(3) で求めた伸び $s = (m g \/ k)(1 + sqrt(1 + 2 kappa))$ を入れて
    $ a = g - k / m dot (m g) / k (1 + sqrt(1 + 2 kappa)) = -g sqrt(1 + 2 kappa) $
    です。ひもが伸びている範囲では、加速度は $g$ から、この値まで一定の割合で変わります。$sqrt(1 + 2 kappa) > 1$ なので、運動の全体で、加速度の大きさはいちばん下でいちばん大きくなります。

    #kotae[加速度の大きさは $x = x_"max"$ でいちばん大きく、上向きに $g sqrt(1 + 2 kappa)$。]

    #strong[(6)]　条件は $g sqrt(1 + 2 kappa) <= 3 g$ です。両辺を $g$ で割って2乗すると $1 + 2 kappa <= 9$、つまり $kappa <= 4$ です。$kappa = k L \/ (m g)$ なので
    $ k <= (4 m g) / L = (4 times 60 times 9.8) / 20 = 117.6 "N/m" $
    です。$k$ を上限にすると $kappa = 4$、$sqrt(1 + 2 kappa) = 3$ なので
    $ x_"max" = L (1 + (1 + 3) / 4) = 2 L = 40 "m" $
    です。いちばん速い位置は $x = L + m g \/ k = L + L \/ 4 = 5 L \/ 4 = 25$~m、そこでの速さは
    $ v_"max" = sqrt(g L (2 + 1 / 4)) = 3 / 2 sqrt(g L) = 3 / 2 sqrt(9.8 times 20) = 3 / 2 times 14 = 21 "m/s" $
    です。ひもが張った瞬間の 19.8 m/s より、少し速くなっています。台の下には、40 m より深い空間が要ります。

    #kotae[$k$ の上限は 117.6 N/m。そのとき $x_"max" = 40$~m、いちばん大きな速さは $x = 25$~m での 21 m/s。]

    #strong[(7)]　$kappa = 4$ では $k \/ m = 4 g \/ L$ なので、加速度は
    $ a = g quad (0 <= x <= L), quad a = g - (4 g) / L (x - L) quad (L < x <= 2 L) $
    です。後の式は、$x = L$ で $g$、$x = 5 L \/ 4$ で0、$x = 2 L$ で $-3 g$ の直線です（図2）。

    #zu([2], fig2, [$kappa = 4$ のときの $a$-$x$ グラフ。0 から $x$ までの符号つきの面積が $V^2 \/ 2$。$5 L \/ 4$ までの面積は $g L + g L \/ 8 = 9 g L \/ 8$（いちばん速い）。そこから $2 L$ までの面積 $-9 g L \/ 8$ で打ち消され、$2 L$ で速さが0になる。])

    面積が $V^2 \/ 2$ になることを示します。力学的エネルギー保存則から $(1 \/ 2) m V^2 + U(x) = 0$、つまり $V^2 \/ 2 = -U(x) \/ m$ です。両辺を $x$ で微分すると
    $ (dif) / (dif x) (V^2 / 2) = - 1 / m (dif U) / (dif x) = F / m = a $
    です（合成関数の微分で左辺を $V (dif V \/ upright(d) x)$ と書くと、速度が位置で決まるときの加速度の式 $a = V (dif V \/ upright(d) x)$ と同じです）。

    $V^2 \/ 2$ は $a$ の原始関数なので、微積分の基本定理から
    $ integral_0^x a dif x' = V(x)^2 / 2 - V(0)^2 / 2 = V(x)^2 / 2 $
    です（$V(0) = 0$。積分の変数を $x'$ と書きました）。

    グラフの面積を読みます。0 から $L$ までは、高さ $g$、幅 $L$ の長方形で、面積は $g L$ です。$L$ から $5 L \/ 4$ までは、底辺 $L \/ 4$、高さ $g$ の三角形で、面積は $g L \/ 8$ です。$5 L \/ 4$ より先は $a < 0$ で面積が減っていくので、$V^2 \/ 2$ がいちばん大きいのは $5 L \/ 4$ のときで
    $ V_"max"^2 / 2 = g L + (g L) / 8 = (9 g L) / 8 quad "より" quad V_"max" = 3 / 2 sqrt(g L) = 21 "m/s" $
    です。(6) と一致します。

    $5 L \/ 4$ から $2 L$ までは、底辺 $3 L \/ 4$、高さ $3 g$ の三角形が横軸の下にあり、面積は $-9 g L \/ 8$ です。0 から $2 L$ までの合計は0なので、$x = 2 L$ で速さが0になることも、グラフから読めます。

    #kotae[グラフは図2。0 から $x$ までの面積は $V(x)^2 \/ 2$ に等しく、$5 L \/ 4$ までの面積 $9 g L \/ 8$ から、いちばん大きな速さは 21 m/s。]

    #strong[(8)]　質量を無視できるひもは、両端を同じ大きさの力で引くので、金具がひもから受ける力の大きさは、ひもが人を引く力の大きさと同じです。いちばん大きいのは、伸びがいちばん大きい $x_"max"$ のときです。(3) で求めた、そのときの伸び $s = (m g \/ k)(1 + sqrt(1 + 2 kappa))$ に $k$ をかけると、力の大きさは
    $ k s = m g (1 + sqrt(1 + 2 kappa)) $
    です。$k$ が (6) の上限のときは $kappa = 4$ なので
    $ k s = m g (1 + 3) = 4 m g = 4 times 60 times 9.8 = 2352 "N" approx 2.4 times 10^3 "N" $
    です。このとき人には、上向きに $4 m g$、下向きに $m g$ がはたらき、加速度は上向きに $3 g$ で、(6) と合っています。

    $kappa > 0$ なら $sqrt(1 + 2 kappa) > 1$ なので、この最大は、どんなにやわらかいひもでも $2 m g$ より大きくなります。その理由を、仕事で考えます。

    人は速さ0で出発し、いちばん下でまた速さ0になります。そのあいだに重力のする仕事 $m g (L + s)$ と、ひもの力のする仕事 $-(1 \/ 2) k s^2$ の和は、運動エネルギーの変化なので0です。$(1 \/ 2) k s^2 = m g (L + s)$ の両辺を $s$ で割ると
    $ 1 / 2 k s = m g (L + s) / s > m g $
    です。左辺の $k s \/ 2$ は、伸びに比例して0から $k s$ まで増えるひもの力の、まん中の値です。

    重力は $L + s$ の長さにわたって仕事をしますが、ひもの力がそれを打ち消せるのは、伸びているあいだの長さ $s$ だけです。短い長さで同じ大きさの仕事をするので、ひもの力は、まん中の値でも $m g$ より大きくなければなりません。だから、最大の $k s$ は $2 m g$ より大きくなります。

    #kotae[最大は $m g (1 + sqrt(1 + 2 kappa))$ で、$k$ が (6) の上限のとき $4 m g approx 2.4 times 10^3$~N。重力が $L + s$ でした仕事を、ひもは伸び $s$ のあいだだけで打ち消すので、$2 m g$ より大きくなる。]
  ]
  #verify(
    unit: [$k L$ も $m g$ も N なので、$kappa = k L \/ (m g)$ には単位がありません。$x_"max" = L times$（単位のない数）は m、$v_"max"^2 = g L (2 + 1 \/ kappa)$ は $"m/s"^2 times "m" = "m"^2"/s"^2$ で、そろっています。],
    limit: [$kappa -> 0$（とてもやわらかいひも）では、$x_"max"$ は限りなく大きくなり、加速度の最大 $g sqrt(1 + 2 kappa)$ は $g$ に、(8) の力の最大は $2 m g$ に近づきます。$kappa -> infinity$（伸びないひも）では $x_"max" -> L$ で、$x = L$ で急に止まり、加速度の最大は限りなく大きくなります。どちらも、感じのとおりです。],
    number: [$kappa = 4$ では $U(2 L) = -m g dot 2 L + (1 \/ 2)(4 m g \/ L) L^2 = 0 = E$ で、いちばん下の位置が合っています。0 から $2 L$ までに、重力のする仕事 $2 m g L$ と、ひもの力のする仕事 $-(1 \/ 2) k L^2 = -2 m g L$ の和は0で、はじめと終わりの運動エネルギー（どちらも0）の差と一致します。],
  )
  #pitfall[
    - いちばん速いのをひもが張った瞬間 $x = L$ とする誤り：張った直後のひもの力は重力より弱く、人はまだ速くなっています。$kappa = 4$ では、本当の最大の 21 m/s が 19.8 m/s になってしまいます。$x = L$ での合力を計算すると $m g$ で、0になっていないことで気づけます。
    - ひもの力のポテンシャルエネルギーを $(1 \/ 2) k x^2$ と書く誤り：ひもの伸びは、台からの距離 $x$ ではなく $x - L$ です。この式では、$x = L$ での $U$ の傾きが $-m g + k L$（$kappa = 4$ なら $+3 m g$）になり、張る前の $-m g$ につながらないことで気づけます。
    - 加速度の大きさの最大を、出発のときの $g$ や、ひもが張った瞬間だとする誤り：いちばん大きいのは、いちばん下で一瞬止まったときの上向き $g sqrt(1 + 2 kappa)$ です。速さが0でも、加速度が0とは限りません。エネルギー図の傾きがいちばん急なところ（いちばん下）を見ると気づけます。
  ]
  #further[
    ひもが張ってからいちばん下に着くまでの時間は、第3巻第5節「単振動」の方法で求められ、$kappa = 4$ では約 1.4 s です（台を離れてから合計で約 3.4 s）。
  ]
]
