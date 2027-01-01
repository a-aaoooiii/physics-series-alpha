#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：T-h 平面の1次転移の線（橙）。(a) 磁場0で1次転移をする磁石：h = 0 の線が T_t で2本に分かれ、傾き ±a0 m1 で右へのびる。
//      (b) 磁場0で2次転移をする磁石：h = 0 の線が T_c の臨界点で終わる。
#let fig-k08a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 4.4
  let hh = 1.45
  let ax(x0, yl) = {
    line((x0, 0), (x0 + w + 0.2, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    line((x0, -hh), (x0 + w + 0.2, -hh), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((x0, -hh), (x0, hh + 0.2), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((x0 + w + 0.26, -hh), anchor: "west", lab(size: 8pt, fill: c.sub)[$T$])
    content((x0 + 0.02, hh + 0.25), anchor: "south-west", lab(size: 8pt, fill: c.sub, yl))
    content((x0 - 0.1, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[0])
  }
  let tick(x, t) = {
    line((x, -hh - 0.06), (x, -hh + 0.06), stroke: 0.6pt + c.sub)
    content((x, -hh - 0.13), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  ax(0, [(a) 磁場0で1次転移　$h$])
  let tt = 2.3
  line((0, 0), (tt, 0), stroke: 1.9pt + c.orange)
  line((tt, 0), (tt + 1.7, 1.25), stroke: 1.9pt + c.orange)
  line((tt, 0), (tt + 1.7, -1.25), stroke: 1.9pt + c.orange)
  tick(tt, [$T_upright(t)$])
  content((1.25, 0.72), lab(size: 8pt)[$m approx +m_1$])
  content((1.25, -0.72), lab(size: 8pt)[$m approx -m_1$])
  content((tt + 1.45, 0), box(fill: white, inset: 1.5pt, lab(size: 8pt)[$m approx 0$]))
  let x1 = w + 1.6
  ax(x1, [(b) 磁場0で2次転移　$h$])
  line((x1, 0), (x1 + tt, 0), stroke: 1.9pt + c.orange)
  circle((x1 + tt, 0), radius: 0.075, fill: c.red, stroke: none)
  content((x1 + tt + 0.1, 0.06), anchor: "south-west", lab(size: 8pt, fill: c.red)[臨界点])
  tick(x1 + tt, [$T_upright(c)$])
  content((x1 + 1.25, 0.72), lab(size: 8pt)[$m > 0$])
  content((x1 + 1.25, -0.72), lab(size: 8pt)[$m < 0$])
})

#solution([8], level: "kihon", title: [磁場をかけると、転移の温度が動く], aim: [2つの相の自由エネルギーが等しいまま動く条件から、1次転移の線の傾きをとびの比で求め、図に表すこと。], fuda: "37-8, 33-7", back: [第8節の1次転移とエントロピーのとび、磁場で起こる1次転移、第33巻のクラウジウス-クラペイロンの式])[
  #plan[転移の点では、2つの相の $f$ が等しくなっています。温度と磁場を少し変えても転移の点の上にいるなら、2つの相の $f$ の変化も等しいはずです。この条件に $dif f = -s dif T - m dif h$ を入れると、$upright(d) T$ と $dif h$ の比が決まります。(3) では、この傾きを、とびの値ごとに読みます。]
  #solve[
    #strong[(1)]　秩序のない相の1つあたりのエントロピーを $s$ とすると、秩序のある相では $s - Delta s$ です。磁化は、それぞれ0と $m_1$ です。$h > 0$ では、磁場のエネルギー $-h m$ が低くなる $+m_1$ のほうが選ばれるからです。転移の線にそって動くとき、2つの相の $dif f$ は等しいので
    $ -s dif T = -(s - Delta s) dif T - m_1 dif h $
    です。両辺に $s dif T$ を足すと $0 = Delta s dif T - m_1 dif h$ なので、$Delta s = a_0 m_1^2$ を入れると、求める式になります。
    $ (dif T_upright(t)) / (dif h) = m_1 / (Delta s) = m_1 / (a_0 m_1^2) = 1 / (a_0 m_1) $

    磁場をかけると、磁化をもつ秩序のある相だけ、自由エネルギーが $h m_1$ 下がります。だから、磁場のないときには秩序のない相のほうが低かった、少し高い温度でも、秩序のある相が勝つようになります。

    圧力と体積では、変化は $dif mu = -s dif T + v dif P$ です（この $mu$ は化学ポテンシャル）。上の $-m dif h$ と比べると、$P$ に $h$ が、$v$ に $-m$ が当たります。秩序のない相から秩序のある相を引いた差をとると、$-m$ の差は $0 - (-m_1) = m_1$ です。クラウジウス-クラペイロンの式で置きかえると $upright(d) h \/ upright(d) T = Delta s \/ m_1$ で、上の結果の逆数になります。
    #kotae[$upright(d) T_upright(t) \/ upright(d) h = m_1 \/ Delta s = 1 \/ (a_0 m_1)$。磁場は、磁化をもつ相だけを下げるので、転移の温度が上がる。\ $P$ に $h$、$v$ に $-m$ が当たる。]

    #strong[(2)]　$h = mu B$ なので、磁場 $B$ に対しては $mu$ をかけて
    $ (dif T_upright(t)) / (dif B) = mu / (a_0 m_1) = (2.0 times 10^(-23)) / (1.0 times 10^(-23) times 0.50) "K/T" = 4.0 "K/T" $
    です。転移の温度を 2.0 K 上げるには $2.0 \/ 4.0 = 0.50$~T が要ります。このとき、保っている温度が、ちょうど転移の温度になります。
    #kotae[1 T あたり 4.0 K 上がる。要る磁場は 0.50 T（これをこえると秩序のある相へ移る）。]

    #strong[(3)]　$h > 0$ の線は $T = T_upright(t) + h \/ (a_0 m_1)$、つまり $h = a_0 m_1 (T - T_upright(t))$ の直線です。$h < 0$ では $-m_1$ の相が選ばれ、$h$ の符号だけが変わるので、$h = -a_0 m_1 (T - T_upright(t))$ です。

    $T < T_upright(t)$ では、$h$ が0を横切ると、$+m_1$ の側と $-m_1$ の側が入れかわります。これも $m$ がとぶ1次転移で、線は $h = 0$ にそってのびます。3本の線は、$T = T_upright(t)$、$h = 0$ の1点で出会います（図1 (a)）。

    磁場0で2次転移をする磁石では、1次転移の線は $h = 0$、$T < T_upright(c)$ だけで、$T_upright(c)$ の臨界点で終わります（図1 (b)）。

    線の傾きは、どれも $upright(d) h \/ upright(d) T = Delta s \/ (text("磁化のとび"))$ です。$h = 0$ の線では、$+m$ と $-m$ の2つの相が対等で、エントロピーが等しくなっています。磁化はとぶのに $Delta s = 0$ なので、傾きは0、つまり水平です。(a) の斜めの線では、秩序のない相とある相のエントロピーが違うので、傾きがつきます。
    #kotae[図1。(a) は $h = 0$ の線と $h = plus.minus a_0 m_1 (T - T_upright(t))$ の3本が1点で出会い、(b) は $h = 0$ の線が臨界点で終わる。\ 傾きは $Delta s \/ (text("磁化のとび"))$ なので、$Delta s = 0$ の線は水平、$Delta s != 0$ の線は斜めになる。]
  ]
  #zu([1], fig-k08a, [$T$ と $h$ の平面の1次転移の線（橙）。(a) 磁場0で1次転移をする磁石。(b) 磁場0で2次転移をする磁石。])
  #verify(
    unit: [$1 \/ (a_0 m_1)$ は K/J で、エネルギー $h$ をかけると K です。(2) の $mu \/ (a_0 m_1)$ は (A·m²) ÷ (J/K) で、A·m² $=$ J/T なので K/T です。],
    number: [谷を直接比べて確かめます。$f = f_0 + a_0 (T - T_0) m^2 + b m^4 + g m^6 - h m$ で、$b = -2.0 times 10^(-21)$~J、$g = 4.0 times 10^(-21)$~J とすると、$m_1 = sqrt(abs(b) \/ (2 g)) = 0.50$ です。0.50 T で2つの谷が同じ高さになる温度を数値で求めると、磁場0のときより 2.0 K 高く、(2) と合います。],
  )
  #pitfall[
    #slip([エントロピーの差の向きを取り違えて、転移の温度が下がるとする], [エントロピーが大きいのは、秩序のない相です。$Delta s$ と $m_1$ で、引き算の順番をそろえる必要があります。], [磁場は向きをそろえる側にはたらくので、秩序のある相の範囲が広がるはずです。温度が下がる答えは、これと逆です。])
    #slip([(2) で、$1 \/ (a_0 m_1) = 2.0 times 10^23$ を、そのまま 1 T あたりの値とする], [(1) の $h$ は磁場 $B$ ではなく、エネルギー $mu B$ です。], [単位が K/J で、K/T になっていません。])
  ]
  #further[磁場を強くしていくと、2つの相の磁化の差はだんだん小さくなり、(a) の斜めの線も、どこかで差が0になって終わります。水の沸騰の線が、臨界点で終わるのと同じです。また、転移の点で磁場を入れたり切ったりすると、潜熱 $T_upright(t) Delta s$ が出入りします。この熱の出入りは、ものを冷やす方法にも使えます。]
]
