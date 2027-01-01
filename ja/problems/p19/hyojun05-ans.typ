#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2(a)：B_y / B0 と z / a。青：一様な電流、緑の破線：中央に集まった電流 J ∝ 1 − z²/a²
#let fig-by = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.15, 1.15)
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((-sx, -1.35 * sy), (sx, 1.35 * sy), fill: c.orange-l, stroke: none)
  line((-2.0 * sx, 0), (2.05 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.05 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  line((0, -1.4 * sy), (0, 1.5 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 1.5 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$B_y$])
  line((-1.9 * sx, sy), (-sx, sy), (sx, -sy), (1.9 * sx, -sy), stroke: (paint: c.blue, thickness: 1.3pt))
  fplot(u => -1.5 * (u - calc.pow(u, 3) / 3), -1, 1, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 1.2pt, dash: "dashed"))
  for (u, tx, an) in ((-1, [$-a$], "north-east"), (1, [$a$], "south-west")) {
    line((u * sx, -0.05), (u * sx, 0.05), stroke: st)
  }
  content((-sx - 0.04, -0.08), anchor: "north-east", lab(size: 8pt)[$-a$])
  content((sx + 0.04, 0.08), anchor: "south-west", lab(size: 8pt)[$a$])
  content((-1.9 * sx - 0.06, sy), anchor: "east", lab(size: 8pt)[$B_0$])
  content((1.9 * sx + 0.06, -sy), anchor: "west", lab(size: 8pt)[$-B_0$])
})
// 図2(b)：円筒を縦に半分に割った片方。外向きの力（赤）と、切り口の張力（青）
#let fig-half = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.25
  curve(t => (R * calc.cos(t), R * calc.sin(t)), 0deg, 180deg, stroke: (paint: c.ink, thickness: 2.2pt))
  for t in (15deg, 40deg, 65deg, 90deg, 115deg, 140deg, 165deg) {
    arr((R * calc.cos(t) * 1.04, R * calc.sin(t) * 1.04), (1.42 * R * calc.cos(t), 1.42 * R * calc.sin(t)), color: c.red, w: 0.9pt)
  }
  content((0.1, 1.45 * R), anchor: "south", lab(size: 8pt, fill: c.red)[面積あたり $p$])
  for s in (-1, 1) {
    arr((s * R, 0), (s * R, -0.85), color: c.blue, w: 1.2pt)
    content((s * (R + 0.1), -0.6), anchor: if s > 0 { "west" } else { "east" }, lab(fill: c.blue)[$T$])
  }
  line((-R, 0), (R, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, 0), (R * calc.cos(65deg), R * calc.sin(65deg)), stroke: (paint: c.sub, thickness: 0.5pt))
  line((0, 0), (0, R), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((0.18, 0.55), anchor: "south", lab(size: 8pt)[$theta$])
  content((0, -0.08), anchor: "north", lab(size: 8pt)[直径 $2 R$])
})

