#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：左 距離の変化は、û の向きの成分だけで決まる（1次まで）。右 1つの距離だけがずれたときの δr（発信機1をふくむ鉛直な断面、β = 30°）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let tens = (paint: c.sub, thickness: 0.6pt, dash: "dotted")
  // 左
  let A = (0, 0)
  let r = (3.3, 0.0)
  let q = (4.6, 1.4)
  line(A, r, stroke: st)
  line(A, q, stroke: st)
  arc((3.3 * calc.cos(-2deg), 3.3 * calc.sin(-2deg)), start: -2deg, stop: 28deg, radius: 3.3, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  let rq = calc.sqrt(4.6 * 4.6 + 1.4 * 1.4)
  arc((rq * calc.cos(-2deg), rq * calc.sin(-2deg)), start: -2deg, stop: 24deg, radius: rq, stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  arr(r, q, color: c.red, w: 1.4pt)
  line(r, (4.6, 0), stroke: (paint: c.green, thickness: 1.8pt))
  line((4.6, 0), q, stroke: tens)
  circle(A, radius: 0.09, fill: c.orange, stroke: none)
  circle(r, radius: 0.08, fill: c.blue, stroke: none)
  content((0, -0.16), anchor: "north", lab(size: 8pt, fill: c.orange)[発信機 $i$])
  content((1.75, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$ell_i$])
  content((3.98, 0.52), anchor: "west", lab(fill: c.red)[$delta bold(r)$])
  content((3.95, -0.16), anchor: "north", lab(size: 8pt, fill: c.green)[$hat(bold(u))_i dot delta bold(r)$])
  content((1.75, 0.62), anchor: "south", lab(size: 8pt, fill: c.orange)[$ell_i + epsilon_i$])
  // 右：断面（発信機1は左上）。1 m = 0.62 cm
  let O = (8.6, 1.55)
  let k = 0.62
  let P(x, z) = (O.at(0) - x * k, O.at(1) + z * k)
  line((O.at(0) - 2.1, O.at(1)), (O.at(0) + 2.1, O.at(1)), stroke: st)
  line((O.at(0), O.at(1) - 1.7), (O.at(0), O.at(1) + 0.9), stroke: st)
  content((O.at(0), O.at(1) + 0.95), anchor: "south", lab(size: 8pt, fill: c.sub)[鉛直])
  line(O, (O.at(0) - 2.0 * calc.cos(30deg), O.at(1) + 2.0 * calc.sin(30deg)), stroke: (paint: c.orange, thickness: 0.8pt))
  content((O.at(0) - 2.0 * calc.cos(30deg), O.at(1) + 2.0 * calc.sin(30deg) + 0.05), anchor: "south", lab(size: 8pt, fill: c.orange)[発信機1の向き])
  arr(O, P(-2.309, -2.0), color: c.red, w: 1.4pt)
  line(P(-2.309, -2.0), P(-2.309, 0), stroke: tens)
  line(P(-2.309, -2.0), P(0, -2.0), stroke: tens)
  content((O.at(0) + 2.309 * k / 2, O.at(1) + 0.08), anchor: "south", lab(size: 8pt)[$2.3$~m])
  content((O.at(0) - 0.08, O.at(1) - 1.0 * k), anchor: "east", lab(size: 8pt)[$2.0$~m])
  content((O.at(0) + 2.309 * k + 0.08, O.at(1) - 2.0 * k), anchor: "west", lab(fill: c.red)[$delta bold(r)$])
  circle(O, radius: 0.08, fill: c.blue, stroke: none)
})

