#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：u1、u2 = u3 のグラフ。横は ωt、縦は u/(v0/ω)。u1 = τ/3 + (2/3)sin τ、u2 = τ/3 − (1/3)sin τ。破線は3つの平均 τ/3
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.62
  let sy = 0.72
  let st = (paint: c.sub, thickness: 0.5pt)
  let pp = calc.pi
  // おもり1が逆向きに動く時間（2π/3 < ωt < 4π/3 と、その1周期あと）
  for k in (0, 1) {
    rect(((2 / 3 + 2 * k) * pp * sx, 0), ((4 / 3 + 2 * k) * pp * sx, 4.6 * sy), fill: c.orange-l, stroke: none)
  }
  line((-0.2, 0), (4.35 * pp * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 5.0 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.35 * pp * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$omega t$])
  content((0, 5.0 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[ずれ])
  for (k, tx) in ((1, [$180 degree$]), (2, [$360 degree$]), (3, [$540 degree$]), (4, [$720 degree$])) {
    line((k * pp * sx, -0.06), (k * pp * sx, 0.06), stroke: st)
    content((k * pp * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
  }
  let one = 2 * pp / 3 * sy
  line((-0.06, one), (0.06, one), stroke: st)
  content((-0.12, one), anchor: "east", lab(size: 8pt, fill: c.sub)[$2 pi v_0 \/ (3 omega)$])
  line((0, 0), (4 * pp * sx, 4 * pp / 3 * sy), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  curve(t => (t * sx, (t / 3 + 2 / 3 * calc.sin(t)) * sy), 0, 4 * pp, n: 160, stroke: (paint: c.blue, thickness: 1.4pt))
  curve(t => (t * sx, (t / 3 - 1 / 3 * calc.sin(t)) * sy), 0, 4 * pp, n: 160, stroke: (paint: c.red, thickness: 1.2pt))
  content((0.62 * pp * sx - 0.2, 1.42 * sy), anchor: "south-east", lab(size: 8.5pt, fill: c.blue)[$u_1$])
  content((1.36 * pp * sx, 1.95 * sy), anchor: "south-east", lab(size: 8.5pt, fill: c.red)[$u_2 = u_3$])
})

// 図3：左 (q1, q2) の円運動。山が 1、2、3 に来る時刻の位置に番号。右 cos(2πx/L) と cos(4πx/L)。3点 0、L/3、2L/3 で値が同じ
#let fig3 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let r = 1.15
  let P(a, l) = (l * calc.cos(a), l * calc.sin(a))
  line((-r - 0.35, 0), (r + 0.55, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -r - 0.35), (0, r + 0.5), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((r + 0.5, 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$q_1$])
  content((0, r + 0.55), anchor: "south", lab(size: 8pt, fill: c.sub)[$q_2$])
  circle((0, 0), radius: r, stroke: (paint: c.blue, thickness: 1.1pt))
  arc((0, 0), start: 35deg, stop: 80deg, radius: r + 0.17, anchor: "origin", stroke: (paint: c.red, thickness: 1pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
  for (i, a) in (0deg, 120deg, 240deg).enumerate() {
    circle(P(a, r), radius: 0.06, fill: c.blue, stroke: none)
  }
  content((r + 0.06, -0.16), anchor: "north-west", lab(size: 8pt)[$u_1$ が山])
  content((-0.5 * r - 0.1, 0.87 * r + 0.05), anchor: "south-east", lab(size: 8pt)[$u_2$ が山])
  content((-0.5 * r - 0.1, -0.87 * r - 0.05), anchor: "north-east", lab(size: 8pt)[$u_3$ が山])
  // 右
  let ox = 4.6
  let W = 4.6
  let h = 0.95
  line((ox - 0.15, 0), (ox + W + 0.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, -h - 0.3), (ox, h + 0.45), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + W + 0.46, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  curve(x => (ox + W * x, h * calc.cos(2 * calc.pi * x)), 0, 1, stroke: (paint: c.blue, thickness: 1.2pt))
  curve(x => (ox + W * x, h * calc.cos(4 * calc.pi * x)), 0, 1, n: 140, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  for (x, y) in ((0, 1), (1 / 3, -0.5), (2 / 3, -0.5)) {
    line((ox + W * x, 0), (ox + W * x, h * y), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    circle((ox + W * x, h * y), radius: 0.07, fill: c.red, stroke: none)
  }
  content((ox + W / 3, 0.07), anchor: "south", box(fill: white, inset: 0.8pt, lab(size: 8pt, fill: c.sub)[$L \/ 3$]))
  content((ox + W * 2 / 3, 0.07), anchor: "south", box(fill: white, inset: 0.8pt, lab(size: 8pt, fill: c.sub)[$2 L \/ 3$]))
  line((ox + W, -0.06), (ox + W, 0.06), stroke: st)
  content((ox + W + 0.05, -0.08), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$L$])
  content((ox + 0.5 * W, h + 0.1), anchor: "south", lab(size: 8pt, fill: c.orange)[$cos(4 pi x \/ L)$])
  content((ox + 0.5 * W, -h - 0.1), anchor: "north", lab(size: 8pt, fill: c.blue)[$cos(2 pi x \/ L)$])
})

#solution([1], level: "sogo", title: [輪につながれた3つのおもり], aim: [1つの行列 $K$ を、連立方程式の係数・階数・正規直交基底・複素数の基底という違う見方で調べ、どれも「うまい基底を選ぶと、運動がばらばらになる」ことに結びつけること。], fuda: "8", back: [第1・6節の掃き出し法と階数、第7節のグラム-シュミットの直交化、第8節の「基底を取りかえて振動をばらばらにする」、第9節のユニタリ行列、第10節の関数の内積])[
  #plan[
    $K$ には、2つの特別な向きの組があります。3つがそろってずれる $(1, 1, 1)$ の向きでは、ばねは伸びず、力は出ません。和が0のずれには、$K$ をかけても向きが変わらず、3倍になるだけです。この2つを (2)〜(4) で確かめると、あとは、それぞれの向きの成分を別々に追うだけになります。

    (5) は、はじめの速度を $bold(e)_0$、$bold(e)_1$、$bold(e)_2$ の成分に分け、成分ごとに解いてからもとに戻します。(7)(8) は、和が0の組の中で、別の（複素数の）基底を選び直す話です。(9) では、同じ形が、輪の上の関数にも現れます。
  ]
  #solve[
    #strong[(1)]　おもり1には、2とつながるばねと、3とつながるばねの力がはたらきます。1と2のあいだのばねの伸びは $u_2 - u_1$ で、伸びていれば1を正の向きに引きます。3と1のあいだのばねの伸びは $u_1 - u_3$ で、伸びていれば1を負の向きに引きます。
    $ m u''_1 = k (u_2 - u_1) - k (u_1 - u_3) = -k (2 u_1 - u_2 - u_3) $
    どのおもりも、両どなりのおもりと同じばねでつながれているので、番号を順にずらせば
    $ m u''_2 = -k (-u_1 + 2 u_2 - u_3), quad m u''_3 = -k (-u_1 - u_2 + 2 u_3) $
    です。右辺のかっこの中の係数を並べると、$K$ になります。

    #kotae[となりのおもりとのずれの差から力を出すと、$m bold(u)'' = -k K bold(u)$。]

    #strong[(2)]　つり合うのは、ばねの力と加えた力の和が0、つまり $-k K bold(u) + bold(b) = bold(0)$ のときです。$K bold(u) = bold(b) \/ k$ を掃き出します。書きやすいように、$beta_i = b_i \/ k$ とおきます。

    1行目と2行目を入れかえ、新しい1行目を $-1$ 倍します。そのあと、2行目から1行目の2倍を引き、3行目に1行目を足します。
    $ mat(1, -2, 1, -beta_2; 2, -1, -1, beta_1; -1, -1, 2, beta_3; augment: #3) -> mat(1, -2, 1, -beta_2; 0, 3, -3, beta_1 + 2 beta_2; 0, -3, 3, beta_3 - beta_2; augment: #3) $
    3行目に2行目を足し、2行目を3で割ってから、1行目に2行目の2倍を足します。
    $ -> mat(1, 0, -1, (2 beta_1 + beta_2) \/ 3; 0, 1, -1, (beta_1 + 2 beta_2) \/ 3; 0, 0, 0, beta_1 + beta_2 + beta_3; augment: #3) $
    3行目は「$0 = beta_1 + beta_2 + beta_3$」なので、解があるのは $b_1 + b_2 + b_3 = 0$ のときだけです。

    $bold(b) = (F, -F, 0)$ は、この条件を満たします。表のはじめの2行に $beta_1 = F \/ k$、$beta_2 = -F \/ k$ を入れると
    $ u_1 - u_3 = F / (3 k), quad u_2 - u_3 = -F / (3 k) $
    です。$u_3 = s$（好きな数）とおくと、すべての解は次のとおりです。
    $ bold(u) = F / (3 k) (1, -1, 0) + s (1, 1, 1) $

    1を作れた列は2つなので、階数は2です。3つの列のうち1つで1を作れないので、$det K = 0$ です。

    #strong[意味]。3つのおもりが同じだけずれる $(1, 1, 1)$ の動きでは、どのばねも伸びず、元に戻す力が出ません。だから、つり合いの位置は $s$ の分だけ決まらず（階数は3より1つ少ない）、3つのずれの組は $K$ で平面につぶされます（$det K = 0$）。

    また、ばねの力は、2つのおもりを同じ大きさで逆向きに引くので、3つの和はいつも0です。加えた力の和が0でなければ、ばねでは打ち消せず、全体が輪を回りながら速くなっていくので、つり合いません。

    #kotae[解があるのは $b_1 + b_2 + b_3 = 0$ のとき。$(F, -F, 0)$ では $bold(u) = (F \/ (3 k)) (1, -1, 0) + s (1, 1, 1)$。\ $det K = 0$、階数は2。全体がそろってずれても、ばねが伸びず、力が出ないため。]

    #strong[(3)]　(2) で $bold(b) = bold(0)$ とすると、$K bold(u) = bold(0)$ の解は $s (1, 1, 1)$ です。基底は $(1, 1, 1)$ の1つなので、次元は1です。

    $K bold(u)$ は、$K$ の3つの列の線形結合です。その全体の次元は、$K$ の階数に等しいので、(2) から2です。また、(2) で $K bold(u) = bold(b) \/ k$ に解があったのは、$b_1 + b_2 + b_3 = 0$ のときで、そのときに限りました。つまり、$K bold(u)$ の形に書けるのは、成分の和が0のベクトルのすべてで、ほかにはありません。

    直交化します。$abs((1, 1, 1)) = sqrt(3)$ なので、$bold(e)_0 = (1, 1, 1) \/ sqrt(3)$ です。次に、$bold(e)_0 dot (1, 0, 0) = 1 \/ sqrt(3)$ なので、$(1, 0, 0)$ から $bold(e)_0$ の向きの部分を引くと
    $ (1, 0, 0) - 1 / 3 (1, 1, 1) = 1 / 3 (2, -1, -1) $
    です。$(2, -1, -1)$ の大きさは $sqrt(6)$ なので、$bold(e)_1 = (2, -1, -1) \/ sqrt(6)$ です。

    最後に、$bold(e)_0 dot (0, 1, 0) = 1 \/ sqrt(3)$、$bold(e)_1 dot (0, 1, 0) = -1 \/ sqrt(6)$ なので
    $ (0, 1, 0) - 1 / 3 (1, 1, 1) + 1 / 6 (2, -1, -1) = 1 / 2 (0, 1, -1) $
    で、大きさで割ると $bold(e)_2 = (0, 1, -1) \/ sqrt(2)$ です。

    #kotae[$K bold(u) = bold(0)$ の解の全体は、$(1, 1, 1)$ の数倍で、1次元。\ $K bold(u)$ の形のベクトルの全体は、成分の和が0のベクトルの全体で、2次元。\ $(1, 0, 0)$、$(0, 1, 0)$ から前のベクトルの向きの部分を順に引くと、$bold(e)_1$、$bold(e)_2$ になる。]

    #strong[(4)]　$K bold(u)$ の1番目の成分は $2 u_1 - u_2 - u_3 = 3 u_1 - (u_1 + u_2 + u_3)$ です。2番目、3番目も同じ形なので
    $ K bold(u) = 3 bold(u) - (u_1 + u_2 + u_3) (1, 1, 1) $
    と書けます。$bold(e)_1$ と $bold(e)_2$ は、どちらも成分の和が0なので
    $ K bold(e)_0 = bold(0), quad K bold(e)_1 = 3 bold(e)_1, quad K bold(e)_2 = 3 bold(e)_2 $
    です。$Q^upright(T) K Q$ の成分は、$Q$ の列と、それに $K$ をかけたものとの内積 $bold(e)_i dot (K bold(e)_j)$ です。$K bold(e)_j$ は $bold(e)_j$ の0倍か3倍で、$bold(e)_i dot bold(e)_j = delta_(i j)$ なので、対角でない成分はすべて0、対角の成分は順に0、3、3です。

    #kotae[$K bold(e)_0 = bold(0)$、$K bold(e)_1 = 3 bold(e)_1$、$K bold(e)_2 = 3 bold(e)_2$ から、$Q^upright(T) K Q$ は対角に0、3、3。]

    #strong[(5)]　$bold(u) = Q bold(q)$、つまり $bold(u) = q_0 bold(e)_0 + q_1 bold(e)_1 + q_2 bold(e)_2$ とおきます。運動方程式の両辺に左から $Q^upright(T)$ をかけると、$Q^upright(T) Q = I$ と (4) から
    $ m q''_0 = 0, quad m q''_1 = -3 k q_1, quad m q''_2 = -3 k q_2 $
    で、3つの式はばらばらになります。$q_0$ は一定の速度の運動、$q_1$ と $q_2$ は角振動数 $omega = sqrt(3 k \/ m)$ の単振動です。

    はじめの条件も成分に分けます。ずれは0なので $bold(q)(0) = bold(0)$ です。速度は $(v_0, 0, 0)$ なので
    $ q'_0 (0) = v_0 / sqrt(3), quad q'_1 (0) = (2 v_0) / sqrt(6), quad q'_2 (0) = 0 $
    です。したがって
    $ q_0 = v_0 / sqrt(3) t, quad q_1 = (2 v_0) / (sqrt(6) omega) sin omega t, quad q_2 = 0 $
    です。$bold(e)_2$ の動きは起こりません。これを $bold(u) = q_0 bold(e)_0 + q_1 bold(e)_1$ に戻すと、次のとおりです（図2）。
    $ u_1 = (v_0 t) / 3 + (2 v_0) / (3 omega) sin omega t, quad u_2 = u_3 = (v_0 t) / 3 - v_0 / (3 omega) sin omega t $

    #zu([2], fig2, [おもり1（青）と、おもり2・3（赤。同じ動き）のずれ。破線は3つのずれの平均 $v_0 t \/ 3$。色をつけた時間には、おもり1は負の向きに動く。])

    速度は、時刻で微分して求めます。
    $ u'_1 = v_0 / 3 (1 + 2 cos omega t), quad u'_2 = u'_3 = v_0 / 3 (1 - cos omega t) $
    $cos omega t < -1 \/ 2$ となる $120 degree < omega t < 240 degree$ では $u'_1 < 0$ で、おもり1は負の向きに動きます。いちばん速く戻るのは $omega t = 180 degree$ のときで、速度は $-v_0 \/ 3$ です。おもり2と3の速度は、負にはなりません。

    #kotae[$u_1 = v_0 t \/ 3 + (2 v_0 \/ (3 omega)) sin omega t$、$u_2 = u_3 = v_0 t \/ 3 - (v_0 \/ (3 omega)) sin omega t$（図2）。\ $120 degree < omega t < 240 degree$ では $u'_1 < 0$ で、おもり1は負の向きに動く。]

    #strong[(6)]　$S bold(u) = (u_3, u_1, u_2)$ となる行列は
    $ S = mat(0, 0, 1; 1, 0, 0; 0, 1, 0) $
    です。3つの列は、標準基底の3つのベクトルを並べかえたものなので、正規直交です。したがって $S^upright(T) S = I$ で、$S$ は直交行列です。行列式の6つの項のうち、0でないのは $a_(13) a_(21) a_(32) = 1$ だけなので、$det S = 1$ です。番号を3回ずらすともとに戻るので、$S^3 = I$ です。

    次に、(4) の式を使って $S K = K S$ を確かめます。番号をずらしても、成分の和は変わりません。また、$S (1, 1, 1) = (1, 1, 1)$ です。したがって、どの $bold(u)$ でも、次の式が成り立ちます。
    $ S K bold(u) = 3 S bold(u) - (u_1 + u_2 + u_3) (1, 1, 1) = K S bold(u) $

    左辺は「力を計算してから番号をずらす」、右辺は「番号をずらしてから力を計算する」操作です。3つのおもりも3本のばねも同じなので、どのおもりから番号をつけ始めても、力の決まり方は変わりません。$S K = K S$ は、この輪の対称性を表す式です。

    #kotae[$S$ の列は標準基底の並べかえなので直交行列。$det S = 1$、$S^3 = I$。\ $S K = K S$ は、番号を1つずらしても、力の決まり方が変わらないこと。]

    #strong[(7)]　$w$ は絶対値が1で、$w^3 = 1$、$overline(w) = w^2$ です。また、$(w - 1)(1 + w + w^2) = w^3 - 1 = 0$ で $w != 1$ なので、$1 + w + w^2 = 0$ です。

    エルミート内積は左の成分の共役をとります。大きさの2乗は、どれも $(1 + 1 + 1) \/ 3 = 1$ です。違うものどうしは、$w^4 = w$ を使うと、どれも $1 + w + w^2$ の数倍になります。
    $ chevron.l bold(e)_0, bold(c)_plus.minus chevron.r = 1 / 3 (1 + w + w^2) = 0, quad chevron.l bold(c)_+, bold(c)_- chevron.r = 1 / 3 (1 + w^2 dot w^2 + w dot w) = 1 / 3 (1 + w + w^2) = 0 $
    $U$ の3つの列は正規直交なので、$U^dagger U = I$ で、$U$ はユニタリ行列です。

    $bold(c)_+$ と $bold(c)_-$ の成分の和は、どちらも $(1 + w + w^2) \/ sqrt(3) = 0$ です。(4) の式は、成分が複素数でも成り立つので、$K bold(c)_+ = 3 bold(c)_+$、$K bold(c)_- = 3 bold(c)_-$ です。$U^dagger K U$ の成分は、$U$ の列と、それに $K$ をかけたもののエルミート内積なので、(4) と同じように、対角に0、3、3が並び、ほかは0です。

    #kotae[$1 + w + w^2 = 0$ から、3つの列は正規直交。$bold(c)_plus.minus$ も成分の和が0なので、$K$ で3倍になり、$U^dagger K U$ の対角は0、3、3。]

    #strong[(8)]　$sqrt(3) A bold(c)_+$ の成分は $A$、$A w$、$A w^2$ で、$w = ee^(2 pi ii \/ 3)$ なので、$n$ 番目は $A ee^(2 pi ii (n - 1) \/ 3)$ です。$ee^(-ii omega t)$ をかけて実部をとると
    $ u_n = A cos (omega t - (2 pi (n - 1)) / 3) quad (n = 1, 2, 3) $
    です。$u_1$ が山になるのは $omega t = 0$、$u_2$ は $120 degree$、$u_3$ は $240 degree$ のときです。ずれの山は 1、2、3 の順に、#strong[反時計回り]に輪を回ります。おもりそのものは、つり合いの位置のまわりで行き来しているだけです。

    $bold(e)_1$、$bold(e)_2$ の向きの成分を、内積で取り出します。$w + w^2 = -1$、$w - w^2 = sqrt(3) thin ii$ なので
    $ chevron.l bold(e)_1, bold(c)_+ chevron.r = (2 - w - w^2) / sqrt(18) = 1 / sqrt(2), quad chevron.l bold(e)_2, bold(c)_+ chevron.r = (w - w^2) / sqrt(6) = ii / sqrt(2) $
    です。$sqrt(3) A ee^(-ii omega t)$ をかけて実部をとります。
    $ q_1 = sqrt(3 / 2) A cos omega t, quad q_2 = sqrt(3 / 2) A sin omega t $
    $(q_1, q_2)$ は、半径 $sqrt(3 \/ 2) A$ の円を反時計回りに回ります（図3の左）。同じ角振動数の2つの単振動を、$1 \/ 4$ 周期ずらして組み合わせた動きが、輪を回る山として見えるのです。

    #kotae[$u_n = A cos(omega t - 2 pi (n - 1) \/ 3)$ で、山は 1、2、3 の順に反時計回りに回る。\ $(q_1, q_2)$ は、半径 $sqrt(3 \/ 2) A$ の円を反時計回りに回る。]

    #zu([3], fig3, [左：(8) の動きを $(q_1, q_2)$ の平面で見たもの。右：$cos(2 pi x \/ L)$（青）と $cos(4 pi x \/ L)$（橙の破線）は、$x = 0$、$L \/ 3$、$2 L \/ 3$ の3点（赤）で同じ値になる。])

    #strong[(9)]　#strong[直交すること]。$cos(2 pi x \/ L)$ も $sin(2 pi x \/ L)$ も、0から $L$ までがちょうど1周期なので、積分は0です。これが $1$ との内積です。残りの1組も、2倍角の公式で、2周期ぶんの積分になります。
    $ integral_0^L cos (2 pi x) / L sin (2 pi x) / L dif x = 1 / 2 integral_0^L sin (4 pi x) / L dif x = 0 $

    #strong[3点での値]。$x = 0$、$L \/ 3$、$2 L \/ 3$ では、$2 pi x \/ L$ は0、$120 degree$、$240 degree$ です。値を並べると、次のとおりです。
    $ 1 &: quad (1, 1, 1) = sqrt(3) bold(e)_0 \
      cos (2 pi x) / L &: quad (1, -1 / 2, -1 / 2) = sqrt(6) / 2 bold(e)_1 \
      sin (2 pi x) / L &: quad (0, sqrt(3) / 2, -sqrt(3) / 2) = sqrt(6) / 2 bold(e)_2 $

    #strong[見分けられないこと]。$cos(4 pi x \/ L)$ では、角が0、$240 degree$、$480 degree = 360 degree + 120 degree$ なので、値の組は $(1, -1 \/ 2, -1 \/ 2)$ です。$cos(2 pi x \/ L)$ とまったく同じです（図3の右）。

    3点での値の組は、$RR^3$ のベクトルです。$RR^3$ は3次元で、$1$、$cos(2 pi x \/ L)$、$sin(2 pi x \/ L)$ の値の組が、もう基底になっています。だから、4つ目にどんな関数をもってきても、その値の組は、はじめの3つの値の組の線形結合になります。

    3点での値だけでは、4つ目の関数を、はじめの3つの関数の線形結合と区別できません。$cos(4 pi x \/ L)$ の場合は、その線形結合が $cos(2 pi x \/ L)$ そのものだったのです。関数としては直交する別の関数でも、点を3つしか見なければ、3次元ぶんの違いしか見えません。

    #kotae[3つの関数はたがいに直交し、3点での値の組は $sqrt(3) bold(e)_0$、$(sqrt(6) \/ 2) bold(e)_1$、$(sqrt(6) \/ 2) bold(e)_2$。\ $cos(4 pi x \/ L)$ の値の組も $(1, -1 \/ 2, -1 \/ 2)$ で同じ。3点の値の組は3次元の $RR^3$ のベクトルなので、4つ目の関数の値の組は、はじめの3つの線形結合になってしまう。]
  ]
  #verify(
    unit: [$K$ の成分には単位がないので、$k K bold(u)$ は（N/m）× m $=$ N です。$omega = sqrt(3 k \/ m)$ は 1/s で、$v_0 \/ omega$ は m になり、(5) の2つの項はどちらも長さです。],
    limit: [(5) で、$t$ がとても小さいときは $sin omega t approx omega t$ なので、$u_1 approx v_0 t$、$u_2 = u_3 approx 0$ です。はじいた直後は、おもり1だけが動きます。ばねがとても弱い（$k -> 0$）ときも、長いあいだこの形のままで、おもり1だけが速さ $v_0$ で進みます。],
    number: [(5) で $omega t = 180 degree$ のとき、3つの速度は $-v_0 \/ 3$、$2 v_0 \/ 3$、$2 v_0 \/ 3$ です。和は $v_0$ で、はじめと同じです（ばねの力の和は0）。ずれは3つとも等しく、ばねは伸びていません。運動エネルギーは $(m v_0^2 \/ 2)(1 + 4 + 4) \/ 9 = m v_0^2 \/ 2$ で、はじめの値に戻っています。],
  )
  #pitfall[
    #slip([(2) で、$det K = 0$ だから解はない、と答える], [$det K = 0$ からわかるのは、解が「ただ1つ」にはならないことだけです。解がないか、無数にあるかは、右辺で決まります。], [$(F, -F, 0)$ では、2つのおもりを逆向きに引くだけなので、つり合うはずです。反対に $(F, 0, 0)$ では、掃き出した3行目が $0 = F \/ k$ となり、解がありません。])
    #slip([(5) で、$bold(e)_0$ の動きを忘れ、振動の部分だけを答える], [$K$ をかけて0になる向きは、「動かない」のではなく「力がはたらかない」向きです。はじめの速度の成分があれば、一定の速度で動き続けます。], [$t = 0$ の速度が、おもり1で $2 v_0 \/ 3$、おもり2で $-v_0 \/ 3$ になり、「おもり1だけを $v_0$ ではじいた」ことと合いません。])
    #slip([(8) で、位相の符号を逆に読み、山が 1、3、2 と回るとする], [このシリーズの約束では、時間の変化は $ee^(-ii omega t)$ です。複素振幅に $ee^(ii delta)$ をかけると $cos(omega t - delta)$ となり、位相は遅れます。], [$omega t = 120 degree$ を入れて調べます。正しい式では $u_2 = A cos 0 = A$ で山ですが、逆に読んだ $u_2 = A cos(omega t + 120 degree)$ では $A cos 240 degree = -A \/ 2$ になります。])
  ]
  #further[
    おもりを $N$ 個に増やした輪でも、$w = ee^(2 pi ii \/ N)$ として、$(1, w, w^2, dots)$ の形の複素数の基底が運動をばらばらにします（第9巻第9節「たくさんの質点の振動」）。$bold(e)_1$ のように、行列をかけても向きが変わらないベクトルを、対称性から言い当てずに計算で見つける方法は、第9巻第1節「固有値と固有ベクトル」で学びます。
  ]
]
