#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第2節の本文の羽根車は、腕を座標軸にそろえた十字だけを考える。ここは斜めの十字でも角速度が回転の半分になることを示し、腕が1本だけの棒の向きを時間の関数として解いて、十字とのちがいを説明する。

// 図1：ずれの流れ（橙）に浮かべた、棒（青）と十字。棒の両端での、真ん中から見た流れの速度（赤）
#let fig-rod = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // 左：棒の向きと、両端の速度の差
  group({
    line((-2.3, 0), (2.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, -1.5), (0, 1.6), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((2.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    content((0, 1.66), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
    for yy in (-1.2, -0.8, -0.4, 0.4, 0.8, 1.2) {
      arr((-2.1, yy), (-2.1 + 0.55 * yy, yy), color: c.orange, w: 0.9pt)
    }
    let a = 50deg
    let L = 1.25
    let p = (L * calc.cos(a), L * calc.sin(a))
    line((-p.at(0), -p.at(1)), p, stroke: (paint: c.blue, thickness: 2.4pt))
    arr(p, (p.at(0) + 0.8 * p.at(1), p.at(1)), color: c.red, w: 1.1pt)
    arr((-p.at(0), -p.at(1)), (-p.at(0) - 0.8 * p.at(1), -p.at(1)), color: c.red, w: 1.1pt)
    content((p.at(0) + 0.02, p.at(1) + 0.08), anchor: "south", lab[A])
    content((-p.at(0) - 0.02, -p.at(1) - 0.08), anchor: "north", lab[B])
    curve(u => (0.42 * calc.cos(u), 0.42 * calc.sin(u)), 0deg, a, n: 20, stroke: st)
    content((0.5, 0.22), anchor: "west", lab[$psi$])
    content((0, -1.75), anchor: "north", lab(size: 9pt)[(a) 棒])
  })
  // 右：十字
  group({
    translate((5.6, 0))
    line((-1.5, 0), (1.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, -1.5), (0, 1.6), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((1.56, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    content((0, 1.66), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
    let a = 25deg
    let L = 1.05
    for b in (a, a + 90deg) {
      line((-L * calc.cos(b), -L * calc.sin(b)), (L * calc.cos(b), L * calc.sin(b)), stroke: (paint: c.blue, thickness: 2.4pt))
    }
    curve(u => (0.6 * calc.cos(u), 0.6 * calc.sin(u)), 0deg, a, n: 20, stroke: st)
    content((0.66, 0.15), anchor: "west", lab[$psi$])
    content((0, -1.75), anchor: "north", lab(size: 9pt)[(b) 十字])
  })
})

#problem([2], level: "hyojun", title: [流れに浮かべた棒と十字], fuda: "16-2, 3-2", time: [35分], types: ([説明],))[
  水面に、細く短い棒 AB を浮かべます。水面の流れの速度は $bold(v) = (v_x (x, y), v_y (x, y))$ です。棒の長さは変わらず、棒の真ん中は、流れと同じ速度で動くとします。棒の向きは、B から A への向きが $x$ 軸の正の向きとなす角 $psi$（反時計回りが正）で表します（図1(a)）。

  棒の向きが変わる角速度 $dif psi \/ upright(d) t$ は、次のように決まるとします。A での流れの速度から B での流れの速度を引き、その差の、棒に垂直な成分（$psi$ が増える側を正とする）を、棒の長さで割ったものです。棒は短いので、速度の差は1次の近似で書いてかまいません。

  同じ長さの2本の棒を直角に組んで固定した十字（図1(b)）は、2本がそれぞれ1本だけで回されるときの角速度の、平均で回るとします。

  #zu([1], fig-rod, [(a) ずれの流れ（橙）に浮かべた棒。赤い矢印は、真ん中から見た両端の流れの速度。(b) 2本の棒を直角に組んだ十字。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　ずれの流れ $bold(v) = (a y, 0)$（$a > 0$）では、棒について $dif psi \/ upright(d) t = -a sin^2 psi$ となることを示しなさい。],
    [(2)　どんな平面の流れでも、十字の角速度は、十字の向き $psi$ によらず、次の値になることを示しなさい。
      $ 1 / 2 ((partial v_y) / (partial x) - (partial v_x) / (partial y)) $],
    [(3)　(1) の流れに、$psi = 90 degree$ の向きに棒を浮かべます。時間 $t$ がたったときの $1 \/ tan psi$ を求めなさい。また、$a = 0.50 space "s"^(-1)$ のとき、$psi$ が $45 degree$ になるまでの時間と、$10 degree$ になるまでの時間を求めなさい。$1 \/ tan 10 degree = 5.67$ とします。],
    [(4)　(3) の棒は、時間がたつとどの向きに近づきますか。同じ流れに浮かべた十字は、何 s で1回転しますか。ずれの流れは、回す流れ $(a \/ 2)(y, -x)$ と、伸び縮みの流れ $(a \/ 2)(y, x)$ の和です。それぞれが棒に与える角速度を求めて、棒と十字の動きがちがう理由を説明しなさい。],
  )
]
