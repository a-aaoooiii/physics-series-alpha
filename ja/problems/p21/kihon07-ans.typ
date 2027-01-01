#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：4つの配置。速度（赤）と、磁場から受ける力（紫）。2つとも正の電荷
#let ch(p, n, anc) = {
  import cetz.draw: *
  circle(p, radius: 0.13, fill: c.ink, stroke: none)
  let (x, y) = p
  let q = if anc == "east" { (x - 0.2, y) } else if anc == "north" { (x, y - 0.2) } else if anc == "north-east" { (x - 0.12, y - 0.14) } else { (x, y + 0.2) }
  content(q, anchor: anc, lab(size: 8pt, n))
}
#let fig-k07a = grid(columns: 4, column-gutter: 14pt, row-gutter: 7pt, align: center + bottom,
  cetz.canvas(length: 1cm, {
    import cetz.draw: *
    line((0, 0), (0, 1.8), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    ch((0, 0), [1], "east")
    ch((0, 1.8), [2], "east")
    arr((0.16, 0), (1.05, 0), color: c.red, w: 1.1pt, s: 0.5)
    arr((0.16, 1.8), (1.05, 1.8), color: c.red, w: 1.1pt, s: 0.5)
    content((1.1, 0), anchor: "west", lab(size: 8pt, fill: c.red)[$bold(v)_1$])
    content((1.1, 1.8), anchor: "west", lab(size: 8pt, fill: c.red)[$bold(v)_2$])
    arr((0, 0.16), (0, 0.68), color: c.purple, w: 1.5pt, s: 0.55)
    arr((0, 1.64), (0, 1.12), color: c.purple, w: 1.5pt, s: 0.55)
    content((0.12, 0.5), anchor: "west", lab(size: 8pt, fill: c.purple)[$bold(F)_1$])
    content((0.12, 1.3), anchor: "west", lab(size: 8pt, fill: c.purple)[$bold(F)_2$])
  }),
  cetz.canvas(length: 1cm, {
    import cetz.draw: *
    line((0, 0), (1.7, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    ch((0, 0), [1], "east")
    ch((1.7, 0), [2], "north")
    arr((0.16, 0), (0.95, 0), color: c.red, w: 1.1pt, s: 0.5)
    content((0.7, 0.08), anchor: "south", lab(size: 8pt, fill: c.red)[$bold(v)_1$])
    arr((1.7, 0.16), (1.7, 1.0), color: c.red, w: 1.1pt, s: 0.5)
    content((1.62, 0.8), anchor: "east", lab(size: 8pt, fill: c.red)[$bold(v)_2$])
    arr((0, -0.16), (0, -0.8), color: c.purple, w: 1.5pt, s: 0.55)
    content((0.12, -0.6), anchor: "west", lab(size: 8pt, fill: c.purple)[$bold(F)_1$])
  }),
  cetz.canvas(length: 1cm, {
    import cetz.draw: *
    line((0, 0), (0, 1.8), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    ch((0, 0), [1], "east")
    ch((0, 1.8), [2], "east")
    arr((0.16, 0), (1.05, 0), color: c.red, w: 1.1pt, s: 0.5)
    content((1.1, 0), anchor: "west", lab(size: 8pt, fill: c.red)[$bold(v)_1$])
    let e = 0.09
    circle((0.45, 1.8), radius: 0.13, fill: white, stroke: (paint: c.red, thickness: 0.9pt))
    line((0.45 - e, 1.8 - e), (0.45 + e, 1.8 + e), stroke: (paint: c.red, thickness: 0.9pt))
    line((0.45 - e, 1.8 + e), (0.45 + e, 1.8 - e), stroke: (paint: c.red, thickness: 0.9pt))
    content((0.66, 1.8), anchor: "west", lab(size: 8pt, fill: c.red)[$bold(v)_2$])
  }),
  cetz.canvas(length: 1cm, {
    import cetz.draw: *
    line((0, 0), (1.7, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    ch((0, 0), [1], "north")
    ch((1.7, 0), [2], "north")
    arr((0.16, 0), (0.85, 0), color: c.red, w: 1.1pt, s: 0.5)
    content((0.55, 0.08), anchor: "south", lab(size: 8pt, fill: c.red)[$bold(v)_1$])
    arr((1.86, 0), (2.5, 0), color: c.red, w: 1.1pt, s: 0.5)
    content((2.2, 0.08), anchor: "south", lab(size: 8pt, fill: c.red)[$bold(v)_2$])
  }),
  text(size: 8.5pt)[(a) 和は0], text(size: 8.5pt, weight: "bold")[(b) 和は0でない], text(size: 8.5pt)[(c) 和は0], text(size: 8.5pt)[(d) 和は0],
)

#solution([7], level: "kihon", title: [磁場の力が、作用反作用を満たすのはいつか], aim: [2つの磁場の力の和を1つのベクトルの式にまとめ、0になる条件を読み取ること。和が0でないときに、場の運動量が何をしているかを言えること。], fuda: "21-5, 4-3", back: [第5節の「直角に動く2つの電荷」と電荷と場の運動量の保存、第4巻のベクトル三重積])[
  #plan[磁場からの力は、速度とその場所の磁場の外積に、電荷をかけたものです。2つの力を、同じ公式で展開して足すと、同じ項が消えて、残りがまた1つの三重積にまとまります。

  外積が0になるのは、片方が0か、2つが平行なときです。この条件を、2重の外積に順に使います。]
  #solve[
    #strong[(1)]　共通の係数を $k = mu_0 q_1 q_2 \/ (4 pi r^2)$ と書きます。電荷2が受ける力は $bold(F)_2 = q_2 bold(v)_2 times bold(B)_1$ なので、公式で展開すると
    $ bold(F)_2 = k bold(v)_2 times (bold(v)_1 times hat(bold(r))) = k (bold(v)_1 (bold(v)_2 dot hat(bold(r))) - hat(bold(r)) (bold(v)_1 dot bold(v)_2)) $
    です。電荷1が受ける力は $bold(F)_1 = q_1 bold(v)_1 times bold(B)_2$ で、$bold(B)_2$ の負の符号を前に出すと
    $ bold(F)_1 = -k bold(v)_1 times (bold(v)_2 times hat(bold(r))) = -k (bold(v)_2 (bold(v)_1 dot hat(bold(r))) - hat(bold(r)) (bold(v)_1 dot bold(v)_2)) $
    です。足すと、$hat(bold(r)) (bold(v)_1 dot bold(v)_2)$ の項が打ち消し合います。
    $ bold(F)_1 + bold(F)_2 = k (bold(v)_1 (hat(bold(r)) dot bold(v)_2) - bold(v)_2 (hat(bold(r)) dot bold(v)_1)) $
    かっこの中は、公式で $bold(a) = hat(bold(r))$、$bold(b) = bold(v)_1$、$bold(c) = bold(v)_2$ としたものなので、$hat(bold(r)) times (bold(v)_1 times bold(v)_2)$ です。これで、示す式になります。
    #kotae[展開して足すと、$hat(bold(r)) (bold(v)_1 dot bold(v)_2)$ の項が消え、残りが $hat(bold(r)) times (bold(v)_1 times bold(v)_2)$ になる。]

    #strong[(2)]　和が0になるのは、$bold(v)_1 times bold(v)_2$ が0のときか、0でない $bold(v)_1 times bold(v)_2$ が $hat(bold(r))$ と平行なときです。
    - 1つめの場合：2つの速度が平行（同じ向きか、逆向き）。
    - 2つめの場合：$hat(bold(r))$ が、2つの速度のどちらにも垂直。2つの電荷は、平行な2つの平面の上を別々に動いていて、いま、ちょうど真上と真下にいます。

    4つの配置を図1に描きました。(a) と (d) は速度が平行なので、1つめの場合で0です。(c) は、水平な2つの速度の外積が鉛直の向きで、$hat(bold(r))$ と平行なので、2つめの場合で0です。(b) は、$hat(bold(r))$ が $bold(v)_1$ の向きで、$bold(v)_1 times bold(v)_2$ と垂直です。どちらの場合にも当てはまらないので、0になりません。

    0になる3つも、中身は違います。(a) では、2つの力が、大きさが等しく逆向きです。(c) と (d) では、それぞれの力が、はじめから0です。
    #kotae[$bold(v)_1$ と $bold(v)_2$ が平行な場合と、$hat(bold(r))$ が $bold(v)_1$ と $bold(v)_2$ の両方に垂直な場合。\ (a)、(c)、(d) は0、(b) だけが0でない。]

    #zu([1], fig-k07a, [4つの配置での、速度（赤）と、磁場から受ける力（紫）。電荷はどちらも正。(c) の $bold(v)_2$ は、紙面の表から裏への向き。])

    #strong[(3)]　(b) で、$bold(v)_1$ を右向き、$bold(v)_2$ を上向きとし、速さを $v_1$、$v_2$ とします。電荷1は、電荷2の磁場から下向きの力を受けます。電荷2は、電荷1の進む先にいて、そこでは電荷1の磁場が0なので、磁場の力を受けません。だから、力の和は下向きで、大きさは $k v_1 v_2$ です。2つの電荷の運動量の和は、毎秒この割合で、下向きに増えていきます。

    外からの力はないので、電荷の運動量と、まわりの電磁場の運動量を合わせたものは変わりません。したがって、場の運動量は、電荷の運動量の和とちょうど逆に、上向きに、つまり電荷2の速度の向きに、毎秒 $k v_1 v_2$ の割合で変わっています。電荷が受け取った運動量は、まわりの場が渡したものです。
    #kotae[電荷2の速度 $bold(v)_2$ の向きに、毎秒 $mu_0 q_1 q_2 v_1 v_2 \/ (4 pi r^2)$ の割合で変わる。\ 電荷と場の運動量の和は変わらないので、電荷の分とちょうど逆になる。]
  ]
  #verify(
    unit: [クーロン力の大きさ $q_1 q_2 \/ (4 pi epsilon_0 r^2)$ で割ると、$k v_1 v_2$ は $mu_0 epsilon_0 v_1 v_2 = v_1 v_2 \/ c^2$ 倍です。$v_1 v_2 \/ c^2$ は単位のない数なので、力の単位になっています。],
    limit: [どちらかの電荷が止まっていると、$bold(v)_1 times bold(v)_2 = bold(0)$ で、和は0です。止まった電荷は磁場をつくらず、磁場から力も受けないので、2つの力がどちらも0です。],
    number: [斜めの場合で、(1) の式を確かめます。$hat(bold(r)) = (1, 0, 0)$、$bold(v)_1 = (1, 1, 0)$、$bold(v)_2 = (0, 1, 0)$ とし、力を $k$ の倍数で書きます。別々に計算すると $bold(F)_1 = (1, -1, 0)$、$bold(F)_2 = (-1, 0, 0)$ で、和は $(0, -1, 0)$ です。右辺も $(1, 0, 0) times (0, 0, 1) = (0, -1, 0)$ で、合っています。],
  )
  #pitfall[
    - 「速度が直角なら、いつも和は0にならない」→速度の関係だけでなく、2つを結ぶ向きも関係します。→(c) は速度が直角でも、2つの電荷が互いの速度に垂直な向きに離れているので、0になります。
    - $bold(F)_1$ の計算で、$bold(B)_2$ の $-hat(bold(r))$ の符号を落とす→電荷2から電荷1へ向かう向きは、$hat(bold(r))$ と逆です。→(a) の配置で、2つの力がどちらも下向きになります。$q_1 = q_2$ なら、2つの電荷は入れかえても見分けがつきません。それなのに両方が下へ引かれるのはおかしいので、気づけます。
  ]
  #further[動いている電荷の電場は、クーロンの電場から $v^2 \/ c^2$ ほどの割合でずれます。このずれによる力は、磁場の力と同じくらいの大きさですが、速度が一定なら、2つを結ぶ線の向きを向きます。(1) の和は、この線に垂直なので、ずれを入れても打ち消されません。動く電荷の正確な電場は、第31巻第6節「動く点電荷の場」で求めます。]
]
