#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 v0 = 14 m/s、g = 9.8 のとき、届く範囲の縁 z = 10 − x²/40 と、いくつかの角の軌道 z = x tanα − (1 + tan²α) x²/40。右 β = 30° の斜面（いちばん遠い点は 40/3 m 先、投げる角 60°）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let u = 0.155
  let edge(x) = 10 - x * x / 40
  let path(tn) = x => x * tn - (1 + tn * tn) * x * x / 40
  // 届く範囲
  line(..range(61).map(i => { let x = 41.5 * i / 60; (x * u, edge(x) * u) }), (0, edge(41.5) * u), close: true, fill: c.orange-l, stroke: none)
  line((-0.2, 0), (43.5 * u, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -33 * u), (0, 13.5 * u), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((43.5 * u + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（m）])
  content((0, 13.5 * u + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$（m）])
  for k in (10, 20, 30, 40) { line((k * u, -0.06), (k * u, 0.06), stroke: st) }
  content((20 * u + 0.05, 0.1), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$20$])
  content((40 * u, 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[$40$])
  for k in (10, -30) {
    line((-0.06, k * u), (0.06, k * u), stroke: st)
    content((-0.12, k * u), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  // 海面
  line((0, -30 * u), (43 * u, -30 * u), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  content((0.12, -30 * u - 0.08), anchor: "north-west", lab(size: 8pt, fill: c.sub)[海面])
  // 軌道（落ちる側は z = −30 まで）
  let tb = (0.5, 1.0, 1.7320508, 3.7320508)
  let xe = (40.0, 36.4575, 28.0252, 15.2657)
  for (tn, x1) in tb.zip(xe) {
    let main = tn == 0.5
    curve(x => (x * u, path(tn)(x) * u), 0, x1, n: 80, stroke: (paint: c.blue, thickness: if main { 1.4pt } else { 0.7pt }))
  }
  curve(x => (x * u, edge(x) * u), 0, 41.5, n: 80, stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  circle((40 * u, -30 * u), radius: 0.07, fill: c.red, stroke: none)
  content((40 * u + 0.12, -30 * u + 0.12), anchor: "south-west", lab(size: 8pt, fill: c.red)[$40$~m])
  content((29 * u, -8.5 * u), anchor: "south-west", lab(size: 8.5pt, fill: c.orange)[届く範囲の縁])
  content((36 * u, -17.5 * u), anchor: "north-west", lab(size: 8pt, fill: c.blue)[太い線：\ $tan alpha = 1 \/ 2$])
  // 右の図：斜面
  let ox = 8.5
  let oy = -3.6
  let w = 0.27
  let R = 40 / 3
  let bx = R * calc.cos(30deg)
  let bz = R * calc.sin(30deg)
  line((ox - 0.2, oy), (ox + 15.2 * w, oy), stroke: st)
  line((ox, oy - 0.1), (ox, oy + 12.5 * w), stroke: st)
  content((ox, oy + 12.5 * w + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[鉛直])
  curve(x => (ox + x * w, oy + edge(x) * w), 0, 14.6, n: 60, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  line((ox, oy), (ox + 14.6 * w, oy + 14.6 * calc.tan(30deg) * w), stroke: (paint: c.green, thickness: 1.4pt))
  curve(x => (ox + x * w, oy + path(1.7320508)(x) * w), 0, bx, n: 60, stroke: (paint: c.blue, thickness: 1.4pt))
  circle((ox + bx * w, oy + bz * w), radius: 0.07, fill: c.red, stroke: none)
  content((ox + bx * w, oy + bz * w - 0.42), anchor: "north", lab(size: 8pt, fill: c.red)[$13.3$~m])
  // 角の印：60°〜90°、30°〜60°
  arr((ox, oy), (ox + 1.7 * calc.cos(60deg), oy + 1.7 * calc.sin(60deg)), color: c.blue)
  content((ox + 1.7 * calc.cos(60deg) - 0.02, oy + 1.7 * calc.sin(60deg) + 0.05), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$bold(v)_0$])
  arc((ox + 0.8 * calc.cos(60deg), oy + 0.8 * calc.sin(60deg)), start: 60deg, stop: 90deg, radius: 0.8, stroke: (paint: c.ink, thickness: 0.7pt))
  arc((ox + 0.8 * calc.cos(30deg), oy + 0.8 * calc.sin(30deg)), start: 30deg, stop: 60deg, radius: 0.8, stroke: (paint: c.ink, thickness: 0.7pt))
  content((ox + 1.08 * calc.cos(76deg), oy + 1.08 * calc.sin(76deg)), anchor: "center", lab(size: 8pt)[$30 degree$])
  content((ox + 1.12 * calc.cos(43deg), oy + 1.12 * calc.sin(43deg)), anchor: "center", lab(size: 8pt)[$30 degree$])
  content((ox + 6.0 * w, oy + 6.0 * calc.tan(30deg) * w - 0.2), anchor: "north-west", lab(size: 8pt, fill: c.green)[斜面])
})

#solution([1], level: "hatten", title: [いちばん遠くへ投げる：最初と最後の速度], aim: [角を決めずに、最初と最後の速度の外積から距離の上限を出し、等号が成り立つ条件（直交）から、いちばん遠くへ届く投げ方を決めること。], fuda: "4-2, 4-3, 4-5, 4-11", back: [第3節の外積の大きさ、第2節の直交、第5節の放物運動と軌道の式、第11節の力学的エネルギー保存則])[
  #plan[
    角 $alpha$ ごとに落ちる場所を計算して最大を探すと、式が長くなります。かわりに、投げた瞬間の速度 $bold(v)_0$ と、通る瞬間の速度 $bold(v)$ の2つだけに注目します。2つの差は重力が作ったものなので、外積をとると、水平距離 $x$ が出てきます。

    $bold(v)$ の大きさは、力学的エネルギー保存則から、高さだけで決まります。外積の大きさは「2つの大きさの積」以下なので、$x$ に上限がつきます。等号は直交のときです。

    高さ $z$ ごとの上限をつないだ線が、届く範囲の縁になります。範囲の内側にも本当に届くことは、軌道の式を $tan alpha$ の2次方程式とみて確かめます。
  ]
  #solve[
    #strong[(1)]　はたらく力は重力だけなので、加速度はいつも $bold(g) = (0, 0, -g)$ です。投げてから時間 $t$ がたって P を通るとすると、速度は $bold(v) = bold(v)_0 + t bold(g)$ です。$bold(v)_0$ との外積をとると、$bold(v)_0 times bold(v)_0 = bold(0)$ なので
    $ bold(v)_0 times bold(v) = bold(v)_0 times bold(v)_0 + t (bold(v)_0 times bold(g)) = t (bold(v)_0 times bold(g)) $
    です。$bold(v)_0 = (v_0 cos alpha, 0, v_0 sin alpha)$ を入れて、外積を成分で計算します。
    $ bold(v)_0 times bold(g) = (0, quad v_0 sin alpha dot 0 - v_0 cos alpha dot (-g), quad 0) = (0, g v_0 cos alpha, 0) $
    水平の速度は変わらないので、$x = v_0 cos alpha dot t$ です。したがって
    $ bold(v)_0 times bold(v) = (0, g v_0 cos alpha dot t, 0) = (0, g x, 0), quad abs(bold(v)_0 times bold(v)) = g x $
    です。投げる角も時間も消えて、水平距離だけが残りました。

    次に、$bold(v)$ の大きさを求めます。質量を $m$ とすると、力学的エネルギー保存則は
    $ 1 / 2 m abs(bold(v))^2 + m g z = 1 / 2 m v_0^2 quad "より" quad abs(bold(v)) = sqrt(v_0^2 - 2 g z) $
    です。$bold(v)_0$ と $bold(v)$ のなす角を $theta$ とすると、外積の大きさは $v_0 abs(bold(v)) sin theta$ です。$sin theta <= 1$ なので
    $ g x = v_0 abs(bold(v)) sin theta <= v_0 sqrt(v_0^2 - 2 g z) $
    です。両辺を $g$ で割ると、$x$ の上限が出ます。
    $ x <= (v_0 sqrt(v_0^2 - 2 g z)) / g $

    #kotae[$abs(bold(v)_0 times bold(v)) = g x$。$x$ は $v_0 sqrt(v_0^2 - 2 g z) \/ g$ を超えられない。]

    #strong[(2)]　等号が成り立つのは $sin theta = 1$、つまり $bold(v)_0$ と $bold(v)$ が直交するときです。そうなる投げ方が本当にあるかを調べます。

    $0 < alpha < 90 degree$ の角で上向きに投げたとき、速度が $bold(v)_0$ と直交する時刻を $t_*$ とします。$bold(v)_0$ と $bold(g)$ の内積は $-g v_0 sin alpha$ なので、直交の条件は
    $ bold(v)_0 dot (bold(v)_0 + t_* bold(g)) = v_0^2 - g v_0 sin alpha dot t_* = 0 quad "より" quad t_* = v_0 / (g sin alpha) $
    です。この時刻の高さを $z = v_0 sin alpha dot t - g t^2 \/ 2$ から計算すると
    $ z = v_0^2 / g - v_0^2 / (2 g sin^2 alpha) = v_0^2 / (2 g) (2 - 1 / (sin^2 alpha)) = v_0^2 / (2 g) (1 - 1 / (tan^2 alpha)) $
    です。最後の等号では、$1 \/ sin^2 alpha = 1 + 1 \/ tan^2 alpha$ を使いました。

    この式を $tan alpha$ について解きます。両辺に $2 g \/ v_0^2$ をかけて整理すると
    $ 1 / (tan^2 alpha) = 1 - (2 g z) / v_0^2 = (v_0^2 - 2 g z) / v_0^2 quad "より" quad tan alpha = v_0 / sqrt(v_0^2 - 2 g z) $
    です。$2 g z < v_0^2$ なら右辺は正の数なので、これを満たす $alpha$ が0と $90 degree$ のあいだにちょうど1つあります。この角で投げると、時刻 $t_*$ に高さ $z$ で直交し、(1) の等号が成り立ちます。どの高さでも、上限にちょうど届く投げ方があるのです。

    数値を入れます。がけの上が原点なので、海面は $z = -30$~m です。海面に着くときの速さは
    $ abs(bold(v)) = sqrt(14^2 + 2 times 9.8 times 30) = sqrt(196 + 588) = sqrt(784) = 28 "m/s" $
    です。いちばん遠い水平距離と、そのときの角は
    $ x = (14 times 28) / 9.8 = 40 "m", quad tan alpha = 14 / 28 = 1 / 2 $
    です。$tan 27 degree approx 0.51$ なので、$alpha$ は約 $27 degree$ です。

    $alpha = 45 degree$ では、速度の成分はどちらも $14 \/ sqrt(2) = 7 sqrt(2)$~m/s です。海面に着く時刻は、$7 sqrt(2) t - 4.9 t^2 = -30$ の正の解で
    $ t = (7 sqrt(2) + sqrt(98 + 588)) / 9.8 = (7 sqrt(2) + 7 sqrt(14)) / 9.8 $
    です。水平距離は、これに $7 sqrt(2)$ をかけて
    $ x = (98 + 98 sqrt(7)) / 9.8 = 10 (1 + sqrt(7)) approx 36.5 "m" $
    です。$45 degree$ より低く投げたほうが、3.5 m 遠くまで届きます。

    #kotae[$bold(v)_0$ と $bold(v)$ が直交するとき。$tan alpha = v_0 \/ sqrt(v_0^2 - 2 g z)$。\ がけの上からは 40 m（$tan alpha = 1 \/ 2$）で、$45 degree$ の約 36.5 m より遠い。]

    #strong[(3)]　(1) の不等式は、両辺が0以上なので、$g x <= v_0 sqrt(v_0^2 - 2 g z)$ の両辺を2乗しても同じ意味です。
    $ g^2 x^2 <= v_0^2 (v_0^2 - 2 g z) $
    $z$ について解くと、次のようになります（$x = 0$ では、真上に投げたときの最高点 $v_0^2 \/ (2 g)$ までの範囲と一致します）。
    $ z <= v_0^2 / (2 g) - (g x^2) / (2 v_0^2) $

    等号の点には、(2) で見たとおり届きます。では、この範囲の内側の点には、どこにでも届くでしょうか。軌道の式を $T = tan alpha$ で書くと、$1 \/ cos^2 alpha = 1 + T^2$ なので
    $ z = x T - (g x^2) / (2 v_0^2) (1 + T^2) $
    です。点 $(x, z)$（$x > 0$）を決めると、これは $T$ の2次方程式です。
    $ (g x^2) / (2 v_0^2) T^2 - x T + (z + (g x^2) / (2 v_0^2)) = 0 $
    実数の解 $T$ があれば、その角で投げればよいことになります。解がある条件は、判別式が0以上であることです。
    $ x^2 - 4 dot (g x^2) / (2 v_0^2) (z + (g x^2) / (2 v_0^2)) >= 0 $
    両辺を正の $2 g x^2 \/ v_0^2$ で割ると $v_0^2 \/ (2 g) - z - g x^2 \/ (2 v_0^2) >= 0$ で、上の不等式と同じ条件です。だから、範囲の内側の点には、どこにでも届きます。

    $v_0 = 14$~m/s では $v_0^2 \/ (2 g) = 10$~m、$g \/ (2 v_0^2) = 1 \/ 40$ （1/m）なので、範囲は $z <= 10 - x^2 \/ 40$（m）です。図1の左が、その範囲です。

    #zu([1], fig1, [左：$v_0 = 14$~m/s で届く範囲（色の部分）と、その縁 $z = 10 - x^2 \/ 40$（破線）。青い線は $tan alpha = 1 \/ 2$ と、$alpha = 45 degree$、$60 degree$、$75 degree$ の軌道で、どれも縁に1点で触れる。右：$beta = 30 degree$ の斜面。いちばん遠い点へは、斜面と鉛直のちょうどまん中の向きに投げる。])

    次に、斜面です。原点から斜面に沿って距離 $s$ だけ上がった点は $(x, z) = (s cos beta, s sin beta)$ です。この点に届く条件は、範囲の不等式に入れて
    $ s sin beta <= v_0^2 / (2 g) - (g s^2 cos^2 beta) / (2 v_0^2) $
    です。両辺に $2 g \/ v_0^2$ をかけ、$sigma = g s \/ v_0^2$ とおいて左辺に集めると
    $ sigma^2 cos^2 beta + 2 sigma sin beta - 1 <= 0 $
    です。$cos^2 beta = (1 + sin beta)(1 - sin beta)$ を使うと、左辺は因数分解できます。
    $ {(1 + sin beta) sigma - 1} {(1 - sin beta) sigma + 1} <= 0 $
    2つ目のかっこは正なので、1つ目のかっこが0以下です。したがって $sigma <= 1 \/ \(1 + sin beta\)$ で、いちばん遠い落下点までの距離は
    $ s_"max" = v_0^2 / (g (1 + sin beta)) $
    です。放物線と直線は、2点より多くでは交わりません。1つ目が原点、2つ目が落下点なので、球が途中で斜面にぶつかることはありません。

    投げる向きは、(2) の $tan alpha = v_0 \/ sqrt(v_0^2 - 2 g z)$ に $z = s_"max" sin beta$ を入れて求めます。
    $ v_0^2 - 2 g z = v_0^2 (1 - (2 sin beta) / (1 + sin beta)) = v_0^2 (1 - sin beta) / (1 + sin beta) $
    これを (2) の式の2乗に入れると
    $ tan^2 alpha = (1 + sin beta) / (1 - sin beta) $
    です。右辺を半角の形にします。$sin beta = -cos(90 degree + beta)$ なので、$gamma = 45 degree + beta \/ 2$ とおくと
    $ 1 + sin beta = 1 - cos 2 gamma = 2 sin^2 gamma, quad 1 - sin beta = 1 + cos 2 gamma = 2 cos^2 gamma $
    です。よって $tan^2 alpha = tan^2 gamma$ で、どちらの角も0と $90 degree$ のあいだにあるので
    $ alpha = 45 degree + beta / 2 = (beta + 90 degree) / 2 $
    です。斜面の角 $beta$ と、鉛直上向きの角 $90 degree$ の、ちょうどまん中です。

    $beta = 30 degree$ では、$s_"max" = 196 \/ (9.8 times 1.5) approx 13.3$~m、$alpha = 60 degree$ です（図1の右）。

    #kotae[届く範囲は $z <= v_0^2 \/ (2 g) - g x^2 \/ (2 v_0^2)$（図1の左）。\ 斜面では $v_0^2 \/ {g (1 + sin beta)}$ まで届き、$alpha = 45 degree + beta \/ 2$ で、斜面と鉛直上向きのなす角を2等分する向き。$beta = 30 degree$ なら 13.3 m、$60 degree$。]
  ]
  #verify(
    unit: [$g x$ は (m/s²) × m = m²/s² で、2つの速度の外積の単位 (m/s)² と同じです。$v_0 sqrt(v_0^2 - 2 g z) \/ g$ も $v_0^2 \/ g$ も、(m/s)² ÷ (m/s²) = m で、長さです。],
    limit: [$z = 0$ とすると、上限は $v_0^2 \/ g$、$tan alpha = 1$ で、平らな地面では $45 degree$ がいちばん遠い、という知っている結果に戻ります。斜面の答えも、$beta -> 0$ で同じ値になり、$beta -> 90 degree$ では $v_0^2 \/ (2 g)$、$alpha -> 90 degree$ で、真上に投げたときの高さになります。],
    number: [$tan alpha = 1 \/ 2$ の投げ方を直接計算します。$cos alpha = 2 \/ sqrt(5)$、$sin alpha = 1 \/ sqrt(5)$ で、$t_* = 14 sqrt(5) \/ 9.8 = 10 sqrt(5) \/ 7 approx 3.2$~s です。
      $ x = 28 / sqrt(5) times (10 sqrt(5)) / 7 = 40 "m", quad z = 14 / sqrt(5) times (10 sqrt(5)) / 7 - 4.9 times 500 / 49 = 20 - 50 = -30 "m" $
      たしかに、40 m 先の海面に着きます。],
  )
  #pitfall[
    - がけの上からも $45 degree$ がいちばん遠いとする誤り：$45 degree$ がいちばん遠いのは、同じ高さに落ちるときだけです。ここでは約 36.5 m で、40 m に届きません。$45 degree$ のとき、海面での速度との内積が $98 (1 - sqrt(7)) < 0$ で、直交していないことで気づけます。
    - (1) の上限を出しただけで「そこまで届く」とする誤り：不等式は「これより遠くへは届かない」ことしか言っていません。この問題では上限にちょうど届くので、値の食いちがいからは気づけません。答案に、等号が成り立つ投げ方が書いてあるかを見直します。
    - 斜面では「斜面から $45 degree$ 上」に投げればよいとする誤り：$beta = 30 degree$ なら $alpha = 75 degree$ で、落下点は約 9.8 m 先です。水平から $45 degree$ に投げても同じ約 9.8 m で、そのまん中の $60 degree$ のほうが遠い（13.3 m）ことで気づけます。
  ]
  #further[
    届く範囲の縁の放物線は、投げた点を焦点にもちます。斜面の答え $v_0^2 \/ {g (1 + sin beta)}$ は、焦点から見て角 $beta$ の向きにある、縁までの距離です。
  ]
]
