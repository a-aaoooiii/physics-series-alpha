#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「カーブを曲がる車輪」、確認問題3.4、到達テスト3(2) は、2つの角速度を与えて足す。ここは「台に接する線の上の点が止まっている」という条件から自転の角速度のほうを決め、角速度ベクトルが接する線に沿うことを見つけ、1周あたりの自転の回数を2通りで数える。

// 図1：台に側面で接して転がる円錐（半頂角 30°、側面の長さ 4 cm で描く）。底面は少し横から見た楕円
#let fig-cone = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let al = 30deg
  let l = 4.0
  let A = (l, 0)
  let T = (l * calc.cos(2 * al), l * calc.sin(2 * al))
  let C = (l * calc.cos(al) * calc.cos(al), l * calc.cos(al) * calc.sin(al))
  line((-1.7, 0), (5.2, 0), stroke: (paint: c.ink, thickness: 0.8pt))
  for i in range(0, 27) { line((-1.55 + 0.25 * i, 0), (-1.7 + 0.25 * i, -0.15), stroke: (paint: c.sub, thickness: 0.4pt)) }
  // 円錐
  line((0, 0), A, T, close: true, fill: c.orange-l, stroke: none)
  let el(t) = (
    C.at(0) + l * calc.sin(al) * calc.cos(t) * calc.cos(120deg) + 0.42 * calc.sin(t) * calc.cos(30deg),
    C.at(1) + l * calc.sin(al) * calc.cos(t) * calc.sin(120deg) + 0.42 * calc.sin(t) * calc.sin(30deg),
  )
  curve(el, 0deg, 360deg, fill: white, stroke: (paint: c.orange, thickness: 0.9pt))
  line((0, 0), T, stroke: (paint: c.orange, thickness: 0.9pt))
  line((0, 0), A, stroke: (paint: c.orange, thickness: 1.8pt))
  // 軸と半頂角
  line((0, 0), (C.at(0) * 1.32, C.at(1) * 1.32), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((C.at(0) * 1.34, C.at(1) * 1.34), anchor: "south-west", lab(size: 8pt, fill: c.sub)[円錐の軸])
  circle(C, radius: 0.05, fill: c.ink, stroke: none)
  content((C.at(0) + 0.1, C.at(1) - 0.05), anchor: "north-west", lab(size: 8pt)[C])
  arc((0, 0), start: 0deg, stop: al, radius: 1.15, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((1.4 * calc.cos(15deg), 1.4 * calc.sin(15deg)), lab(size: 8.5pt)[$alpha$])
  arc((0, 0), start: al, stop: 2 * al, radius: 0.9, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((1.15 * calc.cos(45deg), 1.15 * calc.sin(45deg)), lab(size: 8.5pt)[$alpha$])
  // 鉛直な軸と Ω
  line((0, -0.15), (0, 2.6), stroke: (paint: c.blue, thickness: 0.7pt, dash: "dashed"))
  curve(t => (0.42 * calc.cos(t), 2.25 + 0.14 * calc.sin(t)), 150deg, 400deg, stroke: (paint: c.blue, thickness: 0.9pt), mark: (end: "stealth", fill: c.blue, scale: 0.4))
  content((-0.5, 2.25), anchor: "east", lab(fill: c.blue)[$Omega$])
  content((0, 2.65), anchor: "south", lab(size: 8pt, fill: c.blue)[鉛直な軸])
  // 点の名前
  content((-0.1, 0.08), anchor: "south-east", lab(size: 8pt)[O])
  content((A.at(0) + 0.1, 0.06), anchor: "south-west", lab(size: 8pt)[A])
  content((T.at(0) - 0.05, T.at(1) + 0.08), anchor: "south", lab(size: 8pt)[T])
  line((0, -0.42), A.zip((0, -0.42)).map(x => x.sum()), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((l / 2, -0.48), anchor: "north", lab[$ell$])
})

#problem([4], level: "hyojun", title: [倒れた円錐は、輪を描いて転がる], fuda: "7-2, 7-3", time: [30分], types: ([作図],))[
  半頂角（軸と側面のなす角）が $alpha$、頂点から底面の縁までの側面の長さが $ell$ の円錐を、水平な台の上に、側面で倒して置きます（図1）。円錐は、頂点 O を動かさずに、台の上をすべらずに転がります。円錐の軸は、鉛直な軸のまわりに、上から見て反時計回りに、一定の角速度 $Omega$ で向きを変えていきます。

  ある瞬間に台に接している線を OA（A は底面の縁の点）、底面の中心を C、その瞬間に底面の縁でいちばん高いところにある点を T とします。鉛直上向きを $z$、O から A への向きを $x$、上から見て $x$ から反時計回りに $90 degree$ 回した水平な向きを $y$ とします。

  #zu([1], fig-cone, [台の上に側面で倒れている円錐。OA が、その瞬間に台に接している線。円錐の軸 OC は、台から角 $alpha$ だけ上を向いている。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　円錐の角速度ベクトル $bold(omega)$ は、鉛直な軸のまわりに向きを変える回転 $Omega bold(e)_z$ と、円錐の軸のまわりの回転（自転）の和です。接する線 OA の上の点が、その瞬間に止まっていることから、$bold(omega)$ の向きと大きさを求めなさい。2つの回転の角速度ベクトルと、その和を、図に描くこと。],
    [(2)　この瞬間の、底面の中心 C の速さと、点 T の速さを、$Omega$、$ell$、$alpha$ で表しなさい。$alpha = 30 degree$、$ell = 0.20$~m、$Omega = 1.0$~rad/s のときの値も求めなさい。],
    [(3)　円錐の軸が鉛直な軸のまわりを1周するあいだに、円錐は、自分の軸のまわりに何回自転しますか。円錐の軸といっしょに鉛直な軸のまわりを回る立場から数えて、$alpha$ で表しなさい。$alpha = 30 degree$ のときの回数を求め、同じ回数を、円の周の長さを比べる別の方法でも確かめなさい。],
  )
]
