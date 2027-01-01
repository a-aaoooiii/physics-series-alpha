#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2(a)：軌跡の上の3点での速度（赤）と、磁場からの力（緑、円の中心向き）。下から上へ進み、左へ曲がる
#let k03-R1 = 2.5
#let k03-R2 = 1.875
#let fig-k03a = cetz.canvas(length: 0.95cm, {
  import cetz.draw: *
  rect((-0.7, -0.05), (0.7, 0.05), fill: c.sub, stroke: none)
  curve(t => (-k03-R1 + k03-R1 * calc.cos(t), k03-R1 * calc.sin(t)), -1.15, 0, stroke: (paint: c.orange, thickness: 1.5pt))
  curve(t => (-k03-R2 + k03-R2 * calc.cos(t), k03-R2 * calc.sin(t)), 0, 1.75, stroke: (paint: c.orange, thickness: 1.5pt))
  for (R, a, vl, fl) in ((k03-R1, -0.7, 1.0, 0.8), (k03-R2, 0.95, 0.75, 0.6)) {
    let p = (-R + R * calc.cos(a), R * calc.sin(a))
    arr(p, (p.at(0) - vl * calc.sin(a), p.at(1) + vl * calc.cos(a)), color: c.red, w: 1.1pt)
    arr(p, (p.at(0) - fl * calc.cos(a), p.at(1) - fl * calc.sin(a)), color: c.green, w: 1.1pt)
    circle(p, radius: 0.07, fill: c.orange, stroke: none)
  }
  content((0.2, -1.25), anchor: "west", lab(fill: c.red)[$bold(v)$])
  content((-1.35, -0.95), anchor: "east", lab(fill: c.green)[力])
  content((0.72, 0), anchor: "west", lab[板])
  // 磁場の印
  circle((-2.35, -1.9), radius: 0.09, stroke: (paint: c.sub, thickness: 0.6pt))
  circle((-2.35, -1.9), radius: 0.025, fill: c.sub, stroke: none)
  content((-2.18, -1.9), anchor: "west", lab(fill: c.sub)[$bold(B)$])
})
// 図2(b)：O から上向きに同時に出した正負の粒子の軌道。半径 20 cm = 1.35 の円。半周後の位置と距離 4r
#let fig-k03b = cetz.canvas(length: 0.95cm, {
  import cetz.draw: *
  let r = 1.35
  // 後の半周は細い破線、はじめの半周は太い実線
  for (s, col) in ((1, c.red), (-1, c.blue)) {
    curve(t => (s * (r - r * calc.cos(t)), r * calc.sin(t)), calc.pi, 2 * calc.pi, stroke: (paint: col, thickness: 0.6pt, dash: "dashed"))
    curve(t => (s * (r - r * calc.cos(t)), r * calc.sin(t)), 0, calc.pi, stroke: (paint: col, thickness: 1.4pt))
    // 途中の向き
    let t = 1.9
    let q = (s * (r - r * calc.cos(t)), r * calc.sin(t))
    arr((q.at(0) - s * 0.05 * calc.sin(t), q.at(1) - 0.05 * calc.cos(t)), (q.at(0) + s * 0.1 * calc.sin(t), q.at(1) + 0.1 * calc.cos(t)), color: col, w: 1.2pt)
    circle((s * 2 * r, 0), radius: 0.09, fill: col, stroke: none)
    circle((s * r, 0), radius: 0.03, fill: c.ink, stroke: none)
  }
  content((r, 0.12), anchor: "south", lab(fill: c.red)[$+e$])
  content((-r, 0.12), anchor: "south", lab(fill: c.blue)[$-e$])
  arr((0, 0), (0, 0.85), color: c.ink, w: 1.1pt)
  content((0, 0.95), anchor: "south", lab[$bold(v)$])
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((0.12, -0.03), anchor: "west", lab[O])
  let y = -1.75
  for x in (-2 * r, 2 * r) { line((x, -0.15), (x, y - 0.1), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted")) }
  line((-2 * r, y), (2 * r, y), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.45))
  content((0, y - 0.1), anchor: "north", lab[$4 r = 0.80$~m])
})

