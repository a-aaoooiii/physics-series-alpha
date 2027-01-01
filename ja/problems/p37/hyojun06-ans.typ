#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図3：1/(k_B χ)（K）。どちらも T_c = 120 K。橙＝T + 60（θ = 60 K、z|J|/k_B = 90 K、z_2J_2/k_B = 30 K）、灰＝T + 120（J_2 = 0）。左へのばした線は破線
#let fig-inv = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.0165
  let sy = 0.0088
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-150 * sx, 0), (300 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 420 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((300 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$T$（K）])
  content((0, 420 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$1 \/ (k_upright(B) chi)$（K）])
  for (k, t) in ((-120, [$-120$]), (-60, [$-60$]), (120, [$120$（$T_upright(c)$）]), (240, [$240$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  content((0.08, -0.14), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$0$])
  line((120 * sx, 0), (120 * sx, 240 * sy), stroke: (paint: c.line, thickness: 0.6pt, dash: "dotted"))
  line((-120 * sx, 0), (120 * sx, 240 * sy), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  line((120 * sx, 240 * sy), (255 * sx, 375 * sy), stroke: (paint: c.sub, thickness: 1.2pt))
  line((-60 * sx, 0), (120 * sx, 180 * sy), stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  line((120 * sx, 180 * sy), (255 * sx, 315 * sy), stroke: (paint: c.orange, thickness: 1.4pt))
  content((260 * sx, 375 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$J_2 = 0$（$theta = 120$~K）])
  content((260 * sx, 315 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$J_2 > 0$（$theta = 60$~K）])
})

// 図2：χ（1/(k_B T_c) を単位）。τ < 1 は m_s を媒介に τ = m/artanh m、χ = (1−m²)/(τ+1−m²)。τ > 1 は 1/(1+τ)
#let fig-chi = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.0
  let sy = 4.6
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (2.45 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 0.66 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.45 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$T \/ T_upright(c)$])
  content((0, 0.66 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$chi times k_upright(B) T_upright(c)$])
  for (k, t) in ((0.5, [$0.5$]), (1, [$1$]), (1.5, [$1.5$]), (2, [$2$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (k, t) in ((0.25, [$0.25$]), (0.5, [$0.5$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  line((sx, 0), (sx, 0.5 * sy), stroke: (paint: c.line, thickness: 0.6pt, dash: "dotted"))
  let pt(m) = { let tq = 2 * m / calc.ln((1 + m) / (1 - m)); (tq * sx, (1 - m * m) / (tq + 1 - m * m) * sy) }
  let ms = range(1, 100).map(i => i / 100) + (0.995, 0.999, 0.9999, 0.999999, 0.99999999)
  line((sx, 0.5 * sy), ..ms.map(pt), (0, 0), stroke: (paint: c.orange, thickness: 1.4pt))
  curve(x => (x * sx, 1 / (1 + x) * sy), 1, 2.3, stroke: (paint: c.orange, thickness: 1.4pt))
  circle((0.7282 * sx, 0.3308 * sy), radius: 0.07, fill: c.red, stroke: none)
  content((0.67 * sx, 0.35 * sy), anchor: "east", lab(size: 8pt, fill: c.red)[$m_"s" = 0.80$ \ で $0.33$])
  circle((sx, 0.5 * sy), radius: 0.07, fill: c.ink, stroke: none)
  content((1.06 * sx, 0.53 * sy), anchor: "west", lab(size: 8pt)[$T_upright(c)$ で $0.5$（折れ曲がる）])
})

#solution([6], level: "hyojun", title: [互い違いにそろう磁石に、磁場をかける], aim: [2つの平均を別々に置いて、平均場近似の連立の式を立て、つり合いからのずれを1次まで計算すること。どの磁場への応答が発散するかを、秩序変数から説明すること。], fuda: "37-5, 37-6", back: [第5節の自己無撞着方程式と磁化率、第6節の秩序変数])[
  #plan[
    白の格子点が感じるのは黒の平均で、黒の格子点が感じるのは白の平均です。そこで、式を2本立てます。弱い磁場への応答は、どちらの式も1次まで展開して、連立方程式を解きます。

    和 $m_"白" + m_"黒"$ と差 $m_"白" - m_"黒"$ に分けると、2つの式が別々に解けます。和が磁化、差が秩序変数です。
  ]
  #solve[
    #strong[(1)]　白の向き $sigma$ を含むエネルギーを書きます。隣の黒 $z$ 個の向きを、平均 $m_"黒"$ で置きかえます。
    $ abs(J) sigma z m_"黒" - h sigma = -sigma (h - z abs(J) m_"黒") $
    感じる磁場は $h - z abs(J) m_"黒"$ なので、向きの平均は、次の1つ目の式になります。黒も同じです。
    $ m_"白" = tanh beta (h - z abs(J) m_"黒"), quad m_"黒" = tanh beta (h - z abs(J) m_"白") $
    $h = 0$ で $m_"黒" = -m_"s"$ を1つ目に入れると $m_"s" = tanh (beta z abs(J) m_"s")$ です。2つ目からも、$tanh$ が奇関数なので同じ式が出ます。これは、強さ $abs(J)$ の強磁性の式と同じです。右辺の原点での傾き $beta z abs(J) = T_upright(c) \/ T$ が1をこえると、0でない解が現れます。
    #kotae[$m_"白" = tanh beta (h - z abs(J) m_"黒")$、$m_"黒" = tanh beta (h - z abs(J) m_"白")$。\ $h = 0$ では $m_"s" = tanh (m_"s" T_upright(c) \/ T)$ で、$T < T_upright(c)$ で $m_"s" eq.not 0$。]

    #strong[(2)]　$T < T_upright(c)$ で考えます。$m_"白" = m_"s" + delta_"白"$、$m_"黒" = -m_"s" + delta_"黒"$ とおきます。$tanh$ の微分は $1 - tanh^2$ なので、$h = 0$ のつり合いのところでは、白でも黒でも $1 - m_"s"^2$ です。中身の変化にこれをかけ、$beta z abs(J)$ を $T_upright(c) \/ T$ と書くと
    $ delta_"白" = (1 - m_"s"^2) (beta h - T_upright(c) / T delta_"黒"), quad delta_"黒" = (1 - m_"s"^2) (beta h - T_upright(c) / T delta_"白") $
    です。$T > T_upright(c)$ でも、$m_"s" = 0$ とすれば、この式のまま使えます。

    2つの式を辺々引くと、次の式になります。
    $ [1 - (1 - m_"s"^2) T_upright(c) / T] (delta_"白" - delta_"黒") = 0 $
    $(1 - m_"s"^2) T_upright(c) \/ T$ は1より小さい値です。$T > T_upright(c)$ では $T_upright(c) \/ T < 1$ だからです。$T < T_upright(c)$ では、これは図で解いたときの、交点 $m_"s"$ での曲線の傾きで、交点では直線 $y = m$ よりゆるやかだからです。したがって $delta_"白" = delta_"黒"$ です。$m_"s"$ は和で消えるので、これが $m$ です。
    $ m [1 + (1 - m_"s"^2) T_upright(c) / T] = (1 - m_"s"^2) h / (k_upright(B) T) $
    両辺に $T \/ T_upright(c)$ をかけて、$m \/ h$ について解きます。
    $ chi = 1 / (k_upright(B) T_upright(c)) dot (1 - m_"s"^2) / (T \/ T_upright(c) + 1 - m_"s"^2) $

    $T > T_upright(c)$ では、$m_"s" = 0$ から $chi = 1 \/ [k_upright(B) (T + T_upright(c))]$ です。隣がそろうほど逆向きに押されるので、影響し合わないときの $1 \/ (k_upright(B) T)$ より小さくなります。

    $T_upright(c)$ では、上から近づいても下から近づいても $m_"s" = 0$ なので、$1 \/ (2 k_upright(B) T_upright(c))$ でつながっています。$m_"s" = 0.80$ では、$m_"s" T_upright(c) \/ T = ln 3$ から $T = (0.80 \/ 1.099) T_upright(c) approx 0.728 T_upright(c)$ です。$1 - m_"s"^2 = 0.36$ なので
    $ chi = 1 / (k_upright(B) T_upright(c)) dot 0.36 / (0.728 + 0.36) approx 0.33 / (k_upright(B) T_upright(c)) $
    です。$T -> 0$ では、$m_"s"$ が急に1に近づくので、$1 - m_"s"^2$ は $T \/ T_upright(c)$ よりずっと速く0に近づき、$chi -> 0$ です。低温では、どの向きも隣からの強い磁場で固定され、弱い磁場では動かないのです。グラフは、$T_upright(c)$ で折れ曲がった山になります（図2）。
    #kotae[$chi = (1 - m_"s"^2) \/ [k_upright(B) (T + (1 - m_"s"^2) T_upright(c))]$（$T > T_upright(c)$ では $m_"s" = 0$）。\ 値は、$1 \/ (k_upright(B) T_upright(c))$ の $0.5$ 倍（$T_upright(c)$）、$0.33$ 倍（$0.728 T_upright(c)$）、0（$T -> 0$）。]
    #zu([2], fig-chi, [この磁石の磁化率。$T_upright(c)$ で折れ曲がった山になるが、発散しない。])

    #strong[(3)]　$T > T_upright(c)$ では $m_"s" = 0$ なので、(2) の式のずれは、平均そのものです。白の $h$ を $h'$、黒の $h$ を $-h'$ にし、辺々引いて2で割ると
    $ m_"s" = beta h' + T_upright(c) / T m_"s" quad "より" quad m_"s" / h' = 1 / (k_upright(B) (T - T_upright(c))) $
    です。黒の平均が下向きになると、白はますます上を向きます。互いに強め合うので、(2) と符号が逆になり、$T_upright(c)$ で発散します。

    強磁性では、一様な磁場が、秩序変数である磁化を直接そろえていました。この磁石の秩序変数は $m_"s"$ で、一様な磁場は、白と黒を同じ向きに押すだけなので、$m_"s"$ をそろえません。だから、一様な磁場への応答は発散しません。
    #kotae[$m_"s" \/ h' = 1 \/ [k_upright(B) (T - T_upright(c))]$。発散するのは、秩序変数を直接そろえる磁場への応答。]

    #strong[(4)]　白の格子点は、隣の黒から $-z abs(J) m_"黒"$、同じ色の相手から $z_2 J_2 m_"白"$ の磁場を感じます。$T > T_upright(c)$ で磁場が弱いときは $tanh x approx x$ なので、両辺に $k_upright(B) T$ をかけて
    $ k_upright(B) T m_"白" = h - z abs(J) m_"黒" + z_2 J_2 m_"白", quad k_upright(B) T m_"黒" = h - z abs(J) m_"白" + z_2 J_2 m_"黒" $
    です。辺々足して2で割ると $m$ の式に、辺々引いて2で割ると $m_"s"$ の式になります。
    $ k_upright(B) T m = h - (z abs(J) - z_2 J_2) m, quad k_upright(B) T m_"s" = (z abs(J) + z_2 J_2) m_"s" $
    1つ目から、$1 \/ chi = h \/ m = k_upright(B) T + z abs(J) - z_2 J_2$ です。これが0になる温度が $-theta$ です。2つ目は、(1) で見た原点での傾きの条件で、両辺の係数が等しくなる温度が $T_upright(c)$ です。
    $ k_upright(B) theta = z abs(J) - z_2 J_2, quad k_upright(B) T_upright(c) = z abs(J) + z_2 J_2 $

    違う色どうしの相互作用は、互い違いにそろうのを助け、一様な磁場には逆らいます。同じ色どうしの相互作用は、そのどちらも助けます。だから、$T_upright(c)$ には和が、$theta$ には差が出てきます。$T_upright(c)$ だけを測っても、和しかわかりません。

    測った2つの温度の和と差を、それぞれ2で割ります（図3）。
    $ (z abs(J)) / k_upright(B) = (120 + 60) / 2 "K" = 90 "K", quad (z_2 J_2) / k_upright(B) = (120 - 60) / 2 "K" = 30 "K" $
    #kotae[$k_upright(B) T_upright(c) = z abs(J) + z_2 J_2$、$k_upright(B) theta = z abs(J) - z_2 J_2$。90 K と 30 K。]
    #zu([3], fig-inv, [磁化率の逆数を $k_upright(B)$ で割った値。そろい始める温度が同じ 120 K でも、同じ色どうしの相互作用があると（橙）、直線は低いほうへずれ、のばした先は $-120$~K でなく $-60$~K になる。])
  ]
  #verify(
    unit: [$h$ はエネルギーで、$m$ は単位のない数なので、$chi$ の単位は 1/J です。$1 \/ (k_upright(B) T)$ とそろっています。],
    limit: [$J -> 0$ では $T_upright(c) -> 0$ で、(2) の $chi$ は、影響し合わない磁気モーメントの $1 \/ (k_upright(B) T)$ にもどります。(4) で $J_2 = 0$ とすると、$theta = T_upright(c)$ です。],
    number: [(2) を、近似しない式で確かめます。$T = 0.728 T_upright(c)$、$h = 0.010 k_upright(B) T_upright(c)$ として、(1) の2つの式を計算機でくり返し解くと、$m approx 0.0033$ です。$h$ で割ると $0.33 \/ (k_upright(B) T_upright(c))$ で、一致します。],
  )
  #pitfall[
    #slip([(1) で、白も黒も同じ平均 $m$ で置きかえ、$m = tanh beta (h - z abs(J) m)$ とする], [白と黒の違いを、はじめから消しています。], [$h = 0$ の解は、どの温度でも $m = 0$ だけになり、転移が見えません。$T > T_upright(c)$ の磁化率は (2) と同じになるので、そこでは気づけません。])
    #slip([(2) で、$T < T_upright(c)$ でも $chi = 1 \/ [k_upright(B) (T + T_upright(c))]$ を使う], [$T_upright(c)$ の下では、つり合いの点が $plus.minus m_"s"$ に移り、$tanh$ の傾きが1より小さくなっています。], [$T -> 0$ で $1 \/ (k_upright(B) T_upright(c))$ となり、すっかりそろった低温のほうが動きやすいという、逆の結果になります。])
    #slip([(4) で、$theta$ はいつも $T_upright(c)$ に等しいとする], [等しいのは、違う色どうしの相互作用だけのときです。], [$z abs(J) \/ k_upright(B)$ が、$T_upright(c)$ からは 120 K、$theta$ からは 60 K と、食いちがう2つの値になります。])
  ]
  #further[
    そろう向きに垂直な磁場をかけると、向きを少しだけ傾けられる磁気モーメントなら、低温でも応答が残ります。測る向きによる違いから、どの向きに互い違いにそろっているかがわかります。量子力学の磁気モーメントを使った扱いは、第54巻第2節「強磁性」に出てきます。
  ]
]
