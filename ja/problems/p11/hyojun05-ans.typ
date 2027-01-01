#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：左＝b/Z と、高さの比 r・受けとる割合 1−r²。右＝はね返った山（b = 0、b = Z、b ≫ Z）
#let fig-absorb = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 1.12
  let sy = 1.35
  line((-0.1, 0), (5.35 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.05 * sy), (0, 1.3 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.4 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$b \/ Z$])
  for k in (1, 2, 3, 4, 5) {
    line((k * sx, -0.05), (k * sx, 0.05), stroke: st)
    content((k * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for (k, l) in ((1, [$1$]), (-1, [$-1$])) {
    line((-0.05, k * sy), (0.05, k * sy), stroke: st)
    content((-0.1, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, l))
  }
  content((-0.1, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[$0$])
  line((sx, 0), (sx, sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  curve(q => (q * sx, sy * 4 * q / ((1 + q) * (1 + q))), 0, 5.1, n: 160, stroke: (paint: c.orange, thickness: 1.2pt))
  curve(q => (q * sx, sy * (1 - q) / (1 + q)), 0, 5.1, n: 160, stroke: (paint: c.blue, thickness: 1.1pt, dash: "dashed"))
  circle((sx, sy), radius: 0.06, fill: c.orange, stroke: none)
  circle((sx, 0), radius: 0.06, fill: c.blue, stroke: none)
  content((1.5 * sx, sy + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.orange)[受けとる割合 $1 - r^2$])
  content((2.6 * sx, -0.78 * sy), anchor: "north-west", lab(size: 8pt, fill: c.blue)[高さの比 $r$])
  // 右：はね返った山
  let ox = 8.0
  let F(X) = 0.62 * calc.exp(-calc.pow((X - 2.0) / 0.42, 2))
  for (j, (r, l)) in ((1, [$b = 0$]), (0, [$b = Z$]), (-1, [$b -> infinity$])).enumerate() {
    let y0 = 1.05 - 1.2 * j
    curve(X => (ox + X, y0 + r * F(X)), 0.3, 3.7, n: 120, stroke: (paint: c.blue, thickness: 1.1pt))
    line((ox + 3.7, y0 - 0.3), (ox + 3.7, y0 + 0.3), stroke: (paint: c.sub, thickness: 1.3pt))
    circle((ox + 3.7, y0), radius: 0.08, fill: white, stroke: (paint: c.red, thickness: 1.2pt))
    content((ox + 0.18, y0), anchor: "east", lab(size: 8pt, l))
    if r != 0 { arr((ox + 1.3, y0 + r * 0.42), (ox + 0.75, y0 + r * 0.42), color: c.blue, w: 0.8pt, s: 0.45) }
  }
})

#solution([5], level: "hyojun", title: [波を吸いこむ端], aim: [端にはたらく力から、どんな形の山にも使える反射の割合を求めること。インピーダンスを「波が感じる抵抗の係数」と読み、エネルギーのゆくえを計算で確かめること。], fuda: "11-7, 11-8, 3-3", back: [第7節の進行波のエネルギー、第8節の波のインピーダンスと端の反射、第3巻第3節の速さに比例する抵抗力])[
  #plan[
    輪には質量がないので、弦の張力の成分と抵抗力は、いつもつり合います。この条件に、右へ進む波と左へ進む波の和（ダランベールの解）を入れると、左へ進む波の傾きが、右へ進む波の傾きで決まります。正弦波に分けなくても、形 $f$ のまま解けます。(2) は、端の点の速度を求めてから、仕事率を積分します。
  ]
  #solve[
    #strong[(1)]　輪には、2つの力がはたらきます。1つは弦が引く力で、弦に垂直な成分は、傾きが小さいとき $-S partial u \/ partial x$ です（弦は輪の左にあるので、弦が右上がりなら、輪は下へ引かれます）。もう1つは、抵抗力 $-b partial u \/ partial t$ です。輪の質量は0なので、この2つの和は、すべての時刻で0です。
    $ -S (partial u) / (partial x) - b (partial u) / (partial t) = 0 quad (x = 0) $

    弦の動きを、来る山と、左へ進む波 $g(x + v t)$ の和とします。「′」を、$f$、$g$ をその1つの変数で微分する印とすると、$x = 0$ では次のようになります。
    $ (partial u) / (partial x) = f'(-v t) + g'(v t), quad (partial u) / (partial t) = -v f'(-v t) + v g'(v t) $

    端の条件に入れて、両辺を $v$ で割ります。$S \/ v = Z$ なので
    $ -Z [f'(-v t) + g'(v t)] - b [-f'(-v t) + g'(v t)] = 0 $
    です。$f'$ の項と $g'$ の項に分けて、次のようにまとめます。
    $ (Z + b) g'(v t) = -(Z - b) f'(-v t), quad "つまり" quad g'(v t) = -r f'(-v t) $

    $s = v t$ と書くと、$g'(s) = -r f'(-s)$ です。$f(-s)$ を $s$ で微分すると $-f'(-s)$ なので、右辺は $r f(-s)$ の微分です。したがって $g(s) = r f(-s) + C$（$C$ は定数）です。山が着く前には、端の近くで $f$ も $g$ も0なので、$C = 0$ です。左へ進む波は $g(x + v t) = r f(-x - v t)$ となります。

    途中で $f$ の形を決めていないので、どんな形の山でも、形を左右に裏返して高さを $r$ 倍にした波がはね返ります。
    #kotae[端の条件は $-S partial u \/ partial x = b partial u \/ partial t$。これから $g'(v t) = -r f'(-v t)$ が出て、はね返る波は $r f(-x - v t)$、$r = (Z - b) \/ (Z + b)$。]

    #strong[(2)]　端の点の速度を求めます。(1) の式に $g' = -r f'$ を入れると
    $ (partial u) / (partial t) = -v (1 + r) f'(-v t), quad 1 + r = (2 Z) / (Z + b) $
    です。端が受けとるエネルギーは、$b (partial u \/ partial t)^2$ をすべての時刻について積分したものです。$s = -v t$ と置きかえると、$dif t$ は $dif s \/ v$ になります（積分の向きも逆になるので、符号は正のままです）。
    $ integral_(-infinity)^infinity b v^2 (1 + r)^2 [f'(-v t)]^2 dif t = b v (1 + r)^2 J, quad J = integral_(-infinity)^infinity [f'(s)]^2 dif s $

    一方、右へ進む山 $f(x - v t)$ では、点の速度は $-v f'$、傾きは $f'$ です。エネルギー密度は、運動エネルギーとポテンシャルエネルギーの和です。線密度を $rho$ とすると $rho v^2 = S$ なので、2つは等しくなり
    $ 1 / 2 rho v^2 f'^2 + 1 / 2 S f'^2 = S f'^2 $
    です。山が運んできたエネルギーは、これを山の全体で積分した $S J = Z v J$ です。割り算をすると、$v$ と $J$ が消えます。
    $ (b v (1 + r)^2 J) / (Z v J) = b / Z dot (4 Z^2) / (Z + b)^2 = (4 Z b) / (Z + b)^2 $

    $1 - r^2$ と比べます。
    $ 1 - r^2 = ((Z + b)^2 - (Z - b)^2) / (Z + b)^2 = (4 Z b) / (Z + b)^2 $
    で、一致します。はね返る山が運び去るエネルギーは、来た山の $r^2$ 倍です。残りが、ちょうど端で受けとられています（油の中で熱になります）。
    #kotae[$4 Z b \/ (Z + b)^2$ 倍で、$1 - r^2$ と等しい。]

    #strong[(3)]　受けとる仕事率は、（抵抗力の大きさ $b |partial u \/ partial t|$）×（輪の速さ）です。
    - $b = 0$ では、輪は大きく動きますが、力が0なので、仕事率は0です。$r = 1$ の自由端です。
    - $b -> infinity$ では、輪が動けず、速さが0に近づきます。力は $2 Z v |f'|$ という限られた大きさなので、仕事率はやはり0に近づきます。$r = -1$ の固定端です。
    エネルギーを受けとるには、力と動きの両方が要るのです。

    右にも同じ弦が続いていて、右へ進む波だけがあるとします。インピーダンスの定義から、左の部分が右の部分を押す力は $Z partial u \/ partial t$ です。その反作用として、右の弦は、左の弦の端を $-Z partial u \/ partial t$ の力で引きます。これは、係数が $Z$ の抵抗力と同じ形です。

    つまり、$b = Z$ の輪がついた弦の端は、同じ弦がどこまでも続いている場合と、まったく同じ力を受けます。左の弦から見ると区別がつかないので、つなぎ目がないときと同じように、何もはね返りません（図2）。
    #zu([2], fig-absorb, [左：$b \/ Z$ と、はね返る高さの比 $r$（破線）、受けとるエネルギーの割合 $1 - r^2$（実線）。右：はね返ったあとの山。$b = Z$ では何も残らない。])

    #kotae[$b = 0$ では力が0、$b -> infinity$ では動きが0なので、仕事率が0になる。$b = Z$ では、端が、続きの弦から受けるのと同じ力 $-Z partial u \/ partial t$ を受けるので、反射が起こらない。]

    #strong[(4)]　条件は $-0.1 <= r <= 0.1$ です。$b$ が大きいほど $r$ は小さくなるので、両端の値になる $b$ を求めます。$r = (Z - b) \/ (Z + b)$ を $b$ について解くと、$r (Z + b) = Z - b$ から
    $ b = Z (1 - r) / (1 + r) $
    です。$r = 0.1$ と $r = -0.1$ を入れます。
    $ 0.20 times 0.9 / 1.1 approx 0.164 "kg/s", quad 0.20 times 1.1 / 0.9 approx 0.244 "kg/s" $
    はね返るエネルギーは、来たエネルギーの $r^2 <= 0.01$ 倍なので、99%以上が受けとられます。
    #kotae[$b$ は約 0.164 kg/s から約 0.244 kg/s まで。少なくとも 99%。]
  ]
  #verify(
    unit: [$Z = S \/ v$ の単位は N を m/s で割った kg/s で、$b$ と同じです。だから $Z$ と $b$ を足したり引いたりでき、$r$ には単位がありません。],
    limit: [$b = 0$ で $r = 1$（自由端）、$b -> infinity$ で $r = -1$（固定端）となり、軽い輪の端と、動かない端の結果に戻ります。],
    number: [$b = Z \/ 2$ では $r = 1 \/ 3$ で、受けとる割合は $8 \/ 9$ です。$b = 2 Z$ では $r = -1 \/ 3$ で、割合は同じ $8 \/ 9$ です。インピーダンスが2倍の弦につないだときの反射率 $1 \/ 9$、透過率 $8 \/ 9$ と一致します。],
  )
  #pitfall[
    #slip([輪の速度を、来る山だけから $-v f'(-v t)$ とする], [端では、来る山とはね返る波が重なっています。速度は両方の和で、$1 + r$ 倍になります。], [受けとる割合が $b \/ Z$ となり、$b = 2 Z$ では来たエネルギーの2倍を受けとることになります。$b = Z$ では正しい値と同じ1になるので、気づけません。])
    #slip([抵抗が大きいほど、よく吸いこむとする], [抵抗が大きすぎると、輪がほとんど動かず、固定端に近づきます。], [$b = 9 Z$ なら、$r = -0.8$ で、受けとるのは 36%だけです。図2の実線は $b = Z$ で最大になり、その先で下がります。])
  ]
  #further[
    $b = Z$ なら、山の幅や振動数によらず反射が消えます。これは、輪の質量を0としたからです。輪に質量があると、振動数の高い波ほど輪が動きにくくなり、その分だけはね返りが残ります。電気の信号を送るケーブルの端に、決まった大きさの抵抗をつけて反射を防ぐのも、同じ考え方です。
  ]
]
