#import "/template/companion.typ": *

#solution([4], level: "hyojun", title: [らせんのすべり台で、速さは一定に近づく], aim: [加速度と力を「進む向き」と「それに直交する向き」に分け、曲がるために要る力が摩擦を通して速さを決めることを導くこと。], fuda: "4-2, 4-4, 4-5, 4-11", back: [第2節の直交する2つに分ける方法、第4節のベクトルの関数の微分、第5節の3次元の運動方程式、第11節の「仕事をしない力」と力学的エネルギー保存])[
  #plan[
    摩擦力の大きさは $abs(bold(N))$ で決まり、$bold(N)$ は「進む向きに直交する向きの運動方程式」で決まります。そこで、速度を（速さ）×（向きの単位ベクトル）と書いて微分し、加速度を、進む向きの部分と、それに直交する部分に分けます。力も同じように分けると、直交する部分から $bold(N)$ が、進む向きの部分から速さの変わり方が出ます。(3) では、速さの方程式を解かずに、右辺の符号だけを調べます。
  ]
  #solve[
    #strong[(1)]　$phi' = upright(d) phi \/ upright(d) t$ と書きます。位置を成分ごとに、合成関数の微分で微分すると
    $ bold(v) = R phi' (-sin phi, cos phi, -tan beta) $
    です。下っているあいだは $phi' > 0$ なので、速さは、かっこの中のベクトルの大きさに $R phi'$ をかけたものです。$1 + tan^2 beta = 1 \/ cos^2 beta$ を使うと
    $ v = R phi' sqrt(sin^2 phi + cos^2 phi + tan^2 beta) = R phi' sqrt(1 + tan^2 beta) = (R phi') / (cos beta) $
    です。進む向きの単位ベクトルは、$bold(v)$ を $v$ で割ったものです。
    $ hat(bold(v)) = (-cos beta sin phi, cos beta cos phi, -sin beta) $

    $bold(v) = v hat(bold(v))$ を、積の微分で時刻について微分します。
    $ bold(a) = (dif v) / (dif t) hat(bold(v)) + v (dif hat(bold(v))) / (dif t), quad (dif hat(bold(v))) / (dif t) = phi' cos beta (-cos phi, -sin phi, 0) $
    右の式のベクトル $hat(bold(p)) = (-cos phi, -sin phi, 0)$ は、人から軸へ向かう水平な単位ベクトルです。$phi' = v cos beta \/ R$ を入れると
    $ bold(a) = (dif v) / (dif t) hat(bold(v)) + (v^2 cos^2 beta) / R hat(bold(p)) $
    となります。$hat(bold(v)) dot hat(bold(p)) = cos beta (sin phi cos phi - cos phi sin phi) = 0$ なので、この2つの向きは直交しています。
    #kotae[$v = (R \/ cos beta) (upright(d) phi \/ upright(d) t)$。加速度は、進む向きの $upright(d) v \/ upright(d) t$ と、それに直交して軸へ向かう $v^2 cos^2 beta \/ R$ の和。]

    #strong[(2)]　重力 $bold(G) = (0, 0, -m g)$ も、進む向きと、それに直交する部分に分けます。進む向きの成分は $bold(G) dot hat(bold(v)) = m g sin beta$ です。残りの直交する部分を $bold(G)_perp$ とすると、三平方の定理から、大きさは
    $ abs(bold(G)_perp) = sqrt((m g)^2 - (m g sin beta)^2) = m g cos beta $
    です。運動方程式 $m bold(a) = bold(G) + bold(N) - mu abs(bold(N)) hat(bold(v))$ のうち、進む向きに直交する部分は
    $ m (v^2 cos^2 beta) / R hat(bold(p)) = bold(G)_perp + bold(N) quad "より" quad bold(N) = m (v^2 cos^2 beta) / R hat(bold(p)) - bold(G)_perp $
    です。この右辺の2つのベクトルが直交することを確かめます。$bold(G)$ は鉛直、$hat(bold(p))$ は水平なので $bold(G) dot hat(bold(p)) = 0$ です。(1) から $hat(bold(v)) dot hat(bold(p)) = 0$ なので、$bold(G)_perp = bold(G) - m g sin beta hat(bold(v))$ と $hat(bold(p))$ の内積も0です。直交する2つのベクトルの差の大きさは、三平方の定理から
    $ abs(bold(N)) = m sqrt((g cos beta)^2 + ((v^2 cos^2 beta) / R)^2) $
    です。進む向きの部分は、重力の成分から摩擦力を引いたものです。
    $ m (dif v) / (dif t) = m g sin beta - mu m sqrt((g cos beta)^2 + ((v^2 cos^2 beta) / R)^2) $
    #kotae[$bold(N)$ は、大きさ $m g cos beta$ と $m v^2 cos^2 beta \/ R$ の、直交する2つの部分の和。\ 進む向きは $m (dif v \/ upright(d) t) = m g sin beta - mu abs(bold(N))$。]

    #strong[(3)]　(2) の右辺を $m$ で割ったものを $f(v)$ とします。$v = 0$ では $f(0) = g (sin beta - mu cos beta)$ で、$tan beta > mu$ なら正です。$v$ が増えると根号の中が増えるので、$f(v)$ は減り続け、限りなく小さく（負に）なります。だから、$f(v) = 0$ となる速さ $v_infinity$ がちょうど1つあります。

    $v < v_infinity$ なら $upright(d) v \/ upright(d) t = f(v) > 0$ で速くなり、$v > v_infinity$ なら $f(v) < 0$ で遅くなります。どちらから始めても、速さは $v_infinity$ に近づきます。

    $f(v_infinity) = 0$ を、根号を片側に残して2乗すると
    $ ((g sin beta) / mu)^2 = (g cos beta)^2 + ((v_infinity^2 cos^2 beta) / R)^2 $
    です。$(g cos beta)^2$ を左辺に移し、$sin beta = cos beta tan beta$ を使ってくくります。
    $ ((v_infinity^2 cos^2 beta) / R)^2 = (g cos beta)^2 ((tan^2 beta) / mu^2 - 1) $
    両辺の正の平方根をとり、$R \/ cos^2 beta$ をかけると、求める速さが出ます。
    $ v_infinity^2 = (g R) / (cos beta) sqrt((tan^2 beta) / mu^2 - 1) $

    次に、数を入れます。$tan beta = 3 \/ 4$ の直角三角形は、辺の比が $3 : 4 : 5$ です。だから、$cos beta = 4 \/ 5$、$sin beta = 3 \/ 5$ です。また、$tan beta \/ mu$ は $0.75 \/ 0.45 = 5 \/ 3$ なので、根号の値は $sqrt(25 \/ 9 - 1) = 4 \/ 3$ です。したがって、速さは次の値に近づきます。
    $ v_infinity^2 = (9.8 times 3.0) / 0.80 times 4 / 3 = 49, quad v_infinity = 7.0 "m/s" $
    #kotae[$v_infinity = sqrt((g R \/ cos beta) sqrt(tan^2 beta \/ mu^2 - 1))$。数値では 7.0 m/s。]

    #strong[(4)]　まっすぐな斜面では曲がらないので、面が押す力は重力を支える $m g cos beta$ だけです。加速度は
    $ g (sin beta - mu cos beta) = 9.8 times (0.60 - 0.45 times 0.80) = 2.352 approx 2.4 space "m/s"^2 $
    で、速さによらず一定です。

    まっすぐな斜面では、面が押す力も摩擦力も、速さによりません。だから、いつまでも同じ割合で速くなります。らせんでは、進む向きを曲げ続けるために、管が人を軸のほうへ押さなければなりません。その力は $v^2$ に比例して大きくなり、摩擦力も大きくなります。摩擦力が、重力の進む向きの成分 $m g sin beta$ に追いつくと、それ以上は速くなりません。

    摩擦がなければ、管の力は $bold(N)$ だけです。$bold(N)$ は速度に直交するので仕事をせず、力学的エネルギーが保存されます。1周（$phi$ が $2 pi$ 増えるあいだ）で下がる高さ $h$ は
    $ h = 2 pi R tan beta = 2 times 3.14 times 3.0 times 0.75 approx 14.1 "m" $
    です。$(1 \/ 2) m v^2 = m g h$ から、速さが求まります。
    $ v = sqrt(2 g h) = sqrt(2 times 9.8 times 14.13) approx sqrt(277) approx 16.6 "m/s" $
    #kotae[まっすぐなら $2.4 space "m/s"^2$ のまま。らせんでは、曲げる力も摩擦力も速さとともに増える。\ 摩擦がなければ、1周で約 16.6 m/s。]
  ]
  #verify(
    unit: [$v^2 cos^2 beta \/ R$ の単位は (m/s)² を m で割った m/s² で、$g cos beta$ と同じです。だから、2乗して足せます。$g R$ の単位は m²/s² で、$v_infinity^2$ と合います。],
    limit: [$R$ をとても大きくすると、曲がり方がゆるくなり、$v^2 cos^2 beta \/ R$ は0に近づきます。(2) の式は、まっすぐな斜面の $m g sin beta - mu m g cos beta$ に戻り、$v_infinity$ は限りなく大きくなります。(4) の「まっすぐなら限りがない」と合います。],
    number: [$v = 7.0$~m/s を (2) に入れます。軸へ向かう加速度は $49 times 0.64 \/ 3.0 approx 10.5$、$g cos beta$ は $7.84$（どちらも m/s²）で、2乗の和の平方根は約 13.1 です。$mu$ をかけると約 $5.9 space "m/s"^2$ で、$g sin beta = 5.88 space "m/s"^2$ とつり合っています。],
  )
  #pitfall[
    - 軸へ向かう加速度を $v^2 \/ R$ と書く誤りです。円を描いているのは水平の動きだけなので、使う速さは水平成分 $v cos beta$ です。$cos^2 beta$ を落とすと、(3) の答えは 5.6 m/s になります。$beta$ が $90 degree$ に近いと、ほとんどまっすぐ下へ落ちるので、軸へ向かう加速度は0に近いはずです。$v^2 \/ R$ では、そうなりません。
    - $abs(bold(N))$ を、足し算で $m g cos beta + m v^2 cos^2 beta \/ R$ とする誤りです。2つの部分は直交しているので、大きさは2乗の和の平方根です。足し算にすると、(3) は約 4.9 m/s と小さく出ます。$v = 0$ では正しい式と同じ値になるので、気づけません。(2) で2つのベクトルの内積が0になることを確かめておくと、足し算ではないとわかります。
    - (4) の「摩擦がないとき」に、(2) の $bold(N)$ の仕事を数えようとする誤りです。$bold(N)$ は大きな力ですが、いつも速度に直交するので、仕事は0です。
  ]
  #further[
    (2) の式を数値で追うと、(3) のらせんでは、止まった状態から1周下っただけで約 6.9 m/s になります。摩擦がないときの 16.6 m/s とは大きく違い、2周目からは、ほとんど一定の速さです。このあいだ、減ったポテンシャルエネルギーは、ほとんどすべて熱になります。長いらせんのすべり台でも、出口の速さが大きくなりすぎないのは、このためです。
  ]
]
