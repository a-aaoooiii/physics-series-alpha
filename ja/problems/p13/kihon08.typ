#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：ステップ2と確認問題8.3 は、傾いた棒の L とトルクを与えられた配置で求める。(1) のおもりを貼ったあとの配置はそれと同じになるので、(2) は、貼る前と後で、車軸が加える力とトルクの両方を比べる問いにした（力は消え、トルクは2倍になる）。「重心は軸の上にあるのに主軸でない」状態を自分で作ってしまい、貼るおもりの位置と質量を決めて直す。止めたままの検査で見つかる偏りと、見つからない偏りを分ける。

// 図1：車軸をふくむ面で切って見た車輪（z 軸が横、x 軸が縦）。リムの縁は z = ±h、車軸からの距離 R
#let fig-k08 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.6
  let h = 0.8
  // 車軸
  line((-2.6, 0), (3.0, 0), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$（車軸）])
  line((0, -2.1), (0, 2.35), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 2.4), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$])
  rect((-1.5, -0.13), (1.5, 0.13), fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.7pt))
  // 円板とリム
  rect((-0.1, -R), (0.1, R), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.7pt))
  for s in (1, -1) {
    rect((-h, s * R - 0.12), (h, s * R + 0.12), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
  }
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((0.14, -0.17), anchor: "north-west", lab(size: 8pt)[O])
  // 余分な質量
  circle((h, R), radius: 0.13, fill: c.red, stroke: none)
  content((h + 0.2, R + 0.05), anchor: "west", lab(fill: c.red)[余分な質量 $mu$、位置 $(R, 0, h)$])
  // 縁の名前と寸法
  content((h + 0.12, -R), anchor: "west", lab(size: 8pt)[外側の縁（$z = h$）])
  content((-h - 0.12, -R), anchor: "east", lab(size: 8pt)[内側の縁（$z = -h$）])
  arr((-1.9, 0), (-1.9, R), color: c.sub, w: 0.6pt, s: 0.4)
  arr((-1.9, R), (-1.9, 0), color: c.sub, w: 0.6pt, s: 0.4)
  line((-h - 0.05, R), (-2.05, R), stroke: (paint: c.sub, thickness: 0.4pt))
  content((-2.0, R / 2), anchor: "east", lab(fill: c.sub)[$R$])
  // 回る向き
  line(..range(0, 25).map(i => { let t = 60deg - 250deg * i / 24; (2.1 + 0.13 * calc.cos(t), 0.42 * calc.sin(t)) }), stroke: (paint: c.green, thickness: 0.9pt), mark: (end: "stealth", fill: c.green, scale: 0.4))
  content((2.3, 0.42), anchor: "south-west", lab(fill: c.green)[$omega$])
})

#problem([8], level: "kihon", title: [車輪のバランス：重心を合わせるだけでは足りない], fuda: "13-7, 13-8", time: [20分], types: ([説明],))[
  自動車の車輪は、車軸（$z$ 軸）のまわりにどれだけ回しても同じ形で、中心 O を通り車軸に垂直な面について、鏡に映したように対称です。ところが、ある車輪には、リムの外側の縁の1点 $(R, 0, h)$ に、質量 $mu$ の余分なかたまりがついていました（図1）。O を原点とし、$x$、$y$、$z$ 軸は車輪に固定します。リムの2つの縁は $z = plus.minus h$ にあり、車軸からの距離は $R$ です。重力は、(4) のほかでは考えません。

  #zu([1], fig-k08, [車軸をふくむ面で切って見た車輪。余分な質量（赤）が、外側の縁の1点についている。おもりは、内側と外側の縁の、好きな場所に貼れる。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　重心を車軸の上に戻そうとして、反対側の内側の縁 $(-R, 0, -h)$ に、質量 $mu$ のおもりを貼りました。重心が車軸の上に戻ることと、O のまわりの慣性乗積が $I_(x z) = -2 mu R h$、$I_(y z) = 0$ となることを示し、車軸が主軸でないことを確かめなさい。],
    [(2)　おもりを貼る前の車輪と、(1) の車輪を、それぞれ車軸のまわりに一定の角速度 $omega$ で回し続けます。車軸が車輪に加える力の大きさと、O のまわりのトルクの大きさを、それぞれの車輪について求めなさい。$mu = 0.020$~kg、$R = 0.20$~m、$h = 0.10$~m、$omega = 100$~rad/s のときの値も求め、(1) のおもりで何が良くなり、何が悪くなったかを答えなさい。],
    [(3)　別の車輪では、余分な質量 $mu$ が $(R, 0, h \/ 2)$ にありました（おもりは、まだ1つも貼っていません）。反対側の外側の縁 $(-R, 0, h)$ に質量 $p$、内側の縁 $(-R, 0, -h)$ に質量 $q$ のおもりを貼って、重心を車軸の上に戻し、車軸を主軸にもしたいとします。$p$ と $q$ を求めなさい。],
    [(4)　車軸を水平にして、車輪が自由に回れるようにし、静かに手をはなします。重い側が下がるかどうかを見るこの検査では、おもりを貼る前の偏りは見つかりますが、(1) の状態の偏りは見つかりません。その理由を説明しなさい。],
  )
]
