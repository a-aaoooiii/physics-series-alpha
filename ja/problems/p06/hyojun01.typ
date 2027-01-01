#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の到達テスト1(3) と図1.3 は、一様な球の中で重力が r に比例することを扱う。例題「地球の質量をはかる」は平均の密度を求める。ここは、密度が場所で変わる天体で、掘り進むと重力が強くなる条件を密度の比で言い、2層の天体のグラフを描く。

// 図1：2層の天体の断面と縦穴（芯の半径は全体の半分）
#let fig-core = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.75
  circle((0, 0), radius: R, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt))
  circle((0, 0), radius: R / 2, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.8pt))
  // 縦穴（中心の真上から r = 0.68R まで）
  rect((-0.07, 0.68 * R), (0.07, R + 0.03), fill: white, stroke: (paint: c.sub, thickness: 0.6pt))
  circle((0, 0.68 * R), radius: 0.055, fill: c.red, stroke: none)
  circle((0, 0), radius: 0.045, fill: c.ink, stroke: none)
  // r の寸法（中心の右に少しずらす）
  line((0.22, 0), (0.22, 0.68 * R), stroke: (paint: c.red, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.35))
  content((0.3, 0.2 * R), anchor: "west", lab(fill: c.red)[$r$])
  // R/2 と R の寸法
  line((0, 0), (-0.866 * R / 2, -0.25 * R), stroke: (paint: c.orange, thickness: 0.6pt), mark: (end: "stealth", fill: c.orange, scale: 0.35))
  content((-0.3, -0.42), anchor: "north", lab(size: 8pt, fill: c.orange)[$R \/ 2$])
  line((0, 0), (0.94 * R, -0.342 * R), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.35))
  content((1.25, -0.6), anchor: "north", lab(size: 8pt, fill: c.sub)[$R$])
  // 引き出し
  line((R * 0.45, R * 0.72), (2.45, 1.45), stroke: (paint: c.sub, thickness: 0.4pt))
  content((2.5, 1.45), anchor: "west", lab(fill: c.sub)[外の層（密度 $rho_1$）])
  line((0.62, 0.3), (2.45, 0.55), stroke: (paint: c.orange, thickness: 0.4pt))
  content((2.5, 0.55), anchor: "west", lab(fill: c.orange)[芯（密度 $3 rho_1$）])
  line((-0.1, 0.68 * R), (-2.1, 1.05), stroke: (paint: c.red, thickness: 0.4pt))
  content((-2.15, 1.05), anchor: "east", lab(fill: c.red)[縦穴の底])
})

#problem([1], level: "hyojun", title: [地面を掘ると、重力は強くなるか], fuda: "6-1, 5-8", time: [35分], types: ([作図], [説明]))[
  半径 $R$ の天体があり、その密度は、中心からの距離 $r$ だけで決まるとします（$rho(r)$ と書きます）。この天体の表面から中心に向かって細い縦穴を掘り、中心から距離 $r$ の穴の底での重力の加速度の大きさ $g(r)$ を考えます。掘り出した分の質量と、天体の自転は無視します。

  中心から距離 $r$ までの内側にある質量を $M(r)$、内側の平均の密度を $overline(rho)(r)$ とします。$overline(rho)(r)$ は、$M(r)$ を半径 $r$ の球の体積で割ったものです。万有引力定数は $G$ です。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$g(r) = G M(r) \/ r^2$ となる理由を述べなさい。また、密度がなめらかに変わるところで
      $ (dif g) / (dif r) = 4 pi G rho(r) - (2 g(r)) / r $
      となることを示しなさい。],
    [(2)　ある深さからさらに掘ると重力が強くなるのは、その場所の密度 $rho(r)$ が、内側の平均の密度 $overline(rho)(r)$ の何倍より小さいときですか。地球の平均の密度を $5.5 times 10^3 space "kg/m"^3$、地表の岩石の密度を $3.0 times 10^3 space "kg/m"^3$ として、地球では、掘り始めると重力が強くなるか弱くなるかを答えなさい。],
    [(3)　密度が2つの値だけをとる天体を考えます。中心から $R \/ 2$ までの芯の密度は $3 rho_1$、その外の層の密度は $rho_1$ です（図1）。地表での重力の加速度を $g_R$ として、$g(r) \/ g_R$ を $x = r \/ R$ の式で表し、グラフを描きなさい。芯との境での値と、外の層の中でいちばん小さくなる場所とその値も求めなさい。$root(3, 2) approx 1.26$ を使ってよいです。],
    [(4)　(3) でいちばん小さくなった場所が、(2) の条件の境目になっていることを確かめなさい。また、外の層を掘り進むあいだ、重力が弱くなったり強くなったりする理由を、「内側の質量が減ること」と「中心に近づくこと」の2つの言葉を使って説明しなさい。],
  )

  #zu([1], fig-core, [(3) の2層の天体の断面。半径 $R \/ 2$ の芯（橙）を、密度の小さい層（灰）が包む。赤い点は縦穴の底で、中心からの距離が $r$。])
]
