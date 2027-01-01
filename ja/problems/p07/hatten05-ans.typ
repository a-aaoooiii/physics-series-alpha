#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：直線の上を進むとみなした粒子にはたらく力。横向きの成分は (β/r^k)(b/r)
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let b = 1.5
  let x = 2.3
  line((-4.0, b), (4.2, b), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line((-4.0, 0), (4.2, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  arr((-4.0, b), (-3.0, b), color: c.blue, w: 1.2pt)
  content((-3.5, b + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$v_0$])
  line((0, 0), (0, b), stroke: (paint: c.orange, thickness: 1pt))
  content((-0.1, b / 2), anchor: "east", lab(size: 8.5pt, fill: c.orange)[$b$])
  line((0, 0), (x, b), stroke: (paint: c.ink, thickness: 0.8pt))
  content((1.2, 0.62), anchor: "north-west", lab(size: 8.5pt)[$r$])
  line((0.05, b + 0.16), (x - 0.05, b + 0.16), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((x / 2, b + 0.22), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$v_0 t$])
  let L = calc.sqrt(x * x + b * b)
  let F = 1.35
  arr((x, b), (x + F * x / L, b + F * b / L), color: c.red, w: 1.3pt)
  content((x + F * x / L + 0.08, b + F * b / L), anchor: "west", lab(size: 8.5pt, fill: c.red)[$beta \/ r^k$])
  arr((x, b), (x, b + F * b / L), color: c.green, w: 1.3pt)
  content((x - 0.08, b + F * b / L + 0.02), anchor: "south", lab(size: 8.5pt, fill: c.green)[横向きの成分])
  line((x, b + F * b / L), (x + F * x / L, b + F * b / L), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  circle((x, b), radius: 0.07, fill: c.blue, stroke: none)
  circle((0, 0), radius: 0.08, fill: c.red, stroke: none)
  content((0.05, -0.1), anchor: "north", lab(size: 8.5pt, fill: c.red)[O])
})

#solution([5], level: "hatten", title: [小さな角の数え方から、力の法則を読む], aim: [軌道を解かずに、直線の近似と力積から小さな散乱角を求めること。衝突径数と角の関係のべきが、微分断面積のべきにどう移るかをたどり、記録から逆に読むこと。], fuda: "7-9, 7-10, 5-1", back: [第9節の衝突径数・散乱角・断面積、第10節の微分断面積、第5巻第1節の力積])[
  #plan[
    曲がりがわずかなら、進む向きの速さはほとんど変わらず、横向きの速さが少しだけつきます。散乱角は、この横向きの速さと $v_0$ の比です。横向きの運動量は、力の横向きの成分を時刻で積分した力積で求まります。

    (2) では、$b$ を $theta$ で表してから微分断面積の式に入れ、$theta$ のべきだけを追います。(3) では、角を2倍にしたときの数の比からべきを、エネルギーを変えたときの数の比から、同じ $k$ をもう一度読みます。
  ]
  #solve[
    #strong[(1)]　O に最も近づく時刻を0とすると、直線の上の粒子は、時刻 $t$ に、最も近い点から $v_0 t$ だけ進んだところにいます（図1）。O からの距離は $r = sqrt(b^2 + v_0^2 t^2)$ です。

    #zu([1], fig1, [力を計算するときは、粒子が直線（破線）の上を一定の速さ $v_0$ で進むとみなす。力（赤）は O から遠ざかる向きで、横向きの成分（緑）は、大きさの $b \/ r$ 倍。])

    力を、進む向きの成分と、それに垂直な横向きの成分に分けます。進む向きの成分は、近づくときと遠ざかるときで逆向きになり、力積は打ち消し合います。横向きの成分は、いつも O から離れる向きで、大きさは $beta \/ r^k$ の $b \/ r$ 倍です。横向きの運動量 $p_perp$ は、その力積に等しく、次の積分で求まります。
    $ p_perp = integral_(-infinity)^infinity beta / r^k dot b / r dif t = beta b integral_(-infinity)^infinity (dif t) / ((b^2 + v_0^2 t^2)^((k + 1) \/ 2)) $

    積分から $b$ と $v_0$ を取り出すため、$v_0 t = b s$ とおきます。$upright(d) t = (b \/ v_0) dif s$ で、分母は $b^(k + 1) (1 + s^2)^((k + 1) \/ 2)$ になります。
    $ p_perp = beta b dot b / v_0 dot 1 / b^(k + 1) integral_(-infinity)^infinity (dif s) / ((1 + s^2)^((k + 1) \/ 2)) $
    残った積分は、単位のない変数 $s$ だけの積分で、$k$ だけで決まります。これを $C_k$ とします。
    $ C_k = integral_(-infinity)^infinity (dif s) / ((1 + s^2)^((k + 1) \/ 2)), quad p_perp = (C_k beta) / (v_0 b^(k - 1)) $

    進む向きの運動量は $m v_0$ のままとみなせるので、散乱角は2つの比です。
    $ theta approx tan theta = p_perp / (m v_0) = (C_k beta) / (m v_0^2 b^(k - 1)) $

    #strong[$C_2$ と $C_3$]。$s = tan chi$ とおくと、$1 + s^2 = 1 \/ cos^2 chi$、$upright(d) s = upright(d) chi \/ cos^2 chi$ です。$s$ が $-infinity$ から $infinity$ まで動くとき、$chi$ は $-pi \/ 2$ から $pi \/ 2$ まで動くので
    $ C_k = integral_(-pi \/ 2)^(pi \/ 2) cos^(k + 1) chi dot (dif chi) / (cos^2 chi) = integral_(-pi \/ 2)^(pi \/ 2) cos^(k - 1) chi dif chi $
    です。$k = 2$ と $k = 3$ では、次のようになります。
    $ C_2 &= integral_(-pi \/ 2)^(pi \/ 2) cos chi dif chi = [sin chi]_(-pi \/ 2)^(pi \/ 2) = 2 \
      C_3 &= integral_(-pi \/ 2)^(pi \/ 2) (1 + cos 2 chi) / 2 dif chi = pi / 2 $

    #strong[正確な関係との比較]。小さな角では $tan(theta \/ 2) approx theta \/ 2$ なので、正確な関係の両辺を2倍すると、次の式になります。
    $ theta approx (2 beta) / (m v_0^2 b) $
    これは、上の結果で $k = 2$、$C_2 = 2$ とした式と同じです。

    #kotae[$theta approx C_k beta \/ (m v_0^2 b^(k - 1))$、$C_k$ は $1 \/ (1 + s^2)^((k + 1) \/ 2)$ の $-infinity$ から $infinity$ までの積分。$C_2 = 2$、$C_3 = pi \/ 2$。\ $k = 2$ の $theta approx 2 beta \/ (m v_0^2 b)$ は、正確な関係の小さな角での近似と一致。]

    #strong[(2)]　(1) の式で、$b$ と $theta$ によらない部分を $D = C_k beta \/ (m v_0^2)$ とおくと、$theta = D \/ b^(k - 1)$ です。$b$ について解いて、$theta$ で微分します。
    $ b = (D / theta)^(1 \/ (k - 1)), quad abs((dif b) / (dif theta)) = 1 / (k - 1) dot b / theta $
    後の式は、$b$ が $theta$ の $-1 \/ (k - 1)$ 乗に比例することから出ます（$theta^n$ の微分は $n theta^(n - 1) = n theta^n \/ theta$ です）。

    衝突径数が $b$ から $b + upright(d) b$ の輪（面積 $2 pi b abs(upright(d) b)$）を通った粒子が、散乱角 $theta$ から $theta + upright(d) theta$ の帯（立体角 $2 pi sin theta space upright(d) theta$）に散らばります。微分断面積はこの比で、小さな角では $sin theta approx theta$ なので
    $ (dif sigma) / (dif Omega) = b / (sin theta) abs((dif b) / (dif theta)) approx 1 / (k - 1) dot b^2 / theta^2 = 1 / (k - 1) D^(2 \/ (k - 1)) theta^(-2 - 2 \/ (k - 1)) $
    です。微分断面積は、$theta$ の $-2 - 2 \/ (k - 1)$ 乗に比例します。$k = 2$ では $-4$ 乗で、ラザフォードの散乱公式の $1 \/ sin^4(theta \/ 2)$ の小さな角でのふるまいと合います。$k = 3$ では $-3$ 乗です。

    #strong[断面積の全体]。散乱角が $theta_0$ より大きくなるのは、衝突径数が $b(theta_0)$ より小さい粒子なので、その断面積は $pi b(theta_0)^2$ です。
    $ pi b(theta_0)^2 = pi (D / theta_0)^(2 \/ (k - 1)) $
    指数 $2 \/ (k - 1)$ は、$k$ がどんなに大きくても正です。したがって、$theta_0 -> 0$ とすると限りなく大きくなります。

    言葉で言うと、次のとおりです。力 $beta \/ r^k$ は、遠くでどんなに弱くても0にはなりません。そのため、どんなに大きな衝突径数の粒子も、わずかには曲がります。「少しでも向きが変わった粒子」をすべて数えると、流れの面のすべての場所が入ってしまい、面積は無限大になります。

    #kotae[$theta$ の $-2 - 2 \/ (k - 1)$ 乗に比例（$k = 2$ で $-4$ 乗、$k = 3$ で $-3$ 乗）。\ どんなに遠くを通る粒子も、力が0ではないのでわずかに曲がり、散乱断面積の全体は無限大になる。]

    #strong[(3)]　同じ検出器で同じ時間に数えるので、数は微分断面積に比例します。$2 degree$ から $4 degree$ へ角を2倍にすると、数は $100 \/ 800 = 1 \/ 8 = 2^(-3)$ 倍です。(2) のべきを $-3$ とおくと
    $ 2 + 2 / (k - 1) = 3, quad 2 / (k - 1) = 1, quad k = 3 $
    で、力は距離の3乗に反比例します。クーロン力なら $2^(-4) = 1 \/ 16$ 倍で、$4 degree$ の数は 50 個だったはずです。

    #strong[エネルギーを2倍にしたとき]。$D = C_k beta \/ (m v_0^2) = C_k beta \/ (2 E)$ なので、$E$ を2倍にすると $D$ は $1 \/ 2$ 倍です。微分断面積は $D$ の $2 \/ (k - 1)$ 乗に比例するので、同じ角での数は、$k = 3$ なら
    $ (1 / 2)^(2 \/ (k - 1)) = 1 / 2 $
    倍で、$2 degree$ の数は 400 個になります。$k = 2$ なら $(1 \/ 2)^2 = 1 \/ 4$ 倍なので、200 個です。

    角を変える方法と、エネルギーを変える方法は、別々の実験です。2度目の数が 400 個になれば、角のべきから読んだ $k = 3$ が、別の道からも確かめられたことになります。

    #kotae[$k = 3$。エネルギーを2倍にしたとき、$2 degree$ の数が 400 個（$1 \/ 2$ 倍）になれば確かめられる。クーロン力なら 200 個（$1 \/ 4$ 倍）。]
  ]
  #verify(
    unit: [$beta \/ r^k$ が N なので、$beta$ の単位は $"N" dot "m"^k$ です。$beta \/ b^(k - 1)$ は $"N" dot "m" = "J"$ で、$m v_0^2$ と同じ単位です。$theta$ は単位のない数になり、rad と合います。],
    limit: [$k$ が大きいほど、べき $-2 - 2 \/ (k - 1)$ は $-2$ に近づき、小さな角への集まり方はゆるやかになります。遠くで急に弱まる力ほど、遠くを通る粒子を曲げにくいからです。また、$b -> infinity$ や $E -> infinity$ では $theta -> 0$ で、曲がらなくなります。],
    number: [$k = 3$ は、近似なしでも解けます。軌道の式の右辺が $u = 1 \/ r$ に比例するので、$u$ は角について単振動し、$epsilon = beta \/ (m v_0^2 b^2)$ として $theta = pi (1 - 1 \/ sqrt(1 + epsilon))$ です。$epsilon$ が小さいと $theta approx (pi \/ 2) epsilon$ で、$C_3 = pi \/ 2$ と一致します。この正確な式で $2 degree$ と $4 degree$ の数の比を計算すると約 8.00 で、小さな角の近似は十分に正確です。],
  )
  #pitfall[
    #slip([力の大きさ $beta \/ r^k$ を、そのまま時刻で積分する], [曲げるのは横向きの成分だけです。進む向きの成分は、近づくときと遠ざかるときで打ち消し合います。], [$k = 2$ で計算すると $integral upright(d) s \/ (1 + s^2) = pi$ となり、$theta approx pi beta \/ (m v_0^2 b)$ です。正確な関係から出る $2 beta \/ (m v_0^2 b)$ と合わず、約 1.6 倍大きいことで気づけます。])
    #slip([微分断面積で、立体角の $sin theta$ を忘れて $b abs(upright(d) b \/ upright(d) theta)$ とする], [細い帯の立体角は $2 pi sin theta space upright(d) theta$ で、角が小さいほどせまくなります。], [べきが $-1 - 2 \/ (k - 1)$ となり、$k = 2$ では $-3$ 乗です。ラザフォードの散乱公式の $-4$ 乗と合いません。(3) の記録をこの式で読むと、$k = 2$ と答えてしまいますが、エネルギーを2倍にしたときの数（400 個）が 200 個と合わないことで気づけます。])
    #slip([「力は遠くで急に弱まるから、断面積の全体は有限だ」とする], [急に弱まっても、0にはなりません。どこまで離れれば曲がらない、という境目がないからです。], [有限になるのは、剛体球のように、ある距離より外で力がちょうど0になる場合です。$pi b(theta_0)^2$ で $theta_0$ を小さくしていくと、$k = 100$ でも、ゆっくり大きくなり続けます。])
  ]
  #further[
    小さな角の散らばり方は、遠くでの力のかたちを、大きな角は、中心の近くでの力のかたちを映します。力の強さが、ある距離の先で指数関数のように急に弱まる場合も、この計算では、断面積の全体は無限大です。原子や原子核の散乱で、断面積の全体が有限の値として測られる理由には、量子力学が要ります（第44巻第8節「ボルン近似」）。
  ]
]
