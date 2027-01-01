#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：輪の外の導線（右）の磁場が、輪の上でつくる、輪にそう成分。近い側の短い範囲（赤）で負、残りの長い範囲（緑）で正。
// 符号が変わるのは、導線から輪へ引いた接線の接点（cos φ = 2/3、φ = ±48.2°）
#let fig-k08a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.7
  let r = 2 * u
  let a0 = calc.acos(2 / 3)
  arc((0, 0), start: a0, stop: 360deg - a0, radius: r, anchor: "origin", stroke: (paint: c.green, thickness: 2.4pt))
  arc((0, 0), start: -a0, stop: a0, radius: r, anchor: "origin", stroke: (paint: c.red, thickness: 2.4pt))
  // 導線の磁場の円（反時計回り）
  for rr in (1.0, 2.2, 3.6) {
    let sp = if rr < 1.5 { 75deg } else if rr < 3 { 38deg } else { 24deg }
    arc((3 * u, 0), start: 180deg - sp, stop: 180deg + sp, radius: rr * u, anchor: "origin", stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.45))
  }
  circle((3 * u, 0), radius: 0.13, fill: white, stroke: (paint: c.orange, thickness: 1pt))
  circle((3 * u, 0), radius: 0.036, fill: c.orange, stroke: none)
  content((3 * u + 0.2, 0), anchor: "west", lab(fill: c.orange)[輪の外の導線])
  arc((0, 0), start: 100deg, stop: 130deg, radius: r + 0.2, anchor: "origin", stroke: (paint: c.blue, thickness: 0.9pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  content((r * calc.cos(118deg) - 0.12, r * calc.sin(118deg) + 0.36), anchor: "south-east", lab(fill: c.blue)[正の向き])
  content((-r - 0.12, 0), anchor: "east", lab(fill: c.green)[弱いが、長い範囲で正])
  content((r * calc.cos(a0) + 0.15, -r * calc.sin(a0) - 0.12), anchor: "north-west", lab(fill: c.red)[強いが、短い範囲で負])
})

#solution([8], level: "kihon", title: [はさむだけの電流計], aim: [アンペールの法則を「道の上の磁場の平均は、囲む電流だけで決まる」と読み、道の上の磁場そのものとは区別すること。], fuda: "19-7", back: [第7節のアンペールの法則（積分の形）と、そのよくある誤解])[
  #plan[輪にそう成分の平均は、輪にそった磁場の循環を、輪の長さで割ったものです。循環は、輪を通りぬける電流の $mu_0$ 倍なので、どの小問も「輪を通りぬける電流の合計はいくらか」を数えれば答えが出ます。導線の位置や、輪の外の導線は、合計に入りません。]
  #solve[
    #strong[(1)]　輪の半径を $r$、通りぬける電流を $I$ とします。輪にそう成分の平均は、循環を長さ $2 pi r$ で割った値で、アンペールの法則から
    $ 1 / (2 pi r) integral.cont bold(B) dot dif bold(r) = (mu_0 I) / (2 pi r) $
    です。$mu_0 \/ (2 pi) = 2.0 times 10^(-7) space "N/A"^2$ なので
    $ (2.0 times 10^(-7) times 10) / 0.020 = 1.0 times 10^(-4) "T" $
    です。導線が中心にあるので、輪の上の磁場は、どこでもこの大きさで、輪にそっています。
    #kotae[$1.0 times 10^(-4)$~T。]

    #strong[(2)]　長い導線の磁場は、導線からの距離に反比例します。いちばん近い点までは $2.0 - 1.0 = 1.0$~cm、いちばん遠い点までは $2.0 + 1.0 = 3.0$~cm なので
    $ (2.0 times 10^(-7) times 10) / 0.010 = 2.0 times 10^(-4) "T", quad (2.0 times 10^(-7) times 10) / 0.030 approx 6.7 times 10^(-5) "T" $
    です。輪の上の磁場は、場所によって約3倍も違います。

    それでも、輪を通りぬける電流は 10 A のままです。循環は通りぬける電流だけで決まるので、それを長さで割った平均も変わりません。近い側で強くなった分が、遠い側で弱くなった分と、ちょうど打ち消し合います。
    #kotae[近い点で $2.0 times 10^(-4)$~T、遠い点で $6.7 times 10^(-5)$~T。\ 示す値は (1) と同じ $1.0 times 10^(-4)$~T。通りぬける電流が変わらないから。]

    #strong[(3)]　外の導線は、輪を縁とする円板を通りぬけません。だから、この導線の磁場だけの循環は0で、平均にも0しか足しません。

    輪の上の磁場が0なのではありません。外の導線に近い側では、その磁場は輪の正の向きと逆を向き、強い代わりに、短い範囲だけです。残りの長い範囲では、弱い磁場が正の向きの成分をもちます。1周の合計では、この2つが打ち消し合います（図2）。
    #kotae[外の導線の電流は輪を通りぬけないので、その磁場の循環は0。輪の上の磁場は変わるが、1周の平均では打ち消し合う。]

    #strong[(4)]　行きと帰りは逆向きなので、輪を通りぬける電流の合計は $10.00 - 9.97 = 0.03$~A です。
    $ (2.0 times 10^(-7) times 0.03) / 0.020 = 3 times 10^(-7) "T" $
    行きの電流と帰りの電流は、本来は等しいはずです。値が0でないので、0.03 A の電流が、帰りの導線でないところ（器具から地面など）へもれているとわかります。

    導線を5回通すと、輪を縁とする面を、10 A の電流が同じ向きに5回通りぬけます。合計は 50 A なので、示す値は5倍の $5.0 times 10^(-4)$~T です。
    #kotae[$3 times 10^(-7)$~T。0.03 A が、帰りの導線でないところへもれている。\ 5回通すと、示す値は5倍。]
  ]
  #zu([2], fig-k08a, [輪の外の導線がつくる磁場（灰色の矢印）の、輪にそう成分。赤の部分では正の向きと逆向きで強く、緑の部分では正の向きで弱い。1周の合計は0になる。])
  #verify(
    unit: [$mu_0 I \/ (2 pi r)$ の単位は $"N/A"^2 times "A/m" = "N/(A" dot "m)" = "T"$ です。],
    limit: [(2) で、ずれを0に近づけると、近い点も遠い点も $1.0 times 10^(-4)$~T に近づき、(1) に戻ります。],
    number: [(1) の値は、地磁気（およそ $5 times 10^(-5)$~T）の2倍ほどです。輪が示す値から電流を逆に求めると、$1.0 times 10^(-4) times 0.020 \/ (2.0 times 10^(-7)) = 10$~A で、もとの電流に戻ります。],
  )
  #pitfall[
    #slip([ずらしたときの平均を、近い点と遠い点の値の平均 $1.3 times 10^(-4)$~T とする], [平均は、1周の全部の点でとります。強いのは、近い点のまわりの短い範囲だけです。], [この値から電流を求めると 13 A になり、実際に流れている 10 A と合いません。])
    #slip([行きと帰りの電流を足して 19.97 A とする], [電流は、通りぬける向きに符号をつけて足します。逆向きの電流は引き算です。], [示す値は約 $2.0 times 10^(-4)$~T になります。もれがまったくない器具でも、0になりません。])
  ]
  #further[地磁気の水平成分は $3 times 10^(-5)$~T ほどで、(4) の $3 times 10^(-7)$~T の 100 倍です。それでも、地磁気はこの測定の邪魔になりません。輪を通りぬける電流による磁場ではないので、1周の循環が0になるからです。弱い電流を測れるのは、磁場の1点の値ではなく、1周の平均を使うからです。]
]
