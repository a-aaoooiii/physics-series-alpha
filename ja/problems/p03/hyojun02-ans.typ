#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：速さと高さの関係（v0 = 40 m/s、vt = 30 m/s、g = 9.8 m/s²）。上り（青）と下り（橙の破線）
#let fig-updown = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.15, 0.075)
  let st = (paint: c.sub, thickness: 0.5pt)
  let L = 900 / 19.6
  let h = L * calc.ln(25 / 9)
  line((-0.15, 0), (45 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 54 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((45 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[速さ $v$（m/s）])
  content((0, 54 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[高さ $x$（m）])
  for (k, tx) in ((10, [$10$]), (24, [$24$]), (30, [$30$]), (40, [$40$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#tx])
  }
  for (k, tx) in ((20, [$20$]), (40, [$40$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#tx])
  }
  // 終端速度の線
  line((30 * sx, 0), (30 * sx, 50 * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content((30 * sx, 50 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[終端速度 $v_t$])
  // 上り・下り
  curve(v => (v * sx, L * calc.ln((25 / 9) / (1 + v * v / 900)) * sy), 0, 40, stroke: (paint: c.blue, thickness: 1.4pt))
  curve(v => (v * sx, (h + L * calc.ln(1 - v * v / 900)) * sy), 0, 24, stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  circle((0, h * sy), radius: 0.055, fill: c.ink, stroke: none)
  content((0.12, h * sy + 0.06), anchor: "south-west", lab[最高点 $h$])
  content((33 * sx, 17 * sy), anchor: "west", lab(fill: c.blue)[上り])
  content((14.2 * sx, 25 * sy), anchor: "east", lab(fill: c.orange)[下り])
  // 同じ高さでの比べ（x = 20 m）
  let vu = calc.sqrt(900 * ((25 / 9) * calc.exp(-20 / L) - 1))
  let vd = calc.sqrt(900 * (1 - calc.exp(-(h - 20) / L)))
  line((0, 20 * sy), (vu * sx, 20 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle((vu * sx, 20 * sy), radius: 0.05, fill: c.blue, stroke: none)
  circle((vd * sx, 20 * sy), radius: 0.05, fill: c.orange, stroke: none)
})

#solution([2], level: "hyojun", title: [投げ上げたボールは、どれだけ遅くなって戻るか], aim: [時刻を消し、速さを位置の関数として変数分離で解くこと。上りと下りで抵抗力の向きが変わることを、式の符号に正しく写すこと。], fuda: "1-4, 3-2, 3-3", back: [第1巻第4節の位置で決まる速度と加速度、第2節の変数分離、第3節の速さの2乗に比例する抵抗力と終端速度])[
  #plan[
    知りたいのは高さと、戻ったときの速さで、時刻はいりません。そこで、合成関数の微分 $dif v \/ upright(d) t = (dif v \/ upright(d) x)(dif x \/ upright(d) t)$ で時刻を消し、$v$ と $x$ だけの1階の微分方程式にして、変数分離で解きます。

    抵抗力は速度と逆向きなので、上りでは重力と同じ下向き、下りでは上向きです。運動方程式は上りと下りで別の式になります。2つを、共通の高さ $h$ でつなぎます。
  ]
  #solve[
    #strong[(1)]　上がっているあいだは、上向きの速度がそのまま速さ $v$ です。力は、重力も抵抗力も下向きなので、上向きを正として
    $ m (dif v) / (dif t) = -m g - c v^2 $
    です。両辺を $m$ で割り、$c \/ m = g \/ v_t^2$（$v_t^2 = m g \/ c$ から）を使うと、次の式になります。
    $ (dif v) / (dif t) = -g (1 + v^2 / v_t^2) $

    速さ $v$ を高さ $x$ の関数と見ると、$x$ が時刻の関数なので、合成関数の微分から
    $ (dif v) / (dif t) = (dif v) / (dif x) (dif x) / (dif t) = v (dif v) / (dif x) $
    です（$dif x \/ upright(d) t = v$）。これで、示したい式になりました。

    右辺は $v$ だけの関数です。両辺を $1 + v^2 \/ v_t^2$（いつも正）で割り、$x$ について、地面（$x = 0$、速さ $v_0$）から最高点（$x = h$、速さ0）まで積分します。
    $ integral_(v_0)^0 (v dif v) / (1 + v^2 \/ v_t^2) = -g h $
    左辺で $w = 1 + v^2 \/ v_t^2$ とおくと、$upright(d) w = (2 v \/ v_t^2) dif v$、つまり $v dif v = (v_t^2 \/ 2) dif w$ です。$v = v_0$ で $w = 1 + v_0^2 \/ v_t^2$、$v = 0$ で $w = 1$ なので
    $ integral_(1 + v_0^2 \/ v_t^2)^1 v_t^2 / 2 (dif w) / w = - v_t^2 / 2 ln (1 + v_0^2 / v_t^2) $
    です。これが $-g h$ に等しいことから、$h$ が決まります。
    #kotae[$h = (v_t^2 \/ (2 g)) ln (1 + v_0^2 \/ v_t^2)$。]

    #strong[(2)]　落ちてくるあいだは、最高点から落ちた距離を $y$ とします。下向きを正とすると、$dif y \/ upright(d) t = v$ です。抵抗力は上向きに変わるので
    $ m (dif v) / (dif t) = m g - c v^2 quad "つまり" quad v (dif v) / (dif y) = g (1 - v^2 / v_t^2) $
    です（$dif v \/ upright(d) t = v (dif v \/ upright(d) y)$ を使いました）。上りの式とは、かっこの中の符号が違います。

    最高点で速さ0から落ち始めるので、$v < v_t$ のままで、$1 - v^2 \/ v_t^2$ は正です。両辺をこれで割り、最高点（$y = 0$、速さ0）から地面（$y = h$、速さ $v_r$）まで積分します。今度は $w = 1 - v^2 \/ v_t^2$ とおきます。$v dif v = -(v_t^2 \/ 2) dif w$ です。
    $ g h = integral_0^(v_r) (v dif v) / (1 - v^2 \/ v_t^2) = - v_t^2 / 2 ln (1 - v_r^2 / v_t^2) $

    (1) から、$g h = (v_t^2 \/ 2) ln (1 + v_0^2 \/ v_t^2)$ でもあります。2つを等しいとおいて $v_t^2 \/ 2$ で割り、$-ln a = ln (1 \/ a)$ を使って対数の中どうしを比べると
    $ 1 - v_r^2 / v_t^2 = 1 / (1 + v_0^2 \/ v_t^2) = v_t^2 / (v_t^2 + v_0^2) quad "より" quad v_r^2 / v_t^2 = v_0^2 / (v_t^2 + v_0^2) $
    です（1から引いて整理しました）。両辺の逆数をとり、$v_t^2$ で割ります。
    $ 1 / v_r^2 = (v_t^2 + v_0^2) / (v_0^2 v_t^2) = 1 / v_0^2 + 1 / v_t^2 $

    $v_0$ が $v_t$ よりずっと小さいと、$1 \/ v_0^2$ のほうがずっと大きく、$1 \/ v_t^2$ を無視できるので、$v_r approx v_0$ です。逆に $v_0$ がずっと大きいと、$1 \/ v_0^2$ を無視できて、$v_r approx v_t$ です。どれだけ速く投げても、戻ってくる速さは終端速度をこえません。
    #kotae[$1 \/ v_r^2 = 1 \/ v_0^2 + 1 \/ v_t^2$（上りと下りの $g h$ を等しいとおく）。\ $v_0$ がずっと小さいと $v_0$ に、ずっと大きいと $v_t$ に近づく。]

    #strong[(3)]　$1 + v_0^2 \/ v_t^2 = 1 + 16 \/ 9 = 25 \/ 9 = (5 \/ 3)^2$ なので、$ln (25 \/ 9) = 2 ln (5 \/ 3) = 1.022$ です。
    $ h = 30^2 / (2 times 9.8) times 1.022 approx 46.9 "m" $
    抵抗がなければ、最高点の高さは $v_0^2 \/ (2 g) = 1600 \/ 19.6 approx 81.6$~m です。抵抗のために、6割ほどの高さまでしか上がりません。戻る速さは、(2) の式から求めます。
    $ 1 / v_r^2 = 1 / 1600 + 1 / 900 = (9 + 16) / 14400 = 25 / 14400 quad "より" quad v_r = 120 / 5 = 24 "m/s" $
    #kotae[$h approx 46.9$~m（抵抗がないときの 81.6 m の約 0.57 倍）、$v_r = 24$~m/s。]

    #strong[(4)]　ある高さを、上りで通ってから下りで通るまでを考えます。高さが同じなので、重力の仕事は往復で0です。抵抗力は、いつも動く向きと逆にはたらくので、仕事は負です。したがって、同じ高さでの運動エネルギーは下りのほうが小さく、速さも下りのほうが小さくなります（図1）。

    最高点をのぞくどの高さでも下りのほうが遅いので、高さを短い区間に分けると、どの区間を通る時間も下りのほうが長くなります。足し合わせれば、落ちる時間のほうが長いとわかります。

    次に、時間を計算します。上りは、$dif v \/ upright(d) t = -g (1 + v^2 \/ v_t^2)$ を時刻で変数分離します。上りの時間を $t_1$ とし、$v = v_t u$ とおくと
    $ g t_1 = integral_0^(v_0) (dif v) / (1 + v^2 \/ v_t^2) = v_t integral_0^(v_0 \/ v_t) (dif u) / (1 + u^2) = v_t arctan v_0 / v_t $
    です。$v_0 \/ v_t = 4 \/ 3$ なので、$t_1 = (30 \/ 9.8) times 0.927 approx 2.84$~s です。

    下りは $dif v \/ upright(d) t = g (1 - v^2 \/ v_t^2)$ です。下りの時間を $t_2$ とし、$v = v_t u$ とおいて、部分分数 $1 \/ (1 - u^2) = (1 \/ 2)[1 \/ (1 - u) + 1 \/ (1 + u)]$ に分けると
    $ g t_2 = v_t integral_0^(v_r \/ v_t) (dif u) / (1 - u^2) = v_t / 2 ln (1 + v_r \/ v_t) / (1 - v_r \/ v_t) $
    です。$v_r \/ v_t = 24 \/ 30 = 0.8$ を入れると、右辺の分数は $1.8 \/ 0.2 = 9$ になり、$(1 \/ 2) ln 9 = ln 3$ です。したがって $t_2 = (30 \/ 9.8) times 1.099 approx 3.36$~s です。
    #kotae[落ちる時間のほうが長い。同じ高さでは、下りのほうが遅いから。\ 上りは約 2.84 s、下りは約 3.36 s。]
  ]
  #zu([1], fig-updown, [(3) の数値での、速さと高さの関係。上り（青）は右下の 40 m/s から始まり、最高点で速さが0になる。下り（橙の破線）は、同じ高さでいつも上りより遅い。])
  #verify(
    unit: [$v_t^2 \/ (2 g)$ は（m²/s²）÷（m/s²）で m、$v_t \/ g$ は（m/s）÷（m/s²）で s です。$ln$ と $arctan$ の中は速さどうしの比で、単位がありません。],
    limit: [抵抗をなくす（$v_t -> infinity$）と、$u = v_0^2 \/ v_t^2$ が小さくなるので $ln (1 + u) approx u$ が使えて、$h -> v_0^2 \/ (2 g)$ です。上りの時間も、$arctan u approx u$ から $v_0 \/ g$ に、$v_r$ は $v_0$ に近づき、抵抗のない投げ上げに戻ります。],
    number: [上りの減速の大きさは、はじめの $(25 \/ 9) g$ から最後の $g$ まで小さくなっていきます。ずっと $g$ なら 81.6 m と 4.08 s、ずっと $(25 \/ 9) g$ なら 29.4 m と 1.47 s です。答えの 46.9 m と 2.84 s は、どちらもそのあいだにあります。],
  )
  #pitfall[
    - 下りにも、上りと同じ $1 + v^2 \/ v_t^2$ の式を使う誤りです。下りでは抵抗力が上向きに変わるので、重力と抵抗力は引き算になります。同じ式のまま解くと $v_r = v_0 = 40$~m/s となり、終端速度の 30 m/s をこえてしまいます。抵抗を受けたのに、投げたときと同じ速さで戻るのもおかしい、と気づけます。
    - $arctan (4 \/ 3)$ を、度で表した 53.1 として時間を計算する誤りです。積分から出てくる $arctan$ の値は弧度（rad）です。53.1 を使うと、上りの時間が約 163 s になります。抵抗がないときの $v_0 \/ g approx 4.08$~s より短いはずなので、気づけます。
  ]
  #further[
    はじめの運動エネルギーのうち、$1 - (24 \/ 40)^2 = 0.64$、つまり 64% が空気に渡りました。ななめに投げたボールでは、抵抗力が水平の運動と鉛直の運動の両方に影響するので、このように1つの式で高さを出すことはできません。第4巻第5節「3次元の運動方程式」で、その運動を調べます。
  ]
]