#solution([5], level: "hyojun", title: [電流の板は、自分をしめつける], aim: [厚みのある電流の層が、自分のつくる磁場から受ける力を求めること。力が層の両側の磁場だけで決まることを示し、磁石の見積もりに使うこと。], fuda: "19-3, 19-7, 19-8, 18-4", back: [第3節の $bold(J) times bold(B)$、第7節の $op("rot") bold(B) = mu_0 bold(J)$、第8節の面電流とソレノイド、第18巻第4節の導体表面の力])[
  #plan[
    対称性とアンペールの法則で磁場を求め、力 $bold(J) times bold(B)$ を厚さの向きに足し合わせます。分布によらないことを示すには、$J_x$ を $B_y$ の微分で書きかえます。すると、足し合わせる量が「$B_y^2$ の微分」になり、積分は両端の値だけで決まります。(3) も同じ計算です。
  ]
  #solve[
    #strong[(1)]　板は $x$、$y$ の向きにずらしても変わらず、電流は $+x$ の向きなので、無限に広い面電流と同じ対称性から、磁場は $bold(B) = B_y (z) bold(e)_y$ で、$B_y (-z) = -B_y (z)$ です。

    $y z$ 平面の上に、$y$ の向きの長さ $L$、上下の辺が高さ $z$ と $-z$（$z > 0$）の長方形をとり、$+x$ の側から見て反時計回りにたどります。下の辺は $+y$ の向き、上の辺は $-y$ の向きなので、循環は $L B_y (-z) - L B_y (z) = -2 L B_y (z)$ です。長方形を通る電流は、$z <= a$ なら $J times 2 z L$、$z >= a$ なら $K L$（$K = 2 a J$）です。アンペールの法則から
    $ B_y = -mu_0 J z quad (abs(z) <= a), quad B_y = minus.plus (mu_0 K) / 2 quad (z > a "で" -"、" z < -a "で" +) $
    です（図2(a) の青の線）。
    #kotae[中は $B_y = -mu_0 J z$、外は一定で、大きさ $B_0 = mu_0 K \/ 2$（上で $-y$、下で $+y$ の向き）。]

    #strong[(2)]　体積 1 m³ あたりの力は
    $ bold(J) times bold(B) = J_x bold(e)_x times B_y bold(e)_y = J_x B_y bold(e)_z $
    です。上半分では $B_y < 0$ なので、力は $-z$ の向き、つまり中央の面へ向かいます。一様な場合は、$z$ で足し合わせて
    $ integral_0^a J_x B_y dif z = -mu_0 J^2 integral_0^a z dif z = -(mu_0 J^2 a^2) / 2 $
    です。$B_0 = mu_0 K \/ 2 = mu_0 J a$ なので、大きさは $B_0^2 \/ (2 mu_0)$ です。

    次に、$J_x$ が一様でない場合です。$op("rot") bold(B) = mu_0 bold(J)$ の $x$ 成分は、$B_z = 0$ なので
    $ -(dif B_y) / (dif z) = mu_0 J_x quad "つまり" quad J_x = -1 / mu_0 (dif B_y) / (dif z) $
    です。これを力の積分に入れると、中身が $B_y^2$ の微分になります。
    $ integral_0^a J_x B_y dif z = -1 / mu_0 integral_0^a B_y (dif B_y) / (dif z) dif z = -1 / (2 mu_0) [B_y (a)^2 - B_y (0)^2] $

    $J_x$ が上下対称なら、磁場は中央の面について逆向きなので $B_y (0) = 0$ です。板の外では、長方形を通る電流が $K L$ なので、分布によらず $B_y (a) = -mu_0 K \/ 2 = -B_0$ です。したがって、力はいつも $-B_0^2 \/ (2 mu_0)$ で、一様な場合と同じです。
    #kotae[中央の面へ向かう向きで、大きさ $B_0^2 \/ (2 mu_0)$。\ 力の積分が $B_y^2 \/ (2 mu_0)$ の変化になり、両端の磁場だけで決まるから、分布によらない。]

    #strong[(3)]　円筒座標で、電流は $bold(e)_phi$ の向き、磁場は軸の向きで、どちらも軸からの距離 $s$ だけで決まります。$op("rot") bold(B) = mu_0 bold(J)$ の $bold(e)_phi$ 成分は $-upright(d) B_z \/ upright(d) s = mu_0 J_phi$ です。体積 1 m³ あたりの力は $J_phi bold(e)_phi times B_z bold(e)_z = J_phi B_z bold(e)_s$ で、外向きです。層は薄いので、層の内側と外側で面積の違いを無視して、層をまたいで足し合わせます。
    $ integral J_phi B_z dif s = -1 / mu_0 integral B_z (dif B_z) / (dif s) dif s = -1 / (2 mu_0) (0 - B^2) = B^2 / (2 mu_0) $
    層の内側の磁場が $B$、外側が0であることだけを使ったので、層の中の電流の分布によりません。

    巻き線の、軸の向き 1 m あたりの電流は $K = B \/ mu_0$ なので、$K times B$ は $B^2 \/ mu_0$ です。力がその半分になるのは、電流の全部が磁場 $B$ の中にあるわけではないからです。層の中で磁場は $B$ から0まで変わり、電流が受ける磁場は、電流の量で重みをつけて平均すると、内側と外側のちょうど中間の $B \/ 2$ です。

    導体の表面の電荷も同じです。電荷の層の中で、電場は0から $sigma \/ epsilon_0$ まで変わり、電荷が受ける電場は、平均すると $sigma \/ (2 epsilon_0)$ です。どちらも、跳びをつくっているのが、力を受ける層そのものなので、受ける場は両側の平均になります。
    #kotae[層をまたぐ $B_z^2 \/ (2 mu_0)$ の変化から、外向きに $B^2 \/ (2 mu_0)$。\ 層の中の電流や電荷が受ける場は、両側の場の平均なので、半分になる。]

    #zu([2], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 14mm, row-gutter: 5pt, align: center + bottom,
        fig-by, fig-half,
        [(a) 板の中と外の磁場], [(b) 半分に割った円筒のつり合い],
      )
    }, [(a) 横軸は $z$、色をつけた範囲が板の中。青の実線は一様な電流、緑の破線は中央に集まった電流（$J_x prop 1 - z^2 \/ a^2$）で、$K$ は同じ。途中は違っても、中央の0と表面の $minus.plus B_0$ は同じになる。(b) 外向きの力（赤）を、2つの切り口の張力 $T$（青）で支える。])

    #strong[(4)]　面積あたりの力を $p$ とすると
    $ p = B^2 / (2 mu_0) = 10^2 / (2 times 1.26 times 10^(-6)) approx 4.0 times 10^7 space "N/m"^2 $
    で、大気圧の約400倍です。

    円筒を、軸を含む平面で半分に割り、軸の向きの長さ 1 m の片方を考えます（図2(b)）。割った面に垂直な向きからの角 $theta$ のところの細い帯は、面積が $R dif theta$ で、外向きに $p R dif theta$ の力を受けます。割った面に垂直な成分は $p R cos theta dif theta$ なので、合計は
    $ integral_(-pi \/ 2)^(pi \/ 2) p R cos theta dif theta = 2 p R $
    です。これを、2つの切り口の張力 $T$ ずつで支えるので、$2 T = 2 p R$ です。
    $ T = p R = 4.0 times 10^7 times 0.30 = 1.2 times 10^7 "N" $

    切り口は、厚さを $t$ として、幅 $t$、長さ 1 m の長方形です。面積あたりの張力 $T \/ t$ を $4.0 times 10^8 space "N/m"^2$ 以下にするには
    $ t >= (1.2 times 10^7) / (4.0 times 10^8) = 0.030 "m" $
    が要ります。長さ 1 m あたりの張力は、およそ1200トンの物の重さにあたります。
    #kotae[大気圧の約400倍（$4.0 times 10^7 space "N/m"^2$）。鋼の厚さは 3.0 cm 以上。]
  ]
  #verify(
    unit: [$B^2 \/ mu_0$ の単位は $"T"^2\/("N/A"^2)$ です。$"T" = "N/(A" dot "m)"$ なので $"N"^2\/("A"^2 dot "m"^2) times "A"^2\/"N" = "N/m"^2$ で、面積あたりの力です。],
    limit: [$K$ を同じにして $a -> 0$ とすると、板は薄い面電流になります。力は $B_0^2 \/ (2 mu_0)$ のままで、厚さによりません。上半分と下半分の力は逆向きなので、板全体が受ける力は0です。],
    number: [$J_x = J_0 (1 - z^2 \/ a^2)$ で直接計算します。$K = 4 J_0 a \/ 3$、$B_y = -mu_0 J_0 (z - z^3 \/ (3 a^2))$ から、$integral_0^a J_x B_y dif z = -(2 \/ 9) mu_0 J_0^2 a^2$ です。$B_0 = 2 mu_0 J_0 a \/ 3$ を入れた $-B_0^2 \/ (2 mu_0)$ と一致します。],
  )
  #pitfall[
    #slip([力を「電流×すぐそばの磁場」で $K B$ とする], [電流の層の中で磁場は変わっています。内側の強い磁場を受けるのは、いちばん内側の電流だけです。], [面積あたりの力は $8.0 times 10^7 space "N/m"^2$、鋼の厚さは 6.0 cm と、どちらも2倍になります。層の外側のふちの電流は、磁場0の中にあることを思い出します。])
    #slip([(4) で、力の合計を「$p$ ×半円筒の面積 $pi R$」とする], [力の向きは場所ごとに違うので、大きさだけを足すことはできません。], [張力が $pi p R \/ 2 approx 1.9 times 10^7$~N と大きくなります。横向きの力どうしが打ち消し合うことを、図で確かめます。])
    #slip([(2) で、上半分の力の向きを、板の外へ押し広げる向きとする], [外積の符号の誤りです。$bold(e)_x times bold(e)_y = +bold(e)_z$ ですが、上半分では $B_y$ が負です。], [板を、同じ向きの電流の層を重ねたものとみます。同じ向きの電流は引き合うので、中央へ集まる向きのはずです。])
  ]
  #further[
    面積あたりの力 $B^2 \/ (2 mu_0)$ と同じ式が、第20巻第6節「磁場のエネルギー」で、体積あたりのエネルギーとして出てきます。N/m² と J/m³ は同じ単位です。電流が自分をしめつける力は、第60巻第5節「磁気流体力学とアルヴェン波」で、電気を通す気体を磁場で閉じこめる話につながります。
  ]
]
