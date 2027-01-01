#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「一様に磁化した球」・到達テスト7(2) は、磁石の球だけ。ここは、その磁場の結果を、電流の分布が同じ「回る帯電した球面」へ写し、同じ B なのに H の向きが逆になるわけを問う。回る球面の磁場を電流から直接求める計算（問題集 第19巻の題材）はせず、磁石の結果から1行で出す。

// 図1：回る帯電した球面（左）と、磁石の球（右）。z 軸から θ の場所の輪を描く
#let fig-k06 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.2
  let th = 50deg
  for (ox, k) in ((0, 0), (5.4, 1)) {
    circle((ox, 0), radius: R, fill: if k == 0 { white } else { c.gray-l }, stroke: (paint: if k == 0 { c.red } else { c.ink }, thickness: 1pt))
    line((ox, -R - 0.35), (ox, R + 0.75), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 0.08, R + 0.72), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
    // 輪
    let (rr, zz) = (R * calc.sin(th), R * calc.cos(th))
    circle((ox, zz), radius: (rr, 0.17), stroke: (paint: c.orange, thickness: 1.1pt))
    arr((ox - 0.12, zz - 0.17), (ox + 0.16, zz - 0.17), color: c.orange, w: 1.1pt, s: 0.5)
    line((ox, 0), (ox + rr, zz), stroke: (paint: c.sub, thickness: 0.6pt))
    content((ox + 0.62, 0.3), anchor: "west", lab(size: 8pt)[$R$])
    arc((ox, 0), start: 90deg, stop: 90deg - th, radius: 0.34, anchor: "origin", stroke: (paint: c.sub, thickness: 0.5pt))
    content((ox + 0.2, 0.36), anchor: "south", lab(size: 8pt)[$theta$])
  }
  for a in range(12) {
    let t = a * 30deg + 15deg
    content(((R + 0.14) * calc.cos(t), (R + 0.14) * calc.sin(t)), anchor: "center", text(size: 8pt, fill: c.red)[$+$])
  }
  arc((-0.32, R + 0.4), start: 180deg, stop: 350deg, radius: (0.32, 0.11), stroke: (paint: c.blue, thickness: 1pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  content((-0.42, R + 0.42), anchor: "east", lab(fill: c.blue)[$omega$])
  arr((5.4 - 0.55, -0.75), (5.4 - 0.55, 0.05), color: c.purple, w: 1.4pt)
  content((5.4 - 0.65, -0.35), anchor: "east", lab(fill: c.purple)[$bold(M)$])
  content((0, -R - 0.45), anchor: "north", lab[帯電した球面（回っている）])
  content((5.4, -R - 0.45), anchor: "north", lab[磁石の球（止まっている）])
})

#problem([6], level: "kihon", title: [回る帯電した球面と、磁石の球は見分けられるか], fuda: "22-6, 22-7, 19-8", time: [20分], types: ([説明],))[
  真空の中に、半径 $R$ の球を2つ、離して置いて考えます（図1）。
  - 帯電した球面：表面に、一様な面電荷密度 $sigma$（正。電気伝導度ではありません）の電荷が固定されています。中心を通る $z$ 軸のまわりに、一定の角速度 $omega$ で回っています。球面の材料は、電場と磁場に影響しません。
  - 磁石の球：一様な磁化 $bold(M) = M bold(e)_z$ をもち、止まっています。磁化は固定されていて、自由な電流はありません。

  #zu([1], fig-k06, [2つの球。橙の輪は、$z$ 軸の正の向きから測った角が $theta$ の場所を表す。])

  2つの球は、1つずつ調べます。球面といっしょに動く電荷の流れは、自由な電流と数えます。一様に磁化した球の磁場については、次の結果を使ってかまいません。中の磁場は、どこでも $(2 \/ 3) mu_0 bold(M)$ です。外の磁場は、中心に置いた磁気モーメント $(4 pi R^3 \/ 3) bold(M)$ の磁気双極子の磁場です。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　角 $theta$ の場所の、回る球面の面電流密度と、磁石の球の表面の磁化電流の面密度を、向きも含めて求めなさい。2つの電流がまったく同じ分布になるのは、$M$ がいくらのときですか。],
    [(2)　回る球面の中の磁場と、回る球面の磁気モーメントを求めなさい。磁気モーメントは、全電荷 $Q$ を使った形でも表しなさい。],
    [(3)　$M$ が (1) の値のとき、2つの球の中の磁場の強さ $bold(H)$ を、それぞれ $bold(M)$ で表しなさい。磁場 $bold(B)$ は同じなのに、$bold(H)$ の向きが逆になる理由を説明しなさい。外の磁場を調べて、2つを見分けることはできますか。],
    [(4)　$R = 0.10$~m の球面を、表面のすぐ外の電場が $3.0 times 10^6$~V/m になるまで帯電させ、毎秒50回転させます。(1) の $M$ と、中の磁場を求めなさい。その $M$ は、$1.0 times 10^6$~A/m の磁化をもつ強い磁石の何分の1ですか。\
    $epsilon_0 = 8.85 times 10^(-12)$~C/(V·m)、$mu_0 = 1.26 times 10^(-6)$~T·m/A とします。],
  )
]
