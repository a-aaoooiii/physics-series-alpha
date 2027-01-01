#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：針金のビーズ U = s²/8（mgR 単位、s は R 単位）と、長さ 4R の振り子 U = 4(1 − cos(s/4))
#let fig-us = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.0, 1.75)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-4.5, 0), (4.7, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 2.3 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.76, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$s$])
  content((0, 2.3 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$U$])
  for (k, tx) in ((-4, [$-4 R$]), (-2, [$-2 R$]), (2, [$2 R$]), (4, [$4 R$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#tx])
  }
  content((0, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
  for (k, tx) in ((1, [$m g R$]), (2, [$2 m g R$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#tx])
  }
  curve(q => (q * sx, q * q / 8 * sy), -4, 4, stroke: (paint: c.blue, thickness: 1.4pt))
  curve(q => (q * sx, 4 * (1 - calc.cos(q / 4 * 1rad)) * sy), -4, 4, stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  content((3.35, 1.72 * sy), anchor: "south-east", lab(fill: c.blue)[針金のビーズ])
  content((3.6, 1.15 * sy), anchor: "west", lab(fill: c.orange, w: 1.9cm, al: left)[長さ $4 R$ の\ 振り子])
})

#solution([1], level: "hyojun", title: [振れ幅によらない振り子：サイクロイドの上のビーズ], display: [振れ幅によらない振り子：\ サイクロイドの上のビーズ], aim: [一般化座標を選び直すと、同じ運動がずっと簡単な式になること。ポテンシャルエネルギーのグラフの形から、周期が振れ幅によるかどうかを読むこと。], fuda: "12-1, 12-4, 12-6, 3-5", back: [第1節の一般化座標と運動エネルギー、第4節のサイクロイドの長さ、第6節のラグランジュ方程式、第3巻第5節の単振動])[
  #plan[
    $phi$ のままでは、運動エネルギーに $cos$ がかかって、運動方程式が複雑です。そこで、針金に沿った長さ $s$ を使います。針金の上の速さは、どんな形の針金でも $|dot(s)|$ なので、$s$ を座標にすると運動エネルギーは $(1 \/ 2) m dot(s)^2$ です。残るのは、高さ $y$ が $s$ のどんな式になるかです。

    (3)・(4) では、ふつうの振り子も同じ座標 $s$ で書きます。運動エネルギーの形がそろうので、違いは $U(s)$ のグラフだけに現れます。
  ]
  #solve[
    #strong[(1)]　$x$ と $y$ を時刻で微分します。$phi$ が時刻の関数なので、合成関数の微分から
    $ dot(x) = R (1 + cos phi) dot(phi), quad dot(y) = R sin phi thin dot(phi) $
    です。2乗して足し、$cos^2 phi + sin^2 phi = 1$ を使うと
    $ dot(x)^2 + dot(y)^2 = R^2 (1 + 2 cos phi + cos^2 phi + sin^2 phi) dot(phi)^2 = 2 R^2 (1 + cos phi) dot(phi)^2 $
    です。半角の公式 $1 + cos phi = 2 cos^2 (phi \/ 2)$ から、運動エネルギーは次のとおりです。
    $ T = 1 / 2 m (dot(x)^2 + dot(y)^2) = 2 m R^2 cos^2 phi / 2 thin dot(phi)^2 $

    次に、長さ $s$ を求めます。$phi$ が $dif phi$ だけ増えるあいだに針金に沿って進む長さは、上の速さの式で $dot(phi)$ を $dif phi$ に読みかえて
    $ dif s = sqrt(4 R^2 cos^2 phi / 2) dif phi = 2 R cos phi / 2 dif phi $
    です。$-pi <= phi <= pi$ では $cos (phi \/ 2) >= 0$ なので、根号はこのまま外れます。最下点から足し合わせます。積分の変数を $phi'$ と書くと
    $ s = integral_0^phi 2 R cos phi' / 2 dif phi' = 4 R sin phi / 2 $
    です。$phi < 0$ なら $s$ は負で、符号の決め方とも合っています。

    高さは、もう1つの半角の公式 $1 - cos phi = 2 sin^2 (phi \/ 2)$ と、上の $sin (phi \/ 2) = s \/ (4 R)$ から求まります。
    $ y = 2 R sin^2 phi / 2 = 2 R (s / (4 R))^2 = s^2 / (8 R) $
    #kotae[$T = 2 m R^2 cos^2 (phi \/ 2) thin dot(phi)^2$。$dif s = 2 R cos (phi \/ 2) dif phi$ を積分して $s = 4 R sin (phi \/ 2)$、半角の公式から $y = s^2 \/ (8 R)$。]

    #strong[(2)]　$s$ が決まれば針金の上の位置が1つに決まるので、$s$ も一般化座標です。ビーズの速さは $|dot(s)|$ なので $T = (1 \/ 2) m dot(s)^2$、ポテンシャルエネルギーは $U = m g y = m g s^2 \/ (8 R)$ です。ラグランジアンは
    $ L = 1 / 2 m dot(s)^2 - (m g) / (8 R) s^2 $
    です。$dot(s)$ で偏微分すると $m dot(s)$、$s$ で偏微分すると $-m g s \/ (4 R)$ です。ラグランジュ方程式は $m dot.double(s) + m g s \/ (4 R) = 0$ で、$m$ で割ると次の式になります。
    $ dot.double(s) = - g / (4 R) s $

    これは単振動の方程式です。ここまでに近似を1つも使っていないので、$s$ が大きくても（針金の端の $|s| = 4 R$ まで）、このまま成り立ちます。角振動数を $omega$ とすると $omega^2 = g \/ (4 R)$ なので、周期は次のとおりです。
    $ (2 pi) / omega = 2 pi sqrt((4 R) / g) = 4 pi sqrt(R / g) $

    $s = s_0$ で静かにはなすと、動きは $s = s_0 cos omega t$ です。最下点 $s = 0$ に初めて着くのは $omega t = pi \/ 2$、つまり周期の4分の1のときで、その時刻は
    $ t = pi / (2 omega) = pi sqrt(R / g) $
    です。どちらの式にも $s_0$ が入っていないので、高いところからはなしても、最下点のすぐ近くからはなしても、同じ時間で最下点に着きます。遠くからはなすほど道のりは長くなりますが、その分だけ大きく加速されるからです。

    数を入れると、周期は $4 pi times 0.160 approx 2.0$~s です。
    #kotae[$L = (1 \/ 2) m dot(s)^2 - m g s^2 \/ (8 R)$、$dot.double(s) = -g s \/ (4 R)$。\ 周期 $4 pi sqrt(R \/ g)$（2.0 s）、最下点まで $pi sqrt(R \/ g)$。$s_0$ が入っていないので、はなす場所によらない。]

    #strong[(3)]　振れの角を $theta$ とすると、円に沿った長さは（糸の長さ）×（角）で $s = 4 R theta$ です。おもりの高さは、最下点から測って $4 R (1 - cos theta)$ なので
    $ U(s) = 4 m g R (1 - cos s / (4 R)) $
    です。針金のビーズは $U(s) = m g s^2 \/ (8 R)$ でした。

    2つの場所で値を比べます。
    - $s = 2 R$：針金は $4 m g R \/ 8 = 0.50 m g R$、振り子は $4 (1 - 0.878) m g R approx 0.49 m g R$ です。
    - $s = 4 R$：針金は $16 m g R \/ 8 = 2 m g R$、振り子は $4 (1 - 0.540) m g R = 1.84 m g R$ です。
    どちらの $U$ も、$s$ の符号を変えても同じ値なので、左右対称の谷になります（図2）。底の近くでは $cos theta approx 1 - theta^2 \/ 2$ から、振り子の $U$ も $m g s^2 \/ (8 R)$ とほとんど重なります。底から離れるにつれて、振り子のほうが低くなります。
    #kotae[振り子は $U(s) = 4 m g R (1 - cos (s \/ 4 R))$。図2のとおり、底ではほとんど重なり、離れるほど振り子のほうが低い。]

    #zu([2], fig-us, [針金のビーズ（青）と、長さ $4 R$ のふつうの振り子（橙の破線）の $U(s)$。底の近くではほとんど重なり、$|s|$ が大きいところでは、振り子のほうが低く、傾きもゆるい。])

    #strong[(4)]　どちらも $T = (1 \/ 2) m dot(s)^2$ なので、運動方程式は $m dot.double(s) = -upright(d) U \/ upright(d) s$ で、$U$ のグラフの傾きが、底へ戻す力の大きさです。$s > 0$ では、それぞれ
    $ m g s / (4 R) quad "（針金のビーズ）", quad quad m g sin s / (4 R) quad "（振り子）" $
    です。針金の戻す力は、$s$ にちょうど比例します。はなす $s_0$ を2倍にすると、道のりも戻す力も2倍になるので、同じ時間で底に着きます。

    振り子の戻す力は、針金の力の $(sin u) \/ u$ 倍です（$u = s \/ (4 R)$）。この倍率は1より小さく、$u$ が大きいほど小さくなります。そこで $s_0$ を2倍にすると、道のりの半分のところ、4分の1のところ、と同じ割合の場所どうしで比べて、どこでも戻す力は2倍に届きません。

    道のりは2倍なのに力が2倍に足りないので、底に着くまでの時間がのびます。反対側へ上がるときも、戻ってくるときも同じ時間がかかるので、周期が長くなります。
    #kotae[振り子は、底から離れるほど $U$ の傾き（戻す力）が、$s$ に比例する値に足りなくなる。大きく振れるほど戻りが遅れ、周期が長くなる。]
  ]
  #verify(
    unit: [$g \/ (4 R)$ は（m/s²）÷ m で 1/s² なので、$omega$ は 1/s（rad/s）です。$m g s^2 \/ (8 R)$ は N × m² ÷ m = J で、エネルギーの単位です。],
    limit: [振れが小さいとき、長さ $4 R$ の振り子の周期は $2 pi sqrt(4 R \/ g) = 4 pi sqrt(R \/ g)$ で、針金の周期と一致します。2つの $U(s)$ が底で重なることと合います。],
    number: [針金の端 $s_0 = 4 R$ からはなしたときの、最下点での速さを比べます。(2) の動きでは $omega s_0 = 4 R sqrt(g \/ (4 R)) = 2 sqrt(g R)$ です。力学的エネルギー保存則では、高さ $2 R$ を下るので $sqrt(2 g times 2 R) = 2 sqrt(g R)$ となり、一致します。],
  )
  #pitfall[
    #slip([(1) の $T$ から $phi$ の方程式を作るとき、$cos^2 (phi \/ 2)$ を定数のように扱う。], [$T$ が $phi$ を含むので、$partial T \/ partial phi$ の項と、$cos^2 (phi \/ 2)$ の時間微分の項が要ります。落とすと、方程式は $dot.double(phi) = -(g \/ 4 R) sin phi \/ cos^2 (phi \/ 2)$ になります。], [$phi$ が小さいときは、正しい式とほとんど同じ動きになり、気づけません。$phi = pi \/ 2$（高さ $R$）からはなすと、最下点での速さが約 $1.67 sqrt(g R)$ になり、力学的エネルギー保存則の $sqrt(2 g R) approx 1.41 sqrt(g R)$ と合わないことで気づけます。])
    #slip([最下点までの時間を、周期の半分とする。], [周期は、$s_0$ から反対側の $-s_0$ まで行って戻る時間です。最下点までは、その4分の1です。], [$R = 0.25$~m で 1.0 s になります（本当は 0.50 s）。この時刻を動き $s = s_0 cos omega t$ に入れると $s = -s_0$ で、最下点ではなく反対側の端にいることになります。])
  ]
  #further[
    周期が振れ幅でどれだけのびるかは、$U(s)$ を次の次数まで展開するとわかります。長さ $ell$ の振り子では、振れ幅 $theta_0$（rad）のとき、周期はおよそ $1 + theta_0^2 \/ 16$ 倍です。振れ幅 30° なら約1.7%のびます。ふつうの振り子の糸の両側に、サイクロイドの形の板を置いて糸を巻きつかせると、おもりがサイクロイドを描き、周期が振れ幅によらなくなります。
  ]
]
