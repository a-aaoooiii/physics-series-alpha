#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：温度の対数の軸（1 K 〜 10^4 K）。目安の温度（▼）と、測った熱容量の点（●）
#let fig-scale = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.75
  let X(t) = calc.log(t) * sx
  let st = (paint: c.sub, thickness: 0.5pt)
  let row(y, name, col, light, tr, tv, pts) = {
    rect((X(1), y - 0.17), (X(tr), y + 0.17), fill: c.line, stroke: none)
    rect((X(tr), y - 0.17), (X(tv), y + 0.17), fill: light, stroke: none)
    rect((X(tv), y - 0.17), (X(10000), y + 0.17), fill: col.transparentize(55%), stroke: none)
    line((X(1), y), (X(10000), y), stroke: 0.6pt + c.sub)
    content((-0.15, y), anchor: "east", lab(fill: col)[#name])
    for (t, l) in ((tr, [回転]), (tv, [振動])) {
      line((X(t), y - 0.32), (X(t), y + 0.32), stroke: 1.4pt + col)
      content((X(t), y + 0.36), anchor: "south", lab(size: 8pt, fill: col, l))
    }
    for (t, v) in pts {
      circle((X(t), y), radius: 0.075, fill: c.ink, stroke: none)
      content((X(t), y - 0.27), anchor: "north", lab(size: 8pt)[#v])
    }
  }
  row(2.55, [水素], c.blue, c.blue-l, 87.8, 6329, ((35, $1.50 R$), (273, $2.44 R$)))
  row(1.0, [窒素], c.orange, c.orange-l, 2.86, 3389, ((300, $2.50 R$), (800, $2.78 R$)))
  line((X(1), 0), (X(10000) + 0.48, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  for k in range(0, 5) {
    line((k * sx, -0.07), (k * sx, 0.07), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#(calc.pow(10, k))$])
    if k < 4 { for j in range(2, 10) { line((X(j * calc.pow(10, k)), 0), (X(j * calc.pow(10, k)), 0.05), stroke: (paint: c.sub, thickness: 0.35pt)) } }
  }
  content((X(10000) + 0.55, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$T$（K）])
})

#solution([6], level: "hyojun", title: [回転と振動は、いつ古典の答えが使えなくなるか], aim: [古典の分配関数が1になる温度で、等分配則が使える範囲を見分けること。慣性モーメントが小さいことと、熱容量をほとんど増やさないことのつながりを、正しく言えるようになること。], fuda: "36-2, 36-5, 36-6, 14-2", back: [第2節の分配関数の意味、第5節の等分配則と調和振動子の分配関数、第6節の等分配則の破れ、第14巻第2節のハミルトニアン])[
  #plan[
    回転も振動も、古典の分配関数は、相空間の積分を $h$（変数の組1つごと）で割れば求まります。どれも温度とともに大きくなるので、$z = 1$ となる温度がただ1つ決まります。

    測定の温度が目安よりずっと高ければ等分配則が使え、ずっと低ければ、その運動は熱容量をほとんど増やさないはずです。(3) と (4) では、この1つの物さしだけで、測った値を読みます。
  ]
  #solve[
    #strong[(1)]　変数は、角と運動量の組が2つなので、相空間の積分を $h^2$ で割ります。球面の面積の要素には $sin theta$ がつきますが、角と、それに対応する運動量で積分するときは、つきません。$phi$ の向きの運動量の成分は $p_phi \/ sin theta$ に比例するので、面積の $sin theta$ は、この $1 \/ sin theta$ と打ち消し合うからです。
    $ z_"回" = 1 / h^2 integral_0^(2 pi) dif phi integral_0^pi dif theta integral_(-infinity)^infinity ee^(-beta p_theta^2 \/ (2 I)) dif p_theta integral_(-infinity)^infinity ee^(-beta p_phi^2 \/ (2 I sin^2 theta)) dif p_phi $
    運動量の積分はどちらもガウス積分で、$sqrt(2 pi I \/ beta)$ と $sqrt(2 pi I sin^2 theta \/ beta) = sqrt(2 pi I \/ beta) sin theta$ です。$sin theta$ が出るのは、2つめの幅が $theta$ で変わるからです。これを入れると
    $ z_"回" = 1 / h^2 times 2 pi times (2 pi I) / beta times integral_0^pi sin theta dif theta = (8 pi^2 I k_upright(B) T) / h^2 $
    です（最後の積分は2です）。$z_"回"$ は $1 \/ beta$ に比例するので、$ln z_"回" = -ln beta + ("定数")$ です。これを $beta$ で微分して負の符号をつけると、平均のエネルギー $1 \/ beta = k_upright(B) T$ が出ます。

    2つめの項について、まず $theta$ をある値に止めて考えます。すると係数 $1 \/ (2 I sin^2 theta)$ は決まった数で、この項は $p_phi$ の2乗の項です。等分配則から、$p_phi$ についての平均は $k_upright(B) T \/ 2$ で、係数がいくつでも同じです。どの $theta$ でも $k_upright(B) T \/ 2$ なので、そのあと $theta$ について平均しても、値は変わりません。
    #kotae[$z_"回" = 8 pi^2 I k_upright(B) T \/ h^2$、平均のエネルギーは $k_upright(B) T$。\ 等分配則の答えは係数によらず、どの $theta$ でも $k_upright(B) T \/ 2$ だから。]

    #strong[(2)]　$z_"回" = 1$、$z_"振" = 1$ を $T$ について解くと、目安の温度は
    $ T_"回" = h^2 / (8 pi^2 I k_upright(B)), quad T_"振" = (h omega) / (2 pi k_upright(B)) $
    です。水素では、$I = 1.674 times 10^(-27) times (7.4 times 10^(-11))^2 \/ 2 approx 4.58 times 10^(-48) "kg" dot "m"^2$ なので
    $ T_"回" = (6.626 times 10^(-34))^2 / (8 pi^2 times 4.58 times 10^(-48) times 1.381 times 10^(-23)) "K" approx 88 "K" $
    です。角振動数は $omega = sqrt(2 times 575 \/ (1.674 times 10^(-27))) approx 8.29 times 10^14$~rad/s です。これを振動の式に入れます。
    $ T_"振" = (6.626 times 10^(-34) times 8.29 times 10^14) / (2 pi times 1.381 times 10^(-23)) "K" approx 6.3 times 10^3 "K" $

    窒素でも、同じように計算します。慣性モーメントは $I approx 1.41 times 10^(-46) "kg" dot "m"^2$ で、$T_"回" approx 2.9$~K です。角振動数は $omega approx 4.44 times 10^14$~rad/s で、$T_"振" approx 3.4 times 10^3$~K です。
    #kotae[水素は、回転 88 K、振動 $6.3 times 10^3$~K。窒素は、回転 2.9 K、振動 $3.4 times 10^3$~K。]

    #strong[(3)]　書きこむと、図1のようになります。熱容量は、並進の3項で $1.5 R$、回転にも等分配則が成り立つと $R$ が加わって $2.5 R$、振動にも成り立つと、さらに $R$ が加わって $3.5 R$ です。
    #zu([1], fig-scale, [温度の対数の軸。縦の太い線は、回転と振動の目安の温度。黒い点は、測った温度と定積モル熱容量。灰色の範囲では、回転も振動も熱容量をほとんど増やさない。])
    - 水素、35 K の $1.50 R$：回転の目安 88 K より低いので、回転による熱容量は無視できます。単原子の気体と同じです。
    - 水素、273 K の $2.44 R$：目安の約3倍なので、回転による熱容量はほぼ等分配則の値です。ただし、ずっと高いとは言えず、$2.5 R$ には少し足りません。
    - 窒素、300 K の $2.50 R$：回転の目安の約100倍で、振動の目安の10分の1以下です。並進のほかに、回転だけが等分配則どおりの熱容量を加えます。
    - 窒素、800 K の $2.78 R$：振動の目安の約4分の1です。目安より低くても、振動による熱容量が少しずつ増え始めています。

    最後の点からわかるように、目安の温度は、熱容量が急に変わる温度ではありません。その前後で、なめらかに移り変わります。
    #kotae[図1。水素の回転による熱容量は 35 K でごく小さく、273 K でほぼ等分配則の値。窒素は 300 K で並進に回転だけが加わり、800 K で振動も加わり始める。]

    #strong[(4)]　電子2個の慣性モーメントは
    $ I' = 2 times 9.11 times 10^(-31) times (5.0 times 10^(-11))^2 "kg" dot "m"^2 approx 4.6 times 10^(-51) "kg" dot "m"^2 $
    です。$p^2 \/ (2 I')$ は2乗の項なので、等分配則は、$I'$ がどんなに小さくても、0でなければ平均 $k_upright(B) T \/ 2$ を予言します。これが正しければ、水素の熱容量は 273 K で $3 R$ になるはずで、測った値と合いません。「慣性モーメントが小さいから、受け取るエネルギーも小さい」という説明は、古典論では成り立たないのです。

    そこで、目安の温度を調べます。変数の組は1つなので
    $ z = 1 / h integral_0^(2 pi) dif psi integral_(-infinity)^infinity ee^(-beta p^2 \/ (2 I')) dif p = (2 pi sqrt(2 pi I' k_upright(B) T)) / h $
    です。$z = 1$ とおいて両辺を2乗すると、$8 pi^3 I' k_upright(B) T = h^2$ なので
    $ T = h^2 / (8 pi^3 I' k_upright(B)) approx 2.8 times 10^4 "K" $
    です。ふつうの温度は、これよりずっと低いので、古典の答えは使えません。分子は、この回転にエネルギーを受け取れないのです。
    #kotae[$I' approx 4.6 times 10^(-51) "kg" dot "m"^2$、予言は $k_upright(B) T \/ 2$、目安の温度は約 $2.8 times 10^4$~K。\ ふつうの温度はこれよりずっと低く、等分配則が破れているので、数えなくてよい。]
  ]
  #verify(
    unit: [$h^2 \/ (I k_upright(B))$ は、(J·s)² を kg·m² と J/K で割ったものです。$1 "J" = 1 "kg" dot "m"^2\/"s"^2$ を使うと K だけが残ります。],
    limit: [$h -> 0$ とみなせるなら、どの目安の温度も0になり、等分配則はいつでも使えます。慣性モーメントが大きいほど回転の目安は下がるので、目に見える大きさの物の回転には、古典論が使えます。],
    number: [分子の回転の目安は、窒素が水素の約31分の1です。慣性モーメントの比は、質量の比 13.9 と、間隔の2乗の比 $(0.110 \/ 0.074)^2 approx 2.21$ の積で約 31 となり、合います。],
  )
  #pitfall[
    #slip([慣性モーメントを、$I = m d^2$ とする], [それぞれの原子は、重心から $d \/ 2$ のところにあります。$2 times m (d \/ 2)^2 = m d^2 \/ 2$ です。], [水素の回転の目安が 44 K と半分になります。(3) の説明は変わらないので、値だけでは気づきにくい誤りです。])
    #slip([(1) で、角の積分に、面積の要素の $sin theta$ をさらにかける], [相空間の体積は $dif theta dif phi dif p_theta dif p_phi$ で、よけいな因子はつきません。$sin theta$ は、運動量の積分から1回だけ出ます。], [$z_"回"$ が $pi \/ 4$ 倍になり、水素の目安が 112 K になります。平均のエネルギーは $k_upright(B) T$ のままなので、エネルギーでは気づけません。])
    #slip([目安の温度をこえたとたんに、熱容量が $R$ だけ増えるとする], [$z = 1$ は、古典の計算がおかしくなり始める温度の目安で、切りかわりの温度ではありません。], [窒素の 800 K の値が $2.50 R$ のはずになり、測った $2.78 R$ を説明できません。])
  ]
  #further[
    エネルギーの段を正しく足し合わせると、熱容量が $1.5 R$ から $2.5 R$、$3.5 R$ へ移っていくようすを、曲線で描けます（第45巻第10節「分子の比熱」）。同じ原子2つを入れかえた向きを数え直すと、回転の分配関数は半分になり、目安の温度は2倍になります。
  ]
]
