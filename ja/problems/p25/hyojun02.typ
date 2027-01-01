#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例2（板の縁）と確認問題13.3(1)は、縁が1つの半無限の板で √z を使う。確認問題2.4は分岐点が1つの √z を1周する。ここは縁（分岐点）が2つある帯で、2つを一度に囲むと値が戻ることから1価の関数を選び、全体の電荷を決めたときの電荷の分け前を求める。

// 図1：帯の断面と、点 z を2つの縁から見た距離と偏角
#let fig-strip = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.8
  let z = (2.75, 1.9)
  line((-3.2, 0), (4.0, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.7), (0, 2.15), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.2), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  line((-a, 0), (a, 0), stroke: (paint: c.ink, thickness: 3pt))
  content((-a, -0.12), anchor: "north", lab(size: 8.5pt)[$-a$])
  content((a, -0.12), anchor: "north", lab(size: 8.5pt)[$a$])
  content((-0.85, -0.14), anchor: "north", lab(size: 8pt)[導体の帯])
  line((-a, 0), z, stroke: (paint: c.orange, thickness: 0.9pt))
  line((a, 0), z, stroke: (paint: c.blue, thickness: 0.9pt))
  circle(z, radius: 0.055, fill: c.ink, stroke: none)
  content((z.at(0) + 0.1, z.at(1)), anchor: "west", lab[$z$])
  content((0.45, 1.05), anchor: "south-east", lab(fill: c.orange)[$r_2$])
  content((2.4, 0.95), anchor: "west", lab(fill: c.blue)[$r_1$])
  arc((-a, 0), start: 0deg, stop: 22.7deg, radius: 1.1, anchor: "origin", stroke: (paint: c.orange, thickness: 0.7pt))
  content((-a + 1.18, 0.25), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$theta_2$])
  arc((a, 0), start: 0deg, stop: 63.4deg, radius: 0.36, anchor: "origin", stroke: (paint: c.blue, thickness: 0.7pt))
  content((a + 0.42, 0.2), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$theta_1$])
})

#problem([2], level: "hyojun", title: [帯の形の導体：電荷はどこに集まるか], fuda: "25-2, 25-4, 25-5, 25-7", time: [40分], types: ([説明],))[
  幅 $2 a$ の薄い導体の帯が、紙面に垂直に無限に長くのびています。断面は、実軸の上の $-a <= x <= a$ です（図1）。帯は単位長さあたり $lambda$（$lambda > 0$）の電荷をもち、ほかに電荷はありません。

  帯の外の点 $z$ を、2つの縁から見て
  $ z - a = r_1 ee^(ii theta_1), quad z + a = r_2 ee^(ii theta_2) quad (-pi < theta_1 <= pi, quad -pi < theta_2 <= pi) $
  と表し、次の関数を考えます。
  $ g(z) = sqrt(r_1 r_2) thin ee^(ii (theta_1 + theta_2) \/ 2) $
  2乗すると $z^2 - a^2$ になるので、$g(z)$ は $sqrt(z^2 - a^2)$ の値の1つです。

  #zu([1], fig-strip, [帯の断面（太線）と、点 $z$。$r_1$、$theta_1$ は縁 $a$ から、$r_2$、$theta_2$ は縁 $-a$ から見た距離と偏角。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$sqrt(z^2 - a^2)$ の値を連続に追いかけながら、$z$ を反時計回りに1周させます。縁 $a$ だけを囲む小さな円では、1周後の値はもとの何倍になりますか。2つの縁を両方とも囲む大きな円ではどうですか。また、$g(z)$ が、実軸の $x < -a$ の部分をまたいでもとばないことと、$|z|$ が $a$ よりずっと大きいと $g(z) approx z$ であることを示しなさい。],
    [(2)　帯のまわりの電場が、下の式で表されることを、次の (a)〜(c) を確かめて示しなさい。(a) 帯のすぐ上とすぐ下で、電場が帯に垂直になること。(b) 遠くで、原点を通る線電荷 $lambda$ の電場に近づくこと。(c) 縁に近づくと、電場の大きさに縁までの距離をかけたものが0に近づくこと（縁の上に、線電荷や渦などが隠れていないこと）。帯の外で湧き出しも渦もなく、(a)〜(c) を満たす場が1つしかないことは、認めてかまいません。
      $ E_x - ii E_y = lambda / (2 pi epsilon_0) 1 / g(z) $],
    [(3)　帯の上の面と下の面を合わせた面電荷密度 $sigma(x)$ を求めなさい。また、帯の電荷が単位長さあたり $lambda$ であることを、$sigma(x)$ の積分と、帯を囲む大きな円を通り抜ける流束の、2通りで確かめなさい。面電荷密度 $sigma$ の面をはさむと、電場の、面に垂直な成分は $sigma \/ epsilon_0$ だけ跳びます。],
    [(4)　帯の、$|x| > (sqrt(3) \/ 2) a$ の部分（両端の、合わせて幅の約13%）には、電荷の何分の1がありますか。また、縁 $x = a$ からの距離を $s = a - x$ とします。$s$ が $a$ よりずっと小さいとき、$sigma$ は $s$ の何乗に比例しますか。],
  )
]