#solution([3], level: "kihon", title: [軌跡から読み取る], aim: [磁場からの力の2つの性質（速さを変えない、速度に垂直）と、半径が速さに比例することを使って、軌跡の図から運動を逆に読むこと。], fuda: "19-2", back: [第2節の、磁場からの力は仕事をしないこと、外積の向き、サイクロトロン運動の半径と角振動数])[
  #plan[円の半径 $r = m v \/ (abs(q) B)$ は、速さに比例します。磁場は速さを変えないので、速さが減ったのは板の中だけです。だから、半径の大きい側が板の手前です。進む向きが決まれば、曲がった側から力の向きがわかり、$q bold(v) times bold(B)$ と比べて電荷の符号が決まります。]
  #solve[
    #strong[(1)]　磁場からの力は速度に垂直なので、粒子に仕事をせず、板の外では速さは変わりません。速さが変わるのは板の中だけで、そこでは遅くなります。同じ粒子、同じ磁場では、半径 $r = m v \/ (abs(q) B)$ は速さ $v$ に比例するので、半径の大きい側が、遅くなる前の軌跡です。

    半径は、板の下側が 20 cm、上側が 15 cm なので、粒子は下から上へ通りました。
    #kotae[下から上へ。速さは板の中だけで減り、半径は速さに比例するので、20 cm の側が先。]

    #strong[(2)]　粒子は下から上へ進みながら、左へ曲がっています。円の中心が、進む向きの左側にあるからです（図2(a)）。つまり、力は進む向きの左を向いています。

    板のところで、上向きを $+y$、右向きを $+x$、紙面の手前を $+z$ とすると、$bold(v) = v bold(e)_y$、$bold(B) = B bold(e)_z$ なので
    $ bold(v) times bold(B) = v B (bold(e)_y times bold(e)_z) = v B bold(e)_x $
    です。これは右向きで、正の電荷なら力は右を向きます。実際の力は左向きなので、$q$ は負です。
    #kotae[負。正の電荷なら右へ曲がるはずなのに、左へ曲がっているから。]

    #strong[(3)]　半径の式を速さについて解きます。
    $ v = (e B r) / m = (1.6 times 10^(-19) times 1.0 times 0.20) / (1.67 times 10^(-27)) approx 1.9 times 10^7 "m/s" $
    運動エネルギーは、$v$ の式を入れて文字で整理してから計算すると、丸めた値を使わずに済みます。
    $ 1 / 2 m v^2 = (e B r)^2 / (2 m) = (3.2 times 10^(-20))^2 / (2 times 1.67 times 10^(-27)) approx 3.07 times 10^(-13) "J" $
    $1.6 times 10^(-13)$~J で割ると、およそ 1.9 MeV です。

    板を出たあとは、$r$ だけが 0.15 m に変わります。運動エネルギーは $r^2$ に比例するので
    $ (0.15 / 0.20)^2 = 9 / 16 approx 0.56 $
    倍になり、およそ 1.1 MeV です。失った割合は $1 - 9 \/ 16 = 7 \/ 16 approx 0.44$ です。
    #kotae[速さは約 $1.9 times 10^7$~m/s。運動エネルギーは約 1.9 MeV から約 1.1 MeV になり、約 44% を失った。]

    #strong[(4)]　どちらも半径は 20 cm です。O での速度は上向きなので、(2) と同じ外積から、正の電荷は右へ、負の電荷は左へ力を受けます。軌道は、O で接する2つの円になります（図2(b)）。

    回る角振動数 $abs(q) B \/ m$ は、電荷の大きさと質量と磁場だけで決まり、電荷の符号にはよりません。ここではどちらも $e B \/ m$ なので、2つの粒子は同時に半周します。

    このとき、それぞれが O から直径 $2 r$ だけ離れ、向きは左右に反対なので、2つの粒子のあいだの距離は $4 r = 0.80$~m です。
    #kotae[O で接する、左右の2つの円（図2(b)）。半周するのは同時で、そのときの距離は 0.80 m。]
  ]
  #zu([2], {
    set text(size: 9pt)
    grid(columns: 2, column-gutter: 10mm, row-gutter: 5pt, align: center + bottom,
      fig-k03a, fig-k03b,
      [(a) 速度と力の向き], [(b) 同時に出した2つの粒子],
    )
  }, [(a) 粒子は下から上へ進み、力（緑）はいつも進む向きの左、円の中心を向く。(b) O から上向きに出した、電荷 $+e$（赤）と $-e$（青）の粒子。太い線がはじめの半周で、点が半周したときの位置。])
  #verify(
    unit: [$e B r \/ m$ の単位は $"C" dot "T" dot "m/kg"$ です。$1 "T" = 1 "kg/(C" dot "s)"$ なので、整理すると m/s になります。],
    limit: [板がなければ速さは変わらず、上下の半径は同じになります。そのときは、図だけからは進んだ向きも電荷の符号も決まりません。下から上へ進む負の電荷と、上から下へ進む正の電荷は、同じ軌跡を描くからです。],
    number: [求めた速さは、光の速さ $3.0 times 10^8$~m/s の約6%です。光の速さより十分遅いので、ふつうの運動方程式を使ってかまいません。],
  )
  #pitfall[
    #slip([運動エネルギーも半径に比例すると考えて、「失ったのは 25%」とする], [半径に比例するのは速さで、運動エネルギーは速さの2乗に比例します。], [板を出たあとの速さは $1.4 times 10^7$~m/s です。これから運動エネルギーを計算すると約 1.1 MeV で、1.9 MeV の 75%（約 1.4 MeV）にはなりません。])
    #slip([外積の順番を逆にして、$bold(B) times bold(v)$ の向き（左）と比べ、「左へ曲がるのだから正」とする], [磁場からの力は $q bold(v) times bold(B)$ です。外積は、順番を入れかえると逆向きになります。], [成分で $bold(e)_y times bold(e)_z = bold(e)_x$ を確かめると、正の電荷の力は右向きとわかります。])
  ]
  #further[1932年にアンダーソンは、磁場の中に置いた霧箱（粒子の通り道が霧の線になって見える装置）の中の、鉛の板を通りぬけた軌跡から、電子と同じ質量で正の電荷をもつ粒子（陽電子）を見つけました。進んだ向きを決める手がかりは、この問題と同じく、板の前後の曲がり方の違いでした。]
]