#solution([4], level: "hatten", title: [3つの距離から、場所を決める], aim: [距離の勾配が単位ベクトルであることを使って、場所のずれを内積の条件3本に直し、外積でまとめて解くこと。発信機の並び方のよしあしを、スカラー三重積の大きさで読むこと。], fuda: "4-1, 4-3, 4-7, 4-8", back: [第8節の、原点からの距離の勾配、第7節の多変数の1次の近似、第3節の外積の直交とスカラー三重積、第1節の単位ベクトル])[
  #plan[
    「距離」を場所の関数とみると、その勾配は、発信機から遠ざかる向きの単位ベクトルです。1次の近似で、距離のずれは $hat(bold(u))_i$ と $delta bold(r)$ の内積になります。

    3つの距離から、内積の条件が3本できます。成分に分けて連立方程式を解くかわりに、「2つの $hat(bold(u))$ に直交するベクトル」を外積で作ると、条件が1本ずつに分かれます。

    (3) では、見る向きの単位ベクトルを成分で書いて、(2) の式に入れます。並び方が $120 degree$ 回しても変わらないことを使うと、計算は1つ分で済みます。
  ]
  #solve[
    #strong[(1)]　場所 $bold(r)$ の関数として、距離 $ell_i = abs(bold(r) - bold(a)_i)$ を考えます。原点からの距離の勾配は、原点から遠ざかる向きの単位ベクトル $bold(r) \/ r$ でした。原点を $bold(a)_i$ に移して考えると、同じ計算で
    $ nabla ell_i = (bold(r) - bold(a)_i) / ell_i = hat(bold(u))_i $
    です。場所が $delta bold(r)$ だけ動いたときの距離の変化は、多変数の1次の近似から、勾配と動いた量の内積です。はかった距離を満たす場所では、変化がちょうど $epsilon_i$ なので
    $ epsilon_i approx hat(bold(u))_i dot delta bold(r) $
    です。1次までの近似では、$hat(bold(u))_i$ と直交する向きに動いても、距離は変わりません（図2の左）。

    捨てた部分を調べます。式を短くするため、番号 $i$ を省いて、$p = hat(bold(u)) dot delta bold(r)$、$d = abs(delta bold(r))$ とおきます。発信機から新しい場所への矢印は $bold(r) + delta bold(r) - bold(a) = ell hat(bold(u)) + delta bold(r)$ なので、はかった距離の2乗は、次のように書けます。
    $ (ell + epsilon)^2 = abs(ell hat(bold(u)) + delta bold(r))^2 = ell^2 + 2 ell p + d^2 $

    下からおさえます。$p$ は $delta bold(r)$ の1つの向きの成分なので、$d^2 >= p^2$ です。したがって $(ell + epsilon)^2 >= (ell + p)^2$ です。$ell + p$ も $ell + epsilon$ も正なので、$epsilon >= p$ です。

    上からおさえます。$ell$ と、残りの $p + d^2 \/ (2 ell)$ の和とみて2乗を展開し、最後の2乗の項を捨てると
    $ (ell + p + d^2 / (2 ell))^2 = ell^2 + 2 ell p + d^2 + (p + d^2 / (2 ell))^2 >= (ell + epsilon)^2 $
    です。左辺のかっこの中は正なので、$epsilon <= p + d^2 \/ (2 ell)$ です。2つを合わせると、次の不等式になります。
    $ 0 <= epsilon_i - hat(bold(u))_i dot delta bold(r) <= abs(delta bold(r))^2 / (2 ell_i) $

    数値では $10^2 \/ (2 times 2.0 times 10^7) = 2.5 times 10^(-6)$~m です。10 m のずれに対して、ずっと小さく、捨ててかまいません。

    #kotae[$epsilon_i approx hat(bold(u))_i dot delta bold(r)$。捨てた部分は0以上 $abs(delta bold(r))^2 \/ (2 ell_i)$ 以下で、数値では $2.5 times 10^(-6)$~m 以下。]

    #strong[(2)]　3本の条件は $hat(bold(u))_1 dot delta bold(r) = epsilon_1$、$hat(bold(u))_2 dot delta bold(r) = epsilon_2$、$hat(bold(u))_3 dot delta bold(r) = epsilon_3$ です。1本目の左辺だけを変えるベクトルを探します。外積 $hat(bold(u))_2 times hat(bold(u))_3$ は、$hat(bold(u))_2$ とも $hat(bold(u))_3$ とも直交するので、2本目と3本目の左辺には何も足しません。ほかの2つも同じように作って、$c_1$、$c_2$、$c_3$ を数として
    $ delta bold(r) = c_1 (hat(bold(u))_2 times hat(bold(u))_3) + c_2 (hat(bold(u))_3 times hat(bold(u))_1) + c_3 (hat(bold(u))_1 times hat(bold(u))_2) $
    と置いてみます。

    $hat(bold(u))_1$ との内積をとると、2つ目と3つ目の外積は $hat(bold(u))_1$ と直交するので消えます。残るのは $c_1 D$ で、$D$ は次のスカラー三重積です。
    $ D = hat(bold(u))_1 dot (hat(bold(u))_2 times hat(bold(u))_3) $
    スカラー三重積は、3つのベクトルを順にまわしても変わらないので、$hat(bold(u))_2$、$hat(bold(u))_3$ との内積も $c_2 D$、$c_3 D$ です。したがって、$D != 0$ なら $c_i = epsilon_i \/ D$ とすればよく、答えは次の形になります。
    $ delta bold(r) = (epsilon_1 (hat(bold(u))_2 times hat(bold(u))_3) + epsilon_2 (hat(bold(u))_3 times hat(bold(u))_1) + epsilon_3 (hat(bold(u))_1 times hat(bold(u))_2)) / D $

    これ以外に答えはありません。もし別の答えがあれば、2つの答えの差 $bold(w)$ は、$hat(bold(u))_1$、$hat(bold(u))_2$、$hat(bold(u))_3$ のどれとの内積も0です。$bold(w)$ は $hat(bold(u))_2$ と $hat(bold(u))_3$ に直交するので $hat(bold(u))_2 times hat(bold(u))_3$ の定数倍です。それと $hat(bold(u))_1$ との内積は、その定数と $D$ の積です。これが0で $D != 0$ なので、定数は0、つまり $bold(w) = bold(0)$ です。

    $D$ の大きさは、3つの $hat(bold(u))_i$ を3辺とする平行六面体の体積です。$D = 0$ は、平行六面体がつぶれて、3つの $hat(bold(u))_i$ が1つの平面に平行になることを表します。たとえば、受信機と3つの発信機が、すべて同じ水平な面の上にあるときです。このとき、鉛直な向きに少し動いても、1次までの近似では、どの距離も変わりません。だから、3つの距離をはかっても、鉛直の位置が決まらないのです。

    #kotae[$delta bold(r) = {epsilon_1 (hat(bold(u))_2 times hat(bold(u))_3) + epsilon_2 (hat(bold(u))_3 times hat(bold(u))_1) + epsilon_3 (hat(bold(u))_1 times hat(bold(u))_2)} \/ D$。\ 決まるのは $D = hat(bold(u))_1 dot (hat(bold(u))_2 times hat(bold(u))_3) != 0$ のとき。受信機と3つの発信機が同じ平面の上にあると、その平面に垂直な向きの位置が決まらない。]

    #strong[(3)]　受信機を原点とし、鉛直上向きに $z$ 軸を、発信機1の水平の向きに $x$ 軸をとります。$c = cos beta$、$s = sin beta$ と書くと、発信機を見る向きは $(c, 0, s)$、$(-c \/ 2, sqrt(3) c \/ 2, s)$、$(-c \/ 2, -sqrt(3) c \/ 2, s)$ です。$hat(bold(u))_i$ は発信機から受信機へ向かうので、これらの逆向きです。
    $ hat(bold(u))_1 = (-c, 0, -s), quad hat(bold(u))_2 = (c / 2, -(sqrt(3) c) / 2, -s), quad hat(bold(u))_3 = (c / 2, (sqrt(3) c) / 2, -s) $
    外積と三重積を、成分で計算します。
    $ hat(bold(u))_2 times hat(bold(u))_3 = (sqrt(3) c s, quad 0, quad (sqrt(3) c^2) / 2), quad D = -sqrt(3) c^2 s - (sqrt(3) c^2 s) / 2 = -(3 sqrt(3)) / 2 c^2 s $

    #strong[1つの距離だけがずれたとき]は、ずれたものを発信機1とします。$epsilon_1 = epsilon$、$epsilon_2 = epsilon_3 = 0$ なので
    $ delta bold(r) = epsilon / D (sqrt(3) c s, 0, (sqrt(3) c^2) / 2) = epsilon (-2 / (3 cos beta), quad 0, quad -1 / (3 sin beta)) $
    です。水平には発信機1から遠ざかる向きに、鉛直には下向きにずれます。

    #strong[3つとも同じだけずれたとき]は、$delta bold(r)$ の式が $epsilon_i$ について1次なので、1つずつずれたときの答えを足します。3つの答えは、互いに、鉛直な軸のまわりに $120 degree$ ずつ回したものです。水平の部分は、$120 degree$ ずつ離れた同じ長さの3つの矢印なので、足すと0になります。鉛直の部分は3倍になり
    $ delta bold(r) = (0, quad 0, quad -epsilon / (sin beta)) $
    です。距離が長くはかられると、場所は発信機から遠ざかる向き、つまり真下へずれます。

    時計が進んでいると、電波が届くまでの時間が、その分だけ長くはかられます。距離のずれは、光の速さをかけて
    $ epsilon = 3.0 times 10^8 times 1.0 times 10^(-8) = 3.0 "m" $
    です。$beta = 30 degree$ では、場所は真下へ $3.0 \/ 0.5 = 6.0$~m ずれます。

    最後に、1つの距離だけがずれたときの大きさを、いちばん小さくします。$S = sin^2 beta$ とおくと、$cos^2 beta = 1 - S$ なので
    $ abs(delta bold(r))^2 = epsilon^2 (4 / (9 (1 - S)) + 1 / (9 S)) $
    です。かっこの中を $S$ で微分すると
    $ 1 / 9 (4 / (1 - S)^2 - 1 / S^2) $
    です。0になるのは、$0 < S < 1$ では $2 S = 1 - S$、つまり $S = 1 \/ 3$ のときだけです。それより $S$ が小さいと負、大きいと正なので、ここで最小になります。値は $4 \/ 6 + 1 \/ 3 = 1$ で、$abs(delta bold(r)) = epsilon$ です。

    このとき $tan^2 beta = S \/ \(1 - S\) = 1 \/ 2$ です。3つの $hat(bold(u))_i$ のうち、たとえば2つの内積は
    $ hat(bold(u))_1 dot hat(bold(u))_2 = -c^2 / 2 + s^2 = -1 / 3 + 1 / 3 = 0 $
    で、ほかの組も、並び方の対称さから同じです。3つの向きは互いに直交しています。1つの距離だけをのばすには、その向きにだけまっすぐ動けばよいので、むだがありません。

    #zu([2], fig2, [左：距離 $ell_i$ の変化は、1次までの近似では、$delta bold(r)$ の $hat(bold(u))_i$ の向きの成分だけ（緑）。2つの破線の弧は、発信機からの距離が等しい点。右：$beta = 30 degree$ で、発信機1の距離だけが 3.0 m 長くはかられたときの場所のずれ（真横から見た図）。])

    #kotae[3つとも $epsilon$ なら、真下へ $epsilon \/ sin beta$（$beta = 30 degree$、$epsilon = 3.0$~m で 6.0 m）。1つだけなら、その発信機から水平に遠ざかる向きへ $2 epsilon \/ \(3 cos beta\)$、下へ $epsilon \/ \(3 sin beta\)$。\ いちばん小さくなるのは $tan beta = 1 \/ sqrt(2)$ のときで、3つの $hat(bold(u))_i$ は互いに直交する。]
  ]
  #verify(
    unit: [$hat(bold(u))_i$ は長さを長さで割ったもので、単位がありません。だから $D$ にも単位がなく、$delta bold(r)$ は $epsilon_i$ と同じ m です。(1) の $abs(delta bold(r))^2 \/ (2 ell_i)$ も m² ÷ m = m です。],
    limit: [$beta -> 0$（どれも地平線の近く）では、鉛直のずれ $epsilon \/ \(3 sin beta\)$ が限りなく大きくなり、$beta -> 90 degree$（どれも真上）では、水平のずれ $2 epsilon \/ \(3 cos beta\)$ が限りなく大きくなります。どちらでも $D = -(3 sqrt(3) \/ 2) cos^2 beta sin beta$ は0に近づき、(2) の「決まらない」場合につながります。],
    number: [$beta = 30 degree$、$epsilon = 3.0$~m で1つだけがずれるときは、$delta bold(r) approx (-2.31, 0, -2.0)$~m です。もとの条件に戻すと
      $ hat(bold(u))_1 dot delta bold(r) &approx 0.866 times 2.31 + 0.5 times 2.0 approx 3.0 "m" \
        hat(bold(u))_2 dot delta bold(r) &approx -0.433 times 2.31 + 0.5 times 2.0 approx 0 "m" $
      です。$hat(bold(u))_3$ も $hat(bold(u))_2$ と同じ値なので、3本とも満たしています。],
  )
  #pitfall[
    - $hat(bold(u))_i$ の向きを、受信機から発信機への向きとする誤り：$delta bold(r)$ の符号がすべて逆になり、(3) では真上へ 6.0 m ずれる答えになります。距離が長くはかられたのに発信機へ近づいていることで気づけます。
    - 場所のずれを $epsilon_1 hat(bold(u))_1 + epsilon_2 hat(bold(u))_2 + epsilon_3 hat(bold(u))_3$ とする誤り：$beta = 30 degree$ で3つとも 3.0 m なら、真下へ 4.5 m になります。$hat(bold(u))_1$ との内積が 2.25 m で、3.0 m に戻らないことで気づけます。3つの向きが互いに直交するときだけは、この式でも正しい答えになります。
    - 距離のずれと場所のずれを同じ大きさ（$epsilon_i approx abs(delta bold(r))$）とする誤り：(3) で、真下へ 3.0 m という答えになります。真下へ 3.0 m 動いても、斜めの向きの距離は $3.0 times sin 30 degree = 1.5$~m しかのびないことで気づけます。
  ]
  #further[
    本物の衛星を使った測位では、受信機の時計のずれも未知の数として、いっしょに求めます。未知の数が場所の3つと合わせて4つになるので、衛星も4つ以上使います。衛星の時計そのものの進み方のずれは、第48巻第9節「衛星の時計」で扱います。
  ]
]
