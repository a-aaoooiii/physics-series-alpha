#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第39巻 第4節ステップ1・2 は、束縛状態に縮退がないことを示すために W = φ1φ2′ − φ2φ1′ を使う（W が定数であることを示すのは、到達テスト4(2)・確認問題4.1(1) にもある）。ここは W が定数であることを与え、まず φ左 とその複素共役に使って R + T = 1 を出し、次に左から来る解と右から来る解に使って、形のわからない壁の透過率が両側から等しいことを示す（確認問題1.1(3) の下りの段は、その特別な場合。(4) では、下りの段をつなぎの条件から解かずに、(2) の関係から出す）。

// 図1：形のわからない壁。左の端は 0、右の端は V2。左から来る波と右から来る波
#let fig-anyv = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let b = 2.8
  let h2 = 0.5
  let V(x) = { let u = x / b; h2 * u * u * (3 - 2 * u) + 3.2 * u * u * calc.pow(1 - u, 1) * (1 + 0.75 * calc.sin(5.2 * calc.pi * u)) }
  line((-3.4, 0), (6.6, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.66, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((b, 0), (b, h2), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((-3.3, 0), (0, 0), ..range(1, 61).map(i => (b * i / 60, V(b * i / 60))), (6.3, h2), stroke: (paint: c.blue, thickness: 1.4pt))
  content((0, -0.12), anchor: "north", lab(size: 8pt)[$0$])
  content((b, -0.12), anchor: "north", lab(size: 8pt)[$b$])
  content((6.36, h2), anchor: "west", lab(size: 8pt, fill: c.blue)[$V_2$])
  content((-1.7, -0.14), anchor: "north", lab(size: 8pt, fill: c.blue)[$V = 0$])
  arr((-3.0, 1.35), (-2.0, 1.35), color: c.orange, w: 1.1pt)
  arr((-2.0, 1.0), (-3.0, 1.0), color: c.orange, w: 0.7pt)
  arr((4.6, 1.35), (5.6, 1.35), color: c.orange, w: 0.9pt)
  content((-1.85, 1.35), anchor: "west", lab(size: 8pt, fill: c.orange)[左から来る解])
  arr((5.6, 2.35), (4.6, 2.35), color: c.green, w: 1.1pt)
  arr((4.6, 2.0), (5.6, 2.0), color: c.green, w: 0.7pt)
  arr((-2.0, 2.35), (-3.0, 2.35), color: c.green, w: 0.9pt)
  content((4.45, 2.35), anchor: "east", lab(size: 8pt, fill: c.green)[右から来る解])
})

#problem([4], level: "hyojun", title: [一方通行の壁は作れるか], fuda: "39-1, 39-4", time: [25分], types: ([説明],))[
  ポテンシャル $V(x)$ が、$x <= 0$ で0、$x >= b$ で $V_2$ です。そのあいだの $0 < x < b$ では、実数で、有限で、時刻によらないことのほかは、どんな形かわかりません（図1）。エネルギー $E$ は、0と $V_2$ のどちらよりも大きいとします。両端の波数を $k_1 = sqrt(2 m E) \/ ℏ$、$k_2 = sqrt(2 m (E - V_2)) \/ ℏ$ と書きます。

  同じ $E$ の、2つの定常状態を考えます。$phi_"左"$ は粒子が左から来るとき、$phi_"右"$ は粒子が右から来るときの解です。
  $ phi_"左" = cases(ee^(ii k_1 x) + r_"左" ee^(-ii k_1 x) quad & (x <= 0), t_"左" ee^(ii k_2 x) & (x >= b)) quad quad
  phi_"右" = cases(t_"右" ee^(-ii k_1 x) & (x <= 0), ee^(-ii k_2 x) + r_"右" ee^(ii k_2 x) quad & (x >= b)) $
  通り抜ける割合は、流れの比で決まります。左から来るときと、右から来るときは、それぞれ次のとおりです。
  $ T_"左" = k_2 / k_1 abs(t_"左")^2, quad T_"右" = k_1 / k_2 abs(t_"右")^2 $
  #zu([1], fig-anyv, [形のわからない壁。左から来る解（橙）と、右から来る解（緑）では、来る波（太い矢印）の向きと場所が違う。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　同じ $E$ の2つの解から作る $W = phi_1 phi'_2 - phi_2 phi'_1$ は、$x$ によらない定数です（使ってかまいません）。$phi_1 = phi_"左"$、$phi_2 = phi_"左"^*$（複素共役）として、$W$ を $x <= 0$ と $x >= b$ で計算し、$abs(r_"左")^2 + T_"左" = 1$ を示しなさい。$phi_"左"^*$ も同じ $E$ の解である理由も答えなさい。],
    [(2)　こんどは $phi_1 = phi_"左"$、$phi_2 = phi_"右"$ として、$t_"左"$ と $t_"右"$ の関係を求めなさい。それを使って、$T_"左"$ と $T_"右"$ をくらべなさい。はね返る割合はどうですか。],
    [(3)　「片側をゆるい坂に、反対側を切り立ったがけにすれば、粒子が一方の向きにだけ通りやすい壁を作れる」という考えは正しいですか。古典的な粒子の場合もふくめて、理由を説明しなさい。],
    [(4)　$x = 0$ で0から $V_2$ に上がる、ただの段を考えます（$b -> 0$ の場合に当たります）。$k_2 = k_1 \/ 3$ のときの $r_"左"$ と $t_"左"$ を求めなさい。次に、$t_"右"$ と $r_"右"$ を、(2) の関係と、$phi_"右"$ が $x = 0$ でつながることから求め、$phi'_"右"$ もつながることを確かめなさい。左から来るときと右から来るときで違うのは、何ですか。],
  )
]
